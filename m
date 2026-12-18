Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596744;
	b=hJWau45qJUqMZ5bFqZlH3SRCWFBcjiMyqV+OGNZiM7TdEnebSu/zdpetPaGxEAnBirew
	 8PTu9Hyve0aYQzWhnhpwC22TtbTWWU0ReEpL6sRXiAHkbKvsK2rkJ1qWgRJQi6kutgYF/
	 eIsjZ2ViPbJadwTO07lyJiSoz+64NUW9vy+bjBaFiisij2ZAWskzr+Hw9mKl6WTetjWo4
	 JkdUJt/PYy1zDlmp8viR7VUn2DkEFX2QvxWHZ3aCxdP2FuH09NtSuEzLBS41xd8tkPPp5
	 NzbpVqELnrzFp+4mj4KlTW7SjBX74L7L8sIIOYRLe3ElIuMAZZPWOe+iIqSP7tmiBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
	b=tPSBSIwNE5mczuT/99UmwGVtnV069BgAZ+Gpi/0dx79lxQw2EdD5yPcYM4giCxEUw44v
	 Hg3pLg+e46B5b59mCdX1ni1Vies266OOQQsoz+cJSNOuTbG6zJYledTCXeCq3NJsps686
	 JmtBJO8ygqFY4TrghMcI6InS1TXBhRrxS4f+lAq4KE4Q4Y1dyo3qrSACmVqpyTb0U6fp3
	 qZh551Zbu5FJ9PDqrrp309UyuS13JTL/EL5pOC8bmY0cBJhjlpY3poUW+iztxV7D7D3vn
	 QDMPY0WN77mW2nWPkzpmyA+/gI0AV3xopqiCi7eaIiityyPv3XnuhY3qOzE2CqLUvhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DzjnSca2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96B8606A6BC
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96B8606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DzjnSca2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so16510505e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596742; x=1798201542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=DzjnSca2+D8VYSP9mNU9LLCxUL86wcWfdCC42yt5GNudFHwSCuuvY0u1USa/AMkspA
         zaYu2dYQGMRkSxYkDlEs7IGs9h6RCxLU7WtghYgUWjoafNuB5ySXFOjZ0FbwnNxeH59N
         2ybl+PP+JG9hVlnoZTD5R/vaM0pgn+C6OoGzwxMuzCd3EbgXNk8GfUjE00o53OBI6c9J
         ndsDTp8SnuCp3suEW/6qC6ZRK6/adaF8zov8FB8ShWOOSm5haTjgGr1KcY9vhFj0qFzf
         sNQG1+dKw5o0FB78w5X1tCkb8huHOxmr2iA0xMlztFqBefhOTtt5QZAW3bDHX0eekyvf
         k18w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596742; x=1798201542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=qP7Ky3sGxXBt5PDL5e7BX2rHw1nO/F6E8fcHI4e8VhZipzK3Yq92lsq8sE3lNZBueO
         5cgC97+8Q/cmWoFrC65353IcXZpm0ZkK/PtXSU9jweA9bm/NJIxnIq7cjKS/EGWwpupc
         Zc8RywAcD+8Hfwd8bkBOzT8a7XsfwVwYMWSFlfbHVKSgRUVShqJ6YFIHd9PtUkO4IsOc
         Szkow+yADfRwJZ8BnTKJ1Qm7RKGVphiq6oXpL89sHw2Zyj/fCT0L7nXREFAgK4cBgR5Y
         14ycQqdUU/gX/sQyG0I4mUHgiNISG7QZacmANLY8ZJem2CAjOaiY5SEBZBka9fJ2vkus
         rkGw==
X-Forwarded-Encrypted: i=1; AL+hErF8AtH8oKmkxwj0gj+NqdxkDBb35VlgsjT7gVpXUWGDE0JLUtdnUn9C2AchixgzbxGIThEi3jFAhUHQAFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdWOfocX8VpwhPl/y/BPmAq6AdGnoO7DBsF3Zu68SEbz0g1RTz
	9AJ6iIDEx/N8UixMhqo+I0Fp/MqKTWjVG4/fici1/DUmY5D8ax2XYV31B7m4TrPjKAwF3O6nVJU
	yXQYpJYo=
