Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099761;
	b=GzCNxUYmEc0fdflvkuGHuVBT5uSQQrfGOww0LBoYLQ8ZCwHGtE4XoI/xpjhCfCZ1Di1r
	 PKZaVXtPY319i3tl8IrzKbLrNg+ynVYHAbjrco7PGBL+43MMJ0fsFtFEU++sfShZBYJh1
	 p2rJ9p/Kc3POGYzBK7EFfVAZXZiAL7q3uIev9i9mwi41vuuJPswgjv/0RfFswCEHZmkX4
	 uXHHGJh0IDal1QBYm4WCUaTmaofG1oS6N6U1gMCEPHz73cMWGMBfemeC8YNhi/9EXFX7l
	 JqPC88xnLPdewFkYv3gRmE3xZ8NUlrXh3tdBv79PgtlovDbrRQDWZ6b81N8xVIel8vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXz8k7CQ/zU9mF3XtNr7NCbQsUGSevF8uos1f9Fohvw=;
	b=wHqHJ1Lon4LsjKE95rJvj/MyyF2cndofs+RFYPVplRm1oSNtEeArFYu+MdzJQGgmN3GZ
	 UA2Gq4EBMVCuoNqMNnhKM6h4u0AygnM3/UoDb9bsg4KZqYdiFSgnsSlUNU00ADpAEeCzu
	 5R5fznna7ChJpW6vRG5emFBxXKM6JzMC/94i/HAC49ZEHa7KidfhSEuN8cqAuuLrEg0Ci
	 AmE5ehvC/400xMOXwnSm2PcJ2dUQm/PEV/zpW0D03tr/smL3/ZXV+XbhQ08N2qeEVcGmD
	 lyp29/2j/jNdre01n4b5sK+Ppm3Snc6iOXkN8f2w1+c1AEGfEld520CkOilOARRYJ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObYOWpVl;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD82606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObYOWpVl
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59d7671deso18766245ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099761; x=1798704561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXz8k7CQ/zU9mF3XtNr7NCbQsUGSevF8uos1f9Fohvw=;
        b=ObYOWpVllIUW/aESi0dMp2rrEM+6dlhKjKApDJGfX8zNtBBQTmCQn5MA1wTUzm+2+2
         Q+ZH2rNfMKt8eSWVpmGbj9MU+AwjlFEw2d6tjt38ISAEnMYl6a2oNY/NZALOb0LZ0o+E
         W0XIGA4j2m7T3Ml5+UAck2CWJBS3DeS9PVl7ze4uE+uz3SvBUIJC1+j9hMO9ZWn3ihtM
         1rFIk83/tnTfYoo1AlgoDhACU8LDWvGLdpafVQ4q2hTXj8l70Wz4wqLdfwBtVPj7jJKB
         MerNHvepDjoczULCP70Bnw8QEQ0tlJP1sn2NNMoPaa1CucHs/sDsj+wlxLMEF1rN7XVR
         2haQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099761; x=1798704561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXz8k7CQ/zU9mF3XtNr7NCbQsUGSevF8uos1f9Fohvw=;
        b=Q/0/38s6dWc3dr4yXs1qBUSF/bIgVnyfLJV+WDcU1nqY/YZLHgd8WuO8VZ+P/PI1NN
         McIPhN0Z9wuO94Ysn4bd5XrrFif+Fw5AIH/Qf+XA/sRNR0IEE3xc0b0HbbbRV8d7/zop
         GJ8mRJ/G+H8x8ukCnDkD2DfnWPuSTmEsPETm51vSZHxw/ftMhMlqlTmz/Jtl+WsEQkup
         AUej0/qBpkTeLqdq5ghWkaejLCl3FatYfNH0NWK2l/eoGk98hOq9Ky7VdD1c0Ziiwacd
         6lQtVsLaQ0O59/O/SgJbMkt6tFwD5g+AfgoKJBxG8apUd1sgRGM7DhuuWYpqfth/hNoE
         CP4Q==
