Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797795987;
	b=y/7fQuqP14LAbuVzAib3PBUnZ/H1wc0rd8y03H6NPT7f/nh7iNIiliLkQ251BT/WpNGI
	 eGpH6JrE8w8uR2BHvdC13oG1capMxW/j4S//JPo0LfTIvMOfov9g1WzgLo6y2PxoumOmu
	 ewqoHS+MTAbB5uaNeYg1R3r5lT1cQW8f/rioJtKnXvtMYEFwt6nHWgz8h7heUb6oA7bpy
	 9Esp7Y9u8kBfPZiSDWnXJja5uUGM5y3TTWDS9t9skNl6hGIkU+i9u1SD00/1fPG8ASK1V
	 diuO+hd8/nWdBvmYpY9KQJ9HASwlAWKkB6hCxXYEtuHCLfRG/aHpwep1ib+sZ8+VEUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=8gT+j4yifVCBF0JbwyhNCyOZOsKxpZ0mR98g9uYZ43M=;
	b=Kk/NOXb3xjior1g/UWr0R9D7HjknuqnVel1onk5fIpPTZwnv/5Gr9woMT4UBbALnVkQ/
	 OcamsARaWW+zqEaPxlMYtjkHXfVkKFUjc1Ft9MYYZd9vCxWCxcUMY8zbF4zDf6nNo2COi
	 mWCLwPDC+SLcCRcaBkHVPvtjdq2yRp00+TQrfwHCsQRVoR6lDWXoDpvwiUxJb5Fio+UwY
	 Xy5KLJvvpviJk2Y1YyDivOT2gMlKwdIfrqso8xHhVS94FejONP5f0wQjTuz/RrkJPv4us
	 39RbzU1AzCbULsxdbXzaapbGFC0YTHoHOsGLXBaBjM8KFLSHx4qwkVZPPQRyN+r1pig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LcNn7D/K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB316606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB316606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcNn7D/K
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8913356eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:46:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797795986; cv=none;
        d=google.com; s=arc-20260327;
        b=c5Cpdjb9sYBXQUGgNa3wafjgG5kE8CKnFaEHyWVd4fREt9jpSXwf4Kk3K0ZBUh495g
         N8DnKzRIFstK8RkhnNRQtjjTeoiv6Idy4/miGGTn7sWrohRHjzMaL8pAD9mKaV87zONQ
         PVrJgdxvk48Lv6tCgJFgKUrS1MGn5FtosuoPY2G8pmov2AR/ZSkZQLe/IPDtLOuzWQ9o
         ZkEsFUgHvHS9FNeXl5eBZdb9GjVRTX4N7wzdALOoNbAeJAYBB3yUKi5pMiqvDVzfA5/4
         V3o8yF5FcLOyhry7J9/mpSCoLQSDlAbRiRS9LBbwGWRSn+mD1hBSyDQEphUbI+vwfVCO
         jK0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=8gT+j4yifVCBF0JbwyhNCyOZOsKxpZ0mR98g9uYZ43M=;
        fh=PB/Cqfd7rEHjS8PKwY8H201+W6h7CwWuELHDErE1bVA=;
        b=mAzVoEL4Nu2Bl7SYuuTCba4zvqGM3hiM0lX9LIpF4XJMn8akLfd0cZJ/0ZrH1/Q3nO
         ejIYKjSxQEUVvs7dWAcQSW7jHGXRtWbvhbXg1HswTq9ETfztOlDkY9vBW7pqeqSJ4are
         3JyYTxjK80/4ilTQAXQ7Gv93/3gi3oj8JwrZzPat0oVN4vvodTN/W941RCugMiMKxK/i
         dt7KeXQyQBZMNW08t6HOQwShVM2TepWa8i0dAvojJRqHhKbN93/CqbnXPmu0qJFA4WOv
         ICmDIKihaAJCbt0YtKG7Vixy78OOoGK/P0IVTww7dBLW6+LRqsU5ii4hecpwAq+h3Ttk
         +4QQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795986; x=1798400786; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8gT+j4yifVCBF0JbwyhNCyOZOsKxpZ0mR98g9uYZ43M=;
        b=LcNn7D/KlnQhfZfH1hvP3aOzkdPpF6+67k6ybDX9Y8rF4xGMZpWeb5RzW1FsibV7Pc
         xA6YsKApjBplB2WIQ/a3VYjdxV2wSkJvIwQW0gjPp1tJvyNL73q0mBAUYLnRLf4RGBdw
         gwazGXiT5Wav/arbokmdnkAD2G5dB/g8czQSmkL4DhyOTZ5u6gGYmfogvCK6nY+eXJx+
         TyhDQ3rBK7c5T/XJu9yn3Vg4AGRCg4YMnRQnejokF+p9Hyu4Cwi9BVz6Z9IzCUuzSyTp
         jNUYBrzW6eeYEd3Ll8uYr4l0UkD+2KZ+mEiPk0JPKbuo8ASDbw/ajqDKBsO07SLzp1ZT
         pKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795986; x=1798400786;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8gT+j4yifVCBF0JbwyhNCyOZOsKxpZ0mR98g9uYZ43M=;
        b=to7ea7UBe2ksb8HycFbJWZc7BlGff+PZv8jCJdO1yReJ4F7PjH3jFV8FV7b8iupYux
         fm3ll9ls7/a+RVbJjFoPyAcVI+7GPaXCNMg8tIbtT0N1W7v+CqJ9ksN5pNTbnneDXMpS
         I9GBh0/XqRl12pb7/12pzeexMvdFPjVParQ9dPrbhRqtBhMjeC8F1WmJ5pk3qlf4cZ9G
         sZDpur5vhakHcVl6Vpj57oBMvIuSnv2B5ApfGxppADAlDZxrSbWjXSINfrDRvoiJD9AJ
         jVFqcR/MBbbU98ibtqB90EKNUprZ3Rf16GfN9aZYIyS6enB2Y3UHufP0DxrEbkORarHz
         rPIA==
