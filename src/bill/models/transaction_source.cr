module Bill::TransactionSource
  macro included
    {% unless Struct.all_subclasses.any?(&.name.== :TransactionSource.id) %}
      string_enum TransactionSource do
        Invoice
        CreditNote
        Receipt
      end
    {% end %}
  end
end
