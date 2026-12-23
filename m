Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988215;
	b=KzNckSATyAIh+HR+GiDe8lLMfY7FyYAUP5zS4Ef8cx/4hD1aEmFhUQKGysjK6MJk16Wv
	 ib8mnqtjtSYlLw8AdCnSkIXzBHZwrgnKZFbhFxqm2wt5M2PaWAG4p/eSFYkcBusY1oIwE
	 NfnQV5Sr61V1qTE0bvDT71e1DsBZatAlpyp73S3ImE1En7dMBguonW97lj/2QneqSNNm2
	 X/jty4H7Ek9p3PY//oiOB1dkYEvMhjy+HqqQ3a043y1lEB09CDXFq3Ijq63WrvZ1pwutM
	 dXgvPT2rW8Oro1qwdfs+jTmyYSw+UUHlbuKnoQ4mPrCoW2OzMFWQE4IqR6RkA1KuUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=04vwtmSONZPENBAsF9OYTCHlTdlZ5MYH+KbTjyhlYHU=;
	b=dvqt8bc5dzwqHHoiYs+WUMmEr9TzU0OLCRFSJV7gFiKC81wXx3sEJuqPDPeSfzYnfpNn
	 sOIlMHh1nDeY4EWITOEKhpQYh/5rKn/SyLpO/xPxMVeDzGOZT+mvAypgSMUdjenj3K/pr
	 qeVom6prlassbjihVqXiBITROOkCS0z30bEhmXv7pgR0DJ7qKq2+Pp7pafe1e7f/0InP0
	 Eb30Ol32sCWChysnC9oGOro1jLzCxrP+iHX89YP8wncSZJGK1YPsUjhTAwxIOTtbas6Vd
	 MElwOKG9rVRRtqTQJwSFqbNAJ9YkwtPHBU/ucLm32PN9ld8DPLrLTEgfPn1n71xheZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXaHy3vZ;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE79606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXaHy3vZ
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86649c37069so912256a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797988214; x=1798593014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=04vwtmSONZPENBAsF9OYTCHlTdlZ5MYH+KbTjyhlYHU=;
        b=RXaHy3vZ4kSw1Nh3C5T3GhHCDeJoV1KXoWYraKGs0uY5KbjTP8cilU2mWdHdHNSgRe
         cwmDF4fuT2H4yE3u+8HcBAxcfmZSJH5p+zS7LVZnYvqme0SFmUU+RpWEiF1YrNaREvT4
         97SF3HHzbdwAFjoyhzkEuzaY8q7iQ2XaWjEWMQJ3NzwSeW2KWW4oVfnI76CpDJNhQkIe
         Rkgl+DDq9u3Ckqe9thnsqsJxw16eDqBN71ktkPntNkPU/qf63kO+YwE3t1V9xnCLjBSG
         BeHN7wEcpay0D/vvA8BfI//SR7+ZIYhp6L9oj1sITrC3NIABwN2Fd/pZufgWH7A+xAh4
         3zBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797988214; x=1798593014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04vwtmSONZPENBAsF9OYTCHlTdlZ5MYH+KbTjyhlYHU=;
        b=oaPxlgKWvHR9gW/dteE/8vJFBFK6Rr+1hbVp1bQHryZoRTCwIziEb8IhsYblmHBkFP
         1PJ93eZ5D//AvuL46N/dkDz9PcuesdKMJr+bN53kfh0C4CUIZiGv5qWwBOR8tbtM4khv
         DOrMC70RbabSCMDoeA80DmU7ARvNdYCaerqfILEtzyHxdo74ByranNfzfKOdcL7GuYVY
         FHQ62LPPktNKPx1uPBwIbzNa0tiRlWsSGo8QUxetR18bONSKfb9Yy6oUBKTnMv1VTzph
         7t9YzpuA9I/pRoHWFGKQ92vJBq+cMJhlH6hi6YttZF4Njx1UErPesetdnh/S4KC6cAhS
         sl6w==
X-Forwarded-Encrypted: i=1; AL+hErH5xaT3wM5Ra9zp4ARM9iA4NWh/0SYTL6LJxdLK9ZfDr7uZCi1GESxYSmbACmc94Eqsi2AYNm0faQHuygM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQxxeUiMqEnuOY78xTleoYuW1pPMtNCOzP2APAg5QRSFGO1oZj
	UbPTbzFbl4EYQtsv7NAYHzFgfszVlj1PMpgqyuc3H7G7CvyjgHwFMYH1
X-Gm-Gg: AZFdTZcpUeR9QDDYJ3RkKjDcBmUDRxXbzXpc8HrttHoar03jPvXtUSN6kBsH1yJMjXg
	uJOzZgWjSsnbM8oqIEljMNl5PWSBfh0E4P4++g71QlltRE+SUUirPGfBKRXe+4KL4VTCJDCoV/0
	hMLEdiRJU6Tk7gEJ8gcjRTcTgblSJvemFlzl/i0IT93F0WHKk4rOaFjokP5qdrACj1k1dBDJjcW
	BNgGf0qq0/GoLguCYYm+h60BHJDx4NEbMzHQsnkLQ6HJmv0z6sI28NXOOvIfBaPNxqSFWuqXFp9
	WxEz+IZ0tNvQaIhXzQ0Ay6ZhtkTJhKL/zwPLZS8c4lFKI162BrGG5fuwOhtc0Y/DkQT2AGa/3pM
	yArzD9jD9kIAclBubxictDP/rXHjdwTL+A+5xmwTwhHSgySautwe9qByvXxouW72E3MDIT2I0A/
	vhXbl5eW8a3zkSkx7f7Jjb69yHjpc6b+7ZjeqPdFL7k0eioO6srV7Repb8Zcei3rY79xUtgyIgg
	014y+phDQkW5HKJnR66PJ0fLQL3YDfHDrn6qWLhfvFQLK7/GGoS7M3fSCU4jfMCe0yvkGBiwV7r
	MXv9t7ftLrDMxs3tiI6G5eCEk07hSLFrnqdlTB4TBmFVQOHvRKLYmjdJRTyp7ljaTtX3O89r