X-Gm-Message-State: AB4q+uEAY0SPAbI9esBJzg9fefichkUnnAzSVNXcrIa9oduafznVnWXK
	rsTw7OSZ/4Qxyhty5t5fJvTrMXksE+ZRowf38VmxHCbr9un1K+PpxfUFeoX+KxuRjIas9av7yal
	n6fOfaYwwTv3jTorXJWMRnEQyyaLBGxLzqV4F
X-Gm-Gg: AZFdTZes4WzCgtBim50lbbjJNV2YMNUpfWg0CU3e5QkxzyYZ2+A2TyRbQ5PjH619ikl
	3W5kLZi1wq0rRmWR6Zkpqasvro0pt/IgRMpGdO3aIT2DaGvPKiyzKOyB+gWl0G1OZNgIhgumfeX
	cTE29zmV2g32RBVOcXfyRDrnyKLFzLYH2z8VL/7HAHl5HhQu6wNO8U+6I9MUuxiOnMl4VLgfhY+
	GdxZiZ/yBAyWyQ3xg6kFUPdjcJoAqBvQk76zDX9Eix32CBVFZed2MV9bu4I4yJANpDM81ibMyNy
	rgQtHnEuVUs+VDvlistiL8nMVzQYIBLtzrdBioYSjbEuXT5Wifmz4goeNEeRGUSGZNjIvVrZWbh
	eGsuKOpRypOvoo/ameawk5EzpwBqqELVW1ousUEyNKamafueAK1WxttdM9UkkN1xciTNq4dC95n
	Lf1dgrWaxKAa4/eOpGpsMIchTvugKOA3FX1va5FQ7Bo3CY1PKXRYKyyLlQjhU4uSLKSbNdeZnh6
	ysAo3Vi1gn1yDjysz5ZVsZ7hlEqVIFfmO9V+IwXZVF0HkmnfrCliVRuiIJGLfm70SvMs1B+
