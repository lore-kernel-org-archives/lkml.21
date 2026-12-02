Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202573;
	b=o1Jxv2C8Pc7wcAZdFua6Q4lUfTXzMLPpqScEYf12NMxsfM1zl09om1U1u3olw6SUcL1L
	 BrcaUzGEQH26u7nrW0tJO2n784RTzQqVFdnw81ftjIiKyQFGXSJDLSRUf8dcQqDe+HTP9
	 jLGSVMiDnto+07FJRXeU61OpYP+9/AgVpSpMT/SViUYK3WYRhYUlM2LZ4AE19qO371RUC
	 TqcnO8XqTS61NFCLHLMtLsAj+OIJw5z1R08KUBUjpqlte3XRQbrEHUxQO3Nc6/T5xs04S
	 q2rL53joiCGcuH9ZtTZ2kUKUuDkuErDFa6b/I9Juy4/dL6Hg18ARk1CBzEFl4RSBeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202573;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=JCfBA0N0X/KYbyKk5v/fewlOLNXMFkg4C8k0GL+3Ag0=;
	b=VX864KajsekdXC5FnAYvgzRFfKEIKaa0+27bndo1fTDLm0ABNQOZLqvp8m0WIF0Jb0Pt
	 P6Jh13isTvS2B3ycmP1rrJsYvRj6QsFEFFztSB7khcb2rVgEdTU5qfyQvNXY0DFIzlFKX
	 Dp3NS6ji0k4eC/WPnnmEXb3gEaM32ia7HEoXtA3Pci+8g8mIQ6J9Pv2hwdhHZ2bGHR3B+
	 jDucp3iXb8zamcvJoz/RnIla4904oRz4/QEPa2FWu0ax6W+3bEdBhLhWbV8CXD7RX9VeB
	 Motn6uZLGsg2jlLkj96HeIjaLkRpPsVD9Ho1DuI10Zcpb29u151tLyOhnMWoOwwAVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vMTfUPKj;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A84D0606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A84D0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vMTfUPKj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=JCfBA0N0X/KYbyKk5v/fewlOLNXMFkg4C8
	k0GL+3Ag0=; b=vMTfUPKjRd47TfQwSryZcW/tFFgW7/NZRMV9PuhFn4HiePAALR
	6Qb64OacGOhxv8eZz2hPyRGEjv5TqTh+PpovUKtYRcpB19so9zGeFfwDxUgber2A
	chD3Xb3AGFmFyiaBFaAUoJM+J8eCds6GHU3/y7XwCaJoqe60zafkYl568=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHST434A9rIyQcAQ--.752S3;
	Wed, 02 Dec 2026 17:09:15 +0800 (CST)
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
Subject: [PATCH v3 1/4] drm/panel: novatek-nt36536: add 40Hz and 24Hz modes for CSOT PP8807HB1-1
Date: Wed,  2 Dec 2026 17:09:08 +0800
Message-ID: <20261202090911.3987891-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgDHST434A9rIyQcAQ--.752S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Cw1xZrWfGw4rWFy7XF45GFg_yoW8Aryrpa
	18KFyayrnrtrsFvrW5AF1S9F13Aa1rWrWfKF97K3sIyan8ZF4jv3s8Kry8tryDZw4fAr12
	qan0k3s8Wa9rAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVW8JVWxJwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82
	IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IU8Cks3UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAxsS

The panel supports 40Hz and 24Hz refresh rates in addition to the modes
the driver currently exposes. Add both, keeping the mode ordering from
highest to lowest refresh rate.
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
index 8bd1256501680..003e8561dc45b 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
@@ -309,6 +309,17 @@ static const struct drm_display_mode csot_pp8807hb1_1_modes[] = {
 		.vsync_end = 3040 + 3426 + 4,
 		.vtotal = 3040 + 3426 + 4 + 330,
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
 	{
 		.clock = (952 + 138 + 16 + 16) * 2 * (3040 + 10226 + 4 + 330) * 30 / 1000,
 		.hdisplay = 952 * 2,
@@ -320,6 +331,17 @@ static const struct drm_display_mode csot_pp8807hb1_1_modes[] = {
 		.vsync_end = 3040 + 10226 + 4,
 		.vtotal = 3040 + 10226 + 4 + 330,
 	},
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
-- 
2.53.0

