Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580185;
	b=gQYSn98yEYFBYv4pEqApCXa5TESY6esIvhfXr9O8WNMyHO3y8GREAdP5f+9Mzs6GQ8ZZ
	 eOkc32E5OL3cijm0ya3aaFDC6RlArfvfmAP0BeujdOEjsNRjskpoa6wVdOK8I1SvQOgp3
	 RmKwSisKBDipK6Y81IgiWj7jztW/+rvWpVDyZ8EaqRcamoexQ0fGyjbB3B8sJ+quEIjeY
	 fFcDne130AMwm19Z3H6KUj2Y/PxgtMls4tx8QtVfr8iCZu/9AKw9kMN6itZiGvoHfbzEb
	 7EVcFuoCT8exQkU5a2EFvfmFaxgnePoGrmP6pWDKL6DQYXN6Mpx51zDl82X7KcXQUXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pG0NLKkmc7j9Gi7v5WGFErtSiWqUv626jZXP+eIzqSE=;
	b=W4oFcsxvkBsCwJGSpNZooxAvEWEusoxCQugSiG7u0QHF24A/bGGCj+t4rRdLOXKjXBpL
	 g0Ld3juEogmbvAZrZdRKHPwcB8J6IwIPJ7FSTSsXwJtSxc+e4EQ5jHqbat0HvlGhQk+/2
	 6BYyWUSzvpMf9Qd7mJ4duhFiBxjdzC1IgxIV+LTOI3i2TU3db5Mi1xXDFnFszCDKcGQDB
	 Pc0tzCIteQBABauCqWjsu7IsFvvfK5Fs7VBI7Q8B5P796X+J9cL20j7r4Xg01xjlrbahF
	 mvWy+Djp7QW1ftfMEmbtG79HEGvudMlqk0+3YWUkIvuTlAARYltGfu5yINJdgrSFqLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwnKYayD;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9040D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9040D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwnKYayD
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso400246a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580184; x=1798184984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pG0NLKkmc7j9Gi7v5WGFErtSiWqUv626jZXP+eIzqSE=;
        b=iwnKYayD6CTZkXdA7j9i9kXcKQMRdlAwZXuLvgDhCzHye7SBdvFvZj3FJXlvJzsyFZ
         94fCHsQQSopupY6fOi79mc1EYNCPhHIf/dmZBK/GqnjpSs7mJENLQiYvvP/gEfYCU2n3
         3aeBud3M2QRatFdP7njrv2pO4f6fPghNljRMgfIWxfrbxX/x8iKt6ISj3zCYIx9R7Tm8
         F1aP6SbX7JR1joolKarzSF8nzcqpqicrctY1Ac4O9NwtTxklgj620g7YqNiz37dwJUtP
         nhKCjbsu6kbWR8RsNUC4oIxOebdY3e6FcKDD6+drzk3Ruty048vFxzy2qDMERWnh3keu
         oVDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580184; x=1798184984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pG0NLKkmc7j9Gi7v5WGFErtSiWqUv626jZXP+eIzqSE=;
        b=2c/IGKFPssZk5Z2+L53Q+p1utHrJ6CAzAeaOqgiqm0HeqR+d1p5uw1g0k+7Gro1nUm
         MP5WKBY2R80HM/0p5rxF62e4KjZeoXt23NYq0hssVZI1sSdXcTzyO6jhS5fTQoZbUv8u
         LbTR7lAFKDcul6+xkf3V3LEyUAMym2Ap/uYOlIBd1sJ02EL8D/GHSzUW+q1555eD+lwH
         7SMKTcC7+iDMOa69sVe9eVNQZ7kF8Vu1aw+q5LhMeaOPsglTG8J6t1Q7fDbZfWit6dEu
         3mhChrUY2zCBNryCZkDDj4tWo9p3r29KtTDRXfAQqfSe0qni1oDezygpMvCGKDpTnnBH
         YL/w==
X-Forwarded-Encrypted: i=1; AL+hErFunftG4CdNBviEQeI9L4HoZjPUlDWMZR5bDrqK/CyWklX9SxekrvW4+63qHEtypjzwpCaKRyNmbOVSuO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpSqTTkG0VP6LbbgPHme01gtsgKlUS8xCoBMqcny+d80EEB3Ob
	Hn9xOufGZRxcVQu0p0bUHOJGt0QFOUOOPoQhEeLg8PE1vtzTxUfeXwJX
