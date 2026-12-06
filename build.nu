let copy_module = {|ls_entries:table<name: string, type: string, target: oneof<nothing,string>, readonly: bool, mode: string, num_links: int, inode: int, user: string, group: string, size: filesize, created: datetime, accessed: datetime, modified: datetime>| 
    if (not (($ls_entries.name starts-with '.git') or ($ls_entries.type == 'folder') or)) {   
    }
}
ls -la ./**/* | each $copy_module
"use youtube-autoarchiver" o>> $nu.config-path