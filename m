Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116532;
	b=rqbD/Qf/lrmHytnTQNV0WwY1Um6i2nCalxUyBcuNPwZ1mbNAbgG1mIxrqU567QxkcQnN
	 VbbOy5USRSbN1t5BP7iGB7vo116wsL/6e+duDeO/tTvEgoIhFNFcHQ3afEnzmay8Acdnh
	 DMaVfaSF0brsQEleR5yzM5fVEYrObofWYQuPdj5bNarx7XEN3GI2vPz5j/mQss0/OTJM3
	 ghQWqUydn7qL+xLivH+LwDOS6QltwVhnbmUbfwUo8Ad6SfI6FMiL2vk/G0P+8MZb1uxmc
	 ANTqvL/Y+46eH0jACjsOR6oM1DE3jKZ4ygVyfULuyTQWNngAV/5DZhonX1tH/eVGjCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116532;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=t7CUmfenxWfwjDNckvWEqnhs6UrgfIqrLf18UU2i2WQ=;
	b=WsZ+itRtZzzZEveFHsJY0288ZlrSW8KI1MacY41E3d26KArKKAOH6tyuSvrvsTMijEKz
	 MvBdXYcadOGi8N1WZyRmHxsm0iz18dZyewo5Fhssn3hToGZyP5s9HpLgRf7RTL5wCJ3qz
	 J5WVcJ7TXkAEVz37E6Rk9feRBIAxlKLQRq5pebOvDOK/bTbEyAwrYEa8UGKDGNPRyOOc8
	 DsHA4WyccCnDYNbIzzEe3iGyVLqlXkiYvJwjf4Qp7Rd8xoPYVU7Eyqkcea+lCo1GT4RJu
	 FyqFP0UhHSKjAFvsg/lamxUjVijw6n3JtTuNr2ndm0FApsumiFFXTxxIqQs24Qoz83A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="Kp/Kg+qd";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EBEE6606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEE6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Kp/Kg+qd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=t7CUmfenxWfwjDNckvWEqnhs6UrgfIqrLf
	18UU2i2WQ=; b=Kp/Kg+qd3AzAEyC2l42rchrJ9U9OsRrIQjciew8CSKocfaIE4K
	vy6k/xJBfbhuV0mKEDgZNavCMxJCV7cSveIygeI52uTNZQCPsPzEKHaCEKOibcfr
	c1S1upAqxyjubNjXnx6+y4WSVXBHVFtnVWscV8EMfjRXYekTAb2dfGQjA=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDXPyQOkA5rXmIWAQ--.949S6;
	Tue, 01 Dec 2026 17:15:11 +0800 (CST)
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
Subject: [PATCH 4/4] drm/panel: novatek-nt36536: reject enable when prepare failed
Date: Tue,  1 Dec 2026 17:14:54 +0800
Message-ID: <20261201091454.153619-5-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgDXPyQOkA5rXmIWAQ--.949S6
X-Coremail-Antispam: 1UD129KBjvJXoW7urW7Xr4UAry8uF18KryDKFg_yoW8GF48pF
	47Jry2yrWkJF1YyFZrAaykXFy3Aan2qFWxKFykCas8AFnFyF4UAa48J3sFkFWrKrWxA3W3
	tFsrtFy8Way5ArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFyl42
	xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8ov3UUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAps2

drm_panel_prepare() cannot report a failure to its caller, so the enable
part of the bridge chain still runs with panel->prepared unset. Provide an
enable() callback that returns -EIO in that case, so the panel is not
marked as enabled and the backlight stays off.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
index 88a003f5a9441..698e7b85a8a76 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
@@ -123,6 +123,12 @@ static int novatek_prepare(struct drm_panel *panel)
 	return ret;
 }
 
+static int novatek_enable(struct drm_panel *panel)
+{
+	/* The bridge enable chain can continue after a failed prepare callback. */
+	return panel->prepared ? 0 : -EIO;
+}
+
 static int novatek_off(struct mipi_dsi_multi_context *dsi_ctx)
 {
 	mipi_dsi_dcs_set_display_off_multi(dsi_ctx);
@@ -186,6 +192,7 @@ static int novatek_get_modes(struct drm_panel *panel,
 
 static const struct drm_panel_funcs novatek_panel_funcs = {
 	.prepare = novatek_prepare,
+	.enable = novatek_enable,
 	.unprepare = novatek_unprepare,
 	.get_modes = novatek_get_modes,
 };

