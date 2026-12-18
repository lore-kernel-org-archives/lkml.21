Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596747;
	b=uF0otJyMKEEC3zrbnqyaqRf8AfuB96D0kna2gYjOgbJtdZ5NUmQiAgjI9QcHAFpaxpMq
	 e2oMFd61XIASYkeh0CR+rssawUMEiV6R2LQT4vHjPokMZV+5kw6KE3cp5YRaKvlOen9Lq
	 UFenL+HuzEMpPY6nmotD/HQcH4ckQlrXtB7I1fLfgHdww8rnG1E7QYumCU7+i7vP2fODc
	 GsBmnopuHPIZ3+IxBpx8tjPJOYJHYOBLGTfccDmB9Mp4PMO4Bfor6EsGr6ldgUtxhMFSb
	 Kjb7+IQanesg75XBrlzXFyVPtquYl+e4UnC5Xa+nUoDw0uX9nuBhCiron3GjD0fO59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SwfhL7sh1kQR/XSHoJprocDpUaYAMJHYahfHfawcKMA=;
	b=ifikYfDGhU1TIKFPiEO/uCT9qSeneGrloSmpXcyd3GHoAYU9HmyaaIelsBNXK0gBp27v
	 LSqP4VeJAZ7y6hjoizxWDIVbvXqA2e16FIo/CnmEYPNYXQeCe/9Uooypdq/I+mCi2aCfB
	 FM0G/gzzG0Xr6hSKthBwjOikpU/R8Yqy87eCuPz+84NRHTw1g3khwQPawwRk/bfygbeM8
	 xH0syveWGQiJcsDrPuJ8QxNfQGpBO2nfaZQtvIgoYYKeBiYQn03zlKNg6J9wVsOZcuihF
	 4JQlkWnmGNP7Dx1HV/bNmVaUnAQpbCyV3FMUXFLS5MZwcmu8QIucBnyHHqZRKSsxtJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iqm25KoW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D396860A6F6D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D396860A6F6D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iqm25KoW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so9761275e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596745; x=1798201545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SwfhL7sh1kQR/XSHoJprocDpUaYAMJHYahfHfawcKMA=;
        b=iqm25KoW+xFnOeP9fY2qqhiuI/ciksWsM7SYFp6IpJWPZNtwfJgvWlDEV2Rg+O/+2l
         HIYDjJ3pRMHI0RpFq3exOCDhf4LHXl0nIp16PvCrAsZnVscHeRBVUoXjcGMrmsi5QOZS
         3yeuPkcErtNo6t3DfwMd/813Wh5rtQ+gAQbCiGfUzG8IWyq65xfYezjo8qYUEf5ebsWp
         ipyvu72fXypUKhzoIp6jj+qT7CIDiTNmfkiGJ9pF+ASeqWDTr2oE+6MJ3DGkujkO5fCJ
         MXB0/1fu4uN/2BOAqOgDD1Zdlt7GMHurClxx+j9jdxAUHP8bu9KzsB/XnfoLZlfAyS3W
         CcGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596745; x=1798201545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SwfhL7sh1kQR/XSHoJprocDpUaYAMJHYahfHfawcKMA=;
        b=GfjBMxaVClo+0QX9CapYD4lqW1UX1iJ241H8mNRL8vG7V8CdntZwRPAaMbpXZyZhtF
         5GSv3oCRvyZV4BukU7+sFkx0EpRI7LFk015H15KIvt8kr+7fY3m255AyjmQdXmsoMNrE
         d2MYVUr9zVvMALSO0XS9OMbYCE4l4KikTvT9DY91qfsg+cHpcungMIb+zypWNslmpNCa
         1QByBU/gKBJG5lF3FFLAMMuELMjlymlUBqpRog9rD3/+j2IlFqRSDdyAFG0Nm7JAhlE2
         qCauPRJEmn+/uawL2Qz+rIcRA/pD40WX1uRb1lAnlXx6vePGFoNK3qA6wBdWCMeESY2W
         4mEQ==
X-Forwarded-Encrypted: i=1; AL+hErEts08E7eWKtUrPbnExCIC1Arvu7OBDQ3rBZ9PPMxl+MtbJALP/TtNPhHCRhQE6xIR7v1YUs8TK+XWN35o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDPNQz5+6l2HuZFQu3HVoN6IDk6/QkoNElL+2PppniCub40hfm
	x4RBuxb2pXDq6tW5UEaSB0U3bYmq1WQ6H30fYjYLlEFGnNO+qRS9VAQQaYy1JZ2xrmE=
