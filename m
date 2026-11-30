Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001949;
	b=tfCaslFxwbZetKZ+JTOh/b4lzr0Jt+kIpkuifhS+QV7aWjZVvWnhDWbG4LdSdhMptg1v
	 VgSocXx/6Ob/cX230pUdFbbb/7Tdf3PnL7P52MM7FSli1N1SpHg1Qyx5Tc4ZcutfKGzg8
	 g0VDC6RXYTzDAgXSVoxPeHhQyxZbqOvK4Uk/jD7w6jWUA063Y1Z8kCdZlBIrCx/AjsL37
	 Sd/9WySfRwJJrWxjhrn2/t0CvIhM0roPvRPS9MYfPOWQ4PYbGW+lksWfj5VrrdOtXYUW3
	 JWyB1eIoIxCJ7YSte48ODNxNFq04poiojiXdD9KqNxR258Mme2H5vMnDwL4Uem8DAEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
	b=2vrn2FaG3H9iz8T+UAZVRMvh6nKD2nIWCtDfxXPuZuv+rE5Lwao25sIwsTxxEoBSIgRX
	 VaEN+vaaDOqpjkq34lLL1oJT8wrZZwcpzsXbYYY5frMJX4HB48UrpxZDWtiDDAUUuJe4d
	 O3xBtPRQt3a4q8fUyMnvm6XVCFXGHlRzvbtyZdK9/bOTfx4JPHlMm9ri3YGDWpl0XYOPL
	 bimrX9NlMWC43iozUxsQYvdwI7ulqWACSwYOQAWeieEPZTNucTapIueucgLBEUx0lTpPD
	 S1axGKFrJDHP/DUINOPzDCvEgPUxem+KLoGRM93yukj8+iOtpLJPoC5tObuVY4tvxhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwxtJYqt;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA2D606A335
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA2D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwxtJYqt
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7137230f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001948; x=1796606748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=zwxtJYqtoQ6gGbpaAbljdtDuVGp7Fbf33pM60DpW3GHwFtX8EJE0gKgOLhma3fePLE
         gvjieNqbvBS9EnhSeuFUaBxvtljbvkeRKHsvsISrbh/JQ7/fGhPrF354g8LgN80q6zAc
         IH6SN4S9Yw4EUmG5v4zPqNkpcmTBPa8/EH4fGWcq9kXE7YBM88eVI4tDc/jUqQOI0uja
         1/tFeQE2Blb7dydpq4cU7Y5cFKqoWJyUsKj4cmaIQg83AANjhKNntn2Sy64j0shoVKmy
         YBOddfQiCu0/qN+mK6ZU7dlMZYE2uVhDy1D6UeWK9zppMU1/Ah2bLPHwCWpCPq073VOf
         e9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001948; x=1796606748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=CzPnQll3sM439ARp77ZEUjlMnNhWhHTFkI/mQylDFQ4LO5Vwq168SqMbMgir+xovTk
         KZ8i9NskU9VZ5Un+NgOSt55OfWE5hKg+R5lz0CpyHZSrNCd3VAFDnBOb/2f9FlII33SI
         fdf7pK0bWw8MVnB6Mp1NN7LzGVYW+QCpEPaPb/m85Wn3go+LQ/yYdFDSGm2XeTwcANvb
         HAqIkq6vx3NAZwJ0xd+HYeGLmPoXCPid/WfJDCGBWw/N3OD/552HoKfEv+LEL1hTlJaY
         1zpxS0N6SLF6L+JzZu+47HfqbzWFTHzoCsPEKVAFZPFlIgpXNbnmzGK0IHgziKWcF2qL
         f/lA==
X-Forwarded-Encrypted: i=1; AL+hErEcsWtPzxyfqjFra8mEboBkSgCyFu/qQoo0TcjOif5mjBHTrKu5WGRwKolDoAErEhhDbH07c41zIIFsmPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l3Fd4AhZxt04jTtPvoJ8tCMcNzB2NNAFm6L+8Y10XIWzpi9GN
	86PGQIoaMToUN9MmlRHZpxUDICKyxrKrFT73M7WM3O8ixEPPLbQLJlSh