X-Received: by 2002:a05:7300:220b:b0:386:bb1a:bd09 with SMTP id
 5a478bee46e88-38a9cf769fcmr7411386eec.12.1797795985604; Sun, 20 Dec 2026
 11:46:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Victor Probio Lopes <victor.probio@gmail.com>
Date: Sun, 20 Dec 2026 16:45:48 -0300
X-Gm-Features: Aa3M54q3-wir4rsqh3ZVuXn0wdoeJ-cC20eehgSUGv6nKMIIJIWymAciFai6aRA
Message-ID: <CAJMVJtSLXcMaejzfGxAgm3FftJxwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com>
Subject: [BUG] ntfs: RW mount stalls for minutes in ntfs_empty_logfile() after
 Windows use (7.3.x)
To: linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I have a dual-boot set-up, with one NVMe drive with CachyOS (btrfs)
and another with two NTFS partitions, one for Windows and another
meant for shared data between both OSes.

I've been using the new in-kernel ntfs driver (the 7.1 rewrite, fs
type "ntfs", NOT ntfs3), but right now I'm having a problem where it
stalls for minutes on a read-write mount of an NTFS data volume that
Windows has just used. The mount task sits in D state in
ntfs_empty_logfile() -> ntfs_bdev_write() ->
ntfs_read_metadata_folio() -> folio_wait_bit_common(), while the
device is mostly idle. A clean Linux->Linux reboot is instant (it only
happens after Windows touches the volume). I found a weird workaround
to make it disappear by pre-filling $LogFile with 0xFF from userspace,
which drops the mount from ~11 minutes (this was after shrinking it to
8 MB in Windows, it used to be 64 MB but I didn't measure the time it
took to mount that) to 34 ms.

Apparently ntfs_empty_logfile() seems to fill the whole journal
cluster-by-cluster via ntfs_bdev_write(), which does read-modify-write
through the bdev page cache (ntfs_read_metadata_folio()), with
page_cache_sync_readahead() per run and only a single
filemap_write_and_wait_range() for the first cluster. The rest is left
to background writeback. The task blocks in folio_wait_bit_common() on
folio state while the device is idle, hence high iowait with no
dispatched I/O. After the driver's own clean unmount the journal is
left 0xFF so the next mount skips this path. Windows repopulates it so
the path runs again. A hard reset mid-empty invalidates the restart
pages, which is why the next mount skips the path or falls back to
read-only.

Could the journal-emptying path use direct/large I/O (as
ntfs_bdev_read() does with bios) instead of dirtying the whole journal
through the bdev page cache, or could the folio wait be fixed? I would
be willing to provide full logs, the runlist decoder I used, or to
test patches on this hardware.

Below I have some other details.

Environment:

- OS: CachyOS x86_64 (Arch-based);
- Kernel: Linux 7.3.9-1-cachyos;
- CPU: Intel(R) Core(TM) i7-14700HX (16+12) @ 5.50 GHz
- Lenovo LOQ 15IRX9 laptop, two NVMe SSDs (both DRAM-less, 64 MiB HMB;
"platform quirk: setting simple suspend"):
  - nvme0n1: Windows + shared NTFS data (p1..p6)
  - nvme1n1: CachyOS (btrfs)
- Affected volume: nvme0n1p6, NTFS 3.1, cluster size 4096, UUID
D634751B34750033.
  - Windows C: is nvme0n1p4 (mounted ro, unaffected).
- $LogFile (MFT inode 2): 67108864 bytes (64 MB), single extent, LCN 767190,
  - 16384 clusters, initialized_size 67108864.
- Windows 11, hibernation disabled (powercfg /h off), Fast Startup
off, full shutdowns confirmed (powercfg /a: hibernate unavailable).
- Mount command:  mount -i -t ntfs -o
rw,uid=1000,gid=1000,windows_names,nocase,noatime,umask=000
UUID=D634751B34750033 /mnt/data

