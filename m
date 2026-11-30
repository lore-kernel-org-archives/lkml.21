Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998334;
	b=MG8m3QJfXu/b+jP/3ChQL80Mb0otB3uPhkVWrdAM296/90luiOJEN/kfknx4syXalmEY
	 pqpLjZj+Sf31rSpMChqGNSA6jYuDtUSFIEWYy+lKoysv1WSXYfUwmCZBFi/iskeLenyyH
	 LfxNHynyP1wiTdKXlzraJJw32hw12J+J9NlHBtMIvP6nSsZ3OB98B/igXHAnU2/+Uj+6A
	 xQr1M70oGGvUieON/mZ1bjz6jqSAY9j99Nl3OjhhJMTcdFODup/N1397fdlcKC4AjjC0a
	 JhHzEcfCUBvC+L7B2IqE772KMSp4XE5gfY/y0MSYSM6EuBTIfIDc3WodWSS39E5z4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2aA35lbYSiTLrtlMmAZ4musEl/fx/3vavrfcrdCa0AA=;
	b=zhm01NqgwhLtp65eOVPviV3mt+8jnJFhT6XWdEShUBGGjOW1HHwDQz5+vBZ53hql7qUv
	 LNFtrMEahhOQbbrXdVvPShUsUqzCfUfzF/rWlEVvRzt57CAxiXqT2AVvt55o0MuEEAfFA
	 PuYK5LJmFvcwuVXoqEiLw5NM6FGhpu2l2yPVyHCZDE/Z7nqJS98bOTWqBzxl3Q1j1H1yK
	 EcHTIeWNXByDSDWTWhaS5BkQYMAbt7wwBnxuWFRze/XKt873kSpfHuCspyH7+J5FF16Rh
	 0YO5viYriSTtLQZLVbp+PFSTUQW20vIbZYZTVCA3V3baIBlWcj1mlfVeViTlpz1lgDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CXsYXXE5;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B2E606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=CXsYXXE5
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so14493412eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1795998333; x=1796603133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2aA35lbYSiTLrtlMmAZ4musEl/fx/3vavrfcrdCa0AA=;
        b=CXsYXXE5mjoJNGNbHgBAJREVC9njmuFmlE8gdyYdlq2iuCQYrNJ5S8qIihSIidiYwi
         FtL8BKOIr7pESclwFaGeTJ9ZOy4XuJz3dRVFRjN1XSu6CHof7r7+LdYHMRUn8nQCgoW/
         CivSR5yiaMAtArBgxZpkktHqMtgtdfKEydLLH99DeGKXHs5ijtLVRF8s2T70RDhPMyck
         0IKdmU2hP/WTR/U9Gqiu+a3ipcBHMpCWHMOeH/u/NLAbTcSIq510TziiRq3pXmJvDo0D
         XZH4KZPtXJbpRk9XE6ConkqStz5ch8mc0EcDSn1vc3DfU5I39dtiPXu58W6QJKL2eokk
         FTQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998333; x=1796603133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2aA35lbYSiTLrtlMmAZ4musEl/fx/3vavrfcrdCa0AA=;
        b=eq1xcLs6YIDQIHY+XAXKmEE40qiKvuRx7czdgmeFtIT9NoaCvsEYUpXuX1AkRRD7JI
         PMRWpGXgM+ldEKeD08Q148UH0gOf6ytf7EtpxF+U+lIor07HUys1a3/DfsvdHEulhnTs
         bcKJd1ZkuW0t0IIgLx6sNP/KUT8NBUsfRsrGO1uVjCG6NL1mpxJh/+MvMQVYz5v+dxGc
         2bfCT16oZmjMlYeGc2bli2BzdwwZmdvbgtf5G0Jq9FiOjlDeZfcQKDfkXMglatQkn2ts
         nJ1EtaMkbCD184td4+XDyYolRB1PBJSbxeMc4ElkMLMNenprgsTH+e+M+cCW5kTVdtd8
         MDtQ==
X-Gm-Message-State: APuU4Z+NgXaIUa6ovSMM2sGAmZMJhx9lHQv2uKos+deX7UxqXQq1hr36
	+nWlcObGZv0eOzdpOpgyDi9H9HpyW10v0Q2J0/eDdmGF/43U80CL+d2eUVO4++2pGA==
