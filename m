Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161120;
	b=fLmL3l6gxrlFhiOM6hOnCxtc16tCpJJtqFgpxepw0QmU/6LhtsGPTtBAyTQyaAylcCHX
	 yFgK8aX+bJ3P3CUaSKGgs6yAKuZHHzYAg0bZ6gn+KFshaa2v8IVPeOeo+y1o5p46+3NEK
	 bSUcXhulFlVqXzc2OwNiqGl3F97FvXOpJReeUDyu/2ih4/sp+xmIL54kmeFPUa6jFdAiq
	 XJlm8Q2+MGP28JVNE5Wz7M0EaiZj2ztZHaQ2yXBst6hNRHUwcy93HV2Aak7voB3w3IOGM
	 QcoAg/qmv/GhLVJMccgZRe0sBR5LiD9is8VuVoSQdxXbPPbppR0pVlrkcwBTYGowg3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161120;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
	b=RX/vgmQ0YAo2e0cfefPTFuoKcMLLBlA30HFY7yZzw0KKLLGpvVwKYbDujpmQzNTHv9ZL
	 1wM83pEdqWMNriU9P+LQnEu2vpDjkp6l8lZtpP2rlXEgc/BIDAJVlUjrf4A6mb6ytxHXI
	 J1C2ZXa4sbCwitN85riMefGGzqyrxyNRVx085J18/HEjug4iwZ0hxVOrchClD1MZK7a2M
	 +97PfliDzI7jZCX/ajF0E1L8kvaKFBTbd4kIqZ910iM2wp4yNdz0C6lwZkzLPEJbo2IAl
	 mUFAx17tewAMe6UMLI6o8bCU4aRL8teakumxJWEKCd8IKN5ISJl7aKS8KJcBFllcqZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8805560A380E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8805560A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491846221ffso1570393f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161119; x=1797765919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
        b=2LblmITyW+DwK8E6fqyA7cTsapI+ANsZRqAWfT4prPmzL9c3Eh3j4diBJFYvBoTSy7
         NQbn8XxOd1xaiCrzwVFIpiGKNnCLhSDyWAH3OHLLyMtS8WZbFKnLDx0TwdNu2xTHenSL
         jOTcQLS1pNEPPnrARQx+go4VFoOCMGJG1nXolUOb+X00lLP/6/utDwJOd0Gg0dcVX4ls
         tUKaa+wlq05jDZv2ti+sUdKmKFJtL7I+uHzb4HKdR6hKsKbe400OGO7HpnRMy1AadxAP
         HBLnjOlBGqn/Fu0qP1wVoj4+WPYdDWYIMxf2d2mBu02bfKP6sHQVRzR6cDDqmsRcPT4j
         9xUg==
X-Forwarded-Encrypted: i=1; AL+hErGczI8NeANY2yyuVyH6E+Ow0MWJ6q2ktdonQnTR00s98PzdMiSEmTP3XV0LJJJECedUBxwBo8y7GfMhVlY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu25ycD6WS6ZgVMDGyfrPEJccYYcmRGxGNpHa0OZzToXop1AEU
	V74qCpbibAcrBb+nonXRoHGLet75pLF3SDrS69zbswj6YoFoqP3A5e7i
X-Gm-Gg: AZFdTZf2Bx64sPBwEsOb90bk1QCPrsaxILqjN3RJtp0Ld8pO3W27wFPk2mk8Hu2XIAw
	RUmtHfIhxwPs6MXd3JPcG6Zp51xJGyIqYB/gZIuz5G2UA2f63XPHqiUDvrWmjapUVI3+TrwfD77
	5ZZH0M+L86jMRBJI/LgAGzX4qAQ4OPL6PXttSToVcOZSYJApxktyQzmQFyeznTT9uyZUO/fdz5T
	7OyhzET+CKaoegxC/21J0sCHd2RO8TmWUgbFI2CJj9eAeD98/h6vv3q3xbBdYl0fqOhwMgO2HCK
	HUpEQktQl+3pfOmPddgaMckxKUFhGOMuBKoNHk0up1HW2xHZKQyrnd3YY8TZdUfyLWnFqrYs13c
	7OdoPGAlnKtyavFk1jcmJg5f2aOrEgLAdxLUtogiFwGguQU/vrJvjm09/XAzApywe9t8V/mehEc
	2+EJuTOjeYiMT8loFWxF3UDP8yqTbIQsZjfqoLuIWdKCblVgsDokjosKIi6g93SuHa7ZFl76Vle
	XWtchoLYWGZ85nthPVgG2AVUoMEOB1t2kUiwHt5b3qy0tXnA+z5bDzYNWZCUUcM7Okec+bE6nxy
	irfn5QN19NDaPKT8bxtTqzXZcibtGZQpGk1X5iTTkLB5plxfwHkYOJO4mQNDY41E2gXyN2VkwUo
	ClfW5ZEzsp8KxNO2VrIdBv4Jx
X-Received: by 2002:a05:6000:2506:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4e4e54927a9mr7485079f8f.17.1797161118869;
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 09/10] clk: meson: t7: add a rate table to the PCIe PLL
Date: Sun, 13 Dec 2026 11:25:08 +0000
Message-ID: <20261213112510.961141-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The PCIe PLL of the Amlogic T7 has no list of the rates it supports,
so every request to set its rate, or the rate of a clock below it,
fails. A device tree that asks for the 100MHz PCIe reference clock
with assigned-clock-rates gets an error in the boot log when the
bootloader left the PLL at another rate. When the PLL is off at boot,
the request is ignored without a message.

The PLL runs at a single setting, written when it is enabled.
Describe that setting, as the G12A PCIe PLL does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..029bde5d13ee 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -312,6 +312,12 @@ static const struct reg_sequence t7_pcie_pll_init_regs[] = {
 	{ .reg = PCIEPLL_CTRL2,	.def = 0x00001000 }
 };
 
+/* Keep a single entry table for recalc/round_rate() ops */
+static const struct pll_params_table t7_pcie_pll_table[] = {
+	PLL_PARAMS(200, 1),
+	{0, 0},
+};
+
 static struct clk_regmap t7_pcie_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -339,6 +345,7 @@ static struct clk_regmap t7_pcie_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.table = t7_pcie_pll_table,
 		.init_regs = t7_pcie_pll_init_regs,
 		.init_count = ARRAY_SIZE(t7_pcie_pll_init_regs),
 	},
-- 
2.56.1