X-Gm-Gg: AZFdTZcqqD0ZL5uOltxnSEkDVN957skmG258uqdC7TeSy+h8/Vsmkyg0EFWmjElEu0p
	0NwI3cWoDCQaqLGB2qnX0YgH8YyNF7RRH+fCmTaVJUfQt8ZCMWzo4XmGa8QDGnTab47TbEEuM+e
	AibaT9DDZ34fDnl0brmBj132RwkhI9oeCBso5wsgq0ngLiIJcxTlmX92KqSz3ly2HeoIygobLMC
	VTgONpqTTqnbzr4nYwNzW4/wn9WuGtqzJ9sypJwogAr0zGZCSmY3BQv6VT8vWwPL5xKDOauQLGQ
	RY45q6Wm3a0SRh8+m2rcU2XFoGX07doIaSnoA7szIcqbdhljY2QuGNeK/LQZoBNBLdl2W0a6MMw
	V979lH9Vuir+bgODN+2sjbyEJ0/9SJsOISTdOLvLhfRWSbgas7v6iuzxRisFPgOPmNUo2uli0XW
	nzNXQ+ckm1/99OTDx3FIHoSLeQ0DHjOvT5QUg8WErBcvCFnrT7kHovTBHj8yd/WRfvNOCkXfahW
	kXuYR6v6eMHDLZFllnmBT2hbZPCR+Cg0PLAr0c2LUjfjMHu0w3SDx1elBHNNZ8Ox5THddNZBBgY
	Fx0Z/4uGaJXpiDwcGigCreLTJ5dp4hkatLNEfoBIIy9u/m5I5IUiUrnmoT5N4zqk2tk00b0PJ1O
	ImFQ7i8/fsmuKqmI5wuyYc7MuFc3VkN0brSdfP60=
X-Received: by 2002:a05:6000:2c13:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4abaac57beamr62685376f8f.2.1796001947608;
        Sun, 29 Nov 2026 17:25:47 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:46 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v16 3/8] clk: en7523: don't call PCI clk OPs for early unprepare
Date: Mon, 30 Nov 2026 02:25:01 +0100
Message-ID: <20261130012507.660547-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130012507.660547-1-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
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

It's wrong to call clk OPs before actually registering a clock. This was
done for the PCI early unprepare.

Rework the function to a more internal helper also in preparation for
global spinlock protection.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index ae34506ce211..ba66ac6de13b 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -150,6 +150,7 @@ struct en_clk_soc_data {
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
+	void (*pci_unprepare)(struct en_clk_gate *cg);
 };
 
 static const u32 gsw_base[] = { 400000000, 500000000 };
@@ -620,9 +621,8 @@ static int en7523_pci_prepare(struct clk_hw *hw)
 	return 0;
 }
 
-static void en7523_pci_unprepare(struct clk_hw *hw)
+static void __en7523_pci_unprepare(struct en_clk_gate *cg)
 {
-	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
 	void __iomem *np_base = cg->base;
 	u32 val;
 
@@ -631,6 +631,13 @@ static void en7523_pci_unprepare(struct clk_hw *hw)
 	writel(val, np_base + REG_PCI_CONTROL);
 }
 
+static void en7523_pci_unprepare(struct clk_hw *hw)
+{
+	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+
+	__en7523_pci_unprepare(cg);
+}
+
 static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 					       void __iomem *np_base)
 {
@@ -648,8 +655,8 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	cg->base = np_base;
 	cg->hw.init = &init;
 
-	if (init.ops->unprepare)
-		init.ops->unprepare(&cg->hw);
+	if (soc_data->pci_unprepare)
+		soc_data->pci_unprepare(cg);
 
 	if (devm_clk_hw_register(dev, &cg->hw))
 		return NULL;
@@ -1220,6 +1227,7 @@ static const struct en_clk_soc_data en7523_data = {
 		.unprepare = en7523_pci_unprepare,
 	},
 	.hw_init = en7523_clk_hw_init,
+	.pci_unprepare = __en7523_pci_unprepare,
 };
 
 static const struct en_clk_soc_data en7581_data = {
@@ -1241,6 +1249,7 @@ static const struct en_clk_soc_data en751221_data = {
 		.unprepare = en7523_pci_unprepare,
 	},
 	.hw_init = en751221_clk_hw_init,
+	.pci_unprepare = __en7523_pci_unprepare,
 };
 
 static const struct of_device_id of_match_clk_en7523[] = {
-- 
2.55.0