X-Gm-Gg: AZFdTZeBd3HwVTuz7e0lp4rIawOkgbBuctmmq6XFRqUn4vVbmP1gTVudLNFqCARYVEY
	I9B2NoeQQWMPBBsuwrL4MC2UzEKJUHe1qXZF+xN+mZU1Y/GcXZ6ZpFUNTx6AKajwkx7QGk4/0Si
	k5vuZxHjEZIwkQT1cbEs6rnulyWo3lJd7YlN+TQSwlvKWyOyPNfwHoEv9suui2LFY1vyPo2r7bG
	v4paw07UF6+iLMkfnpBI4dNNiXercXJh51D8Bs2LLzzX2Wye5rLLsD5lIBFnTvPNCsH1KCKFbS2
	K/bO37DIrPo3A3rVhwrE0wQinPcsmCyu1i7gqexwECtOM93P47RyA4PrUwjTD7gUVgXE/OLvODf
	TjYbzu55RuqPq64o9u7q5KUOGd/XLWv5S5vVnewJo8kaL7XUKQHp6YfF2CkYqPZ+6kfB490d0mQ
	hInBfdXTF9FSKUlyfVZhYBbuml6yRLWsvkRfLBvtUoJwX5tNgdbfzIEqUd1MKjFl1KF2csCWyBo
	y59ssIS2mar5E9q2NGBAzkUUSJNKzOen8AZGJhRoLz56GStdt3jBHEtmjO9QoED8Y3Um7y0/ZGb
	N8kUmU8+0QKs9kIPnCtKH0TF/jZw24XQwOZCAwNeVwSbVg634MHxyVcT6ffQeyFlU06U09W0hhD
	xDFi+5iZJdRnKbRWhjrscheSPMaFt5IfVzQYY60cZ1DNQ9kxlQK5wo9W/HnYrLnlWsO+UYbfgx0
	VxO7Sicw==
X-Received: by 2002:a17:90b:4fd0:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3b96fad120emr3726849a91.1.1797580183190;
        Thu, 17 Dec 2026 23:49:43 -0800 (PST)