X-Forwarded-Encrypted: i=1; AL+hErELjN/KPHXMIy2PCNBKrKXyTAgv/MEJ9p/26WQFhU59mxh7G77J67tHMKMFGAP2z6cRvW2REgZubAj3hDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbSsGou9mj6+kAbnAOCKypKWCDeqsONH52fO/5FwiMyjtbp8/g
	LW9lgkvquPdD0TftVkw3tHAqaIcqnX/2yFZcM991JsX20wadfTaTQAO4
X-Gm-Gg: AZFdTZfl7A0YePwgvWb9d2H+AJR92mYy2s1kZNR3xSNB/6PrdmAZW0eIyUylg0gMR7L
	fuwP8zPHrqVsQcYjC8WcVN2tZTEphhxwpBDSq3YHoI75Gu4cTyBaSdVxVppbWbIfaGrZPJa4/aR
	xIvxc/SYM/b1+djJXZ301uGToMBbg0ObpAPI1A/GMWWHodqosyCSHD/VoU1ehmnXTSXeF3dKvvU
	FMK8iWTJLoqgoSeUd2qMfKNTe7IlKCEx8oDAduvBtrbWl/g5i9OkcAvpIB4f7VxOoQnzZU8cMZy
	Gy2kVpxNai9k9YzKtW8qgS6rnVerTWcYFgx4XfvdSS4oOWomGDh8fxTJnOuMtqMxbziTnmsp0Ts
	Wiv7tm4eAN9Wtqviu+BfqX8R18EDhIaINneHvedxYtPQLbvf0sBalN93mbk7iJVvUAC32kUwaKQ
	EAFwKfrqdlkUQiHQl9X8pEiyvW+ghtiv/agaMaZPt2xE1M+i3UtAsh3cNWwjeXkGF14+vvfijxD
	xCTqRzN1jlZ9UH0B6Llbshklzr/pm6ip1Kc7gbbtR4d9zJHJCvD0c3iYBhRA0n/PAxA0lqojGQa
	E5VFrKHFuEfCGs4C/0NxbpZxOzXCyOGax0qxlb7H/wlN3HOivDEGFji9wotrRe6Md06T6d4r/VI
	jrqnMcfDGCVoid78NOl1LncMHsuT7QEhLCcUqlDnkjEPp+ayS5qgOzaqoH0a3isSF2brKJw9bNL
	1qlneUzhODA42omKxEo71vCdPEZ3Z5
X-Received: by 2002:a17:903:19e5:b0:2f7:273a:1420 with SMTP id d9443c01a7336-2f772382427mr77421635ad.51.1798099760054;
        Thu, 24 Dec 2026 00:09:20 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm55923105ad.44.2026.12.24.00.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:09:19 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] gfs2: gfs2_meta_ra() ignores read I/O errors, causing mark_buffer_dirty() warning in gfs2_quota_init()
Date: Thu, 24 Dec 2026 16:09:16 +0800
Message-Id: <20261224080916.3325498-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andreas and GFS2 developers,

Using our customized syzkaller-based fuzzer, we found a reproducible
WARNING in mark_buffer_dirty() (fs/buffer.c:1001) triggered via
gfs2_quota_init() (fs/gfs2/quota.c:1449-1516) because gfs2_meta_ra()
(fs/gfs2/meta_io.c:479-516) returns a non-uptodate buffer_head after a
failed read. We verified this on unmodified mainline Linux
7.4.0-rc6-g07aa4b02beee (zero fault injection, Not tainted; also
observed on linux-next-20261211).

Root Cause
----------
Unlike gfs2_meta_read() (fs/gfs2/meta_io.c:300-308), which waits for
I/O completion and rejects failed reads:

	wait_on_buffer(bh);
	if (unlikely(!buffer_uptodate(bh))) {
		...
		brelse(bh);
		*bhp = NULL;
		return -EIO;
	}

gfs2_meta_ra() (fs/gfs2/meta_io.c:479-516) allocates first_bh via
gfs2_getbuf(gl, dblock, CREATE), submits bh_read_nowait(first_bh,
REQ_META | REQ_PRIO), calls wait_on_buffer(first_bh), and returns
first_bh unconditionally without checking buffer_uptodate(first_bh):

	wait_on_buffer(first_bh);
out:
	return first_bh;

