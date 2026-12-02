class RenameTransactionsSourceColumns::V20261201120000 < Avram::Migrator::Migration::V1
  def migrate
    alter :transactions do
      rename :source, :source_id # Must precede the next line: frees the `source` name.
      rename :type, :source
    end
  end

  def rollback
    alter :transactions do
      rename :source, :type # Must precede the next line: frees the `source` name.
      rename :source_id, :source
    end
  end
end