Received: from r2fuzz.b903.lab ([75.127.12.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c52b78fsm1468070a91.4.2026.12.17.23.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:49:42 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] ocfs2: kernel BUG in ocfs2_set_new_buffer_uptodate() on ocfs2_extend_local_quota_file() error path
Date: Fri, 18 Dec 2026 15:49:37 +0800
Message-Id: <20261218074937.3364500-1-cucdylandeng@gmail.com>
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

We found a reproducible kernel BUG at fs/ocfs2/uptodate.c:509
(BUG_ON(ocfs2_buffer_cached(ci, bh)) in ocfs2_set_new_buffer_uptodate())
triggered on a clean mkfs.ocfs2 filesystem when
ocfs2_extend_local_quota_file() fails after caching the newly mapped
quota block buffer_head (for example, when ocfs2_start_trans() returns
-ENOMEM). The next normal quota allocation maps the same logical block
oinfo->dqi_blocks and crashes immediately.

Note on commit b10ef5d2c208 (CVE-2026-139389):
Commit b10ef5d2c208 ("ocfs2: validate chunk and block counts of the local
quota file") previously closed syzbot report 03aaa576f1daa1c1f2f0 (which
had no reproducer) by adding mount-time validation in
ocfs2_check_local_quota_info() against malformed on-disk quota headers.
However, this crash still triggers 100% deterministically on unmodified
mainline 7.4.0-rc6-g07aa4b02beee (with b10ef5d2c208 present, Not tainted)
on a freshly formatted, valid mkfs.ocfs2 image with zero on-disk
corruption.

========================================================================
1. Affected Versions
========================================================================

- Verified deterministically on unmodified torvalds/linux mainline:
  7.4.0-rc6-g07aa4b02beee (Not tainted, with commit b10ef5d2c208 present).
- Also observed during fuzzing on linux-next 7.4.0-rc6-next-20261211
  (commit b9e6e52465c9).
- Historical origin: 9e33d69f553a ("ocfs2: Implementation of local and
  global quota file handling").

========================================================================
2. Root Cause Analysis (Mainline 7.4.0-rc6-g07aa4b02beee)
========================================================================

1. A freshly formatted local-quota OCFS2 volume (mkfs.ocfs2 --fs-features=
   local,usrquota) initializes aquota.user:0000 with dqi_chunks = 1,
   dqi_blocks = 2 (block 0: local quota info; block 1: chunk 0 header
   with dqc_free = 0). At mount time, ocfs2_check_local_quota_info()
   succeeds normally.

2. On the first inode creation (e.g. mkdir()), __dquot_initialize() ->
   dqget() -> ocfs2_acquire_dquot() -> ocfs2_create_local_dquot() finds
   no free entry in chunk 0 and calls ocfs2_extend_local_quota_file()
   (fs/ocfs2/quota_local.c:1126-1238):

   - Lines 1154-1166: ocfs2_extend_no_holes() and
     ocfs2_simple_size_update() extend lqinode on disk by sb->s_blocksize.
   - Lines 1169-1180: ocfs2_extent_map_get_blocks(lqinode,
     oinfo->dqi_blocks, &p_blkno, ...) maps logical block 2 to p_blkno,
     and sb_getblk(sb, p_blkno) obtains bh.
   - Line 1181: ocfs2_set_new_buffer_uptodate(INODE_CACHE(lqinode), bh)
     inserts bh->b_blocknr (p_blkno) into lqinode's metadata cache.

3. Immediately afterward (before oinfo->dqi_blocks++ at line 1220):

       ocfs2_set_new_buffer_uptodate(INODE_CACHE(lqinode), bh);

       /* Local quota info, chunk header and the new block we initialize */
       handle = ocfs2_start_trans(OCFS2_SB(sb), ...);
       if (IS_ERR(handle)) {
           status = PTR_ERR(handle);
           mlog_errno(status);
           goto out;
       }
       status = ocfs2_journal_access_dq(handle, INODE_CACHE(lqinode), bh,
                    OCFS2_JOURNAL_ACCESS_CREATE);
       if (status < 0) {
           mlog_errno(status);
           goto out_trans;
       }

   When ocfs2_start_trans() at line 1184 (or ocfs2_journal_access_dq() at
   lines 1193 / 1205) fails (e.g. -ENOMEM), execution jumps to out: /
   out_trans: and returns ERR_PTR(status):
   - oinfo->dqi_blocks is still 2 (unincremented),
   - p_blkno remains cached in INODE_CACHE(lqinode) because
     ocfs2_remove_from_cache(INODE_CACHE(lqinode), bh) is never called on
     the error path (compare commit 737f34137844, "ocfs2: uncache inode
     which has failed entering the group").

4. On the very next normal mkdir() (with zero fault injection),
   ocfs2_extend_local_quota_file() runs again with oinfo->dqi_blocks == 2,
   maps the exact same p_blkno, obtains bh via sb_getblk(), and calls
   ocfs2_set_new_buffer_uptodate(INODE_CACHE(lqinode), bh) at line 1181,
   hitting:

       BUG_ON(ocfs2_buffer_cached(ci, bh));   /* fs/ocfs2/uptodate.c:509 */

Additional defects noticed in the same code paths (fs/ocfs2/quota_local.c):

- Missing brelse(bh) in ocfs2_extend_local_quota_file():
  bh = sb_getblk(sb, p_blkno) at line 1175 is never released via
  brelse(bh) on either the normal return path (line 1233) or the error
  paths (lines 1234-1237), leaking a buffer_head reference on every
  extension attempt.
- Sibling bug in ocfs2_local_quota_add_chunk() (lines 1006-1123):
  ocfs2_set_new_buffer_uptodate() is called for bh at line 1052 and for
  dbh at line 1080. If lines 1053, 1068, 1074, or 1081 fail before
  oinfo->dqi_blocks += 2 (line 1093), out_trans: calls brelse(bh) and
  brelse(dbh) without calling ocfs2_remove_from_cache(), leaving bh/dbh
  cached for the unincremented oinfo->dqi_blocks and triggering the same
  BUG_ON() on the next quota allocation.
- Premature in-memory count mutation & repeated i_size growth on error:
  In both ocfs2_local_quota_add_chunk() (lines 1093-1104) and
  ocfs2_extend_local_quota_file() (lines 1220-1231), oinfo->dqi_blocks
  (and oinfo->dqi_chunks) are incremented before ocfs2_local_write_info()
  and ocfs2_commit_trans() succeed, without rolling back on error. Also,
  lines 1014-1026 and 1154-1166 unconditionally grow i_size_read(lqinode)
  even if a prior failed call already extended lqinode past
  oinfo->dqi_blocks.

========================================================================
3. Decoded Mainline 7.4.0-rc6 (07aa4b02beee, Not tainted) Log
========================================================================

[    8.903923] JBD2: Ignoring recovery information on journal
[    8.904560] ocfs2: Mounting device (7,0) on (node local, slot 0) with ordered data mode.
[    8.904945] FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
[    8.904950] CPU: 1 UID: 0 PID: 359 Comm: repro_ocfs2_cas Not tainted 7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
...
[    8.905024] (repro_ocfs2_cas,359,1):ocfs2_start_trans:386 ERROR: status = -12
[    8.905028] (repro_ocfs2_cas,359,1):ocfs2_extend_local_quota_file:1189 ERROR: status = -12
[    8.905030] (repro_ocfs2_cas,359,1):ocfs2_acquire_dquot:904 ERROR: status = -12
[    8.905044] (repro_ocfs2_cas,359,1):ocfs2_mknod:318 ERROR: status = -12
[    8.905048] (repro_ocfs2_cas,359,1):ocfs2_mknod:507 ERROR: status = -12
[    8.905050] (repro_ocfs2_cas,359,1):ocfs2_mkdir:663 ERROR: status = -12
[    8.905278] ------------[ cut here ]------------
[    8.905280] kernel BUG at fs/ocfs2/uptodate.c:509!
[    8.905287] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[    8.906158] CPU: 1 UID: 0 PID: 359 Comm: repro_ocfs2_cas Not tainted 7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
[    8.906158] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[    8.906158] RIP: 0010:ocfs2_set_new_buffer_uptodate (fs/ocfs2/uptodate.c:509 (discriminator 1))
...
[    8.906158] Call Trace:
[    8.906158]  <TASK>
[    8.906158]  ocfs2_extend_local_quota_file (fs/ocfs2/quota_local.c:1181)
[    8.906158]  ocfs2_create_local_dquot (fs/ocfs2/quota_local.c:1267)
[    8.906158]  ocfs2_acquire_dquot (fs/ocfs2/quota_global.c:897)
[    8.906158]  dqget (fs/quota/dquot.c:1018)
[    8.906158]  __dquot_initialize (fs/quota/dquot.c:1478)
[    8.906158]  ocfs2_get_init_inode (fs/ocfs2/namei.c:206)
[    8.906158]  ocfs2_mknod (fs/ocfs2/namei.c:314)
[    8.906158]  ocfs2_mkdir (fs/ocfs2/namei.c:661)
[    8.906158]  vfs_mkdir (fs/namei.c:5428)
[    8.906158]  filename_mkdirat (fs/namei.c:5461)
[    8.906158]  __x64_sys_mkdir (fs/namei.c:5488 fs/namei.c:5485 fs/namei.c:5485)
[    8.906158]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[    8.906158]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[    8.906158]  </TASK>

========================================================================
4. Standalone C Reproducer (Clean mkfs.ocfs2 + failslab)
========================================================================

Requires CONFIG_OCFS2_FS, CONFIG_QUOTA, CONFIG_FAULT_INJECTION,
CONFIG_FAILSLAB, and CONFIG_FAULT_INJECTION_DEBUG_FS.

Build and run on a freshly formatted 16 MiB OCFS2 image:

  gcc -O2 -Wall -Wextra -o repro_ocfs2_case26 \
    repro_ocfs2_quota_extend_uptodate_bug.c
  truncate -s 16M clean.raw
  mkfs.ocfs2 -F -b 1024 -C 4K -N 1 -J size=4M -M local \
    --fs-features=local,usrquota clean.raw
  cp clean.raw work.raw
  DEV=$(losetup -f --show work.raw)
  ./repro_ocfs2_case26 "$DEV" /mnt/ocfs2_test clean.raw work.raw

Source (repro_ocfs2_quota_extend_uptodate_bug.c):

// SPDX-License-Identifier: GPL-2.0
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

#ifndef BLKFLSBUF
#define BLKFLSBUF _IO(0x12, 97)
#endif

static int write_str_file(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);
	ssize_t len, n;
	int saved;

	if (fd < 0)
		return -errno;
	len = (ssize_t)strlen(val);
	n = write(fd, val, (size_t)len);
	saved = errno;
	close(fd);
	return (n == len) ? 0 : -(saved ? saved : EIO);
}

static void setup_failslab_debugfs(void)
{
	if (mount("debugfs", "/sys/kernel/debug", "debugfs", 0, NULL) < 0 &&
	    errno != EBUSY)
		perror("mount debugfs");

	(void)write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "N");
	(void)write_str_file("/sys/kernel/debug/failslab/task-filter", "N");
}

static void restore_failslab_debugfs(void)
{
	(void)write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "Y");
}

