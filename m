Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379111;
	b=Ja4bEG9BkjEdD/34SMHT0lbHn/bM3v7TyfsjV1AgFnbkdIaGHJokuVtOzzc5n8CTzET2
	 X8RARvqJtzclboDFwZ2kFs+PN8L8M50jvSkuX181ezfsO82QDGUKOK8MqHRJ+P41dawP4
	 WfACcccG51ot6nlH8wIyj5yYqdc9cUjUIOtEztnfX1ar7QlbWqvd//EL4EMZCkAYeQP6Z
	 wurv+1p5G+kLK3TfIfTY+IyTqZlwWddf8d1wp2ia+k4Afqtjcnt7mqv0WWVFXfAFnnZpf
	 Z1LNQwrZcnzWXPpKktDb7BECKyoiizfufNtHo1Q1FnyLCoH5Jt9hIOYomIhfgT2YAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/hLCcR+kBcs/fCsgtgkVmb/daSSNEk9P8ObVhu/w+0w=;
	b=KrQmyYLZdnqZ97XTytKsF2YuHdTvsRqylwIosRRQ8BW5kviVEOABxAeS3y1gOUz6Chow
	 zliWUpt2FoGLTTs2jmemnU2Cifp2xw1FylCE/g5DYqiOUoXGJnuiU0zStxu7kJSOgMoD2
	 9E2bPro+zlbM6P3zS0UiydmE3OBWBbdTn/jIGFm55qrDsQ678cY+lCScvFBmLOcK3ST6n
	 w25qtpiuXRulTG97IuYPfuG016wlWdILPcBhVrBRETwVl3OTRcPzhMcO7ObkNdRQ1smoL
	 5gFHlov0zzWRrhcnm9c4iL/CxJILIPzvtbyA2pXH2CWaRWESTYoNmST7S462PGHMSyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=N9LH5YWm;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB88606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB88606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=N9LH5YWm
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2194514eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797379111; x=1797983911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hLCcR+kBcs/fCsgtgkVmb/daSSNEk9P8ObVhu/w+0w=;
        b=N9LH5YWm5ZL8S9705+I01CFklOZfEIf5/T0RKFyjW611LscBnC3DpaDW6WFD43cwR6
         nOPRa6F0CyJ3mX0ASTKw1rscUbbPzg+fYEid28E7CFAYzvyIwUkk9TInUd30Kz32e/Ff
         +S/xYd/ggd2sqAb81yWO2IBJjNqKOqbQlUrmohZ1L6SqixnJr9KpJ2Tg9y3jKokJs6kr
         mRaDx1G0RDZU5tMg3/u4HHSP1r7ifNPwfEDDqzZkeM30YxsbG979eyMgnsoV8kC23aOR
         mBKXiTzIDgcHqzdtx7c7DXoqY+1oc62Q0gxWS3SZWfuIrpEn+Sgufp8TCd8hsetZeuRh
         9oYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379111; x=1797983911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/hLCcR+kBcs/fCsgtgkVmb/daSSNEk9P8ObVhu/w+0w=;
        b=E3xxolEpQXEhavPCHzpU4UBybiiqpYE3I/K97l/Nv6gOT2f7cjCau+aCCflsb3a1y0
         O4eg9X7Vbdyk33f9FIbXUvc3squLR5KW4bQE1kg8HXNf3FoNRdmYiGEUQnS6qMZN4zfb
         pljqzu4Jn0j5jBzsnS4XBYoCdJfMbqNnPge/nh8WHX9TerdpbYMSeipJAZh1SL3yczKn
         jKyuin38UXLrsQB9H6QAgivdYYa3OvLw66coFic3fQE1ge+KVqN/wTkzvFeVjGtjlwO1
         ZCSj1M4Z9f19/CosfDE7/vjiEfLOrKEpieGVaBcXbubm/EItSQPF7XXN4uAuJogE/Cza
         65wg==
X-Gm-Message-State: AB4q+uEM0PXHocWbSUbW87/w4iEVB7fIY4PZzgS6Amb5TlJt3dQb/y1v
	0lsQuJI5Dp9EsSNIM5oYtHUMjTnYIxGv5/4JHfg9dw3nemeQHGtGxSmWCIjd/2wKf2U=
X-Gm-Gg: AZFdTZdG7cUlAjnOjWHn5d7cEzBJ/sQ/Wvp0glG0TJeQQGQfU9J+N+ru4iaIkzH3gt4
	nV0A3+TlJvZ627bhKmpWZ6cuPTUMHGYuPNA9Nr+gpBpEAveDCWGuf+D81nAPtDQC5aH6cXXuADd
	3ULRrX/ig1mimoaisHYH+SdhPsIarxrUmrixYoHCM8CJYnDMZ2z/jk8EWo7JXOiKO4iwWY5XtFL
	F6umLUW4QYeBj8LOGxPMPf45Ifu3uwkvZCA4+SWVbHb/eMwPJAPOYNIje3ThmDlYh6XbLLGhWA0
	Jo4RrgGoYSouNiaOe1aItc6K5yI5QoNacay3R1Lbv8hi1F9bi18wE3R7rNTXRqI0EIfZlkz8ay1
	WEBDRq+s3Ov8eMle5SQV1hjEWsaM/iuXEiqDAcxBE3A2GtvssCGcSZ4TWWwTJ4GqoOaeNfVVODr
	8CogFJXAc4wosnFUM8Rv9zQFfqKkYmxGGESAWsq6HrsX3P0x1lXByxxlmFPZf5n+qBFaASm4/dJ
	frcuzJh+KbcdbEaqXVcQBrD6BWf28nxOObNQwZWmSXe5WJxEZwYVllUoaZCqgz6ZGFJoGeqn0rP
	zBXTvdUqhcffFJclMTybf4sXpAFCZcQ7u6dCvvnZBLWSPg7wchiJ1bCx8eNNSiItzsVWpvPaLyS
	MdA==
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr278077eec.10.1797379110516;
        Tue, 15 Dec 2026 15:58:30 -0800 (PST)
