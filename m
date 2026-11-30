Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001947;
	b=4fBmirK9MKG1tnJOAKrbGzNKxzzkP+Y9Z5qUS66MRBWLVVLJ8JIvKZqVXAt9c7pnTl5K
	 gNzVoyTfwHZkJcc2Lhe/pr+tm8vb898E0kyBLLQBbFTjqHt/fjLK/kuut+nb+jEPNxrqf
	 mhZO8HP85O5WTaRDjtROWZmfQ2NoIzoYB0T092pjkXBrdJdTkwsC6HxJd7kE9Ck58ZVfQ
	 QAjlgwOqeRYYswqtVvRCHURQBBcUn8KqA01o+HSrp4066JS/80WGhB2N4XfRy9zxdfr31
	 DXdgF7grZ6jp0CkQxht/06fhkeJsSyLR5wZdEtRcCl5xrDwTsw06jzTAWLp0E/QUGMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
	b=Xs80+PHA+iXil5X1Skr0vJZKHUdMj7fa6QPTB/RDohGbgb1eO2vdr8GGAFZv93NcCgnB
	 /f5QX2uOkyXkVrNJ3A7reAWboq4vnbhR/jGFJuhKohK0TTaRsOM3Xoms7UNP7o8pvzFmr
	 p9erHJdAa+SRppCClpfZC/9I21Y8f6oNRD+LuTdEGG9f4m5OsMvbwHOg0j1g1KfZ+aT63
	 iFq6GvPb+1juesAw32M/F1hMKQszFdqRj6oJwubl6sDvcF9iayKbdcatEXWqo7zDBybbs
	 97D/gH9RnqpYtqPuavjhCVa26xB54lYuul48iF/YaH/MZ2EhXYddIFLLqHQPAsy0E+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEY9XZ7L;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF797606A684
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF797606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEY9XZ7L
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so95888645e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001945; x=1796606745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=nEY9XZ7L9yZGnV47tyWzeTT99HJE3YAICGpua7lC4xDfSXKNkSWvqbq+nhE1cbgOuV
         PE8Q7IL4Yk3Xeyd46CHljq8tUOUAL7hbeQDu+NLn00n9bClfGYMAG06P5SXM/0rPsXKY
         MZmmDDA4g6g4b9cmcHGNzq2GnO0/fS9ymv95ddxJ2e1+pdbd4EE8ilfrEIFcmGULnFkC
         hB/yLtQGgBJA2GwLdJLIxBFTInaLLtudZiigzFzKbfCbZo/m2dQWBG8WL4FUUX1qvDEh
         N41wUv46Xjv3n2Eo7BF8RR1pDm7zeXOXGrRq58hheP5WSrkZDpl8Q4tS7btZfi1iQWiv
         dJIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001945; x=1796606745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=GGeWgxmKxaZNzt0o0SXf1VfmCnqsYQVwLl828qyqE9D8sKFVUNkyLVmJJw32wx8Mfr
         FHsAlqaWABlO20lDb9PBIXCZtUS7EcQtHYOaiuGDXTOPv+TS2HIg+hhLN/WI0e4qva4P
         51BKcVRkaIJmBVP/xIGiD9HQt8OsY9WNQCo1FT7y4l9zGUMCVlW0DMoSz7JOj9qSTUcD
         9oPoTXJEaYZonpj1IAbjtxbMttEVfqbvjqjmt8jWeEELK1Njbk1SA+TXHqCFm4K9gL2S
         5D5W0XTvLTU786oM81zUYzY49QvNpbqmEJCLIwXEEssEpzbi1c3EA3K5fLHQjJ0RW/zX
         pv8A==
X-Forwarded-Encrypted: i=1; AL+hErECdpyDr+fFc3tACnYfkIKWzotiMcU2I3+ejDvL193sDt1aV9iy6Qk4TDriREdqzQ76l51eAHfIXrkwhXo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/z7ITfsBTuY/xX+Rfm8tC5o79j/IWNohiv2Ig/kykqn+Kb43jj
	Nesf+/90tg07kWDIWBD4XHgq53aHfr9YoAWNqQvaVp077Y9ldSFNm7Je
