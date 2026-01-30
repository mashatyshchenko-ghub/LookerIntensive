connection: "tpchlooker"

# include all the views
include: "/views/**/*.view.lkml"

datagroup: tpc_sales_project_default_datagroup {
  # sql_trigger: SELECT MAX(id) FROM etl_log;;
  max_cache_age: "1 hour"
}

persist_with: tpc_sales_project_default_datagroup

explore: sales_lineitems {
  from: f_lineitems
  label: "Sales Analysis & Lineitems"
  description: "Robust sales and lineitems explore joined with customer, part, supplier, and date for executive-ready analysis."
  join: d_customer {
    type: left_outer
    sql_on: ${sales_lineitems.l_custkey} = ${d_customer.c_custkey} ;;
    relationship: many_to_one
  }
  join: d_part {
    type: left_outer
    sql_on: ${sales_lineitems.l_partkey} = ${d_part.p_partkey} ;;
    relationship: many_to_one
  }
  join: d_supplier {
    type: left_outer
    sql_on: ${sales_lineitems.l_suppkey} = ${d_supplier.s_suppkey} ;;
    relationship: many_to_one
  }
  join: d_dates {
    type: left_outer
    sql_on: ${sales_lineitems.l_orderdatekey} = ${d_dates.date_key} ;;
    relationship: many_to_one
  }
}

# explore: d_customer {}

# explore: d_dates {}

# explore: d_part {}

# explore: d_supplier {}

# explore: f_lineitems {}
