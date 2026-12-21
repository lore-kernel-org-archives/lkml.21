Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866261;
	b=UoBzPOyOML0zDb27hhZlYkv2Z2d4F21yJqhVj74sOw0dMcRQF64cTtIp+NV26Thabw1E
	 oDeRxI40aMq/a516Dn4A09TCIKMb7dAbKKSdAuVGOwnW8X8y1MM2Q29IDRlwBMtGOn2q0
	 L8gIts0t9/7x0a8rjgqg40olaPPoO8uI/WmJsB/DQV0HB5XMbyypR0UnmpInLspv1Z4ES
	 FX5SHZCrV2QLqPTq94pl8cEz/ktWrgyh7Z2JkFtCYuztZIap49GWBfrSOFLt+yYGAp/t7
	 XB/9MHWq5Jm8yXhJD2WrajjF7QGgdaN+tSu2Ie0juYNzqnmCgosTEeiarppsXcmpAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LhSIUvyCOBMLiXOY32oBPImn7s4P2O4ijHSuRMZKinw=;
	b=y71MEnnuwDdyxsG4mRYE9WKHnTeXeRpQn4JBKcmF7UILCMEUOF3rYnuly2pMmGC2j0+i
	 tyGFN/ly7Dhr9aqsSbKfR8zCFJcKQd32gswBBsqpDk62rzQ1MMZTWu+Iu54EDc1FM1tuh
	 xdppZBahnfqqyGIQIUTqiM7ITgQp+YCjTUkUm+BKr3nnbxlRsq3u8LYRPZuHaQZ2NfXDO
	 Ni2Qkm+t/sLP9G8xQbepiKBDp62pqPwI4MPDwWAlRxRblP9o1tLdgFQItZsmWB1PS4rUB
	 sej4kmnTmNfr9zJoGj2afwQhdpTuVeJp8vKm3OBpI2JXsVYXAZB3f320I6Pj1wMkrJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhuHQxPR;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23AC606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D23AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhuHQxPR
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38abd922fc3so1735334eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797866260; x=1798471060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LhSIUvyCOBMLiXOY32oBPImn7s4P2O4ijHSuRMZKinw=;
        b=WhuHQxPR7RbtmSEU3TcQXWE2JKe+3lBHinwKbRPAAoQc4PMXMWVEKjG/hqHoQ45JnR
         Sw7WoOgcc35Xmb13bG4snom6lU8AGFQqYlD6Bv1rKKZelB/xEzbAeE9GfdVcDwMb5Bxw
         spyYsrbygW+qyWBSVwHY8bTyrEwDIxVQoI2mHGVfelCNGuXsyHOyOrqAueDpVKk93f9p
         4wbMeo8IiTJ/0JxnXL1c7e5m+wsW/Og/lR/dpOsEOYI8JFxUsaUBezVv9lJaEOgejP5U
         BHanww1IM/lghDHWgvBHfGujK6Fys78Xxm3IY0fxvszgAM+f8Bg8YFXXNaFme5Zia1/h
         dwxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866260; x=1798471060;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LhSIUvyCOBMLiXOY32oBPImn7s4P2O4ijHSuRMZKinw=;
        b=L8qPvcO07ZF+pvO6t5s1qfNfZeu2WPS6jBGIaV41KEX6dRlrFDMFujMyg2fUcf7piR
         ecbBwmt9S6g/nDMFdGs6xzZMFopNitD0N8HkbLaTlM1pt3Y0lFMFHozAqZXlYL6DCtsZ
         j/gUMSHIdGWRCbxrX4RYEhImD4inbrwGQA2clY3ti+Kh3xdL4GkHjyQ59TyJQNf1x8b6
         eYUVxdelPK/s7OInshd23dbthRswmRA8c4tUETTrQ/9/3zjwcEzFoHNdIFpq9JTSbznW
         W6iQnDmfRNZRgj4ZT239W0bKLSI3dFd5uX0GgIvERmMUhalH73rzRi35+hIJiurG1n7q
         eeEg==