Reproduction steps:

1. Boot Windows, write to the NTFS data volume, full shutdown.
2. Boot Linux, mount the volume read-write with -t ntfs.
3. The mount stalls for minutes and the whole session becomes
I/O-starved (both NTFS volumes are on nvme0n1). Ctrl+C has no effect
(D state).
4. It eventually completes, or after a hard reset mounts (often
read-only, inconsistent).
5. After getting the drive to mount at least once, Linux->Linux
reboots are instant until Windows is used again.

Evidence and investigation:

/proc/<mount-pid>/stack (identical via SysRq-w):
> [<0>] folio_wait_bit_common+0x1a6/0x320
> [<0>] ntfs_read_metadata_folio+0xf2/0x150 [ntfs]
> [<0>] ntfs_bdev_write+0x61/0x1e0 [ntfs]
> [<0>] ntfs_empty_logfile+0x2d0/0x420 [ntfs]
> [<0>] ntfs_fill_super+0x1d59/0x2200 [ntfs]
> [<0>] get_tree_bdev_flags+0x132/0x1b0
> [<0>] vfs_get_tree+0x28/0xd0
> [<0>] __se_sys_fsconfig+0x4da/0x5b0
> [<0>] do_syscall_64+0x93/0x390
> [<0>] entry_SYSCALL_64_after_hwframe+0x76/0x7e

ps: mount in D+, wchan 0; syscall 431 (fsconfig).

iostat -xz 1 (two captures):

During the stall nvme0n1 shows ~100% util, aqu-sz ~31, r_await rising
from ~180 ms to >2 s, rareq-sz ~0.8 KB / wareq-sz ~4.6 KB, heavy
merging:
Device   r/s   rkB/s  rrqm/s  r_await rareq-sz  w/s  wkB/s  wrqm/s
w_await wareq-sz  aqu-sz  %util
nvme0n1 170.00 132.00  94.00   181.52     0.78 65.00 300.00  535.00
 2.18     4.62   31.00  99.90
nvme0n1  19.00  40.00  61.00  1617.42     2.11 25.00 128.00  231.00
 4.24     5.12   30.84 100.00
In other samples nvme0n1 is completely idle while the task stays
blocked and %iowait sits at ~25-30%. So this is a folio-state wait
(io_schedule), not dispatched device I/O.

dmesg (relevant lines only, no nvme timeouts/errors at any point):
> [    1.081613] nvme 0000:06:00.0: platform quirk: setting simple suspend
> [    1.109636] nvme nvme1: allocated 64 MiB host memory buffer (16 segments).
> [    1.153696] nvme nvme0: allocated 64 MiB host memory buffer (16 segments).
> [  119.573102] ntfs: volume version 3.1, dev nvme0n1p6, cluster size 4096

I was able to rule these out as possible issues:

Hibernation / Fast Startup: disabled and verified.
chkdsk D: /f: no change.
ntfsfix -d: completes instantly and successfully, but the kernel mount
still stalls afterwards (ntfsfix does not 0xFF-fill the journal on a
clean volume).
Shrinking $LogFile (chkdsk /L): no change. Reverted to the 64 MB default.

And this is my "hacky" workaround - filling the entire $LogFile extent
with 0xFF from userspace before mounting:
> tr '\000' '\377' < /dev/zero | dd of=/dev/nvme0n1p6 bs=4096 seek=767190 count=16384 conv=notrunc


This makes the next RW mount complete in 34 ms:
> Executed in 34.29 millis  ...  mount -i -t ntfs -o rw,...

Which matches ntfs_check_logfile() setting NVolLogFileEmpty() and
ntfs_empty_logfile() returning early. The stall is specifically in the
journal-emptying I/O path, not device hardware or filesystem
corruption.

Kind regards,
Victor
