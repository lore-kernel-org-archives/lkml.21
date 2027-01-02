Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891621;
	b=DA34taXwg/ajI3tilCCEiPFLE+ya9DpC09Nbpr9WtTl2kiUzytbtnKKrnMgQzRS36qWV
	 BTo0U0eY5gTszZW/qhRCA6f0Tnr498smk2HKH5I4QrcgPAvd2CikznyNO4S6VRWC6INCX
	 KM36MR9pEctIks0zfp7srK1kt5vhzrz7mD4t9uK8IHsNp8WN6OUmLlAVy+0gf1aASgMg5
	 wlVulYPgVQKO5Q8QXIYf221PYeU6nTEzUJuJq4MAHyjQIcklH25kmHBueJb/zziZaB846
	 mE/FgVyiryQt/KzbsEagDMiSXpakJ76T2E2jiYcypTHW1dIA1Cc86tBxbGmZH1q0/Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wzHE4tLoeG1nQ1NqV98co0i+lZ/l2PkNbGER6O3OlLE=;
	b=lZQn9UowJiCE4eIAbfcEVrytXy9JPxwVenrwSDJR2OwiqIlkfSED9b3oJuDYRykV45G0
	 I6KzxI8BshYP85bGrlfvolFjsNkof6MrL+67eQ0tZwg0nLWu1jAaQeK+T4PSnL1F+P0U1
	 P6mJ9wB+fE9g01GCxsj3RVnkwIEnJCJ0TyTV+r+VgqT77knbaFtg2RduDyFTvV2KZa2VA
	 UgYL7Xp2K9fSwqpDDq1vSou9B1/HZHtVQHDZp40ZMo05bIw5KywSRvU2+K/WYzn7SSVBl
	 zQvpx0B/VknvMomUf8YwXvRV0gA1Rj76u+RBME7Q4snJa2IBVsMyLLu+ZeocClh684g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k14LOMcx;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A01606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A01606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k14LOMcx
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so4344633b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798891620; x=1799496420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzHE4tLoeG1nQ1NqV98co0i+lZ/l2PkNbGER6O3OlLE=;
        b=k14LOMcxZ04LCqP4jfxK96VBtrRBC3oEp0OHavLy2Ee9h46PZHNbfE2iRMRJto/nUG
         zrkYv54S+C40gnfq7Y1U60qLwMdqky4i/8aApvarljT+42OcE9heIeDSxep3Sv6QQFNV
         DMyhzkoKI1MGSdqFEmeyztFPIVEiEJHoZDDlSyUdlujjJjhDSd5aTroMYKPoSsfdVM6I
         XzEnoHoUxgQyJLlKbFFEEcuMFY3vJi6RcldDtBP3uQLX70wxBDYKnQdFtznk5v4/uHj6
         bj46nxI5bI9y44mBgF0tKq99ln9lsf1EwPEDc4sDAxin9MPauKhySuo79+7RLyILXbe9
         H62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798891620; x=1799496420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzHE4tLoeG1nQ1NqV98co0i+lZ/l2PkNbGER6O3OlLE=;
        b=dEE6CJbaqdr/X2u7ZzvX+gK3SZaO2hiIZ6wTR2/tNxERskearbQfYG7Y7F28p9vYDt
         grMMCPJYdNm8EdSOFaXIAhk5qHH4GM+ZQIv8aif3iNh+5YIEu9M1PEZxJABpJ+XYUFA2
         EXq6fbFG+9AywCQrZsyE2ew2GtMWSLm29wCX7XlqkVB7kuUsHgcx3wW6JCypBGyqvLxN
         47QBpHxTLT/CGEexK0JJ90gV9H+GamHAUkVePWVtq9+yMkc5yS3NYO/mvwatefgZvXB/
         zQbZvarwUh/y+H+L64G0wbkSOp40MS9Pz7MpAMkFGwEQnmyRLgUswhspwgekfUZYpgIP
         3YdA==
X-Forwarded-Encrypted: i=1; AL+hErGc5FzQgnIsqGQ2zP0NbcWMDQJWo6krWdj4lv6Ou1PsGH7BF1WaLBpAV4NPsnLWMi2FsRQHwtABr40d4OU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMzgna1ll86r/WDAiu0kpkUNoLo7nIbh+2Qq8Vp0wRxdP7tybR
	sOMs2bZl8hT57x00/w07uPiA8jiumnjmL+L96TkLNloqLqiRmwoCNjoB
