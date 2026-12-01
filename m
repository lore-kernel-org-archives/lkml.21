Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116519;
	b=djKGL/dllkmVJ5zEQPjAXEKhZmjDuV7ywJx+rIU0a0BzgVNjYq/oP5UJkLuFJTNhAtTB
	 tuqTDHJZZdu8zFFj1qUAyxJ7QO4iLxoFvyZshqx3o1KrlhYla+gsbkThENpp1IDU+X9g5
	 SBVRNIlXA2TvaFU0DOkalD55hr/GAL3ivqEW7QUghdz3GOLAyuRPx05TVEtVe/2+MaN4v
	 JAwC3jGpgpUdILeQluyJEXaQej6ox3nKT8cSuE7/dQ+rlnxwFRd82jdlsglRuztvYwkIa
	 uNEKxRDSHmwCypvqmwsmwsicwDTUTvoYiLf3nqrHAHrYsrApXmqDW71qO52HouAF5yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116519;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KeMolWcyUu/hcfm1Uew2bJNCQzJNzyWYxjQ2WNH45cM=;
	b=f/7VdiV+LmpQFCLZlVdmv5zrDUz8dAf2klOXOW+pGBK/hMAQT23cfO34JwtxWTSQq5pk
	 8aLPfjI2cH5vsOKJV0cedVbc3wKnVilZ35pwNlXfn8Vtdy1zstS1A0WJqo3XEW/hpJr2p
	 6piwwKCAA/m8TQP9/cm0ibt691rCzzcKHTy3bzXA5QthNG3jz/EEFbdKXJcE6uU/6EfFj
	 lHj8BVPn0wp5TrtVgAyBEjP8PVQOIusbl+l10k+74BM8HuhiSPJjlwiyza3tcslzBW266
	 hvdsJx/DE97UFOMuX+veJnA/AGx2ydf4sqlNbxRdibqK+MAU5/A/Kt/bYt5qxD87F7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=jtwDCe4p;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8F75606A331
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F75606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=jtwDCe4p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=KeMolWcyUu/hcfm1Uew2bJNCQzJNzyWYxj
	Q2WNH45cM=; b=jtwDCe4pUxo4g1xMyjRSOoSknnEEzOrlQPCL9Ipp3SwK1qwk08
	4F0Xmq0ieIOR074Z7ptM+/4Ng0+EaXgnD5Ien3FlqBdyU37kVp3sbiczgeV+lErx
	95zEnZUn2LAtYAlZH1VZsZ00L7hgDA6KQi/oRRpkGRRcZTJMWUNgzyeBM=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDXPyQOkA5rXmIWAQ--.949S3;
	Tue, 01 Dec 2026 17:15:00 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] drm/panel: novatek-nt36536: add 40Hz and 24Hz modes for CSOT PP8807HB1-1
Date: Tue,  1 Dec 2026 17:14:51 +0800
Message-ID: <20261201091454.153619-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201091454.153619-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201091454.153619-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgDXPyQOkA5rXmIWAQ--.949S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw17uF45AF17ArW3Kr17KFg_yoW8WF45pF
	48KFy3ArnaywsFvrW5CF1S9rn8Za1rGrW3KFykG3sIkan8AF4jy3s8Kry8tryDJws3AF12
	vFs8A3s8Wa9Fyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82
	IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2WSoDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAms5

The CSOT PP8807HB1-1 panel used on Lenovo TB322FC supports 40Hz and
24Hz refresh rates in addition to the existing modes. Add both modes so
they can be selected through the standard mode list.

The vertical totals (10200 and 17000) are taken from the panel datasheet
and follow the same htotal/vtotal layout as the existing entries.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
index 8bd1256501680..4d661033791b7 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
@@ -320,6 +320,28 @@ static const struct drm_display_mode csot_pp8807hb1_1_modes[] = {
 		.vsync_end = 3040 + 10226 + 4,
 		.vtotal = 3040 + 10226 + 4 + 330,
 	},
+	{
+		.clock = (952 + 138 + 16 + 16) * 2 * (3040 + 6826 + 4 + 330) * 40 / 1000,
+		.hdisplay = 952 * 2,
+		.hsync_start = (952 + 138) * 2,
+		.hsync_end = (952 + 138 + 16) * 2,
+		.htotal = (952 + 138 + 16 + 16) * 2,
+		.vdisplay = 3040,
+		.vsync_start = 3040 + 6826,
+		.vsync_end = 3040 + 6826 + 4,
+		.vtotal = 3040 + 6826 + 4 + 330,
+	},
+	{
+		.clock = (952 + 138 + 16 + 16) * 2 * (3040 + 13626 + 4 + 330) * 24 / 1000,
+		.hdisplay = 952 * 2,
+		.hsync_start = (952 + 138) * 2,
+		.hsync_end = (952 + 138 + 16) * 2,
+		.htotal = (952 + 138 + 16 + 16) * 2,
+		.vdisplay = 3040,
+		.vsync_start = 3040 + 13626,
+		.vsync_end = 3040 + 13626 + 4,
+		.vtotal = 3040 + 13626 + 4 + 330,
+	},
 	/* 1064606.4 KHz */
 	{
 		.clock = (952 + 50 + 16 + 16) * 2 * (3040 + 26 + 4 + 50) * 165 / 1000,

