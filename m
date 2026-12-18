Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572736;
	b=XyI8C5GxHGfxSC1FAotDEtpzdFjrmnT6l2JiEhCm/6cdgkjbKVp6Mqyp7ONt2jfpzVyT
	 Bnh9dvxTHwNUZpBPLNAkVipC1Sy4sUROmOPFmQOOstAbc04E09qnKkrGsflCirOXoZjO6
	 OGvOqk0OTuVmREj+w44QsmYrpqU5G1A6nIaGjdOGVHpc5ppxKofzxn7QndjJlwJ5F1lfE
	 0Ue+45xhhiD1rUkHaJiq8RSv1ZvfVux87GweE8+HG82DxUI0kaAbJh7Msv1Y8hfLzAaOw
	 Wq0PLXcBpKi/K2322VVeclsbZnSh2qIIaWlDvYgzxAA7Fxff0iEXefHW8DUoG/UQf+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=do0sWWUCJKXbxAFXnZSLnQckwGNdq8gATjO3kAeeavI=;
	b=PluXqt+Rfmnv70sp9x1TvXg/6PLZPTJu8MHtXZjaOsiF05NcF4WvTSu3KRefHTn91IrY
	 rCHaGI3LcO+zMAbo/dzh4dh7NEmBhlKnb6FPqh59BYe9e/aptMHBFyiZyjSRAgt4mWf76
	 0MLR3AiqjsRONDldQ3n3+zbr260ETxhedRaKkrHKtVvZ+srPMSiMR6r/oAOopiOtDPTTR
	 jGksO4hPS1+QiE+U1sBiYYJxrIzVBf+OgeyFid3/Bhz0GuujHKlNJE9KsOlMQqzeBynNE
	 KFYzw3X6BC1DnCdNNAqocTOlo1HydTrftLFkQd4A+TKumGDlqTb62hDfiBJXdnlGRBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGE7eZvy;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA15606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGE7eZvy
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so926625a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572735; x=1798177535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=do0sWWUCJKXbxAFXnZSLnQckwGNdq8gATjO3kAeeavI=;
        b=MGE7eZvyyTL4HdJySuXOtWNZqQGs7XNDBzVuNeXXxgXnM6Lajf18b7a5+g0r+2KIC7
         Lyctxu3LUoJuw+nGYFbs3rKGkuYt1QH+gAzf8sM+FshEXeLJwkU88w9WtcEo8V597vCQ
         wwkSfgYuBE8I6EGZVOeNfE893RUnOMmvQtPzgvSb1KDSPJuD2u+zuL/xDUBwn4zs1G/R
         Ucg/Ip6dhFoxLm5PCWi6ucXV7lAEoCXFrQDPSKb+jzZBeYQgcclz62S9/UoSwA9Ws78W
         jk6Nzxrg4ulAG0gEfADDs7WnqNF5CUlRvnPYQ+wxS3wfEtKyurX26Qc+pOpDridkgITs
         E5Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572735; x=1798177535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=do0sWWUCJKXbxAFXnZSLnQckwGNdq8gATjO3kAeeavI=;
        b=yK0t6VbG6h3vYB1QS5YlprjiXcMxxmclsOzXw89gomy79oaRrcGuVQpZEP4YAxk//1
         87hR4/IxzFKto0HyLEt2vVynaozvirWu4zo7D9NSCepQHDkvlzvJuP8xKf5KTy66vac7
         FT15gFA+sh/1X5bnl3EP5NjG+4gWnc08GMMxdNeQXM7WvPmB+KyMdIlxmdPFujyHjm3B
         HOlzVyS1Od8tnUilH5nyGyrwsnfz3W8Spf0eHAd8BiHjD6JJW+kiY+KVptEqUQdSJpx8
         KQeoBmrny0v7fk5b4v48wZUxI5gdFLLrDPQ7LVjZuojLBAW68h3p3Sqc5Mt9icj6mWxy
         u2vQ==
X-Gm-Message-State: AB4q+uGxmGoJhFvXeMCQDG81g/c6j1IG2V8L/jmAka4EogsHJWjhv5F+
	6e+BmP5wDV1tS1UsHf2ro47DD3UxuPK2c4+UU2/7O326HGIa41TZXiPU
