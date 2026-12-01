Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090350;
	b=WY/w+42jn4pPcbaz4SNM9QYtCsXaL3DKzOGoBDDITnlVZBq3HaaWW7bViidF6/4smiLZ
	 vxkx9Z/1ywcphiNnKCnlizyedvZb1WZ/CQDCYb6pPuxGS1lNjoTjrDkXZAiV9686jf/Zz
	 H7TytPD7Zyt8S3OVw+YWdV+wLH2GtSVc8ENpthDW1kpfy14LJ60cEH1LU+izbu026Rc1P
	 7cHMQNqtelZ6cLDIIdQGyMWZl5T1QSlyxPTW0eDHdkFmX+4mH89LEOwzV4MN6xrqIxSwX
	 62dIU1gxYzGqRDdow1HscyjXITpSZjfmRkE58pDMui9X1NuO8o9HxcQySGMQoJcNZ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eK2oWrdxGzVG5mxn7boiLYhCdAOFHnA+BJUeyOm4aQw=;
	b=D67SPD/hZju15saCS15/GqD2JsajvxOqoc/2HjCajiJQ4UeT2F2GGx5rguqT7eDQul4F
	 t2ZXgv6VcPiWJcm0QwiCWiXJ9LoMnJjOkCZeJiO5BSXEr6p0Imq3Q0aVx+MEvsATaCz/L
	 +3wiQEI5tpBaYW03iZ89Duo9cmzHEWU9495zvh0CyNQpew0qwzX8n6JnpxqLQzPjB0VYN
	 p16++keO82Gw1nX9vsWZy3ZSaSrPoU9x++8t7OeO0HLfA3KwpHAKuC6m/ZM+XAz9zIZtZ
	 eAe30SrCettgwGHFAJz7P0KiQL/vQBSCrg7A6j2S1JOu87BgYeK/8dBJrgbm5E6qkRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXs72Zvx;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331AB606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 331AB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXs72Zvx
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so1961822a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090349; x=1796695149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eK2oWrdxGzVG5mxn7boiLYhCdAOFHnA+BJUeyOm4aQw=;
        b=NXs72ZvxLnjr1pdlQfSP0qYPX+Kb0iuq+OQAmW7uZpAqcfMf3dobp1WdvZiwRQjTna
         uCPjbkOagq7TtGDrSLrNQv3atTX1XEphGMtwCgxp/r5oHCutzNlHtRqWVAdTG1kCtbOB
         UHAnKPAXyCzlaFMa26I8TYmRELDzKKOdXGuBle3bP4DUSc969U0idPWw5kUyiuv5YNJy
         xayXD5G6JGvjk92neq1sOGgBUZmo7KKeyzNp5X+4UTWl+cs3973PZZqELVGbZx24FNAo
         RO7AgC/eC9JdWDxM4BsblFFXC+c75nAqpi8W4X2BgjipMKDGNtdWcRPakowGi8dEdvab
         rAow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090349; x=1796695149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eK2oWrdxGzVG5mxn7boiLYhCdAOFHnA+BJUeyOm4aQw=;
        b=QiWOM2So4u9jAx0UqTPPGesNndpaFv2ZRd1gMOEdhMtIyVX80LL0alVNpoSCXLuM7k
         fvuSgGHBydc3iE9NmUY71IlryCEY+xhHxyxVcvuiIiCFk0QOQQhF3Z68TIxj9m9sCr88
         dIk1dAbOj7sBBfmzHp4TuYx/0gS97vR32r/hzEP/fjpYdpvk2+jusCHO3Q/nDeGlHDge
         lFJggoNi4y1WKFueyiDQdbtv2ldpgpbHPfXyEj8A96n1rIktK2OqBwoyLsA9B0h+k9mw
         PQVYOojEM7KKZJMghFpJ8H0UUlM4jCT4C+dcEDumsH9l0WHarBsg5kGag9QipoY2Xxv/
         /yug==
X-Forwarded-Encrypted: i=1; AL+hErFvd225r5J7NoghMIO727gj5hC4w6rZt5TOH/mZnoQwQVUIr4PgK/8KC3OIRvKe60VVC7NsF5PoUq0cdIk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UkVefzn7XYwPz818LHAoyF5xyTZtd5zf2WKNJgvUjaiKdQhbH
	jU0ESCv+Dtf5P8x3hCRMMJqlbJvkgaMqUaQHJ8ypxLTa/G0m0wydQADe
