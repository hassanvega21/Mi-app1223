import { getSupabasePublishableKey, getSupabaseUrl } from "@/lib/supabase/env";
import { createClient } from "@/lib/supabase/server";
import { NextResponse } from "next/server";

export async function GET() {
  if (!getSupabaseUrl() || !getSupabasePublishableKey()) {
    return NextResponse.json(
      { error: "Missing Supabase environment variables" },
      { status: 503 },
    );
  }
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("products")
    .select("id,nombre,detalle,valor,created_at")
    .order("created_at", { ascending: false })
    .limit(100);

  if (error) {
    return NextResponse.json({ error: error.message }, { status: 500 });
  }

  return NextResponse.json({ products: data ?? [] });
}