static int write_fail_nth(int fd, int nth)
{
	char buf[32];
	int len, i;

	if (fd < 0)
		return -1;
	len = snprintf(buf, sizeof(buf), "%d\n", nth);
	if (len <= 0)
		return -1;

	for (i = 0; i < 16; i++) {
		ssize_t n;

		if (lseek(fd, 0, SEEK_SET) < 0 && errno != ESPIPE)
			return -1;
		n = write(fd, buf, (size_t)len);
		if (n == len)
			return 0;
		if (errno != EFAULT && errno != ENOMEM)
			return -1;
	}
	return -1;
}

static int copy_image_file(const char *src, const char *dst)
{
	static unsigned char buf[1 << 20];
	int sfd, dfd;

	sfd = open(src, O_RDONLY | O_CLOEXEC);
	if (sfd < 0) {
		perror("open clean_img");
		return -1;
	}
	dfd = open(dst, O_WRONLY | O_CLOEXEC);
	if (dfd < 0) {
		perror("open work_img");
		close(sfd);
		return -1;
	}
	for (;;) {
		ssize_t r = read(sfd, buf, sizeof(buf));
		ssize_t off = 0;

		if (r < 0) {
			perror("read clean_img");
			close(sfd);
			close(dfd);
			return -1;
		}
		if (r == 0)
			break;
		while (off < r) {
			ssize_t w = write(dfd, buf + off, (size_t)(r - off));

			if (w <= 0) {
				perror("write work_img");
				close(sfd);
				close(dfd);
				return -1;
			}
			off += w;
		}
	}
	fsync(dfd);
	close(dfd);
	close(sfd);
	return 0;
}

