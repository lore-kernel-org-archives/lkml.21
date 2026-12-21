Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839556;
	b=wnWWQt/GQ9rCHMr+Tq7NNg0cqYfoRDYoYYdMlFCWL8qP/DCpKqOYvItSC1/Qpv6yeXAA
	 YsF/vCGT8PHGjSK6/kzFCy+/wbP14j5nhHhrTje2pt4nqy8siw3a5OFuiQHjYI1kauj+5
	 zFusCNHWG7Hs7FZUiNW7rkt7P1v5OV7iD9MiYRoEcXpuQICjoacg+zkeVTkahpOhkgi4C
	 YsQe0pWcpKcOevTci5X0FPnk70N7aszMT13HJ/Eb6rUNHbbBpw76Wz0S7E7JqQgNzmWie
	 wOE96P5KDm2WKBN4pxuoJCyXErs1zoefJfaov9oA+Wupsjtsvw9PB7QZNJCKncMMEcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
	b=JzsivjbjRsGePwBpPyZZR0JGwexzFN7ujSSFs2NSSsYIiKjMu9uDa5NT1dHbzDE3+SxI
	 CoKOikUXajvtiWcrzahIhqjh/qM86J/4XTcHRS5TdZ5Y7aYlgWQraJ96jJS43J5aWSOsr
	 yiOaVKUZSLxjV55gY7vnG6Vs3NZHH7B1d9uj8Ii04wa4fpvSi17e4Oq4eccRX9u7O+yAQ
	 wv4253AQMHXVIMe58DOPrjV6xd4YauLeZdHFlT6x7G1DSYdPmmKJhoL0JfsN1Qk4FAEsQ
	 IeDAGCdTa6Nc8bcjNyW1t3+2qL8O2a0T5WZQL1z0CkNzkQM0qth4BDo5lMsz0AQPYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IFpaEfeL;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A4860A5BC2
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A4860A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IFpaEfeL
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1479159f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839554; x=1798444354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=IFpaEfeLpBZVxJyD7Ai6w90yD4ZUZP7uje428Dq7LeK5dO0biDRYswaFdvB/VGC4tg
         AjVU9iQBSw6Qd5DlP5H0Vu3CGbNPzHtCBkOEAv3g8y3TrxTRVqTMnjS/Af9In2lXaT4n
         rTutrkbYSUvMLqqgo0Ve8Vta4LtOLbFhaa9TF5HPQXNkrWNl8EsCjRR6UsGCRbyviWgX
         4VrngEU4+ocZwVCgvLaec32ZIVgUaXDPer3CpE8lEJbcn+h+sGfsHuqAjoD4iuaM1FFl
         zMhEOW1oraANETVTlsn6qH+S7DURMbPGyk1sT0rd96eLonuqSsC/MMZCfejpAWhkM9oU
         ITMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839554; x=1798444354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=RnPqW6eajh4lx/BWOhQUjhStVnlBFWxdkQUFqd92DwUygrQr8t5McEYkBZB06vxac7
         PFS1bK1dmpXP3LsXgB88qPXKTppo71EbTYcUicydl8DJ8sZ8/AuQc5Xs7NaqL2+edBW9
         UC4DLyrtR0zHKVcnWxEodC3KGrgPGkVqikEDGJvZ0mJ+4x1bBjWZOjebgJ7fYb6XOxTn
         fNaunqIZe1JB01+/kOfTtM7W2Ek10vv7j3o7Rk671Uyoztv3SwSzkRZaKTX++Yl64HCH
         k8VceO+8f9Gt9Yt6eZwk84wzG+6dOa212QOKEnkLKfs3bOPIYrn7DFaEM8xdSjf5KGB3
         hqrA==
X-Forwarded-Encrypted: i=1; AL+hErGBvuONyVMiO/WwmjBR3Bfc2Ene0fKZlDRcptb80lWFo9TddqmrEZPhS+zSLUZLp54AsCSHFUalxfyNOHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8sJElYtyMm6loxAGfWFfdTWuGEB5TWbtA47nba9xNK4nn6Wb2
	cOnU7NIrgtsWRKhx3kAf5BNFQKda/4KT9hsFSp5fKlKVsXvYiwW0Ikz8tVwafwN2Mog=
