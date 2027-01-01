Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788885;
	b=D9xHRsRsDbgNp2Ghr8enuThuVE+ETXH26Rsq49Wf25Zm0DIKaubyFFxjTgtYecZFs+Lo
	 fvfMEKXb+6Hawp/j46rkgPrcVd+hv+QhEt6drWGhViR18VjxZ+OSKNoOpDSl3akBt+GHO
	 jIDZQdtbH0PTzFo2uPzi9GyWsCpqBCIp076UXxgYq9jItFtLXoid3C5NCpLKk7Dlz1XzK
	 RLmzeitv+ia38ReVATRxPHLID9WTUlOQ5xA5ijQPU/d0gvLFD1MkuDzcga4mLJK5eReGE
	 TM8dtpHYxe4YJueKh2lKGOeoBhh5KRDSIiyaNdjhb9rqKMEe2gZpPJHQ1Cv9Wa1Ws1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RNEwLcxEpT+lZveRH4yCoXESpVclXOc4UnwQXJqbLoU=;
	b=JX6VjFl3iT631bvYIixPxTnD6ORiN+nGbE65u1xiUjdSMj+KpZ05ML1NH+c1Nv4WVPAg
	 UTlmcY7OOm05kN/A6Qrd9uUNbQY1AA/b0pi3WKotYEQW4DQh4oD7o8621GNQagok1f9Oy
	 y23jTeu3KKPYDoRlH7Q2MdaA/1XCoAIZo1OFQSxC66tC8kE7Ds6tTE8JYk2+tuNk+JrxX
	 H9eUgYv6CyDul5TrumQ+wzwBY3yYeu0wdKvUQ1p88Q4O4IlXIbkHZDnm8WFv5GL5Irxyf
	 1KIthDWRqEqRhRSFeRUzMfGjspkLdaPFMxgx+9apqzPI2Mm/9Gcy0Uoas47axTFWQhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0s28mOv;
	arc=none smtp.remote-ip=209.85.214.194
Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B7C606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B7C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0s28mOv
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2f87a29ea46so11531835ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788885; x=1799393685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RNEwLcxEpT+lZveRH4yCoXESpVclXOc4UnwQXJqbLoU=;
        b=k0s28mOvVpcdQgfuQfrdP55JqhiTMpmboccmRm2KFAk1TVuZfRbkUabst27aeQVhDD
         fQWmp7IOYyGZuGOKJ0ROEcqQ00pHaRWwj6ExMm9QePIELmGKSdE3rW23n5RVHHhCEIBv
         ehkTRS9duKP0yZmiY69ZLWcfcU5geSnT0jFIvO6whgK1TmFs+0fSgEy4npXhpHkjJJzu
         Spz+BXW58VDaOAeQViEadx1AEpsYyMDah43cykmwyNn2b8//GhuRqIrmFWlIchk9RYmo
         ockvVAdmi1JJqIOzxoUAJahfMGXa+Vqz3AZ1wWk+F5dE9ouMtL5K8Wzj872dP2Xx+dmr
         6+qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788885; x=1799393685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNEwLcxEpT+lZveRH4yCoXESpVclXOc4UnwQXJqbLoU=;
        b=ahWuVp+inn8QgcAZJSH2VPhZ/ZaGPWMjwKInebIFL6tAJPtnGhUactMjYbbfM+iu+/
         0Z4wfH5U6D9VJR2Qf7IGZhNlJ0OQeOW9XMRpvsyf8hL12xU5AuqIXDuHqnqIQERi5/ig
         RL3wytH3FpFKnH3IK6lG3P55d2apCNGxy6AGPl5iUXxQCg4nfTVkQ6qkqUZ1Dovo+d3d
         fh52Nqz4Z1OuRcXaRg/+7jHsgIUthG4oNLQo7RLTW/KNsiJKPOo1DWQ4AVUqD+M0x1eQ
         nv67Ocyp+nZG22qGISOSi7yJMVctQl1BD7aeyDxm/Bfx9tIVYQq68DahP5RS/cL3WFYo
         RfLA==
X-Forwarded-Encrypted: i=1; AL+hErHFzZBmLxzUnx7k3NvW8sCjYEtqjE/PRUp75uATrTituSZxM1P2HEl0vyYuYiuYSHSJc+DqM9ch2lGoUnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDNPWBh7qx5mlTSGAuWM1mceKCfZcGLhrcxgnEb75QkPQNQEex
	vdFit9DYQ0Q/f+b0nQ2eHN5SBvhcYh9DbvyvWCJP854juUHHHDzMd6+0
