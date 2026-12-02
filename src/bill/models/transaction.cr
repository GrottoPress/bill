module Bill::Transaction
  macro included
    include Bill::ReferenceColumns

    # include Bill::BelongsToUser

    include Lucille::Polymorphic

    polymorphic_columns :source, :source_id

    {% if Avram::Model.all_subclasses.any?(&.name.== :CreditNote.id) %}
      polymorphic_belongs_to credit_note : CreditNote
    {% end %}

    {% if Avram::Model.all_subclasses.any?(&.name.== :Invoice.id) %}
      polymorphic_belongs_to invoice : Invoice
    {% end %}

    {% if Avram::Model.all_subclasses.any?(&.name.== :Receipt.id) %}
      polymorphic_belongs_to receipt : Receipt
    {% end %}

    column amount : Amount
    column description : String
    column source_id : String? # Polymorphic Invoice/Receipt/CreditNote ID
    column status : TransactionStatus
    column source : TransactionSource

    delegate :draft?, :open?, :finalized?, to: status

    def amount_fm
      FractionalMoney.new(amount)
    end

    def debit? : Bool
      amount.debit?
    end

    def credit? : Bool
      amount.credit?
    end

    def zero? : Bool
      amount.zero?
    end
  end
end