X-Gm-Gg: AZFdTZfUoW6bTf661RldV0Rkfyy1zUR75e0TJMn3FHTNJadsKumDW+AQLRs+Gzalx1s
	lStVClRoc59T9+mz0zZZCpDOphKL93suQWufsRdt6YU4vvH4t8Us/Y34feaFPYYHIBfPddApGRa
	oHFg0dnhawVGL6R35HlRxGTI7WiQWzSW00yYsq3XoCoSE0/Tlz+ttVopwI9Ux6mj8XyxxKHGNFk
	pOTlMOQjWd3/ol9hkVPRCo/XC7HzUryMwI9yRXU8YyZGESh5MlsqMlCnmlwUh0uq4Ui/SITnx3C
	KFkxHQ9Vf0utk9HvgCtmGvVYYpykRz6k1pHTMDmFyEZy9VqgWHhZHTRuGdBXlJNQ6qyVNTyaroG
	m3L4TwYjwRLRifW6JptSE+CHy2FnPabJeYOb4UU8xr1OZY/hDKUav2tI0UcfhduCGAuNcCjXEhR
	xydqf7uCRAreVOKjCISk25mzORf3rFb8PjxX5KHk5TTPQrit/NUSQQLjPdBDW+Bxz63M6jDpAEz
	Jaa0TcOJ2lGCH6Bi75jVssB0ugkWYcZrN3dgihIf/z+lD6BNLPLyrL+q6+4FlROwyBPm3P2YMfZ
	M7D9QRfDa1Ftt3LLX/pv7qPAdHY2RHu2CEB+ttneLGQox0WyLY3Q0JO1b1+ltq74u1apVWFYIgO
	4UK/Wqi37G1CMdiXkXUhSVVh9C29ur3/O6NQ+C3rdDGYPhLZYHQ==
X-Received: by 2002:adf:ed87:0:b0:4ef:21d8:f24c with SMTP id ffacd0b85a97d-4ef21d8f42bmr8253840f8f.32.1797839554421;
        Sun, 20 Dec 2026 23:52:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 12/64] ceph: add ceph_find_inode_nowait()
Date: Mon, 21 Dec 2026 08:51:17 +0100
Message-ID: <20261221075220.308494-13-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

Add a lookup of a cached inode that never waits.  It skips an inode
that is still I_NEW, and unlike ilookup5_nowait(), it neither returns
an inode whose instantiation failed meanwhile nor waits for an inode
that is being freed.

The next patches use it where waiting for I_NEW can deadlock.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 33 +++++++++++++++++++++++++++++++++
 fs/ceph/super.h |  2 ++
 2 files changed, 35 insertions(+)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 6b3df6645155..b5ada477f1e8 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -180,6 +180,39 @@ void ceph_as_ctx_to_req(struct ceph_mds_request *req,
 	ceph_fscrypt_as_ctx_to_req(req, as_ctx);
 }
 
+/*
+ * Matches only an instantiated inode, and takes a reference on it
+ */
+static int ceph_inode_match_nowait(struct inode *inode, u64 ino,
+				   void *data)
+{
+	if (!ceph_ino_compare(inode, data))
+		return 0;
+	spin_lock(&inode->i_lock);
+	if (inode_state_read(inode) &
+	    (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE)) {
+		spin_unlock(&inode->i_lock);
+		return -1;
+	}
+	__iget(inode);
+	spin_unlock(&inode->i_lock);
+	return 1;
+}
+
+/*
+ * Like ceph_find_inode(), but never waits: returns NULL if the inode is
+ * not instantiated yet or is being freed.
+ */
+struct inode *ceph_find_inode_nowait(struct super_block *sb,
+				     struct ceph_vino vino)
+{
+	if (ceph_vino_is_reserved(vino))
+		return NULL;
+
+	return find_inode_nowait(sb, (unsigned long)vino.ino,
+				 ceph_inode_match_nowait, &vino);
+}
+
 /**
  * ceph_get_inode - find or create/hash a new inode
  * @sb: superblock to search and allocate in
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..ae38cb22f29f 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1202,6 +1202,8 @@ void ceph_as_ctx_to_req(struct ceph_mds_request *req,
 extern struct inode *ceph_get_inode(struct super_block *sb,
 				    struct ceph_vino vino,
 				    struct inode *newino);
+extern struct inode *ceph_find_inode_nowait(struct super_block *sb,
+					    struct ceph_vino vino);
 extern struct inode *ceph_get_snapdir(struct inode *parent);
 extern int ceph_fill_file_size(struct inode *inode, int issued,
 			       u32 truncate_seq, u64 truncate_size, u64 size);
-- 
2.53.0