X-Gm-Gg: AZFdTZdjBifUJetm5EuqVih8MdwruTg+elrePCam4rnKLKWDtKa++4ATN7rchMxBXCH
	IfotoIczRFWkYww09gaRfh80QRTRJ3iZmxqgeQLThJWqx30o84upBYXhdyIif+Dcxosjls32Z2u
	Y++okkN89RNjWnnOEJGqRpz5NAS9wrkOSJ/KSB+VrSFqAKWKTcQwg0/piuqIXvBNxda+9ndoEJe
	67425tSF+tSK9hRWTlr2Zap165j69VyxP3hXptcTe40B2yNEsvF7hCqwFMdDALh3n2pbuD/9d1s
	nRkicNQj3XyeJcrjANp40V73VvgLq0zAnKrtp6M0r+rZW5+7LvN+wFwsFQ5L542yVKoMBiieq9g
	40Vaws7d9+2vVXfePVy+KJVJp6k+z6oMHzfmwb9ptmVvIg0/DNvrAHK4F5Q/vmXMNVHaQSNBX13
	g/kC+tUhCL3n+vgxpeQjb3cZOn0b4Wv6kIg7rX2jBgP6NaZM0lcTJz+krX10nNu+FDMWVU/+9/9
	fjTt3/11HFUAwR3AOSgXd5l/UhCcd1m4449OXijvzv0xICE7tnXla4KPuCGAC0HkIiuuRzy1KI9
	IvDWYfZtAhTPoI0wqVBvfNSKpVc3/PIXEennaNmNrYt/klndFdDIUVwkVidX/gOdtyQo9C5/2JA
	J91bpEwpOagtAZegM2jIrqctaq++VgmLtLgNiOpynkP3F+fw4IhzY4vZeW6qb574MY6r4vGmSia
	ZeVOgpIsGdRDfREjk5K50/yObWNrCexF52hvUyCIA0sEytwsc8TQ==
X-Received: by 2002:a17:902:d4c4:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f765888986mr214943085ad.13.1798788883925;
        Thu, 31 Dec 2026 23:34:43 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm266103255ad.52.2026.12.31.23.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:34:43 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] ocfs2: ocfs2_mknod() requests more JBD2 credits than max transaction size on default mkfs.ocfs2 -b 512 -C 1M volume
Date: Fri,  1 Jan 2027 15:34:38 +0800
Message-Id: <20270101073438.4002996-1-cucdylandeng@gmail.com>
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
JBD2 transaction credit limit WARNING in start_this_handle()
(fs/jbd2/transaction.c:334) triggered by a plain mkdir() on a clean,
default-journal OCFS2 volume formatted with block size 512 and cluster
size 1 MiB. We verified it with zero fault injection and a single thread
on unmodified mainline Linux 7.4.0-gf69035c81d74 (Not tainted; also
observed on linux-next-20261211, and fs/ocfs2 and fs/jbd2 are unchanged
as of torvalds/linux 4282ca8931bb).

Root Cause
----------
With blocksize = 512 and clustersize = 1 MiB (valid mkfs.ocfs2
parameters), one cluster spans 2048 blocks (ocfs2_clusters_to_blocks(sb,
1) == 2048). When creating a subdirectory under a parent directory that
has a default POSIX ACL longer than OCFS2_XATTR_INLINE_SIZE (80 bytes,
i.e., 11 or more ACL entries), ocfs2_mknod() (fs/ocfs2/namei.c:371-373)
accumulates three full clusters of JBD2 credits in a single transaction:

1. In ocfs2_mknod_credits() (fs/ocfs2/journal.h:425-435), whenever
   S_ISDIR(mode) is true, it unconditionally adds
   ocfs2_add_dir_index_credits(sb) (fs/ocfs2/journal.h:414-420), which
   includes ocfs2_clusters_to_blocks(sb, 1) == 2048 credits even when
   inline-data is enabled and no directory cluster is allocated:

     base = 4 + OCFS2_SUBALLOC_ALLOC (3)
            + OCFS2_DIR_LINK_ADDITIONAL_CREDITS (5)
            + ocfs2_add_dir_index_credits(sb) (1 + 6 + 2048)
          = 2067 credits

