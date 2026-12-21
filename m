Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839570;
	b=sTkwKPDw2Nd6FlvTX78quJxMeOCEI4Z9QOVQM7u8aFqATqloqvlTq89lZZMAFbdX5JPX
	 Xx1h38Kj+2VV1Oc6+KpIsUntObOJovA3BWVBueg5cPyqVC0XLV9QsujhleG6YMHWrTyOp
	 Vql0pRc/e/0aQSGgYF+mWpDhv1GTGHGe9YKXIKKhnr6qnR6R4mNWIsSxZ/wxLMHSGbGkA
	 hZikRzTZxCkmjdEG5hwmoRcG+tTkmhNTa/gCntO4FXD+hYsXKmPt7AILc4o7ENtndO7S3
	 garQdehsrOKO0Sa0z0QY51v72OoVfB8ENWU9W/NJwFFEFc45rzloZqVteGK8Ij4ZJcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kL7uPibOGg4ftIB+yOPJiiaLD8y5EnuWQciApGfVkYQ=;
	b=0isHD51YInBJLPpsieIskwqoLWolPnQy2mGttoNgaPlLPrAgnoKx/sMoCMCVaDMSFa+Y
	 3tUqTFW/4bj63UEq5jfsBdon0tOFYI9JtUXqbwu53MMhBYACCjQa2c28mqcsJqfdlRkXh
	 YDgnTA2bJHcaHT2Dxr5gQJ6fH9J1JQmGqx6aTP4wFr/9RHWFvsHbIZfGsg7SMFNF+aa7A
	 rtEmZkDh8W4TOVvoAEmVufXlV3yzpLUBGCP9L/sewA8BWCFYstf/0fnnHkWD9fp8fUp2N
	 9cy2YkiAvM0N8C1jrT9oBij7DxwGlA++ji1MI0yxySWAAV+VIjASvaTs8uWDj8nMvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WW+nltv2;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109ED606EB35
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109ED606EB35
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WW+nltv2
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso1353714f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839568; x=1798444368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kL7uPibOGg4ftIB+yOPJiiaLD8y5EnuWQciApGfVkYQ=;
        b=WW+nltv27WDBdxoXbenAJ7O+D31RtuQjhfsKIzKXTyAzUuqli0KGFuYgXezYT4AAXK
         +0ZoK+kKsp6CAqqt8j7RTZbtpSeefY7qAAjSGH7HwRAdlKX4UiOmOBGoBeQfGeX0IWIH
         r473pW++P6yfnHZ6tsw7f/cu1t9gSR9a+v6vfj/jeWfn+DcDcm+FAKFm+noPttDEE0zt
         eWV7jFjG6PuSyBcc7ovAIswum9fRatVPv75oXOfJ3Xu6a21cflIgsHp87HVgmTJ+mv6A
         a5IgvLkaIAkwsBAvBLQ4zjdAVI9FiUdqZxaNs/pcO5AE/GsyuPXCNbSzQqKvwNH2ked4
         zkuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839568; x=1798444368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kL7uPibOGg4ftIB+yOPJiiaLD8y5EnuWQciApGfVkYQ=;
        b=h5wJYMSmmh8JzwzZkvoAMc1r1c0JhyxlMpYRvIkcQUjaLEzeZWb0UJ5W09RSf2Eavt
         TfM7ER0D+rdBTs6N8eG4eFU/P8VvQU2k0Ky7pf9n/58nouzSBS1Zv1i2ABsxAUdxEdS+
         nP3VE44cmcMTgVsOdevbz8kt7T/3nsYx5qGS7zWAv5ie7t8dmcd6X2vmpVJkrvJFXsw3
         o++pEM8kUmFI9fgY5fYvOphP+CwJVZjLC+4GYVUuRu8qX+v0PWClZyEFB3t8EZGYYS6v
         +dmIB/CBKOUfXT+XBj6ohfa/6nXvMJmlIu8V+vRcLC9pKtTUzSlbYGdMaBfuXY985ahs
         9dQg==
X-Forwarded-Encrypted: i=1; AL+hErH/qYQdafnVhFX9rrKQLxMFMMOjrF9MM9oK6n+KtSgXFEQ0GRhQsNf1RBCtRDaFaS1T4gjc0yqmWsMMWu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF49Li1GF7ydPT+F41vgKojuIHY3iK3P+QKKsLwpwBVojZBdvwM
	74bZzt/oBd7FYM0a1On5Ik9zyUHIn1AJuCPJdB33SPhZAmGVix6cEBkJoK9FCilHGEIMIOauqRk
	lS31WB3c=