X-Gm-Gg: AZFdTZcQSE8tsla1m4uu0cq6CDUoCO69R9oW/A8TwQQlQ5LBSgRqwDgmtH16zyNQy3T
	R6Gt2ODJinsQ6LWHlmHHPoQXUDJBEHzEKZnIvMd/TjpUlUUP1fofc7hEbrfjT7gkl2xQ7fU/FNS
	D7bJuvWsZjjGSBVdroLNFxgWKywnVHUZm30lMRAGtWeUT62bvcDZD+ulRgJQPDJIoUqVkiCsxQB
	zHh4dyiXUb+MBrdzYbT1SLH1xGFXweVyxMpE6lSO5kS/RylOYygZiASFLZktSzTxoy2OhGTC5Ex
	Xbp3PQX6hOxXKIGjbU136DyGsJmEuP0YfMuFRJy9etxqt7kT5R0gXDuKSqxEvNvDeMTaNczbVKt
	rzqQL2VzkfhPMHxld+RSUt5GFr0RH+8MwJxzmkfN8BhXhBXzUIFxACwzcP5svig70REdzZWhwTC
	yXsQ8X7rhbTFg3JmQys4upuOT2zL7vBI1LeWIbNYc/ZRAdvKRQV3g/EZRXNuEskrBiMc8YNHBb9
	3nVWldV/2wg7/xEj9ItXvc5sjV50d9M15XdcD1OcFQ83jlHdyJ5f8jOuMjGMsDHKm1xKgs78gGR
	aiqUxp/XrwPs0bdsFO52gzh6pnZh2JUKKGIDWU1OTynqBY99J7eU1W+42hbZbz9L3YR4qLO/bm7
	hBU1jpcfeN23Nj73xhN8UJpf3dyxDT5mVCAee3Xy9qteGsSpjcEE=
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd9df4516emr81097545e9.2.1797596742110;
        Fri, 18 Dec 2026 04:25:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 12/51] ceph: don't wait for the reply directory inode under snap_rwsem
Date: Fri, 18 Dec 2026 13:24:46 +0100
Message-ID: <20261218122526.3429257-13-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the directory of a reply does not match r_parent, ceph_fill_trace()
looks it up with ceph_get_inode() while holding s_mutex, snap_rwsem and
r_fill_mutex.  If another worker is instantiating that inode,
ceph_get_inode() waits for I_NEW, but that worker may need snap_rwsem
for writing to finish, e.g. to apply the snap trace of its reply.
This becomes more likely now that create_request_message() leaves a
stale r_parent alone if the dentry was moved again.

Use only an instantiated inode from the cache, and fail the request
with -ESTALE otherwise: the parent was renamed meanwhile.  For a LOOKUP
from ceph_d_revalidate(), this invalidates the dentry, and the VFS
looks it up again.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b5ada477f1e8..b50a99f30c15 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -80,7 +80,8 @@ static inline bool ceph_vino_matches_parent(struct inode *parent,
  * moved between the time the request was issued and the reply arrived – fall
  * back to looking up the correct inode in the inode cache.
  *
- * A reference is *always* returned.  Callers that receive a different inode
+ * A reference is returned, or ERR_PTR(-ESTALE) if the reply's directory is
+ * not instantiated in the inode cache.  Callers that receive a different inode
  * than the original @parent are responsible for dropping the extra reference
  * once the reply has been processed.
  */
@@ -89,6 +90,7 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 					struct ceph_mds_reply_info_parsed *rinfo)
 {
 	struct ceph_vino vino;
+	struct inode *dir;
 
 	if (unlikely(!rinfo->diri.in))
 		return parent; /* nothing to compare against */
@@ -113,7 +115,12 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 				   ceph_ino(parent), ceph_snap(parent),
 				   vino.ino, vino.snap);
 
-	return ceph_get_inode(sb, vino, NULL);
+	/*
+	 * Don't wait for I_NEW or create an inode: our caller holds
+	 * snap_rwsem, which the owner of an I_NEW inode may need
+	 */
+	dir = ceph_find_inode_nowait(sb, vino);
+	return dir ?: ERR_PTR(-ESTALE);
 }
 
 /**
-- 
2.53.0