2. In ocfs2_calc_xattr_init() (fs/ocfs2/xattr.c:810-837), for a new
   directory inheriting a default POSIX ACL larger than 80 bytes, both
   acl_state->default_acl and acl_state->acl are charged a full cluster
   each (and __ocfs2_xattr_set_value_outside() at
   fs/ocfs2/xattr.c:1757-1770 calls ocfs2_journal_access() on all
   num_clusters * bpc blocks in the allocated cluster):

     xattr_credits = OCFS2_XATTR_BLOCK_CREATE_CREDITS (8)
                     + ocfs2_clusters_to_blocks(sb, 1) (2048)
                     + ocfs2_clusters_to_blocks(sb, 1) (2048)
                   = 4104 credits

3. Combined, ocfs2_mknod() requests 2067 + 4104 = 6171 credits (6177
   with both usrquota and grpquota enabled, as observed in our fuzzing
   report).

4. However, a default 64 MiB volume formatted with:

     mkfs.ocfs2 -F -b 512 -C 1M -M local --fs-features=local,xattr,indexed-dirs

   receives a default journal of 9437184 bytes (18432 512-byte blocks).
   jbd2_journal_get_max_txn_bufs() (fs/jbd2/journal.c:1425-1428) caps
   total transaction buffers at j_total_len / 3 = 6144, leaving
   jbd2_max_user_trans_buffers(journal) = 6037 after JBD2 descriptor
   overhead. ocfs2_journal_init() (fs/ocfs2/journal.c:968-973) only
   checks i_size_read(inode) < OCFS2_MIN_JOURNAL_SIZE (4 MiB) and does
   not validate journal capacity against the worst-case credit demand of
   the filesystem's (blocksize, clustersize) geometry.

5. As a result, mkdir() on an otherwise empty filesystem hits:

     JBD2: repro_ocfs2_mkn wants too many credits credits:6171 rsv_credits:0 max:6037
     WARNING: fs/jbd2/transaction.c:334 at start_this_handle+0xdd6/0x10a0

   and fails with -ENOSPC.

This is unrelated to ext4's start_this_handle() syzbot reports and
unrelated to the OCFS2 DIO completion credit exhaustion fix
(ocfs2: split transactions in dio completion to avoid credit exhaustion).

Suggested Fix Direction
-----------------------
1. In ocfs2_mknod_credits(), avoid adding ocfs2_add_dir_index_credits()
   when inline-data is enabled and ocfs2_mknod() does not allocate a
   directory cluster (note ocfs2_mknod() already gates want_clusters and
   want_meta on !ocfs2_supports_inline_data(osb) at
   fs/ocfs2/namei.c:349-355).
2. Consider validating minimum journal size / transaction capacity
   against cluster-to-block ratio in ocfs2_journal_init() (and/or
   mkfs.ocfs2), or splitting external xattr value initialization out of
   the initial ocfs2_mknod() transaction when cluster-to-block ratios
   are large.

Reproducer (zero fault injection)
---------------------------------
1. Create a clean default-journal 64 MiB OCFS2 image (mkfs.ocfs2 1.8.7;
   outputs Block size: 512, Cluster size: 1048576, Journal size:
   9437184):

   truncate -s 64M ocfs2_case60.img
   mkfs.ocfs2 -F -b 512 -C 1M -M local --fs-features=local,xattr,indexed-dirs ocfs2_case60.img

2. Compile and run against a loop device attached to the image (requires
   CONFIG_OCFS2_FS=y and CONFIG_FS_POSIX_ACL=y):

   gcc -O2 -Wall -Wextra -static -o repro_ocfs2_mknod_credits repro_ocfs2_mknod_credits.c
   LOOP=$(losetup -f --show ocfs2_case60.img)
   ./repro_ocfs2_mknod_credits "$LOOP" /mnt/ocfs2_case60

Observed stdout:
  setxattr(system.posix_acl_default, 92 bytes) = 0 (errno=0 Success)
  mkdir(/mnt/ocfs2_case60/sub) = -1 (errno=28 No space left on device)

repro_ocfs2_mknod_credits.c:
---
#include <errno.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/xattr.h>
#include <unistd.h>