X-Received: by 2002:a05:6830:4407:b0:866:67be:e167 with SMTP id 46e09a7af769-86683ff3995mr3185510a34.8.1797988214088;
        Tue, 22 Dec 2026 17:10:14 -0800 (PST)
Received: from blossom (97-117-2-174.slkc.qwest.net. [97.117.2.174])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b79ebdbsm10299853a34.9.2026.12.22.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:10:13 -0800 (PST)
From: Michael Peterson <madmathmike@gmail.com>
X-Google-Original-From: Michael Peterson <MadMathMike@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Michael Peterson <MadMathMike@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: rockchip: inno-hdmi: add 82.58 and 93.24 MHz pre-pll configs
Date: Tue, 22 Dec 2026 17:52:21 -0700
Message-ID: <20261223010925.312258-1-MadMathMike@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Some 12.3" 1920x720 bar displays advertise these preferred timings in
their EDID:

  1920x720@60: 93.24 MHz, htotal 2100, vtotal 740
  1680x720@60: 82.58 MHz, htotal 1860, vtotal 740

The RK3328 pre-pll only accepts pixel clocks listed in
pre_pll_cfg_table, so dw_hdmi_rockchip_mode_valid() rejects both modes
with MODE_NOCLOCK, and these displays fall back to a scaled 1920x1080.

Add 8-bit and 10-bit entries for both clocks. They reuse the divider
settings of the existing 94.5 MHz (8-bit) and 88.75 MHz (10-bit)
entries and use the fractional divider to reach the exact rate. That
puts the VCO at 1321.28, 1491.84, 2477.40 and 2797.20 MHz, inside the
range the existing entries already use. The resulting pixel and TMDS
clocks are within 0.1 Hz of the requested rates.

The RK3228 skips fractional entries, so it is not affected.

The table entries were derived with the help of an AI coding assistant:
it inferred the divider formula from
inno_hdmi_phy_rk3328_clk_recalc_rate(), verified it against the
existing table rows, and calculated the new fbdiv/fracdiv values. The
rows and resulting clocks were reviewed and tested by me.

Tested on a Libre Computer ROC-RK3328-CC with a 12.3" 1920x720 HDMI
display: 1920x720@60Hz and 1680x720@59.997Hz work at 8 bpc (TMDS clock
equal to the pixel clock). The 10-bit entries were calculated with the
same method but not tested on hardware.

If this is accepted, can this be marked for stable? I'd love to see 
this in 6.18 and 7.3, if possible.

Assisted-by: LLM
Signed-off-by: Michael Peterson <MadMathMike@gmail.com>
---
 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
index c3d257a0f..9d51694a7 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
@@ -338,6 +338,8 @@ static const struct pre_pll_config pre_pll_cfg_table[] = {
 	{ 78750000,  98437500,  1,  164, 3, 1, 1, 25, 0, 1,  1, 0,      0x0},
 	{ 79500000,  79500000,  1,   53, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
 	{ 79500000,  99375000,  1,  199, 2, 2, 2, 15, 0, 2,  2, 0,      0x0},
+	{ 82580000,  82580000,  1,   55, 0, 2, 2,  1, 0, 3,  4, 0,  0xda741},
+	{ 82580000, 103225000,  1,  103, 2, 1, 1, 15, 0, 1,  1, 0, 0x39999a},
 	{ 83500000,  83500000,  2,  167, 2, 1, 1,  1, 1, 3,  4, 0,      0x0},
 	{ 83500000, 104375000,  1,  104, 2, 1, 1, 15, 0, 1,  1, 0, 0x600000},
 	{ 85500000,  85500000,  1,   57, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
@@ -346,6 +348,8 @@ static const struct pre_pll_config pre_pll_cfg_table[] = {
 	{ 85750000, 107187500,  1,  143, 0, 3, 3,  1, 3, 3,  4, 0,      0x0},
 	{ 88750000,  88750000,  3,  355, 0, 3, 3,  1, 2, 3,  4, 0,      0x0},
 	{ 88750000, 110937500,  1,  110, 2, 1, 1, 15, 0, 1,  1, 0, 0xf00000},
+	{ 93240000,  93240000,  1,   62, 0, 2, 2,  1, 0, 3,  4, 0, 0x28f5c3},
+	{ 93240000, 116550000,  1,  116, 2, 1, 1, 15, 0, 1,  1, 0, 0x8ccccd},
 	{ 94500000,  94500000,  1,   63, 0, 2, 2,  1, 0, 3,  4, 0,      0x0},
 	{ 94500000, 118125000,  1,  197, 3, 1, 1, 25, 0, 1,  1, 0,      0x0},
 	{101000000, 101000000,  1,  101, 2, 1, 1,  1, 1, 3,  4, 0,      0x0},
-- 
2.56.1

