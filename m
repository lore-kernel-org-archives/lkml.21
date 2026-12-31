Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699849;
	b=1FFzCF/1HBR6ME0g+fotCyz5NbulGJXpsa7gvtcr+qRdvfFGB+ZmIq1NPM6Z/KqLs3qm
	 DVha5rtOlFNLSIMbW5CwV04h0+w21tGujM4gHnGrNplIoWdX5/c9QhaRsAWFabZv5F9k8
	 RfExlnAF1Mr3CLSBEOTLYHL6e7tUy4h7DiAIxn9dIpAey/Av79V1hj78zSSTnh4gpvT5i
	 LSXHNR0z1fycPiiCjtdXHwoYAfy46iy5BAtgLV1TTJBGSPREOmLKHpJHt2owGX9XP3CoB
	 b0lCZfAX2EdHfWMsB2uCWLvCkt/kikn5xv8NAGSuvdlQb6bz2EBR8cf8/Rag/crFTiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WPlao2DdDe9HfpMmfKc907YvrS00LSfwOLkfuHjkN5U=;
	b=Rxa2W1uhUJEAuQh4bI25YmmxKEzuIdP2HrAGEv7ngNXCiyvKFD77MYN26vLxm8+vwtRc
	 CeDo1Nz1mzS8Idl68zU9O+V4zHRStQx3KqOSnootsHI8jO0YbeOHICXdXZSAK3MqC9ZN3
	 FunfDsQMv6P77eGKU9OIXXc7ju8Ri+ZimLa0PSVEdy5/o0hoIFCsLyvuk1T2lRy3PCOyz
	 nHQl+Sf6kNqN1SRwD4fSoMkDyiEnErfprMrrYZ9QWWdDsw+rEP1z1rHxYWwQT05FWiQX8
	 1ZgMVAxefq7eHKHu5zQXNIg9Z5gk+Fhx8lgf8fHs2uju9qOVXSBLsHkFvt6fGZpGqRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVrX7lWY;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAC2606A697
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAC2606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVrX7lWY
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f72401e697so33056585ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798699846; x=1799304646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WPlao2DdDe9HfpMmfKc907YvrS00LSfwOLkfuHjkN5U=;
        b=eVrX7lWYbATFibegCvmin49IcpOBC7aTWlEDpnHqZ7h0FgkKCMxRCcVPDTN6W5nOjP
         GVtllVhDD9rBV7Niu3lgnSFA4Q2Ku0RwcRq/pe6V2LzGKtLa7yITZsaOiEyj061k7eep
         D6pRYhIuDuOBwqka61dkJiIMwkssKho1Pm2jP8DcnBmWJL8gkdSbU/zYf7vUOSMrNb6F
         IEt8vAeZcn5A5usiHL7y0VHLC6o7MvRv/Dh3a9tthZovJXtjvLPhd0qtTeynkuamNgyf
         SHtGBfshYIllW9G6lxb99y0Hjzz4QfuE6rBh0pnJon/j+K9j78koNjutMcW16nfVFt1u
         hD7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699846; x=1799304646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPlao2DdDe9HfpMmfKc907YvrS00LSfwOLkfuHjkN5U=;
        b=Hrnp27DB3KPI344jn1xzt41mYpMBdldRuftFySBpzup0BsyzwJsnCPb4uzQcV4Bjvz
         SnuRbypSnlFeeLO1/lDzQi36F4UaBKO4JOf5QRaJP15lYl/0zkd1wAtDJ9JfLQl/GAgc
         wtQQenii9IT6nrWoZ14rVitEJUlak8gNrr/LFwOu0UBQmZlXoYebI28TFzUqCkTvr2Lx
         LsDiS8XuEM2ir45K0vKXEKoQEUTvjfVtvORehlPgx47hEprIYJl80jF+rJSLQBtMwTn3
         jV3P+m01yRW06rktJSlectF+KOcaGboLAqR+tfOG1M0CfViayxldlTr+GVaJSagyevnW
         h3ag==
X-Forwarded-Encrypted: i=1; AL+hErEH8OLvDuASYphZb6kskUxF6dlsgyd1brzi+rSBc/ukXIbgrgjydkf+FIGKpU8HiypY+8P+6TN8FuCVsZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGctXEDzQwWDrj1iwJ2Uf/rz90EihgYuc7EhGhAQGd6bH5Q05ec
	V0DWNi2jCXBBRWMaoAifhjKLC3ydLdwntuNvZ7SY7tYfV1LlHPU37HvD