Because gfs2_getbuf() (fs/gfs2/meta_io.c:145-151) allocates an
uninitialized page-cache folio using mapping_gfp_mask(mapping) |
__GFP_NOFAIL, any read I/O failure (either a real storage error or an
out-of-bounds block pointer in metadata) leaves first_bh non-uptodate
with stale/uninitialized memory contents.

In gfs2_quota_init() (fs/gfs2/quota.c:1449-1516):

1. gfs2_quota_init() calls gfs2_meta_ra(gl, dblock, extlen) and only
   checks if (!bh) (lines 1449-1451).
2. It then validates the stale buffer contents with
   gfs2_metatype_check(sdp, bh, GFS2_METATYPE_QC) (line 1452) and
   parses quota_change entries from uninitialized/stale page memory.
3. If the stale page happens to hold a valid GFS2_METATYPE_QC header
   with a duplicate qc_id, gfs2_quota_init() zeroes the duplicate slot
   and calls mark_buffer_dirty(bh) at line 1497, triggering
   WARN_ON_ONCE(!buffer_uptodate(bh)) in mark_buffer_dirty()
   (fs/buffer.c:1001), followed by sync_dirty_buffer(bh) at line 1513.
4. Even for non-duplicate entries, the stale quota_change entries are
   installed and later trigger a secondary assertion warning
   ("!qd->qd_change") in gfs2_qd_dispose() (fs/gfs2/quota.c:129) when
   gfs2_quotad fails to sync them back.

The same missing uptodate check affects the other two callers of
gfs2_meta_ra(), neither of which checks for a NULL return either:
- gfs2_dir_read_data() (fs/gfs2/dir.c:307)
- gfs2_replay_read_block() (fs/gfs2/recovery.c:51)

Suggested Fix Direction
-----------------------
1. In gfs2_meta_ra() (fs/gfs2/meta_io.c:513-515), after
   wait_on_buffer(first_bh), check if (unlikely(!buffer_uptodate(first_bh))),
   call brelse(first_bh), and return NULL.
2. Add NULL checks in the callers that do not already check the return
   value:
   - gfs2_dir_read_data() (fs/gfs2/dir.c:307):
     if (!bh) { error = -EIO; goto fail; }
   - gfs2_replay_read_block() (fs/gfs2/recovery.c:51):
     if (!*bh) return -EIO;
   (gfs2_quota_init() at fs/gfs2/quota.c:1449-1451 already checks
   if (!bh) and fails with -EIO.)

Reproducer (zero fault injection)
---------------------------------
To make the stale-page reuse deterministic with a single image and a
single mount, make_case43_img.py patches quota_change0's first block
pointer to out-of-bounds block 1000000 and fills the non-head journal0
blocks with GFS2_METATYPE_QC (type 14, format 1400) plus two duplicate
qc_id=1000 entries. During mount, gfs2_find_jhead()
(fs/gfs2/lops.c:506) reads journal0 into page-cache folios,
gfs2_make_fs_rw() (fs/gfs2/super.c:138) invalidates j_gl to release
them right before gfs2_quota_init() (fs/gfs2/super.c:148), and pinning
mount to CPU 0 causes gfs2_meta_ra() to reuse one of those recycled
pages immediately after the out-of-bounds read fails.

Note that real read I/O errors on quota_change0 blocks hit the same
missing buffer_uptodate() check without requiring a crafted block
pointer.

1. Create and patch the image:
   truncate -s 16M gfs2_clean.img
   mkfs.gfs2 -O -p lock_nolock -j 1 -b 4096 gfs2_clean.img
   python3 make_case43_img.py gfs2_clean.img gfs2_case43.img

2. Attach and mount on CPU 0 (reproduces on the first mount):
   LOOP=$(losetup -f --show gfs2_case43.img)
   mkdir -p /mnt/gfs2_case43
   taskset -c 0 mount -t gfs2 -o lockproto=lock_nolock "$LOOP" /mnt/gfs2_case43

make_case43_img.py:
---
#!/usr/bin/env python3
import gzip
import struct
import sys

src = sys.argv[1]
dst = sys.argv[2]
oob_blk = int(sys.argv[3]) if len(sys.argv) > 3 else 1000000

