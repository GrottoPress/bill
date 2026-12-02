{% unless Avram::Model.all_subclasses.any?(&.name.== :Transaction.id) %}
  {% skip_file %}
{% end %}

require "./common"

include Bill::TransactionStatus
include Bill::TransactionSource

class Transaction::BaseQuery
  include Bill::TransactionQuery
end

class TransactionQuery < Transaction::BaseQuery
end

class CreateTransaction < Transaction::SaveOperation
  include Bill::CreateTransaction
end

class UpdateTransaction < Transaction::SaveOperation
  include Bill::UpdateTransaction
end

class UpdateFinalizedTransaction < Transaction::SaveOperation
  include Bill::UpdateFinalizedTransaction
end

class DeleteTransaction < Transaction::DeleteOperation
  include Bill::DeleteTransaction
end

class UpdateTransactionReference < Transaction::SaveOperation
  include Bill::UpdateReference
end

struct TransactionState
  include Bill::TransactionState
end

struct Ledger
  include Bill::Ledger
end

{% if Avram::Model.all_subclasses.any?(&.name.== :Receipt.id) %}
  class RefundPayment < Transaction::SaveOperation
    include Bill::RefundPayment
  end
{% else %}
  class CreateDirectReceipt < Transaction::SaveOperation
    include Bill::CreateDirectReceipt
  end

  class UpdateDirectReceipt < Transaction::SaveOperation
    include Bill::UpdateDirectReceipt
  end
{% end %}