X-Gm-Gg: AZFdTZcihjo3MWl6lcUGhZOpiPIX9YxwbeHhhMrYgA96T1R2c4F4WDPQY5B0gg/s6LI
	gm9hqzLizCL9SLLN6Km/5Yc/3AKdkLJLftx+Db6fshUckXLwnj3EFG1O79Ury1RmQW3kjH8Ew/U
	h1ZzFiJK/AUfjWQL0lbd0MI/Ik+1KgWpszabWYmHhfVWjWSuJkZy4AxZygmh1it/sQWaqM1lN/J
	cWn2Vt7nFTdNewt5oM0PvMrYim7qFVeOrLH8G888D6Esj7YcFjM+nI5144HO9wsZkESE8EbbotN
	bcLSXQBHG6gXkNC6YSkj2pOQei5TLkb9RruUqJaf6oguemWyfGZpa5MG/oB61w+PNjUwfAKLMBQ
	2sHVcYGEH76tJH7Ml8PwEaxqEGKyKkQpY0Lf+ETgCHGX0fBjae6LOJz5rFlG4JSZL+5Yrg9DbI6
	KAEQUA0ECcEz6aIuDVVwxbVRuqZKJF4RviXVnBncE+Ftsqeop26kU9R66h9wOfmVnqQydbccjVT
	1pragUmHEs5O5BLM/aMD0WiHJrBsmjZiXdLpA3RBqTCz/ZETQ50eV306yVhQ7t/4aOfagEeM160
	3jzydVVFclaXi1hAgJ3dfFz1q5k0JYCas+WN5MQ8TkDtv7eZagHdOAA6BQuQLD7T
X-Received: by 2002:a05:6372:4582:b0:423:116b:9e70 with SMTP id adf61e73a8af0-429e9d9b5d9mr4440162637.33.1797572734593;
        Thu, 17 Dec 2026 21:45:34 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm7813076a12.23.2026.12.17.21.45.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:45:34 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
Date: Fri, 18 Dec 2026 13:45:20 +0800
Message-ID: <20261218054520.84792-3-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218054520.84792-1-r772577952@gmail.com>
References: <20261218054520.84792-1-r772577952@gmail.com>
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

When gfs2_inode_lookup() instantiates a new inode with type DT_UNKNOWN,
it reads the on-disk dinode via gfs2_instantiate(), unlocks the inode,
and only then checks whether no_formal_ino matches:

		unlock_new_inode(inode);
	}

	if (no_formal_ino && ip->i_no_formal_ino &&
	    no_formal_ino != ip->i_no_formal_ino) {
		iput(inode);
		return ERR_PTR(-ESTALE);
	}

When gfs2_create_inode() allocates a freed block, alloc_dinode() marks
the block GFS2_BLKST_DINODE and drops the resource group glock before
inserting the new inode or overwriting the block.  Because
gfs2_free_di() wipes unflushed journal metadata via gfs2_journal_wipe(),
the block can still hold a stale dinode with di_nlink != 0 on disk.

If a stale lookup (such as an NFS file handle lookup with a cold glock
LVB) races into that window, it unlocks the stale inode and calls
iput().  Since i_nlink != 0, the stale inode stays hashed on the LRU
and forces gfs2_create_inode()'s insert_inode_locked4() into an
infinite -EBUSY retry loop on a healthy filesystem.

Check no_formal_ino inside the DT_UNKNOWN instantiation path before
unlock_new_inode().  On mismatch, clear the glock object and unwind
through fail (iget_failed()) so the mismatched inode is unhashed before
waking any concurrent creator.

Fixes: b8e12e3599ad ("gfs2: gfs2_inode_lookup cleanup")
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index b8a06007e62e..bfa30b1fa06a 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -215,6 +215,12 @@ struct inode *gfs2_inode_lookup(struct super_block *sb, unsigned int type,
 				glock_clear_object(gl, ip);
 				goto fail;
 			}
+			if (no_formal_ino && ip->i_no_formal_ino &&
+			    no_formal_ino != ip->i_no_formal_ino) {
+				error = -ESTALE;
+				glock_clear_object(gl, ip);
+				goto fail;
+			}
 		} else {
 			ip->i_no_formal_ino = no_formal_ino;
 			inode->i_mode = DT2IF(type);
-- 
2.43.0