struct posix_acl_entry_raw {
	uint16_t e_tag;
	uint16_t e_perm;
	uint32_t e_id;
};

struct posix_acl_hdr_raw {
	uint32_t a_version;
	struct posix_acl_entry_raw a_entries[11];
};

int main(int argc, char **argv)
{
	if (argc != 3) {
		fprintf(stderr, "Usage: %s <loop_dev> <mountpoint>\n", argv[0]);
		return 2;
	}

	const char *dev = argv[1];
	const char *mnt = argv[2];
	char subdir[512];
	struct posix_acl_hdr_raw acl;
	int i, ret;

	if (mkdir(mnt, 0755) && errno != EEXIST) {
		perror("mkdir mountpoint");
		return 1;
	}

	if (mount(dev, mnt, "ocfs2", 0, "heartbeat=none") != 0) {
		perror("mount ocfs2");
		return 1;
	}

	/*
	 * 11 POSIX ACL entries occupy 11 * 8 = 88 bytes on disk in OCFS2,
	 * exceeding OCFS2_XATTR_INLINE_SIZE (80 bytes).
	 */
	memset(&acl, 0, sizeof(acl));
	acl.a_version = 2;
	acl.a_entries[0] = (struct posix_acl_entry_raw){ 0x01, 7, 0xffffffffU };
	for (i = 0; i < 7; i++) {
		acl.a_entries[1 + i] =
			(struct posix_acl_entry_raw){ 0x02, 5, 1000U + i };
	}
	acl.a_entries[8] = (struct posix_acl_entry_raw){ 0x04, 5, 0xffffffffU };
	acl.a_entries[9] = (struct posix_acl_entry_raw){ 0x10, 7, 0xffffffffU };
	acl.a_entries[10] = (struct posix_acl_entry_raw){ 0x20, 5, 0xffffffffU };

	ret = setxattr(mnt, "system.posix_acl_default", &acl, sizeof(acl), 0);
	printf("setxattr(system.posix_acl_default, %zu bytes) = %d (errno=%d %s)\n",
	       sizeof(acl), ret, errno, strerror(errno));
	if (ret != 0) {
		umount(mnt);
		return 1;
	}

	snprintf(subdir, sizeof(subdir), "%s/sub", mnt);
	errno = 0;
	ret = mkdir(subdir, 0755);
	printf("mkdir(%s) = %d (errno=%d %s)\n",
	       subdir, ret, errno, strerror(errno));

	umount(mnt);
	return 0;
}
---

Decoded Dmesg (unmodified mainline 7.4.0-gf69035c81d74, Not tainted)
--------------------------------------------------------------------
[   18.818756] ocfs2: Mounting device (7,0) on (node local, slot 0) with ordered data mode.
[   18.820880] JBD2: repro_ocfs2_mkn wants too many credits credits:6171 rsv_credits:0 max:6037
[   18.821075] ------------[ cut here ]------------
[   18.821091] WARNING: fs/jbd2/transaction.c:334 at start_this_handle+0xdd6/0x10a0, CPU#3: repro_ocfs2_mkn/366
[   18.829305] Modules linked in:
[   18.830152] CPU: 3 UID: 0 PID: 366 Comm: repro_ocfs2_mkn Not tainted 7.4.0-gf69035c81d74 #2 PREEMPT(full)
[   18.832639] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   18.834467] RIP: 0010:start_this_handle (fs/jbd2/transaction.c:334)
[   18.853664] Call Trace:
[   18.854280]  <TASK>
[   18.862056]  jbd2__journal_start (fs/jbd2/transaction.c:502)
[   18.863108]  jbd2_journal_start (fs/jbd2/transaction.c:541)
[   18.864037]  ocfs2_start_trans (fs/ocfs2/journal.c:381)
[   18.867204]  ocfs2_mknod (fs/ocfs2/namei.c:371)
[   18.877747]  ocfs2_mkdir (fs/ocfs2/namei.c:668)
[   18.881407]  vfs_mkdir (fs/namei.c:4266 fs/namei.c:4248 fs/namei.c:5534)
[   18.882164]  filename_mkdirat (fs/namei.c:5563)
[   18.886786]  __x64_sys_mkdir (fs/namei.c:5590 fs/namei.c:5587 fs/namei.c:5587)
[   18.887611]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   18.888422]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   18.889547]  </TASK>

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
