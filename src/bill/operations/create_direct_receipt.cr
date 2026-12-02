# Receives payment without creating a `Receipt` record
module Bill::CreateDirectReceipt # Transaction::SaveOperation
  macro included
    before_save do
      set_source
      set_credit
    end

    {% if Avram::Model.all_subclasses.any?(&.name.== :Invoice.id) %}
      include Bill::ReceiveDirectInvoicePayment
    {% end %}

    include Bill::CreateTransaction

    private def set_source
      source.value = TransactionSource.new(:receipt)
    end

    private def set_credit
      credit.value = true
    end
  end
end