X-Gm-Gg: AZFdTZfr1kmv1dQ5ZIxRQuMo1nnZJds0a+n4M/9+uEDixtVsdakLi0NtNYEX15kIYqe
	+Odwmq3lhgZJSqfz595mSTXLOQO+/kj2XGn7zOPnkAoKABlMd7x8vF1AoM9JaIHyICUW6vmptyA
	qiJq3l57q694qsjGsYIxtT10qmoyKen4OgU7aXukf2H01ZJ+dZpf/V8J1eOISXl7vzRUAlWKaue
	ELcjdfGBD8pCwH7uC2AOAQAcB9KqgLTetx5bT6dLuITkXDVaFZcqYDYge9YXufGyEMFh/FOj9A1
	dGS+wnc3MsGl/QlW1PPsD2veX8hY9e9JRZOnTghpwNoXwKrqM8Zjgu9qPmikiYI7kTnH/wAxLRu
	Dh7BnahZ4nv+opuG+HQUWBXJJZ30w5JkbHKLoeH4JZR9AB9cbZVbP16tehj1qEfCa6FO90hos93
	Cp1acwTALsEQRtzq7uYTNgB5LPC3hiDJHrQ8nLsw71P1g/hI6WRSniGZvBw8MRBLa5L+hIKlalQ
	KA/7V1Dw+PWA/lInLpC/JiXOFyUgTif+z9RkNKfeSzH/v+9RYbEsNFSj6hzohqlkFFzlItZanOg
	grdXMRIGnxHPVEH0ZpY7sf5RtUXDnp6FUXN6KEXNBySa+KqfJvLZ+pSTKuato4t+y26nCYwL/lx
	scBccarfhtUGhCUw4CLrXMl1NMtpaDd9OJgsOIX/ldmstlphl7PA=
X-Received: by 2002:a05:600c:e546:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bda5f4451dmr25228545e9.9.1797596745283;
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v5 16/51] ceph: count only hashed inodes in total_inodes
Date: Fri, 18 Dec 2026 13:24:50 +0100
Message-ID: <20261218122526.3429257-17-max.kellermann@ionos.com>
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

ceph_set_ino_cb() counts an inode in total_inodes when it is hashed,
but ceph_evict_inode() uncounts every inode, also new inodes that
never got hashed: the inode preallocated for ceph_get_inode() when
another one was found, and unused r_new_inode.  That makes the
counter drift down, and the inode metrics reported to the MDS wrong.

Remember that the inode was counted, and uncount only such inodes.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 fs/ceph/super.h | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index cca3d8bfd865..c8ca6ec9c012 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -59,6 +59,7 @@ static int ceph_set_ino_cb(struct inode *inode, void *data)
 #endif
 
 	inode_set_iversion_raw(inode, 0);
+	ci->i_ceph_flags |= CEPH_I_HASHED;
 	percpu_counter_inc(&mdsc->metric.total_inodes);
 
 	return 0;
@@ -850,7 +851,8 @@ void ceph_evict_inode(struct inode *inode)
 
 	doutc(cl, "%p ino %llx.%llx\n", inode, ceph_vinop(inode));
 
-	percpu_counter_dec(&mdsc->metric.total_inodes);
+	if (ci->i_ceph_flags & CEPH_I_HASHED)
+		percpu_counter_dec(&mdsc->metric.total_inodes);
 
 	ci->i_subvolume_id = CEPH_SUBVOLUME_ID_NONE;
 
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ae38cb22f29f..a7f8af3674cb 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -775,6 +775,7 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 					      * the deferred work completes
 					      */
 #define CEPH_I_EVICT_ON_FINAL_IPUT_BIT	(16) /* evict at the final iput() */
+#define CEPH_I_HASHED_BIT		(17) /* counted in total_inodes */
 
 #define CEPH_I_DIR_ORDERED		(1 << CEPH_I_DIR_ORDERED_BIT)
 #define CEPH_I_FLUSH			(1 << CEPH_I_FLUSH_BIT)
@@ -788,6 +789,7 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 #define CEPH_I_ASYNC_CREATE		(1 << CEPH_I_ASYNC_CREATE_BIT)
 #define CEPH_I_SHUTDOWN			(1 << CEPH_I_SHUTDOWN_BIT)
 #define CEPH_I_FLUSH_FORCE		(1 << CEPH_I_FLUSH_FORCE_BIT)
+#define CEPH_I_HASHED			(1 << CEPH_I_HASHED_BIT)
 
 /*
  * Masks of ceph inode work.
-- 
2.53.0