X-Gm-Gg: AZFdTZci/KB1sW1zQjMmWx2seUvjffM/zjE8nOFoVfjdqtIFcbUIs9KmURCw4CjM5bU
	JPiT0GjHjfGySg3bHIxS88AjkqsiWbTxoZYxSCtz63U3d3/lJUZIqt0BYFDDsNObpCWDbCkeqYn
	ov6jZ6NBnJvF1clIovQfu4H30SMKqEGjdBTfqZyCxTRAyTAtumse6mS63cd4IPz6buz+tmJzB+d
	bggvwk+TrzcagHV0z6h0LSBMtHnzDQwXFnrI2rLMtrCVL+CI7lvj4vtqcgvShKaQ5yPJKfG7X3s
	sP3Bg0MOIblcIEhTQounBmkldkRnrRmzzirIQL4G70uY6V/Un1ifK6joL4KGPMgRCb51XjcjBax
	ieqH2fsA52lG1if7zRGamJglsuZ5A3N+6uTnd1Eu+7Y1/EA9OB6etyRIPsF+VG06mk/N9WhxB+4
	8LVTYo+U+pJDr2PPg+Nr7J4Umcqi9k9cwZMlUQaz19ULZq4nzcqTnRFTlrYyu2dQ87X1zN3hylH
	mibusgBiL5rO1bGkWLCpZP25Nk89dk657rExQjN5GJPgjRNUosXg5yFS5rUMBDInMmIV2ojn9K2
	i8OxtXeE+i/vcGxrPUfXM4KqBLtk/PKoYKEov06oFlUitSkKCXiZj8MA9CmEaninP+0+gw==
X-Received: by 2002:a17:90b:4d87:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3bbbb7d4e10mr24253888a91.43.1798891619799;
        Sat, 02 Jan 2027 04:06:59 -0800 (PST)
Received: from hj.. ([163.239.22.29])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm13646716a91.3.2027.01.02.04.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:06:59 -0800 (PST)
From: Hyunjung Ko <hj351016@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>,
	NeilBrown <neil@brown.name>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hyunjung Ko <hj351016@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] NFS: fix use-after-free of group_info in the access cache
Date: Sat,  2 Jan 2027 21:06:47 +0900
Message-ID: <20270102120647.76459-1-hj351016@gmail.com>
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

nfs_access_free_entry() drops the entry's group_info reference right
away but frees the entry with kfree_rcu(). nfs_access_get_cached_rcu()
can still pass that entry to access_cmp(), which dereferences
entry->group_info. If the entry held the last reference, this is a
use-after-free:

BUG: KASAN: use-after-free in nfs_access_get_cached+0x308/0xc00
Read of size 4 at addr ffff88810ba1edf4 by task nfs_access_repr/147
Call Trace:
 nfs_access_get_cached+0x308/0xc00
 nfs_do_access+0x5c/0x4c0
 nfs_permission+0x173/0x3c0
 inode_permission+0x382/0x4e0
 link_path_walk+0xa99/0x1550
 path_lookupat+0xeb/0x730
 filename_lookup+0x1a4/0x410
 vfs_statx+0x7f/0x3e0
 vfs_fstatat+0xc4/0xf0
 __se_sys_newfstatat+0x4f/0x260
 do_syscall_64+0x122/0x360
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Drop the group_info reference from the RCU callback as well.

Found with a static analysis tool and confirmed with a reproducer under
KASAN. The fix and this changelog were written with an AI assistant and
reviewed by me.

Fixes: 6238aec83f3f ("NFS: don't store 'struct cred *' in struct nfs_access_entry")
Cc: stable@vger.kernel.org
Assisted-by: Claude:mythos-5.2
Signed-off-by: Hyunjung Ko <hj351016@gmail.com>
---
Tested on v7.4-22496-gf69035c81d74 in QEMU with a loopback NFSv4.2 mount.
The reproducer runs as root (it calls setgroups()): readers with 65536
supplementary groups stat() a file in a loop while a child with the same
groups is forked once a second to stat() the same file and exit. Without
the patch KASAN reports on the first replacement; with it, 200 rounds ran
clean. I can send the reproducer if useful.

 fs/nfs/dir.c |   12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 4643e06b69a9..83937c71eeb3 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2965,10 +2965,18 @@ static unsigned long nfs_access_max_cachesize = 4*1024*1024;
 module_param(nfs_access_max_cachesize, ulong, 0644);
 MODULE_PARM_DESC(nfs_access_max_cachesize, "NFS access maximum total cache length");
 
-static void nfs_access_free_entry(struct nfs_access_entry *entry)
+static void nfs_access_free_entry_rcu(struct rcu_head *head)
 {
+	struct nfs_access_entry *entry =
+		container_of(head, struct nfs_access_entry, rcu_head);
+
 	put_group_info(entry->group_info);
-	kfree_rcu(entry, rcu_head);
+	kfree(entry);
+}
+
+static void nfs_access_free_entry(struct nfs_access_entry *entry)
+{
+	call_rcu(&entry->rcu_head, nfs_access_free_entry_rcu);
 	smp_mb__before_atomic();
 	atomic_long_dec(&nfs_access_nr_entries);
 	smp_mb__after_atomic();