Received: from irdv-lubao.dev.purestorage.com ([208.88.158.128])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm8262640eec.1.2026.12.15.15.58.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:58:30 -0800 (PST)
From: Lucheng Bao <lubao@everpuredata.com>
To: linux-nfs@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	tmenninger@everpuredata.com,
	jcurley@everpuredata.com,
	Lucheng Bao <lubao@everpuredata.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] NFSv4/pNFS: take the LAYOUTCOMMIT attribute barrier before cleanup
Date: Tue, 15 Dec 2026 23:58:16 +0000
Message-Id: <20261215235817.1045228-3-lubao@everpuredata.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215235817.1045228-1-lubao@everpuredata.com>
References: <20261215235817.1045228-1-lubao@everpuredata.com>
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

Since commit d8c951c313ed ("NFSv4.1: Don't trust attributes if a pNFS
LAYOUTCOMMIT is outstanding"), nfs4_layoutcommit_release() calls
pnfs_cleanup_layoutcommit() before it applies the reply's attributes.
Cleanup clears NFS_INO_LAYOUTCOMMITTING, which lets the next
LAYOUTCOMMIT start, but the reply's attribute barrier is only taken
afterwards, in nfs_post_op_update_inode_force_wcc().

If the release is delayed after cleanup, the next LAYOUTCOMMIT can be
sent and applied first. The older reply then takes its barrier last, so
nfs_inode_attrs_cmp() treats it as the newest, and
nfs_wcc_update_inode() rolls i_size and the change attribute back:

  release of LAYOUTCOMMIT #1          next LAYOUTCOMMIT
  ---------------------------------   ---------------------------------
  cleanup, LAYOUTCOMMITTING cleared
                                      #2 sent and applied: i_size = S2
  barrier, newer than #2's
  #1 applied: i_size = S1 < S2

Take the barrier before pnfs_cleanup_layoutcommit() and apply the
attributes afterwards with nfs_post_op_update_inode_force_wcc_locked(),
as nfs_writeback_update_inode() does. Anything that starts after cleanup
now ranks newer than this reply.

nfs4proc.c is built into nfsv4.ko, so export nfs_fattr_set_barrier() and
nfs_post_op_update_inode_force_wcc_locked() from nfs.ko.

Fixes: d8c951c313ed ("NFSv4.1: Don't trust attributes if a pNFS LAYOUTCOMMIT is outstanding")
Cc: stable@vger.kernel.org
Signed-off-by: Lucheng Bao <lubao@everpuredata.com>
---

Notes:
    v2:
    - New, split out of v1 1/2.
    - Move only the barrier before cleanup, not the whole attribute update.

 fs/nfs/inode.c    |  2 ++
 fs/nfs/nfs4proc.c | 12 ++++++++++--
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 8bcf17a809fe..9b65b98bc754 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -1803,6 +1803,7 @@ void nfs_fattr_set_barrier(struct nfs_fattr *fattr)
 {
 	fattr->gencount = nfs_inc_attr_generation_counter();
 }
+EXPORT_SYMBOL_GPL(nfs_fattr_set_barrier);
 
 struct nfs_fattr *nfs_alloc_fattr(void)
 {
@@ -2239,6 +2240,7 @@ int nfs_post_op_update_inode_force_wcc_locked(struct inode *inode, struct nfs_fa
 			| NFS_INO_INVALID_BLOCKS);
 	return status;
 }
+EXPORT_SYMBOL_GPL(nfs_post_op_update_inode_force_wcc_locked);
 
 /**
  * nfs_post_op_update_inode_force_wcc - try to update the inode attribute cache
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b4..bd2f43b6d772 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -10123,10 +10123,18 @@ nfs4_layoutcommit_done(struct rpc_task *task, void *calldata)
 static void nfs4_layoutcommit_release(void *calldata)
 {
 	struct nfs4_layoutcommit_data *data = calldata;
+	struct inode *inode = data->args.inode;
 
+	/*
+	 * Take the barrier before pnfs_cleanup_layoutcommit() lets another
+	 * LAYOUTCOMMIT or GETATTR start, so that their attributes rank
+	 * newer than this reply's.
+	 */
+	nfs_fattr_set_barrier(data->res.fattr);
 	pnfs_cleanup_layoutcommit(data);
-	nfs_post_op_update_inode_force_wcc(data->args.inode,
-					   data->res.fattr);
+	spin_lock(&inode->i_lock);
+	nfs_post_op_update_inode_force_wcc_locked(inode, data->res.fattr);
+	spin_unlock(&inode->i_lock);
 	put_cred(data->cred);
 	nfs_iput_and_deactive(data->inode);
 	kfree(data);
-- 
2.34.1