bs = 4096
data = bytearray(open(src, "rb").read())

# 1. Locate quota_change0 dinode and patch its first block pointer to OOB
first_qc = None
for blk in range(len(data) // bs):
    magic, mtype, pad0, mfmt, mjid = struct.unpack_from(">IIQII", data, blk * bs)
    if magic == 0x01161970 and mtype == 14:
        first_qc = blk
        break
if first_qc is None:
    raise RuntimeError("No GFS2_METATYPE_QC block found")

needle = struct.pack(">Q", first_qc)
dinode_loc = None
for blk in range(len(data) // bs):
    off = blk * bs
    magic, mtype = struct.unpack_from(">II", data, off)
    if magic == 0x01161970 and mtype == 4:
        pos = data[off:off + bs].find(needle)
        if pos >= 0x80:
            dinode_loc = (blk, pos)
            break
if dinode_loc is None:
    raise RuntimeError("quota_change0 dinode not found")

dinode_blk, dinode_pos = dinode_loc
struct.pack_into(">Q", data, dinode_blk * bs + dinode_pos, oob_blk)
print(f"Patched quota_change0 dinode blk={dinode_blk} off=0x{dinode_pos:x}: {first_qc} -> {oob_blk}")

# 2. Find highest-seq log header in journal0 (GFS2_METATYPE_LH = 8)
lh_blocks = []
for blk in range(len(data) // bs):
    magic, mtype, pad0, mfmt, mjid, seq = struct.unpack_from(">IIQIIQ", data, blk * bs)
    if magic == 0x01161970 and mtype == 8:
        lh_blocks.append((seq, blk))
if not lh_blocks:
    raise RuntimeError("No GFS2_METATYPE_LH blocks found")
head_seq, head_blk = max(lh_blocks)
print(f"Journal0 has {len(lh_blocks)} LH blocks; keeping head blk={head_blk} (seq={head_seq})")

# Fill every other journal0 block with a valid GFS2_METATYPE_QC header plus
# two duplicate quota_change entries (qc_id=1000). gfs2_find_jhead() reads
# journal0 into GFP_NOFS pages, ignores non-LH blocks, and then
# j_gl->gl_ops->go_inval() frees them right before gfs2_quota_init() calls
# gfs2_meta_ra() on the out-of-bounds block.
qc_hdr = struct.pack(">IIQII", 0x01161970, 14, 0, 1400, 0)
qc_dup = struct.pack(">qII", 1, 1, 1000)
qc_page = bytearray(bs)
qc_page[0:len(qc_hdr)] = qc_hdr
qc_page[len(qc_hdr):len(qc_hdr) + len(qc_dup)] = qc_dup
qc_page[len(qc_hdr) + len(qc_dup):len(qc_hdr) + 2 * len(qc_dup)] = qc_dup

replaced = 0
for _, blk in lh_blocks:
    if blk == head_blk:
        continue
    off = blk * bs
    data[off:off + bs] = qc_page
    replaced += 1
print(f"Filled {replaced} journal0 blocks with GFS2_METATYPE_QC + duplicate qc_id=1000")

open(dst, "wb").write(data)
gzip.open(dst + ".gz", "wb").write(data)
print(f"Wrote {dst} and {dst}.gz")
---

Decoded Dmesg (unmodified mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
------------------------------------------------------------------------
[   12.312643] gfs2: fsid=loop0: Trying to join cluster "lock_nolock", "loop0"
[   12.312652] gfs2: fsid=loop0: Now mounting FS (format 1802)...
[   12.318113] gfs2: fsid=loop0.0: journal 0 mapped with 1 extents in 0ms
[   12.319067] gfs2: fsid=loop0.0: jid=0, already locked for use
[   12.319075] gfs2: fsid=loop0.0: jid=0: Looking at journal...
[   12.331197] gfs2: fsid=loop0.0: jid=0: Journal head lookup took 12ms
[   12.331275] gfs2: fsid=loop0.0: jid=0: Done
[   12.331296] gfs2: fsid=loop0.0: first mount done, others may mount
[   12.333174] mount: attempt to access beyond end of device
loop0: rw=8400896, sector=8000000, nr_sectors = 8 limit=32768
[   12.333365] gfs2: fsid=loop0.0: Corruption found in quota_change0 file: duplicate identifier in slot 1
[   12.333543] ------------[ cut here ]------------
[   12.333545] WARNING: fs/buffer.c:1001 at mark_buffer_dirty+0x201/0x270, CPU#0: mount/358
[   12.347527] Modules linked in:
[   12.348314] CPU: 0 UID: 0 PID: 358 Comm: mount Not tainted 7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
[   12.350466] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   12.352396] RIP: 0010:mark_buffer_dirty (fs/buffer.c:1001 (discriminator 1))
[   12.377365] Call Trace:
[   12.377938]  <TASK>
[   12.378459]  gfs2_quota_init (fs/gfs2/quota.c:1497)
[   12.379593]  ? __pfx_gfs2_quota_init (fs/gfs2/quota.c:1568)
[   12.380683]  ? _raw_spin_lock (include/linux/instrumented.h:55 include/linux/atomic/atomic-instrumented.h:1301 include/asm-generic/qspinlock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:191 kernel/locking/spinlock.c:173)
[   12.383098]  ? __pfx_wake_up_bit (kernel/sched/wait.c:154)
[   12.384270]  gfs2_make_fs_rw (fs/gfs2/super.c:148)
[   12.385780]  gfs2_fill_super (fs/gfs2/ops_fstype.c:1275)
[   12.386796]  ? __pfx_gfs2_fill_super (fs/gfs2/ops_fstype.c:1097)
[   12.391111]  ? sb_set_blocksize (block/bdev.c:239)
[   12.393416]  get_tree_bdev_flags (fs/super.c:1821)
[   12.398521]  gfs2_get_tree (fs/gfs2/ops_fstype.c:1331)
[   12.399695]  vfs_get_tree (fs/super.c:1881)
[   12.400605]  ? security_capable (security/security.c:674)
[   12.401663]  fc_mount (fs/namespace.c:1282)
[   12.402489]  path_mount (fs/namespace.c:3941 fs/namespace.c:4017 fs/namespace.c:4368)
[   12.408983]  __x64_sys_mount (fs/namespace.c:4381 fs/namespace.c:4608 fs/namespace.c:4585 fs/namespace.c:4585)
[   12.412427]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   12.413313]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   12.429442] ---[ end trace 0000000000000000 ]---
[   12.430535] mount: attempt to access beyond end of device
loop0: rw=8390657, sector=8000000, nr_sectors = 8 limit=32768
[   12.430553] Buffer I/O error on dev loop0, logical block 1000000, lost sync page write
[   12.430593] gfs2_quotad/loo: attempt to access beyond end of device
loop0: rw=8400896, sector=8000000, nr_sectors = 8 limit=32768
[   12.430605] gfs2: fsid=loop0.0: warning: assertion "!qd->qd_change" failed - function = gfs2_qd_dispose, file = fs/gfs2/quota.c, line = 129
[   12.430614] CPU: 1 UID: 0 PID: 362 Comm: gfs2_quotad/loo Tainted: G        W           7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
[   12.430619] Tainted: [W]=WARN
[   12.430620] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   12.430623] Call Trace:
[   12.430624]  <TASK>
[   12.430626]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[   12.430691]  gfs2_assert_warn_i (fs/gfs2/util.c:303)
[   12.430699]  gfs2_qd_dispose (fs/gfs2/quota.c:129 (discriminator 1))
[   12.430705]  gfs2_quota_sync (fs/gfs2/quota.c:508 fs/gfs2/quota.c:1372)
[   12.430708]  gfs2_quotad (fs/gfs2/quota.c:1627)
[   12.430766]  kthread (kernel/kthread.c:436)
[   12.430771]  ret_from_fork (arch/x86/kernel/process.c:158)
[   12.430832]  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
[   12.430837]  </TASK>
[   12.430850] gfs2: fsid=loop0.0: gfs2_quotad: sync error -5
[   12.442743] gfs2: fsid=loop0.0: found 1 quota changes

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