X-Gm-Gg: AZFdTZcE0zkfplF3dNhOJhF2qRUiRw97Mpa15lOq3j2n9NRDrdJVtNn9M4apEwipkkB
	hJ1lIokzTuh7FLZ1XRECIcP3Eou6JDTaHfTs+VAFjiUuto7HaAMxUOLqJaGsVXwL5dX8x69X2Ni
	TkgHDKNvB6R3yTzouIFmPX/Za9sKx1TVTKdEz5ae/UacfVttJrOo9K3Qpkc8YPs6jvKhAIPA18V
	/JOThWaHAVaxfQGj4dLed+A94qgIEgvp2VMAPVnJkflfeyIX4uXRsofTD1H7FMfaJn5scr/Tp6G
	9vu/TTvjj8DOiU7dJv09VWbDxurUr9h9LQTme8+Gc0eFLoz65Cdn5gWB7QQ/5PloHTeozXAaSIs
	pzsplHuzTCh/CfEsyJpnVN+7UWXdL+nsVIaZpmBEPvQ6tFRxF0jy9hZqCBvTKGx8IfFsrpPrVIf
	ZRy5u+mef6kL5YWDdSZgVixUaP5GTJApwTa+4KI292xEdY2pgFeUfmDGEKCJSdhZDi3LMh2g1DU
	Kr3a7pZkC/j2TZ6hzEPqZzPKmT2+8j7AS/lGqmaDirnJXZ9EL047kYBcVcj2fEZvweXs1grm6ZI
	GyG7kI3Z1Iw6FSXmkBC1SgeaM3Oa+e967Ohk+knoXNCVOLyCfgnc5gCNcU2XUSS6Vgf9yzBc2IO
	ZBXkMtXgY2f8BnmuSLw==
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id 5b1f17b1804b1-4bb88938d38mr653756155e9.30.1796001945221;
        Sun, 29 Nov 2026 17:25:45 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:44 -0800 (PST)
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
Subject: [PATCH v16 2/8] clk: en7523: use devm variant for clk_hw_register and fixed clock
Date: Mon, 30 Nov 2026 02:25:00 +0100
Message-ID: <20261130012507.660547-3-ansuelsmth@gmail.com>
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

Use devm variant for clk_hw_register and clk_hw_register_fixed_rate
to correctly unregister the clocks on probe fails.

This should never happen under normal condition but it's better to
handle these cleanup.

While at it also switch to dev_err instead of pr_err for register clock
functions.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index b38d7b5dc0ac..ae34506ce211 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -651,7 +651,7 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	if (init.ops->unprepare)
 		init.ops->unprepare(&cg->hw);
 
-	if (clk_hw_register(dev, &cg->hw))
+	if (devm_clk_hw_register(dev, &cg->hw))
 		return NULL;
 
 	return &cg->hw;
@@ -707,10 +707,10 @@ static void en7523_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 		val = readl(base + reg);
 		rate /= en7523_get_div(desc, val);
 
-		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
+		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
 		if (IS_ERR(hw)) {
-			pr_err("Failed to register clk %s: %ld\n",
-			       desc->name, PTR_ERR(hw));
+			dev_err(dev, "Failed to register clk %s: %ld\n",
+				desc->name, PTR_ERR(hw));
 			continue;
 		}
 
@@ -755,24 +755,24 @@ static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 
 		err = regmap_read(map, desc->base_reg, &val);
 		if (err) {
-			pr_err("Failed reading fixed clk rate %s: %d\n",
-			       desc->name, err);
+			dev_err(dev, "Failed reading fixed clk rate %s: %d\n",
+				desc->name, err);
 			continue;
 		}
 		rate = en7523_get_base_rate(desc, val);
 
 		err = regmap_read(map, reg, &val);
 		if (err) {
-			pr_err("Failed reading fixed clk div %s: %d\n",
-			       desc->name, err);
+			dev_err(dev, "Failed reading fixed clk div %s: %d\n",
+				desc->name, err);
 			continue;
 		}
 		rate /= en7523_get_div(desc, val);
 
-		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
+		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
 		if (IS_ERR(hw)) {
-			pr_err("Failed to register clk %s: %ld\n",
-			       desc->name, PTR_ERR(hw));
+			dev_err(dev, "Failed to register clk %s: %ld\n",
+				desc->name, PTR_ERR(hw));
 			continue;
 		}
 
@@ -1103,9 +1103,9 @@ static void en751221_try_register_clk(struct device *dev, int key,
 	if (WARN_ON_ONCE(key >= EN751221_MAX_CLKS))
 		return;
 
-	hw = clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
+	hw = devm_clk_hw_register_fixed_rate(dev, name, NULL, 0, rate);
 	if (IS_ERR(hw))
-		pr_err("Failed to register clk %s: %pe\n", name, hw);
+		dev_err(dev, "Failed to register clk %s: %pe\n", name, hw);
 	else
 		clk_data->hws[key] = hw;
 }
-- 
2.55.0

