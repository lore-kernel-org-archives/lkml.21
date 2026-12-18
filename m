Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596743;
	b=4wcV97cOzuD4GZc7hXKpUXl//Wc14JcKsF199hwnEwVxG2QWV1drTt5C5YYGqdK6dqyR
	 1qayvJmtWMribIMEFlj07X7u7PO8/Q5kVmHO01F1lvite//zHPlzRQB6EaYbZtsnyKxDr
	 I/dYOrfItRNWx/TniB0/1++k8ERdA0OquApERMFsSKM6YDjJXkJvI33C1cDiocqSEpZvn
	 pMWL9waxkOccKd5nkgtUlHE6T80xq8FjNuQuWTkeXsEYCdYr24f97obPJXx9Kc9y6dKb6
	 RxHOdOgp5Ov7zUMz3dwxML6z9PDjlawQz9hPQ97EHomXXLYNtwSQrP06SGuRgSef/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
	b=nXTY4F/UbsWTeL67BLSduUFDPCP8GQ5V8ZcFYHqY1kwMPU041I4VNMcp+tYLcSDiIXWC
	 x3L+dYjaa8ydPygUHvytlTgZA9bTYsn7wIYhEiTuUxkOKiez/e9b73JM1pjWwrQh1J93d
	 sI7/SivlITzwyeONTHsD+qWuEnw6xeEHvpCqSfHwLzIQJsqlEh4E5FigaPS+l2JF2HiBs
	 Ht5tK2zcvC6sAO5vmblJ7fujvRhFvVToW1HdVWv/Vf4AYMcesviJu49aM8bwh1nUPkeZj
	 O3qREqM1eTVU4IwOWFaTL4+KMWTx09WMqDzlQK0pVeWyJnY69+vWQ54l4ssyBYNsCcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ik0gnr36;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FD260A3812
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FD260A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ik0gnr36
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso12402785e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596741; x=1798201541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=ik0gnr36liu8dtunaI1w+gFR9Zgf+kpuyMoD/mAfTKUJu4aL2xBQerowLM4XP6RwOF
         6zrfbSV98FTD9cwtAZxYdxEWv//iCPfJbBtjo4tcSus+EVvs/sTJxEmlioS1rgXhvoPf
         7eKPLI9TlnKfUvhOjEsxQ238sJywQTlH+XAs3+phGRM1A0yPNZRnT6y2ncIuZ00Z9dwj
         l+OwVFeJZRdKDrQ9/C2D2GeUyB+wLvDTz+onHU78xAbSrimcsftsdSFkfTgJi2Db/uKm
         A3n8WvOOWUeC3Xr2Pu+x8wix2Tl0yqXYlpKIUb0ZSakpsOw4F4C48QUfx3FGIr7CC2GM
         KefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596741; x=1798201541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=AwbUIT37lYG2ed3dypiQV0IaqyyfVUn/4Ykigo8AeoDhuc434i1Kngfh1Ub5mgNXNc
         48XOlgEkNQAVbvtwTZcTeKXw+xVsUWSne+FUnMdlabY//tyHY2GTeUNP/xx70tovmKpJ
         MuAYh/lfNEX4L5ffZg1cVxK/CNqg3L15rXr/axmrJNDwLp+SKujt54r2cKZJ4TfKZ/aa
         l+u8cVgPOqE9cY5qhpT52ISwKiXHjjck0u2SxIjORliA7Yov0WZo869TgWbYCSdOSTBM
         9Dopkyh1u85U6y9PIJkqW81zOphEh3mEWQ581IhW0U6+gNcgnXIyt48hG93M8pRUpjgp
         E65A==
X-Forwarded-Encrypted: i=1; AL+hErHDOOjed2vaPy6UFYpJ4ksslz+KVy/ZQZ0y9u0KGMZXsmfyC7e7i1ftazVDQYCWO4H0Q6IQCF0i1c9QF78=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtJsLHN2LclJ7C7VzYbTgHwR+R/SrbyM6ztzDyhYpYcJ3akTyi
	ImKZfyVWQvx4idkLVzjFnc3XjJ6GSQDHcZknMZWxUHRFznIpIpwpq0JcpgXiSKHjrN0=
X-Gm-Gg: AZFdTZdRDtcbO7ZPQqQ+fan3VGoyJ9mXPPOQ4ph3fuyhIbCdyW9NKGiJTPKg4yHF/9O
	6Lrj3HU1TKstNVJsEXH6UZDaR5lN5hwimuUVqXDCH8vydDm4ZLqn7ZJboPr/8wvkEbNOvLfUj1s
	52Oua1uir64bSYohOENKWxnrbQnSlkLDIWo5tH/kXpqTPCka1GC8Tk+CzfIs+eDztWJdEe8vqQO
	I+GotR+S1i57MbFbiXZhipzZ9E5pRZlDk3PgN+3qxAeTRR8pxypg91mqX28DyVYhZThywEmH2WM
	lwpUEkqm4wdEbgIkVrVIqtBEp8qUR4duI98YE3Wnc6493yXFiAPAKzu7L2htptUj8cz0I36sYSw
	CGOOaZ2RrhNrgDXb9KYOf9XAJC3rvQRosECCilfA3OwgO5Vz2NjzmGEcZP+uaR/fusjO0lNGK4Y
	5fM2ZlUgwZapM4Jhzf4HpbrVF4y8WHgeG+Wn+BMQYCHRUGdbS41XAydu+1NDxEagLmO9Q3LSyRr
	+xERE5E2xcMI1dfWxPNcHh5/PsXyKLhji/ogWiTkUQ0NgeobG6kiHRhA7d+VnhTYiEMbjECYfPE
	iuF1ipyqKVP9AXMfYg4Pvmt77Fi2OL/8KvzRlQah6bV4j/Z+tgHRSulzSft2OpZtq6GrNclsXof
	oVJYoac/+KZJinclg9Pm7ziB2ZLyOY6ZRfilNM8IlvAC8BP2XLo8=
X-Received: by 2002:a05:600d:3:b0:4bd:8d8c:26c4 with SMTP id 5b1f17b1804b1-4bd9e0efda8mr70425845e9.6.1797596741407;
        Fri, 18 Dec 2026 04:25:41 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.40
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
Subject: [PATCH v5 11/51] ceph: add ceph_find_inode_nowait()
Date: Fri, 18 Dec 2026 13:24:45 +0100
Message-ID: <20261218122526.3429257-12-max.kellermann@ionos.com>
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