X-Gm-Gg: AZFdTZe6aVRkOBqnfOjh5eMcVY6O2l48GGsYBJ9LPqCtBNjF9U1/Y2B4llUANqmuEva
	cgyeeAOdiwpgvUo4twDzMqW+tKdGq9TPvI+NNhnr9Y8JGPbS7fXMCEmYKWuEBstsLQp5whahrKG
	8tDqDkORddz/p5DWsmcYQiwwwQteXDjNk8BiMAAOp0vnF7m9v+fsbm8PuntDHLYJepO2gbwaNgR
	VIDhi+4i1TOqoN9IoXbExYLzTBm3BnZy4f33MxpktMqYMNpTJelxF2l+VOFISvVK0A73pjJlCIm
	gpr20V6oRLxx271/pCJhYINGZ525rEEOjXw96vQYFWFAg9DGdkEQb94fkESv1aKknAwRy0gc25a
	KiN/TexRF9+hTDRNIcDgr4uNOwCG8dl8lA9KYJL4o0ozfbj29a5Mf5hO5XPJ/l0j5FfeZAN9/dw
	0YYmSe3dOVx7aQBXQyEcDwN3v6p4GvZ0bkzcEdRrpLcGur3XRCn/hKkvqqk23iKSlxPb1oj1rgp
	dv1eQyazg9i+0nZ3CweE9ggUpLdlXQhM/7p29Kq5elFsu4LuEs6SjhwXxt0IwBN1SwPCkKmo/QJ
	go9G4kHUj4F2aUDrsUkHU+sc1MmHQQixhxn+I/xjxtxlJWTyDI14iS0nIa7Dqg3cdEDgymgSd9X
	OQlBTyM6pgfkeqA==
X-Received: by 2002:a05:7301:7e07:b0:36f:9d8:4a33 with SMTP id 5a478bee46e88-38570e21c39mr32986612eec.31.1795998332505;
        Sun, 29 Nov 2026 16:25:32 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm85746689eec.20.2026.11.29.16.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:25:32 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org,
	co+1911453fabc95dcf@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH] udf: clear s_partitions when freeing the partition maps
Date: Sun, 29 Nov 2026 17:25:30 -0700
Message-ID: <20261130002530.444258-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

udf_sb_free_partitions() frees and NULLs sbi->s_partmaps but leaves
sbi->s_partitions at its old count. udf_fill_super() retries
udf_load_vrs() at several block sizes without resetting the partition
state, so a crafted image can allocate the maps in one pass and fail,
then in a later pass make udf_load_sequence() free them before parsing
a reserve sequence that carries no Logical Volume Descriptor. The mount
then continues with s_partmaps == NULL and a non-zero s_partitions, the
"No partition found (2)" check passes, and the next statement
dereferences the NULL array (udf_load_partdesc() walks the same pair):

  Oops: general protection fault, probably for non-canonical address ...
  KASAN: null-ptr-deref in range [0x0000000000000050-0x0000000000000057]
  RIP: 0010:udf_fill_super (fs/udf/super.c:2383)
  Call Trace:
   get_tree_bdev_flags (fs/super.c:1821)
   vfs_get_tree (fs/super.c:1881)
   fc_mount (fs/namespace.c:1282)
   path_mount (fs/namespace.c:3910 fs/namespace.c:3986 fs/namespace.c:4337)
   __x64_sys_mount (fs/namespace.c:4350 fs/namespace.c:4563 ...)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 ...)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Reset s_partitions together with s_partmaps so the array and its count
are always released as a pair.

Cc: stable@vger.kernel.org
Fixes: bff943af6fe3 ("udf: Fix memory leak when mounting")
Reported-by: co+1911453fabc95dcf@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 fs/udf/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/udf/super.c b/fs/udf/super.c
index a81a8509524a..670b665880d6 100644
--- a/fs/udf/super.c
+++ b/fs/udf/super.c
@@ -380,6 +380,7 @@ static void udf_sb_free_partitions(struct super_block *sb)
 		udf_free_partition(&sbi->s_partmaps[i]);
 	kfree(sbi->s_partmaps);
 	sbi->s_partmaps = NULL;
+	sbi->s_partitions = 0;
 }
 
 static int udf_show_options(struct seq_file *seq, struct dentry *root)
-- 
2.43.0

