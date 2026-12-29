Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526769;
	b=FI6r8fnXPmdkEvySPyiuOT4cQOKXX1fmvmfQcRcnkEK3mrJGdt3/mwLEp2AkJQTncpqS
	 4hjtrac9ZNlUVlo4PK8GFd16oqf36ejzbEzcILvkOqh+JGj2UGKP1yj+wLeHllxictCLb
	 lYmlYPdIEZesDgbOcVhFlCjIJu8kHXqkEWQk0IzWqkqWyAyBqNIXwy3iJJRq2jSnfpsqs
	 sIK4+eD2n0Ne9tiJd7Aos2V8gkSmVomA5i5JbfDxQPuoz/qZcIL9fEjeMnln6vCSuKcym
	 glIW0TBP/qR84DPm6xGKvahBwUs1spgSJERvje3goqB29kuxqfqi+Cs2mDZajoali+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hE8ECq9lZ+2cHM7959ylanwDQe36C5U6dowRTCuAv28=;
	b=B/2/wB4KfP+5oF4aDVKqJDclB9t/ZRPPy4rU+/wkpqptNmFj0KS/OvbsBrOKyTjLxkdj
	 WLZL6tyRUVbotaOUAS35MmCQL51O8IKpxPfH75kniaJw64nnZAQjfVUNW+z9u2JbYr2Zk
	 j+OuboYU7BEpSZ/lFeOMmWLdaDAh1jCM0SpwqsHHvCXyzQ7L14W1hYFc8sw2/AapEHQiP
	 uJmyww8/MNE9Zf44We103UA07SkQA18tURemeJAqiGuei4rMuy1NWWAJ+aYGYShbgvMyl
	 KaP32mrvbMfa8zbFhVaMhK8hxzzvTpr337nwWu7Yvtz/3AmosUsiLEgZzSuHdoJUuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhLXD8an;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A23C606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A23C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhLXD8an
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so3926646b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526769; x=1799131569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hE8ECq9lZ+2cHM7959ylanwDQe36C5U6dowRTCuAv28=;
        b=KhLXD8anddHFT/G+sAubTruOrw5WH2ZRUvkzbFSQE6aqhbhf9a2iq38cQ0rvbvTBqq
         jWBsZqJ29H38dyvIhr85Gu7dnD28rtP4bxuVpx8Bx7OcZ7VUMfWEuA3OLpbX8vKQw877
         3DbsaKZuCs5i/Ff0hlw+eie16M01kuEqUy0iZvjGX09yv8Y6l5e/nVCfuRYPL9NVAsIJ
         dLif3S2mBBCUP3zEtJj+Nav3PHBMIzg1mN7FjlsWEYpRe0+uvJJK17P9+AG51K5yVnxQ
         T8TKW7M0M+mtIsJ4skMnYSeEtDMuo73Mr7KFJKqDMHh2I7/VOjLjuV7KgbLf9uvtMknK
         IPMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526769; x=1799131569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hE8ECq9lZ+2cHM7959ylanwDQe36C5U6dowRTCuAv28=;
        b=ndSKnlWx4cKAvJbgmXFr17+lgBnfZ5qh8s8dFdDvLQfl6iKz/ZybCERUePbwDqmrpT
         V7PzFVbLhfjfXqSuUlDHKvywtWUHglteY6bEhsr4CpOriSkmfvjOylxLU15FE9wpZATr
         Ux9L7cqg+GeQDpM7flsK+MEheFTJxl8EmAGTXUsl/lJI6J7k0aLVNXcoRKEFlVmIP4nX
         7/McEexelmHIesOqSVu9nCDDcJnAUvYl9wZejV9JC0Ijsw5yM9kpwCj8YnpFq7goolxf
         HTCnlEtc/vN6SnkfJJySPiZ3vajh24EGMwpygai1gfvREr2cIGCNkLrvzjMv2Pq3bfU8
         HCYA==
X-Forwarded-Encrypted: i=1; AL+hErEFVgkXecM6Oxj8FCz7s+NcKzhR5KZY9lV5AlweSid/qlvCwXKzOD+MBxxZduTqAUxcMq0jZiDUNgXTbBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHK7ps+W4k8W/awIJAWRRr7jklFPtoYGkOj+Jltq66JwTPfATMv
	YN1xLvhGG+GuNcr42HutxcgANJ7G7ikA6gXriTJ4DpNt+L734lebnOeh