X-Gm-Gg: AZFdTZeNEj+AyttToq32xUYhllSjeIfRj00RdGNNVntaf3JlrWhNWzdN/ka0iG6eHk1
	GygEWIVTTxqbqWycDqu5kEB8nnskrHK1qJgW0/28DAXllvoTzadOKAlu/bhW0pqcgbqh1d486cF
	RK5tftLMDMKHo7whagAyVNOmLWRdIRTJtN2CM78SkynsL2EUpV2CUcDth2HJDxcl9trP/stoPUX
	uk+CKeI2meTAYRR9Qe5xAJ4+OCtF4D3Ds9QgWxEaqDl/eckMYMcb5CIMOZhVgrLO0Wp8oYkwS2h
	8+zyDxFtIeDiHkk1W6iTutB4nFft3+15ocs9N6fPCXMmIzaqf6CGQ2uH/bkM57GIhcKkzueK10m
	yivefMdOD5ljNOfvOxEeRJkbVR4X66bYv/+z5xLBZ0e62Y47zuMAdl0PTAVLIJ4ywVx41vmJ2t0
	8km16JmdoJCagOo6V34ElZRwN7g/xvPU/IrqIi67F6krf4eQXpe2Z0/P55lsqL9L6hZnCCVNKYO
	EUeG/7mM9gw9v0yZIzJePq5cy2Q2TTAupBGxL5Y/ByUOpyeqq9Kgrf5HEMXcGdFEq+JdmKlPOlp
	Z2HwUzK2ETWldFt4WZ/GBjtik+FLL3DmKlsjfW7tNt78vhTFpOKmYlqzbGE3zWEB3pg6mKnGpga
	Lrkss8mWrA3RAp0/w6BtReMHbFbKrNNAj2t0fKkNcFsX+TeJIo5YKEE5q4BV7cVx5MZfKPofcHw
	Pf8NO6ektyuVZMkas8Ysx33AqSyrDG
X-Received: by 2002:a17:903:244f:b0:2f5:3650:b60b with SMTP id d9443c01a7336-2f772325ebdmr236688315ad.26.1798699845343;
        Wed, 30 Dec 2026 22:50:45 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm243664095ad.25.2026.12.30.22.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:50:44 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] ocfs2: WARNING in mark_buffer_dirty() due to non-uptodate buffer journaled after validation failure
Date: Thu, 31 Dec 2026 14:50:40 +0800
Message-Id: <20261231065040.3157498-1-cucdylandeng@gmail.com>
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

Hi Mark, Joel, Joseph, Heming, Andrew, and ocfs2 developers,

Using our customized syzkaller-based fuzzer, we found a reproducible
WARNING in mark_buffer_dirty() (fs/buffer.c:1001, WARN_ON_ONCE(!buffer_uptodate(bh))),
and verified it on unmodified mainline Linux 7.4.0-gf69035c81d74
(zero fault injection, default -o heartbeat=none, Not tainted; also
observed on linux-next 7.4.0-rc6-next-20261211).

Root Cause
----------
Two issues combine to allow a non-uptodate metadata buffer_head to be
journaled as BH_JBDDirty and later passed to mark_buffer_dirty() by
kjournald2:

