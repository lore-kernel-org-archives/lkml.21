Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062390;
	b=OrV+xD7QOtCV7TatyEiA2lHNqn6OkKWo6y5q7cYPSmG2+D7PAjnviIqQGe/3jAcE2XG1
	 rDnJCAJ0hwkKWdTcxQjTCRh08cQJ7ZSruWZGssxDUwmasIbUbC4Vb9OQsZ1jNViGX1nvI
	 64FFWEDC5fnVZCcEXASSv8YGKQFumsQYRjoMuJy/VUXY7IWWV3YYcaEVXIApbrSWfBJET
	 r+IsO2C32tr4G1wKjXmSn1mv1WjEMV7x2MgO+6yhgOeSBpKLOSSZ8dXE+A4bZsCyQtfsM
	 GAkROzGTOKoHjPlJ4jXHSH2ls5b22Qbfxind2D/V2nb0euMN+HUNj5yr8pRBfaMLfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
	b=CsqZE1Yzyh5pa4UBwXOm/quqNTYoBIJ7RLUU/zVNxXO08tnKJyAlFtyIN+FdFuiQuYoR
	 lS3uiP+fjyv02kx8Mp/YuJ0yhgKsxhPznTDmg9JRAvzy9FB7e2Lkx0cGlHoo2x6+Pvrdz
	 QEtaqPQBBsGae+eKhcotP0/OjwU0afE9UiWNL7O/RJ7xAzFgLRP//3gvk50jkDef46fi4
	 5x7x0VQeTVZVJIXXnjUSuStD7TmeFOkk7y6yeLFnaLQQwKnralewiWa9pWg0cXvfRxOaG
	 Ce+YJKuuYULJLMfnroZCXIm/mwK54FoZpuNutOrIgxmbOdP/Cn65dCPwKJCKBGfCV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHX6LR9x;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903C7606A695
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903C7606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHX6LR9x
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso83319435e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062387; x=1796667187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=VHX6LR9xALSc80lKEun/rDIc1q99vr8STTmp9auoKJ6FcXJyj8ly5n3UETxS5owJV+
         APpDS6o4wAxa+S01vzdcwyEXS1/M+O4yRbbtHJqgmX36/Vd1R6oMbyZaPDbEZIDmDjLc
         LS07TjX3Ap9yU2z0iot3TvXPtwgjYNlB04kKjKtEe7tH9DXzLc8BLPyGCZhxicytjdGL
         dKmyg5DidZLO31iZJ02mJB2GWnK7wEq84kzl2MuGxwdfVNLfNN6yow9pJxkuBuGxeuV0
         fu1sFzooRZnvRUKjmoMc7gAW/+9pUwX6dwownFF8UicCBR2HuJrr7t99UqJJagZOp2fH
         Hc+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062387; x=1796667187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUvHKwNAGufRU9cPuC5uvccKEA+gawRv4I+0xMzV6W4=;
        b=m1Nq2OuKv9wL8RRtUCb6omgFaCpIdNWaRVMUIeags7etYTvr2+BS6pQzm5D9kBDVdV
         dyne5IT23vQ+epaM6gpoSL1RnwnJg2ibR3Ikz2tywz4u3eSdUi0QM2YsIbYK+RxPDyKL
         oZT+p5lrynrqAoy9tPuJqD97uckhyzBj9+m/NGJQvF/Yru5g8b0GWOucXe8y1nuoh1m5
         94OMcmIreTcC812wzRObb86v5GN2eM/agJISoDkHLYNF6ridGYYyroiWZ6NM+NBEL+83
         yagDt7e+7C0S6+K0q0rDXeEQs9f8W+5yKRFF2NAZLdDKZcdaj83+EADkc5KMyzpQyhSK
         iT7A==
X-Forwarded-Encrypted: i=1; AL+hErGJiYAdykLwgkUjLsOHFVnNyVGlw9c9dqmhazAEXX0JyEUObXSBcd0I6rqQ0xs/+AKjaRPYMMFpbjug9zc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9oEpS4nGAJouEZGMaRvZ1vxCK3T+F2dtqOAYp9kUffEMvbjgU
	e8INzNEswe584TqD//Y5rYr8E4QdCPf8PPBnETu6aWBRPnl+XVKB8bKA
X-Gm-Gg: AZFdTZcJXURjACz7CQhP/NlBRE0NditV7am201tsQfrjlGKSXyZg9iuq12NZOgSt2/1
	4xZv/vhdWuqxNMVS/82W7QgyxUAObQsivZuPfEytaQcQvukLQ7q86JCL45DP9/jN/6x4uV92On8
	D1N5ICLU2/7wGWs9BxBcuN4JI5zysBxZJ0E4SDd2q014kAZBYZd0C5XiI/NFnvTc3SP+ze8jgkb
	ly2kxrwXFwJn9kfLz0kxVCePM+T2YWPWfyFQGsKyMvcKXDyNVI94lCQ7iCA7S9SxfDvt7CVo8DC
	1/yqzvlW3eQzabDhBSc0Gk60YtSwR9cKBTZy5gUVxxEQxYPrJO29sO9VdMOomoFxBJOmfb49spA
	XywLCON5NGbC+qU2g+wPC1itupL8NRRhFWD0ygUZQX54lulmU7JCBDLt6WZEL4432XAUSMOOQIT
	ifeAXOeVA7/UCEleityQU4p58uKXGnVSLI9QrYClwHhNrvUtNGUKcmTimoyNDm7fhYXGk4Io8WK
	nSM3uWiRCSa4k72oKXensrJFZv4lBLCa2SLAzxALqCnhchxdszaVWsd3T+OQCu2sIMH7WO6N43K
	os8YW+PNnh332o/sIurKyFxBGB8DesQ7zMpGWjqUEj83oqk5L91UiMaXdsMJtPCFgZo1U7t9THR
	bYScSR1UTs3tOP+zsxYx0kUev1ZlZMNIwwqw=
X-Received: by 2002:a05:600c:154e:b0:4a3:59ee:86b with SMTP id 5b1f17b1804b1-4bb887c3b63mr713144265e9.4.1796062387017;
        Mon, 30 Nov 2026 10:13:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:06 -0800 (PST)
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
Subject: [PATCH v17 3/8] clk: en7523: don't call PCI clk OPs for early unprepare
Date: Mon, 30 Nov 2026 19:12:48 +0100
Message-ID: <20261130181255.693022-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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