static void run_single_attempt(const char *dev, const char *mnt, int nth)
{
	char d1[512], d2[512];
	int fail_fd, ret, err;

	fail_fd = open("/proc/self/fail-nth", O_WRONLY | O_CLOEXEC);
	if (fail_fd < 0) {
		perror("open /proc/self/fail-nth");
		_exit(2);
	}

	if (mount(dev, mnt, "ocfs2", 0, "heartbeat=none,usrquota") < 0) {
		perror("mount ocfs2");
		close(fail_fd);
		_exit(2);
	}

	snprintf(d1, sizeof(d1), "%s/d1", mnt);
	snprintf(d2, sizeof(d2), "%s/d2", mnt);

	/*
	 * Step 1: First mkdir() on a fresh mkfs.ocfs2 image (dqi_chunks=1,
	 * dqi_blocks=2, dqc_free=0) initializes uid 0's local dquot and calls
	 * ocfs2_extend_local_quota_file(). Inject -ENOMEM at 'nth'.
	 */
	if (write_fail_nth(fail_fd, nth) < 0) {
		perror("arm fail-nth");
		_exit(2);
	}
	ret = mkdir(d1, 0755);
	err = errno;
	(void)write_fail_nth(fail_fd, 0);
	close(fail_fd);

	if (ret < 0) {
		printf("[nth=%d] first mkdir failed: %s (%d); "
		       "calling second mkdir with fail-nth=0...\n",
		       nth, strerror(err), err);
		fflush(stdout);

		/*
		 * Step 2: Normal mkdir() with zero fault injection. When Step 1
		 * failed at ocfs2_start_trans() right after
		 * ocfs2_set_new_buffer_uptodate(), oinfo->dqi_blocks is still 2
		 * while the block's buffer_head is already cached in
		 * INODE_CACHE(lqinode), triggering BUG_ON(ocfs2_buffer_cached())
		 * at fs/ocfs2/uptodate.c:509!
		 */
		(void)mkdir(d2, 0755);
	}

	if (umount(mnt) < 0)
		umount2(mnt, MNT_DETACH);
	_exit(0);
}