1. In fs/ocfs2/buffer_head_io.c:376-381, ocfs2_read_blocks() clears
   BH_Uptodate on the shared block-device buffer_head whenever
   validate(sb, bh) fails:

     status = validate(sb, bh);
     if (status) {
             if (buffer_uptodate(bh))
                     clear_buffer_uptodate(bh);
             goto read_failure;
     }

   When a corrupted metadata cross-reference causes one allocator
   (e.g., inode_alloc:0000) to read an active dinode block as a group
   descriptor, ocfs2_validate_gd_self() rejects it ("bad signature
   INODE01") and ocfs2_read_blocks() clears BH_Uptodate on that shared
   buffer_head even if another thread already holds a valid reference to
   it (e.g., as di_bh inside pwrite()/ocfs2_zero_extend()).

2. In fs/ocfs2/journal.c:685-689, __ocfs2_journal_access() detects
   !buffer_uptodate(bh) but only logs an error and continues without
   returning an error:

     if (!buffer_uptodate(bh)) {
             mlog(ML_ERROR, "giving me a buffer that's not uptodate!\n");
             mlog(ML_ERROR, "b_blocknr=%llu, b_state=0x%lx\n",
                  (unsigned long long)bh->b_blocknr, bh->b_state);
     }

   (Additionally, ocfs2_handle_error() in fs/ocfs2/super.c:2542-2543
   only switches the filesystem to soft read-only without aborting the
   jbd2 journal, and ocfs2_start_trans() in fs/ocfs2/journal.c:367-368
   only checks ocfs2_is_hard_readonly().)

As a result, on our mainline reproduction (b_blocknr=2583), the
concurrent writer calls __ocfs2_journal_access() ->
jbd2_journal_get_write_access() -> ocfs2_journal_dirty() on the
!buffer_uptodate(bh) buffer, transitioning b_state from:

  0x000018 (BH_Req | BH_Mapped)
  -> 0x220018 (BH_Req | BH_Mapped | BH_JBD | BH_RevokeValid)
  -> 0x620018 (BH_Req | BH_Mapped | BH_JBD | BH_RevokeValid | BH_JBDDirty)

When kjournald2 subsequently commits the transaction,
jbd2_journal_commit_transaction() -> __jbd2_journal_refile_buffer() ->
__jbd2_journal_unfile_buffer() -> __jbd2_journal_temp_unlink_buffer()
(fs/jbd2/transaction.c:2128) calls mark_buffer_dirty(bh) on that
!buffer_uptodate(bh) buffer, triggering WARN_ON_ONCE(!buffer_uptodate(bh))
at fs/buffer.c:1001.

Suggested Fix Direction
-----------------------
1. In __ocfs2_journal_access() (fs/ocfs2/journal.c:685-689), return an
   error (e.g., -EIO) instead of continuing to call
   jbd2_journal_get_write_access() on a !buffer_uptodate(bh) buffer.
2. Consider whether ocfs2_read_blocks() (fs/ocfs2/buffer_head_io.c:378)
   should avoid unconditionally clearing BH_Uptodate when validation
   fails on a buffer that is already uptodate and may be held/shared by
   another metadata owner (or report corruption without invalidating a
   live dinode buffer underneath a concurrent holder).

Reproducer (zero fault injection, single u64 metadata cross-reference)
----------------------------------------------------------------------
1. Create a clean 32 MiB OCFS2 image:
   truncate -s 32M c59.img
   mkfs.ocfs2 -F -b 4096 -C 4096 -N 1 -J size=4M -M local --fs-features=local,nosparse,noinline-data c59.img

2. Compile the reproducer and run as root inside a disposable VM:
   gcc -O2 -Wall -pthread -o repro_c59 repro_ocfs2_non_uptodate_jbd2_warn.c
   DEV=$(losetup --find --show c59.img)
   ./repro_c59 prep "$DEV" /mnt/ocfs2_c59
   losetup -d "$DEV"
   cp c59.img c59_patched.img
   for R in $(seq 0 49); do
     SP=$((10000 + R * 3000))
     cp c59_patched.img c59_run.img
     DEV=$(losetup --find --show c59_run.img)
     ./repro_c59 run "$DEV" /mnt/ocfs2_c59 "heartbeat=none" "$SP"
     losetup -d "$DEV"
     test "$(cat /proc/sys/kernel/tainted)" != "0" && echo "HIT at R=$R spins=$SP" && break
   done

   (On our 4-vCPU QEMU VM running unmodified mainline 7.4.0-gf69035c81d74,
   it reproduced at R=2, spins=16000 with default -o heartbeat=none.)

repro_ocfs2_non_uptodate_jbd2_warn.c:
---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

static volatile int go_flag;
static char g_npath[320];
static int g_fd = -1;
static volatile int g_writer_spins;

static void die(const char *msg)
{
	perror(msg);
	exit(1);
}

static uint64_t read_le64(const uint8_t *p)
{
	uint64_t v = 0;
	int i;

	for (i = 0; i < 8; i++)
		v |= (uint64_t)p[i] << (i * 8);
	return v;
}

static void write_le64(uint8_t *p, uint64_t v)
{
	int i;

	for (i = 0; i < 8; i++)
		p[i] = (uint8_t)((v >> (i * 8)) & 0xff);
}

static int patch_inode_alloc_c_blkno(const char *dev, uint64_t new_blk)
{
	uint8_t buf[4096];
	int fd = open(dev, O_RDWR);

	if (fd < 0)
		die("open dev for patch");
	if (pread(fd, buf, sizeof(buf), 14 * 4096) != (ssize_t)sizeof(buf))
		die("pread block 14");
	if (memcmp(buf, "INODE01", 7) != 0) {
		fprintf(stderr, "block 14 is not INODE01\n");
		close(fd);
		return -1;
	}
	printf("Original cl_recs[0].c_blkno = %llu -> %llu\n",
	       (unsigned long long)read_le64(buf + 0xd8),
	       (unsigned long long)new_blk);
	write_le64(buf + 0xd8, new_blk);
	if (pwrite(fd, buf, sizeof(buf), 14 * 4096) != (ssize_t)sizeof(buf))
		die("pwrite block 14");
	if (fsync(fd) < 0)
		die("fsync dev");
	close(fd);
	return 0;
}

static void *trigger_thread(void *arg)
{
	int fd;

	(void)arg;
	while (!go_flag)
		;
	fd = open(g_npath, O_CREAT | O_RDWR, 0644);
	if (fd >= 0)
		close(fd);
	return NULL;
}

static void *writer_thread(void *arg)
{
	static char buf[4096];
	int spins = g_writer_spins;
	ssize_t r;

	(void)arg;
	memset(buf, 'W', sizeof(buf));
	while (!go_flag)
		;
	for (volatile int s = 0; s < spins; s++)
		;
	r = pwrite(g_fd, buf, sizeof(buf), 4 * 1024 * 1024);
	(void)r;
	return NULL;
}

int main(int argc, char **argv)
{
	const char *cmd = (argc > 1) ? argv[1] : "run";
	const char *dev = (argc > 2) ? argv[2] : "/dev/loop0";
	const char *mnt = (argc > 3) ? argv[3] : "/mnt/ocfs2_c59";
	char vpath[320];
	struct stat st;
	uint64_t victim_blk;

	snprintf(vpath, sizeof(vpath), "%s/testfile", mnt);
	snprintf(g_npath, sizeof(g_npath), "%s/newfile", mnt);
	if (mkdir(mnt, 0755) < 0 && errno != EEXIST)
		die("mkdir mnt");

	if (strcmp(cmd, "prep") == 0) {
		if (mount(dev, mnt, "ocfs2", 0, "heartbeat=none") < 0)
			die("mount prep");
		g_fd = open(vpath, O_CREAT | O_RDWR | O_TRUNC, 0644);
		if (g_fd < 0)
			die("create testfile");
		if (fstat(g_fd, &st) < 0)
			die("fstat testfile");
		victim_blk = (uint64_t)st.st_ino;
		fsync(g_fd);
		close(g_fd);
		if (umount(mnt) < 0)
			die("umount prep");
		printf("testfile inode/block=%llu\n", (unsigned long long)victim_blk);
		if (patch_inode_alloc_c_blkno(dev, victim_blk) < 0)
			return 1;
		return 0;
	}

	const char *opts = (argc > 4) ? argv[4] : "heartbeat=none";
	pthread_t tt, tw;

	g_writer_spins = (argc > 5) ? atoi(argv[5]) : 0;
	if (mount(dev, mnt, "ocfs2", MS_NOATIME, opts) < 0)
		die("mount run");
	g_fd = open(vpath, O_RDWR);
	if (g_fd < 0) {
		perror("open testfile");
		umount(mnt);
		return 1;
	}
	go_flag = 0;
	if (pthread_create(&tt, NULL, trigger_thread, NULL) != 0)
		die("pthread trigger");
	if (pthread_create(&tw, NULL, writer_thread, NULL) != 0)
		die("pthread writer");
	usleep(1000);
	go_flag = 1;
	pthread_join(tt, NULL);
	pthread_join(tw, NULL);
	syncfs(g_fd);
	usleep(200000);
	close(g_fd);
	umount(mnt);
	return 0;
}
---

Decoded Dmesg (unmodified mainline 7.4.0-gf69035c81d74, Not tainted)
--------------------------------------------------------------------
[ 5932.200937] ocfs2: Mounting device (7,1) on (node local, slot 0) with ordered data mode.
[ 5932.203028] OCFS2: ERROR (device loop1): ocfs2_validate_gd_self: Group descriptor #2583 has bad signature INODE01
[ 5932.203036] On-disk corruption discovered. Please run fsck.ocfs2 once the filesystem is unmounted.
[ 5932.203038] OCFS2: File system is now read-only.
[ 5932.203040] (repro_c59_cal,1657,2):ocfs2_search_chain:1941 ERROR: status = -30
[ 5932.203044] (repro_c59_cal,1657,2):ocfs2_search_chain:2064 ERROR: status = -30
[ 5932.203047] (repro_c59_cal,1657,2):ocfs2_claim_suballoc_bits:2151 ERROR: status = -30
[ 5932.203049] (repro_c59_cal,1657,2):ocfs2_claim_suballoc_bits:2204 ERROR: status = -30
[ 5932.203052] (repro_c59_cal,1657,2):ocfs2_claim_new_inode:2445 ERROR: status = -30
[ 5932.203054] (repro_c59_cal,1657,2):ocfs2_claim_new_inode:2460 ERROR: status = -30
[ 5932.203098] (repro_c59_cal,1657,2):ocfs2_mknod_locked:650 ERROR: status = -30
[ 5932.203100] (repro_c59_cal,1657,2):ocfs2_mknod:395 ERROR: status = -30
[ 5932.203122] (repro_c59_cal,1657,2):ocfs2_mknod:514 ERROR: status = -30
[ 5932.203125] (repro_c59_cal,1657,2):ocfs2_create:686 ERROR: status = -30
[ 5932.203498] (repro_c59_cal,1658,1):__ocfs2_journal_access:686 ERROR: giving me a buffer that's not uptodate!
[ 5932.203520] (repro_c59_cal,1658,1):__ocfs2_journal_access:687 ERROR: b_blocknr=2583, b_state=0x18
[ 5932.203836] (repro_c59_cal,1658,1):__ocfs2_journal_access:686 ERROR: giving me a buffer that's not uptodate!
[ 5932.203840] (repro_c59_cal,1658,1):__ocfs2_journal_access:687 ERROR: b_blocknr=2583, b_state=0x220018
[ 5932.203845] (repro_c59_cal,1658,1):__ocfs2_journal_access:686 ERROR: giving me a buffer that's not uptodate!
[ 5932.203848] (repro_c59_cal,1658,1):__ocfs2_journal_access:687 ERROR: b_blocknr=2583, b_state=0x220018
[ 5932.203865] (repro_c59_cal,1658,1):__ocfs2_journal_access:686 ERROR: giving me a buffer that's not uptodate!
[ 5932.203868] (repro_c59_cal,1658,1):__ocfs2_journal_access:687 ERROR: b_blocknr=2583, b_state=0x620018
[ ... 1025 additional identical __ocfs2_journal_access:686/687 lines omitted ... ]
[ 5932.431032] ------------[ cut here ]------------
[ 5932.431058] WARNING: fs/buffer.c:1001 at mark_buffer_dirty+0x201/0x270, CPU#2: jbd2/loop1-15/1656
[ 5937.163831] Modules linked in:
[ 5937.164718] CPU: 2 UID: 0 PID: 1656 Comm: jbd2/loop1-15 Not tainted 7.4.0-gf69035c81d74 #2 PREEMPT(full)
[ 5937.166877] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[ 5937.168798] RIP: 0010:mark_buffer_dirty+0x201/0x270
[ 5937.174107] RSP: 0018:ff1100010c11f980 EFLAGS: 00010246
[ 5937.175379] RAX: 0000000000000001 RBX: ff1100000e559480 RCX: ffffffff81b29fa5
[ 5937.177005] RDX: ffe21c0001cab291 RSI: 0000000000000008 RDI: ff1100000e559480
[ 5937.178699] RBP: ff110001004357b8 R08: 0000000000000000 R09: ffe21c0001cab290
[ 5937.180329] R10: ff1100000e559487 R11: 000005654069678a R12: 0000000000000001
[ 5937.181976] R13: ff1100010f7d0404 R14: ff110001004357c0 R15: ff1100010f7d0404
[ 5937.183582] FS:  0000000000000000(0000) GS:ff11000194f71000(0000) knlGS:0000000000000000
[ 5937.185576] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[ 5937.186870] CR2: 00007f79ecaf4000 CR3: 00000001057c5006 CR4: 0000000000771ef0
[ 5937.188535] PKRU: 55555554
[ 5937.189192] Call Trace:
[ 5937.189813]  <TASK>
[ 5937.190325]  __jbd2_journal_unfile_buffer (fs/jbd2/transaction.c:2142 (discriminator 2))
[ 5937.191538]  __jbd2_journal_refile_buffer (fs/jbd2/transaction.c:2636)
[ 5937.192782]  jbd2_journal_commit_transaction (fs/jbd2/commit.c:1067)
[ 5937.200011]  kjournald2 (fs/jbd2/journal.c:201 (discriminator 3))
[ 5937.207979]  kthread (kernel/kthread.c:436)
[ 5937.209719]  ret_from_fork (arch/x86/kernel/process.c:158)
[ 5937.214715]  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
[ 5937.215687]  </TASK>
[ 5937.216218] ---[ end trace 0000000000000000 ]---
[ 5937.218294] ocfs2: Unmounting device (7,1) on (node local)

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