X-Gm-Gg: AZFdTZfY4cdAwo6n+BrHWp9bd59/67g1QL0tiVPfqK/sx9FKDWW0EO6to89HsN13ncm
	cjSgF4bDAeiWxfO1i3Mg20QUzfhdv8sKN5XUJKyp8ucTL6vXzx5yUx2GcF9R0rFDyjGWkH5KOmy
	Ce8iyhrtaVuqyAnCcNzOBxZyME4GMWrHtsgxsMp5d8U9Uvpyk1M2N69b5r9/iSm3egnOjIukmdi
	zATNnr5zNSnSKB9HZzQzhLtgY8Ei4GnhhUJbHRXHZ0QhIZz6oAnt9GV1TnWq02ygx3SFOJpQyBT
	yqdAemaAKuk9nDiYBt491RtbGZCiQdvIHXexr6RcGVScnKMcFfyvLWJQ5B11VP9fM2d6O7k11q5
	7huZqtrkYZBEK7I/3/WfbXeOD8ZneW9eT24SY3RWKjgqgpL87ikI+Md0AJ2gZE01GFoyUf7vH9E
	tjtmq3PbivGviOuSPPQX6XKFikT03VieEbNauXQxKGlAf8QL/tEW89SuJe4ir6osiCLGPIEIZAR
	O7OIIWkZOimmGvh/UeTinG/nZKH12oL/0AuKYxbGb6jyUuQ+ycSUO/AQ0VzX/b+TJ/WzMGBD1ER
	3ENKUaNED7s/usyyUeCXX2WMnu+IY2TVVp3A5+evG4xv5JhCCxJzAdvduiDYuBlfRJa8nfGl4Qu
	hK3Y6/G/Vi7fV
X-Received: by 2002:a05:6a00:f0e:b0:8f2:44e3:c23 with SMTP id d2e1a72fcca58-8f274c0eb86mr17287917b3a.3.1798526768619;
        Mon, 28 Dec 2026 22:46:08 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm21622283b3a.7.2026.12.28.22.46.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:46:08 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: free an inode's name only after it is unhashed
Date: Tue, 29 Dec 2026 12:16:01 +0530
Message-ID: <20261229064602.2823059-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__ntfs_clear_inode() frees ni->name from ->evict_inode, while the inode
is still hashed. A concurrent lookup of an attribute of the same base
inode runs ntfs_test_inode() on it before it looks at I_FREEING, and
compares the freed name:

  BUG: KASAN: slab-use-after-free in ntfs_ucsncasecmp+0x188/0x1c0
  Read of size 2 at addr ffff888005485c00 by task init/85
  Call Trace:
   ntfs_ucsncasecmp+0x188/0x1c0
   ntfs_names_are_equal+0x68/0x140
   ntfs_test_inode+0x410/0x530
   find_inode+0x1b1/0x900
   ilookup5_nowait+0x84/0xc0
   ilookup5+0xa9/0x160
   iget5_locked+0x33/0xa0
   ntfs_attr_iget+0x12e/0x2e00
   ntfs_ioctl_stream+0xeca/0x1870

  Freed by task 1:
   kfree+0x1b7/0x550
   __ntfs_clear_inode+0x1a5/0x210
   ntfs_evict_big_inode+0x201/0x10b0
   evict+0x362/0xa00
   prune_icache_sb+0x185/0x2b0

An unprivileged user with write access to one file can hit this with the
default mount options by creating and removing named streams with the
stream ioctls while inodes are reclaimed.

Free the name in ->free_inode instead, which runs after the inode is
unhashed and an RCU grace period has passed. Set name and name_len at
allocation, as ->free_inode also sees inodes that were never set up.

On ntfs-next with KASAN a reproducer reported this 663 times in one run
without the patch, and not at all in two runs with it (the
ntfs_writepages() fix was also applied in those).

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/inode.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index d9020302481..33b23d66a99 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -373,6 +373,8 @@ struct inode *ntfs_alloc_big_inode(struct super_block *sb)
 		ni->state = 0;
 		ni->type = 0;
 		ni->mft_no = 0;
+		ni->name = NULL;
+		ni->name_len = 0;
 		return VFS_I(ni);
 	}
 	ntfs_error(sb, "Allocation of NTFS big inode structure failed.");
@@ -381,7 +383,18 @@ struct inode *ntfs_alloc_big_inode(struct super_block *sb)
 
 void ntfs_free_big_inode(struct inode *inode)
 {
-	kmem_cache_free(ntfs_big_inode_cache, NTFS_I(inode));
+	struct ntfs_inode *ni = NTFS_I(inode);
+
+	/*
+	 * ntfs_test_inode() compares the name of an inode that is being
+	 * evicted until it is unhashed, so free it only here, after that and
+	 * an RCU grace period.
+	 */
+	if (ni->name_len && ni->name != I30 &&
+	    ni->name != reparse_index_name &&
+	    ni->name != objid_index_name)
+		kfree(ni->name);
+	kmem_cache_free(ntfs_big_inode_cache, ni);
 }
 
 static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
@@ -2451,13 +2464,6 @@ static void __ntfs_clear_inode(struct ntfs_inode *ni)
 		kvfree(ni->attr_list);
 		ni->attr_list = NULL;
 	}
-
-	if (ni->name_len && ni->name != I30 &&
-	    ni->name != reparse_index_name &&
-	    ni->name != objid_index_name) {
-		WARN_ON(!ni->name);
-		kfree(ni->name);
-	}
 }
 
 void ntfs_clear_extent_inode(struct ntfs_inode *ni)
-- 
2.53.0

