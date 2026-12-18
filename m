Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558281;
	b=QUa7Hb7UO2RP2XPQ03zQbOEs7uO2+6orH/ljWaqh0hR0rpmdTeIPVB6UH8nmA+xjpHkI
	 G3V23HgiAuRkhamBgBw0Zddk5x0ZN/iFF0dfOzEc/hPLUUU99igb68Lo/m2Lwg7ZTGRof
	 n2/frRaKwEz+VPMEvOA1UC/NTbm0DoIu5CbI1FickOR6I2daaXeuByCUyH+D9nX64+ngL
	 Bs19X6dEdfAkrN2EGol0w4vheAMZWsK64fG/iFU/xrqnz1unBtl50hL1/qqbAfvB2Vrqf
	 YpJqHQxdMQeomyMLebzr4rWXTFBxVR2ogZvq1XEeq4mPyOB83uUgRp2JJZjTAdiKFBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HvB3V0HZCOYH+PGKC5ESSxf7UwMbzBxCE1fPglt8LfY=;
	b=G69iE+1J3QYnSeXsrP1vM+Vsa7TCWTSK8t/9f+BMr73ZGOZS+OrEkA0ol+VbNZkc1ESG
	 xGq7Yy54wVGEDAUWxPfadvfNinLaGUqV1A32yODkvUAur4Cp3E3k6KpNam7lFFesYOrbc
	 KiIcMEBqZhhS2RHYvEA4FBIOYQIVUIMPmBljBRrUpOmHgXAu7bnXGuOhfBkcB6LntMpoM
	 0hRccuHMlYBVyXwYgD6olhnBQ/Kem7z6vNVacyuy15WOlMRX+pJzRjUqfKHed87PvQewQ
	 YJLbt3zohf2Og9EyWNYf0UNyGQS7C/7RwLPTB8gLFEsuua38QjOhSbznkOtb824r94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=vRLkPxU3;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5ED606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=vRLkPxU3
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso692355f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797558279; x=1798163079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvB3V0HZCOYH+PGKC5ESSxf7UwMbzBxCE1fPglt8LfY=;
        b=vRLkPxU3wwULrLdOwEhjwRVKsYFPkoElD0Hq+6brSBjo7yTqVm19oYUZ50LMKJvW+H
         mNKU8lJonMh/wb9sD2DXoYW46/Rko6DvpdZw88ZWepU/hRWWgoh0HQuZaAwL75OJ6NMA
         udloldJwZKOH0Afp53blO5DiYlr0Ih/Oa2H1ulQ/so6n127COkVaMpN/B0aKJzMEdWfM
         fHLxZwu1bMR8hBYrnA4oAbwoEHzWh6r3pzCt/sq1ewIaQqZt5gEOxh/dm0u7Uxq3Xj8g
         0RczvXMne1EAMrHEvurzZHbejW4ZtLrO359ubq0AGFnK1Fh+riEbKiqDQzurRnARz7/n
         zjDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558279; x=1798163079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvB3V0HZCOYH+PGKC5ESSxf7UwMbzBxCE1fPglt8LfY=;
        b=zXnITYSAaNkNyxGvQdb/+o7EzZ5ZUm1lRztS0quXLXvvhfkCt6aJz26lJR19ikMTI/
         nsxZjvfL43aEARUswQ9NAwfAfsITjwuxxPjtM2ZLlkZiQyhiS5ybG/wqjJbFjF4Wv5im
         wMhkI2lz3L4uRS7uXwvTU4lVhukrOreoP8Iagu/Fmuj/ZVCAyIjdWzSj6+mvU9yK6Hcw
         ZYuI4eLcsGwjMOtS1TKSBPpoxOQ0erEla1E2TiP4kJsvlIqtyUC/q28taXKVaISWYfms
         bvEfevBm/J/bdDUyYrhxaUX8UPEtYK+Qy140QNyDDJCfy5Q7is6U2uH8/iGJ85tDjIvc
         HwDw==
X-Gm-Message-State: AB4q+uFjzD652YMvfj8RmRSN7ueS0LGBJBCVFIqHMJaTRpGyToVzTGAc
	YNjKaUqeOeB5Kiy9NUT8ghZ9KYQua6z8yKuj2cnGBNIEV2ljGneApAQlf0kXeMkPdXk=
X-Gm-Gg: AZFdTZfhVPg6zgZkeNCk68QF9t7d149iezq0/LIy4d7oBNetJZ2AtpWsA9ZLa8zjQDP
	Gal9Tl2CYM4FSUSEEqyGLTRluNT2l9BVKWwG/hWnXQUPKCWPhh8DZMgoWeQARe/WuduEl/LC2wj
	EHLIijXB+WTaoazMeip/qqCsv5MNelp8isQBIcP21Uwi+s3rv+vj8DY/wAJkiPS78sKpDZfun40
	IfnnpMaAiSj/OKeOdswuF1/EExXYJ5alaA4TH5iAiBS41WDUuhoKvSSS2XCMMjpOv4cDsfi5tuV
	eEz+RnyecGbgOu4uTd/KdIrraVQ8fJ1FhPogdcHwGhRXDnVqidPp+rwgPMmJY6xUdmkBgwxjkp2
	2PGv/OrgvT8a9+sW4/U+l0L/dO0cf0B7RWj/iL92GAY0T9W7am0H6T35BH8jZ7Q18n0G/EFlvek
	nZSXsK/eILgPnUGLity/Z69OiAMdZ9SbgXhX1ZkZKIluLVixJG2w1gDgWCMOtCbeae7P1hYBPrb
	LhBug+uzAdx1aPNnaFwbWlusRdw16WKfpx00W0T98kqwI6C4Sk07X98sVfN7xNUx0RO1iitzZKC
	tG5Qe9eXwiaO6c2yObXZrWsium3hXyGgFABq0Nd5Xm41lpm6HfC2rlEaMXENvP+xR8yfANbwijX
	xxE+cRONaWI2FmMR+01Ph+pgwBKyNDfgP+JHq
X-Received: by 2002:a5d:5d88:0:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4ec1de58264mr5980324f8f.29.1797558279253;
        Thu, 17 Dec 2026 17:44:39 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:7df8:2c87:5eca:25ae])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm11622283f8f.3.2026.12.17.17.44.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 17:44:38 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] erofs: avoid size truncation in erofs_readdir()
Date: Fri, 18 Dec 2026 02:44:34 +0100
Message-ID: <20261218014434.13003-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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

Use erofs_off_t for the comparison so that erofs_readdir() advances
to the next block boundary.

Fixes: 5b5c96c63d5b ("erofs: simplify readdir operation")
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/dir.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/erofs/dir.c b/fs/erofs/dir.c
index a39489fe7df2..df04c3796538 100644
--- a/fs/erofs/dir.c
+++ b/fs/erofs/dir.c
@@ -98,7 +98,7 @@ static int erofs_readdir(struct file *f, struct dir_context *ctx)
 			break;
 		}
 
-		maxsize = min_t(unsigned int, dir->i_size - dbstart, bsz);
+		maxsize = min_t(erofs_off_t, dir->i_size - dbstart, bsz);
 		/* search dirents at the arbitrary position */
 		if (initial) {
 			initial = false;
-- 
2.54.0 (Apple Git-157)