int main(int argc, char **argv)
{
	const char *dev, *mnt;
	const char *clean_img = NULL, *work_img = NULL;
	int start_nth = 15, end_nth = 55;
	int nth;

	if (argc == 4) {
		dev = argv[1];
		mnt = argv[2];
		start_nth = atoi(argv[3]);
		end_nth = start_nth;
	} else if (argc >= 5) {
		dev = argv[1];
		mnt = argv[2];
		clean_img = argv[3];
		work_img = argv[4];
		if (argc >= 6)
			start_nth = atoi(argv[5]);
		if (argc >= 7)
			end_nth = atoi(argv[6]);
	} else {
		fprintf(stderr,
			"Usage:\n"
			"  %s <loop_dev> <mountpoint> <clean_img> <work_img> [start_nth [end_nth]]\n"
			"  %s <loop_dev> <mountpoint> <exact_nth>\n",
			argv[0], argv[0]);
		return 2;
	}

	mkdir(mnt, 0755);
	setup_failslab_debugfs();

	for (nth = start_nth; nth <= end_nth; nth++) {
		pid_t pid;
		int st = 0;

		if (clean_img && work_img) {
			int bfd;

			if (copy_image_file(clean_img, work_img) < 0) {
				restore_failslab_debugfs();
				return 1;
			}
			bfd = open(dev, O_RDONLY | O_CLOEXEC);
			if (bfd >= 0) {
				(void)ioctl(bfd, BLKFLSBUF, 0);
				close(bfd);
			}
		}

		pid = fork();
		if (pid < 0) {
			perror("fork");
			restore_failslab_debugfs();
			return 1;
		}
		if (pid == 0)
			run_single_attempt(dev, mnt, nth);

		if (waitpid(pid, &st, 0) < 0) {
			perror("waitpid");
			restore_failslab_debugfs();
			return 1;
		}
		if (WIFSIGNALED(st)) {
			printf("[nth=%d] Triggered kernel BUG (child killed by signal %d)!\n",
			       nth, WTERMSIG(st));
			restore_failslab_debugfs();
			return 0;
		}
	}

	restore_failslab_debugfs();
	printf("Completed sweep [%d..%d] without hitting kernel BUG.\n",
	       start_nth, end_nth);
	return 1;
}

========================================================================
5. Fix Discussion
========================================================================

In both ocfs2_extend_local_quota_file() and ocfs2_local_quota_add_chunk()
(fs/ocfs2/quota_local.c):

1. Start the journal transaction (ocfs2_start_trans()) before calling
   ocfs2_set_new_buffer_uptodate(), and if any step fails after
   ocfs2_set_new_buffer_uptodate() (before oinfo->dqi_blocks is committed),
   uncache bh (and dbh in ocfs2_local_quota_add_chunk()) via
   ocfs2_remove_from_cache(INODE_CACHE(lqinode), ...), matching commit
   737f34137844 ("ocfs2: uncache inode which has failed entering the
   group").
2. Initialize bh = NULL in ocfs2_extend_local_quota_file() and call
   brelse(bh) on both the success and error paths so bh is not leaked.
3. Only extend lqinode when the required new end offset
   ((u64)(oinfo->dqi_blocks + new_blocks) << sb->s_blocksize_bits) exceeds
   i_size_read(lqinode), and avoid leaving oinfo->dqi_blocks /
   oinfo->dqi_chunks incremented if ocfs2_local_write_info() fails.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