X-Gm-Gg: AZFdTZfuC6N9Ep/3baMyj+Zj1DQbahY/4cvF0cMXST1w8hzJOlIl1njNJqYsv1L6STc
	athPUL1x2HzCLRNiy9yL50DHbEfb06iQqjAl7OR0bw3FDnPJG2pqufNVt1FoNgbbc1FsN5i46G/
	2TtS+metjT9qRMrecp3Iz5VTENHy1a3fi2s2GY5vn7M/futYCjvIdBG4CWwl+/miRlViz7b75OP
	dAtElwDomMywd7/iCo+Cf8GLAV+l88z8fEkqN297T9esLfBNOpKsi2nNpb+MMPsDCMXlrJCjLO0
	eicHqRKoRLF4YfW2Kt94bouiLhYPtvEnETFkGBxvNA+9DbRwUlG/hYOdivmg3ZlSpfRNIQMOtIi
	Iq5+cCbEUZbvCH50Ky8hZM0Pha7iIRDVwI70SYuGet32yee2IBQYbLSCNbdCcxGfEtV+ErnzbA1
	NdLI9qE8Vv05DThudglFxGEAB4bf2mSwPCyrKY0hr4hb2i770ckQbpbBXJBm2vL0fZWorflzno4
	V2/fkowtjFVVnnj447c399jNBA9JzxIZF2MqRXQM+3jOuPdlk+hXdDAItXB2SVRQzNz9zz8HZWe
	jauN7I63hDaVaoQ7/CzbJeHOqlbOc4a/OCHYNCr9SPe3TY1CDQKMtCHADdU5oXFmzoXiQCF4/dd
	RnIUgMxti0GjNG/y/T4By13JvbSJgX+crB0/rUvnfFemLiURu7CYXFi4TLdy4WzGWeEm7aBSCrA
	==
X-Received: by 2002:a17:90b:5109:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b41c9157acmr35068838a91.36.1796090349362;
        Mon, 30 Nov 2026 17:59:09 -0800 (PST)
Received: from localhost (ec2-47-129-205-121.ap-southeast-1.compute.amazonaws.com. [47.129.205.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm56793909a91.3.2026.11.30.17.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:59:08 -0800 (PST)
From: jianyungao89@gmail.com
To: hch@infradead.org
Cc: linux-xfs@vger.kernel.org,
	cem@kernel.org,
	djwong@kernel.org,
	sandeen@redhat.com,
	bfoster@redhat.com,
	ast@kernel.org,
	ishiyama@hpc.is.uec.ac.jp,
	linux-kernel@vger.kernel.org,
	jianyungao89@gmail.com
Subject: [PATCH v2] xfs: remove redundant ASSERT in __xfs_bunmapi
Date: Tue,  1 Dec 2026 09:59:07 +0800
Message-Id: <20261201015907.9782-1-jianyungao89@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: Jianyun Gao <jianyungao89@gmail.com>

The ASSERT right after checking if_format == XFS_DINODE_FMT_BTREE is
tautological.  Remove it.

Signed-off-by: Jianyun Gao <jianyungao89@gmail.com>
---
Changes since v1:
- Shorten the commit message and drop the Fixes tag per Christoph Hellwig.

v1: https://lore.kernel.org/lkml/20261127084016.18418-1-jianyungao89@gmail.com/

 fs/xfs/libxfs/xfs_bmap.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
index dcd5faf3428e..f2627ec2dd24 100644
--- a/fs/xfs/libxfs/xfs_bmap.c
+++ b/fs/xfs/libxfs/xfs_bmap.c
@@ -5166,7 +5166,6 @@ __xfs_bunmapi(
 
 	logflags = 0;
 	if (ifp->if_format == XFS_DINODE_FMT_BTREE) {
-		ASSERT(ifp->if_format == XFS_DINODE_FMT_BTREE);
 		cur = xfs_bmbt_init_cursor(mp, tp, ip, whichfork);
 	} else
 		cur = NULL;
-- 
2.34.1

