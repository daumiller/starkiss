package library

import (
  "time"
)

type migration0003 struct {}

func (m *migration0003) Up() (err error) {
  _, err = dbHandle.Exec(`ALTER TABLE metadata ADD COLUMN progress INTEGER NOT NULL DEFAULT 0;`)
  if err != nil { return err }
  _, err = dbHandle.Exec(`ALTER TABLE metadata ADD COLUMN time_scanned INTEGER NOT NULL DEFAULT 0;`)
  if err != nil { return err }

  _, err = dbHandle.Exec(`UPDATE metadata SET time_scanned = ?;`, time.Now().Unix())
  if err != nil { return err }

  _, err = dbHandle.Exec(`CREATE INDEX metadata_media_type_time_scanned ON metadata (media_type, time_scanned);`)
  return err
}

func (m *migration0003) Down() (err error) {
  _, err = dbHandle.Exec(`DROP INDEX metadata_media_type_time_scanned;`)
  if err != nil { return err }
  _, err = dbHandle.Exec(`ALTER TABLE metadata DROP COLUMN time_scanned;`)
  if err != nil { return err }
  _, err = dbHandle.Exec(`ALTER TABLE metadata DROP COLUMN progress;`)
  return err
}