X-Gm-Message-State: AB4q+uGhuoVFcP22kF7Q659nkkMWiFmM4nVDNOv8vfqiHoLgA7Sj+Oo7
	xQYX+hyCnsbqEk3dorsrGmPUIEgXaIztksMujp4Gjp8kRBjsVEburJ/m3sS/eKgy
X-Gm-Gg: AZFdTZd4DVjGtuNT2InhHP7wNanWNPHHXeKUJ/56CtBciilrowN//VT3ikVHEihIfeu
	WoJ25l0hGoZv3JE9XolE/etuT97ddXZ59DHI9chfkL8C7PB5Oqaiv28MK2s1dSqDIFtHaFwtXLi
	olhnTQbg+FghvkZThW1CWKr2cWeZKTTBKVW1hXogrRxiB692nzoN/feaxaDw6G9CdetUgEQdT8F
	ogJLq1YdX0WOiwvBYamWD//Xt/y4dSPlngBg/TrNteVYVkY298Ueswf8sDdrd+clIodt3OPp4ws
	LjuhBsX2xG05WczWcXKFX6bnaa8P00yuwNXzaKHtfmH64jXEH4HbkHuZgg5P1Oa2c4QVzSNO1rw
	JPVvKEwl9Z3Sr0GHIBdBSs9783O64Dz6VJtEjslcUAF0URLhiFIDSFvUh2qd/a6vu4aLO9Us34s
	yshdNg02LvuZL9OCxbbL9cdIg3ORHwOtd05Z5kSAKvb5t0XAE2A5SHVtwP1xa1VeLXdVXoQbZZC
	YIyW99I8DkcBzfYg9SUshEkKOQYN+soe5b++YuwBhJNFWQ/rdZBoezKhmFYm+YK/mQHFNjPTI/R
	Gl2o2gyMWg2Jeb2byW6zOFqbUY4PoQQ+MupftGIz311NevvP1vXPbPR1FY7bHV8/7hWhvTsBefF
	pMBo3pqFrhTIerdOZgOq7U8MiTcJTjizm2NvK
X-Received: by 2002:a05:7300:8c14:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38a9a33076amr10630886eec.20.1797866259636;
        Mon, 21 Dec 2026 07:17:39 -0800 (PST)
Received: from ub-linux711.fyre.ibm.com ([170.225.223.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm27124804eec.7.2026.12.21.07.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:17:39 -0800 (PST)
From: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
Subject: [PATCH] ufs: document parameters of ufs_getfrag_block()
Date: Mon, 21 Dec 2026 07:17:22 -0800
Message-ID: <20261221151722.196898-1-chelsyratnawat2001@gmail.com>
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

scripts/kernel-doc warns that the parameters of ufs_getfrag_block() are
not described:

Warning: fs/ufs/inode.c:375 function parameter 'inode' not described
in 'ufs_getfrag_block'
Warning: fs/ufs/inode.c:375 function parameter 'fragment' not described
in 'ufs_getfrag_block'
Warning: fs/ufs/inode.c:375 function parameter 'bh_result' not
described in 'ufs_getfrag_block'
Warning: fs/ufs/inode.c:375 function parameter 'create' not described
in 'ufs_getfrag_block'

Add description for these parameters.

Signed-off-by: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
---
 fs/ufs/inode.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ufs/inode.c b/fs/ufs/inode.c
index 440d014cc5ed..4ff288b90fe6 100644
--- a/fs/ufs/inode.c
+++ b/fs/ufs/inode.c
@@ -370,6 +370,10 @@ static u64 ufs_inode_getblock(struct inode *inode, u64 ind_block,
 /**
  * ufs_getfrag_block() - `get_block_t' function, interface between UFS and
  * read_folio, writepages and so on
+ * @inode: pointer to inode
+ * @fragment: number of fragment within the file
+ * @bh_result: buffer head to map to the physical fragment
+ * @create: we may allocate new fragment(s) if it is set
  */
 
 static int ufs_getfrag_block(struct inode *inode, sector_t fragment, struct buffer_head *bh_result, int create)
-- 
2.43.0