X-Gm-Gg: AZFdTZfvrPG1/MSk64F325OlwOkMzQwHxZ7gun/+bMN896AnwYFjGVWXJov11htVJg+
	Fh96tSs9qokamGTkSbm8pBgVpL+qFrKtZcKNDy4WSkMXlfuXnXkXXcjqBenA/xbxTritDVgnz5u
	+eqrh65npBH04RrdKldUHTOmJ+C57kHe9bVXXizajxfqJwIFq4EuESrFmZkW2t1hLm0KXqbtVvu
	k9b9stbLfMt5nee2fenGEBTkT4i9lxmPTCCVgoS1uBLC2iHznm2CJZry5jJAqjqj3olx3xS6PPL
	bakFIiNZIJginbpqMPyVxdFbvUQ7LnzcOpvY6jgyk2aNDCi+uc5llSJ/dcNyp/g0ZMdzxqAHuJl
	kCc55bhMimal04u97xfXArngXuves2Hx2oHEyhwOjV//rUnPlbSRkpyAheNpo7lf802YziwZkLD
	uFpqqSXZpxymtgJK+/LYp1+ow8d/h8qsAG7QEEV8cdmJj9y8thYamubqkBP4SkiyC/uGGkPjYmt
	qwkzTcfZYAheWA7YD+TAR7Nqve0HPe8s88WNTw7ezE/4Lkb2a4aWCbwkywCWC6M+fiIKmU7Gi+D
	OtsOGmKKJQWIZNUvKzQFHzlHQ2tjqCzlPqQIoo0ziDtvN1l0CjpaVW8MgZhjVrVQ2u+CLv8KyM3
	YgsUCc/08GLGvYy7OPZQzxO0FwYs1t1CX5Ctvzu+iXi+fTE93Fg==
X-Received: by 2002:a05:6000:2006:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4eee32f1c03mr11281592f8f.15.1797839568506;
        Sun, 20 Dec 2026 23:52:48 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:48 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 32/64] ceph: split ceph_inode_shutdown()
Date: Mon, 21 Dec 2026 08:51:37 +0100
Message-ID: <20261221075220.308494-33-max.kellermann@ionos.com>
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

Split the part that marks the inode shut down and purges its caps,
under i_ceph_lock, from the wakeups, the invalidation and the inode
puts afterwards, so that a caller can shut an inode down within its own
i_ceph_lock section.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 33 ++++++++++++++++++++++++++++-----
 fs/ceph/super.h |  3 +++
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index c3cc84637e8f..ac8094498e3d 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -3450,23 +3450,34 @@ int ceph_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	return err;
 }
 
-void ceph_inode_shutdown(struct inode *inode)
+/*
+ * Called under i_ceph_lock: mark the inode shut down and purge its caps.
+ * Returns the number of inode references to put with
+ * ceph_inode_shutdown_finish().
+ */
+int __ceph_inode_shutdown(struct inode *inode, bool *invalidate)
 {
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct rb_node *p;
 	int iputs = 0;
-	bool invalidate = false;
 
-	spin_lock(&ci->i_ceph_lock);
+	lockdep_assert_held(&ci->i_ceph_lock);
+
 	set_bit(CEPH_I_SHUTDOWN_BIT, &ci->i_ceph_flags);
 	p = rb_first(&ci->i_caps);
 	while (p) {
 		struct ceph_cap *cap = rb_entry(p, struct ceph_cap, ci_node);
 
 		p = rb_next(p);
-		iputs += ceph_purge_inode_cap(inode, cap, &invalidate);
+		iputs += ceph_purge_inode_cap(inode, cap, invalidate);
 	}
-	spin_unlock(&ci->i_ceph_lock);
+	return iputs;
+}
+
+void ceph_inode_shutdown_finish(struct inode *inode, int iputs,
+				bool invalidate)
+{
+	struct ceph_inode_info *ci = ceph_inode(inode);
 
 	/*
 	 * The caps are gone now, so wake up anyone waiting for them -- they
@@ -3481,3 +3492,15 @@ void ceph_inode_shutdown(struct inode *inode)
 	while (iputs--)
 		iput(inode);
 }
+
+void ceph_inode_shutdown(struct inode *inode)
+{
+	struct ceph_inode_info *ci = ceph_inode(inode);
+	bool invalidate = false;
+	int iputs;
+
+	spin_lock(&ci->i_ceph_lock);
+	iputs = __ceph_inode_shutdown(inode, &invalidate);
+	spin_unlock(&ci->i_ceph_lock);
+	ceph_inode_shutdown_finish(inode, iputs, invalidate);
+}
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index 3fa785e567a4..b62e0d4cdf5f 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1276,6 +1276,9 @@ extern int ceph_setattr(const struct mnt_idmap *idmap,
 extern int ceph_getattr(const struct mnt_idmap *idmap,
 			const struct path *path, struct kstat *stat,
 			u32 request_mask, unsigned int flags);
+int __ceph_inode_shutdown(struct inode *inode, bool *invalidate);
+void ceph_inode_shutdown_finish(struct inode *inode, int iputs,
+				bool invalidate);
 void ceph_inode_shutdown(struct inode *inode);
 
 static inline bool ceph_inode_is_shutdown(const struct inode *inode)
-- 
2.53.0

