Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016542;
	b=bwLO7Bw3Vn82WVdiuYwiQfSFWPCgw95kf5eSNNzQgBDZMStAAtiAPqcGmw+oGm6031NT
	 e53ZXvlvWgo5ZbQsJ3iF1JhVcDXaMBsmXw2Ok+bpEWZzP0xnLbx9UXLEJ4qH3dx+qn+VZ
	 mWW7fNIrud/aTfF3Tv2x7E4atmH5a0XBBvp/hflTvYr7tjT+JRB5P5MOfQc1cwUrEWZy0
	 5Lj8xhMj1f6+f27cX1pT1UnSTKv6hl8nMQltjEcijLbSDbaJp3mhyY7RydJUfDraG/e7V
	 TUWJ9AcodujgcZqv/hDtXIS3NU63FPZSrNGC9gFAEOr9XDQM+O5BCjXgmm1Ioye0KpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016542;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=r567DGrsQPX/1BGHH8t+8qgf+j2JbuHCjXdk+qEY/GU=;
	b=Md5OARypbvklzP9yIINIBAM692m1fBcdo1DagJ25sMnxwHeRNPc5KsyONN2jJ6Lvq9wH
	 CGdPWJl5FjHgm5K73X+kynJvmX25SVbGPf4318URyMSj3YvvIznv6yUqA/MGXjiPuW4Pz
	 J2UwjRLF4BfGBt1c3p1JXwYdqE6GZ6v7NXR297PsvSFF8MKNaOGsqMHlYFCLkaEZWCfPe
	 JJuoH05VFFUXG9MQwVyPy9PHX9OdarpBR7jrgwDVxU34wNu4RfxOgkCWR5k+QLeQlad3L
	 Ir4fxHXbhOnUMt7NfIbjeMeaUsO3pADgxUmC5CYMGd9TnCWU53QSJq3glF0DzKeNNtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oRlyX8Hd;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB94F606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB94F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oRlyX8Hd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=r5
	67DGrsQPX/1BGHH8t+8qgf+j2JbuHCjXdk+qEY/GU=; b=oRlyX8HdaGrGsw4oYp
	TY5wzW+7sHdQKn7VexaOeP4LDTPnwKDkLF/JTaF5i7jQCX/B88cVfzHvijUjpFSI
	obubEFyQJ+QbvxnAIdNikpdlvnIwQh6yj5+PzmKUe46sgh7+HFpY/IDE4OFxUgKn
	7ffrdLLjCyaDVAIGr+21YKHyY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDn76nwjStrd4+7NQ--.6331S2;
	Wed, 23 Dec 2026 17:01:38 +0800 (CST)
From: oushixiong1025@163.com
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Dave Airlie <airlied@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Shixiong Ou <oushixiong@kylinos.cn>
Subject: [PATCH] drm/ast: Add 1920x1080 mode with negative vsync
Date: Wed, 23 Dec 2026 17:01:35 +0800
Message-Id: <20261223090135.552482-1-oushixiong1025@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgDn76nwjStrd4+7NQ--.6331S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy5Xry5Zr4xWrWUtF43KFg_yoW8JFyxpr
	47K3sYgFyrJ3ySvayxCa4UZF45Ja1FvFWSgw4jgw1v9w1Duryqgry5tay5J34kJr43CFy8
	t3Z7Kr18Jan7Zr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYD73UUUUU=
X-CM-SenderInfo: xrxvxxx0lr0wirqskqqrwthudrp/xtbC-hJFVGsrjfIQ6QAA37

From: Shixiong Ou <oushixiong@kylinos.cn>

ast_vbios_find_mode() skips a mode if its sync polarities differ from
the ones in the mode table. res_1920x1080 only has SyncPP, so a display
that describes 1920x1080 as +hsync -vsync, as the Lenovo TE23-10 on an
AST2500 does, never gets FullHD offered.

Add the SyncNP entry, like the tables for 1600x900 and 1440x900 already
carry both polarities.

Signed-off-by: Shixiong Ou <oushixiong@kylinos.cn>
---
 drivers/gpu/drm/ast/ast_vbios.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/ast/ast_vbios.c b/drivers/gpu/drm/ast/ast_vbios.c
index 0953e6dd3976..c704864f8b40 100644
--- a/drivers/gpu/drm/ast/ast_vbios.c
+++ b/drivers/gpu/drm/ast/ast_vbios.c
@@ -107,6 +107,9 @@ static const struct ast_vbios_enhtable res_1920x1080[] = {
 	{ 2200, 1920, 88, 44, 1125, 1080, 4, 5, VCLK148_5,	/* 60 Hz */
 	  (SyncPP | Charx8Dot | LineCompareOff | WideScreenMode | NewModeInfo |
 	  AST2500PreCatchCRT), 60, 1, 0x38 },
+	{ 2200, 1920, 88, 44, 1125, 1080, 4, 5, VCLK148_5,	/* 60 Hz */
+	  (SyncNP | Charx8Dot | LineCompareOff | WideScreenMode | NewModeInfo |
+	  AST2500PreCatchCRT), 60, 1, 0x38 },
 	AST_VBIOS_INVALID_MODE,					/* end */
 };
 
-- 
2.25.1

No virus found
		Checked by Hillstone Network AntiVirus

