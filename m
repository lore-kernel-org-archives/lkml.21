Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062389;
	b=jXjpMqZBznAUYfVCpvGZdLDZRSnur2/lSK9sHFYc35W7mf8G8WdqB7l+497RuASfbB6c
	 S705urkfDxbZdRbG1NTYmUKqDk7qI4LAnqenVi+RNzUT5ZaozVivzJq0kDZEHAzScuFWp
	 13pYeYZGv2eX1ooKanna0QfvK4CXQZlJrZXSHGy66NV3HEfTmk/agsDM+X7rZSHaAAWAJ
	 m1KcaGFjMp9q9IvESH5gyHZd4tyOQ0jCftI9Zk78p61mptCAahyW+asGCGz3glgysLznh
	 lwVC0YXMLDBRoAUAQzIrjZrKyJEBk5vWAarFcFTmM+hwZQ1xMsP02eKfVBJvvytD+RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
	b=QI821TFPqzYWbiJhRHqyr6oixkWIiCBSr0TDFoJjoJSk49es0zDMegptmAl1MV5tB3GN
	 SsZfXE1+t1A9zapMNMqdmf1sSG7st5P3j+DjALVHSCx0T40R2ZP+w1XEmWm7yPyJH0m0q
	 FwFJTeMUtCHrCH7+Y+QbeEYoV0pYMUdGb97u+HSnuHfW0qEeu+fDwQAtsuTRXMFM78L8d
	 hloxvCci7XAE4xytoqYHK3hgXmMU3GnkUDuTet/ukIXHVV2aBEDLc+wbdy+YzCBVu5xlg
	 6FIJAQtWOgDtQzN85uxWzDUL66r2QqEmEWOIZoZ6mwUZeboNiKh6Q3V60YiY/Pl8n3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AW5u6jrI;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939F0606A681
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 939F0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AW5u6jrI
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b467581b98so101261585e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062386; x=1796667186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=AW5u6jrIwEtv5eC+DKMh/HFnBZggP6/O6gJMdmfK/2t9RIlHKZXVzKOP3bATKL0Ulj
         CvaDS3QLMwxh8JmfgJkbwZJxOMZwQDcYgdYCewrVQuT909VYZFA0HRNT60JukrCOKOzJ
         iWn7ceuNQcudgz3Nw3lmFFl/f4CZnPn7OWjsRGMpkJ5W5ERjHtWvca23e0mSS+JXlu3m
         2l2fb3SMYXwNJIgGEntFYsMTyEiY6dFlry+Fvn8zJCHkIrCXpRuLV6Dgsq3ZSlG1FuIL
         5buFuckC8xzLtwVebRzLb2bU49GUZj3NxY1imw9eJVykkFp/eROV8OmHKbd4AyLXfKQ0
         mP1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062386; x=1796667186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66a2MIzjAaSXzv6cOesXGPZBge5lG7nS7LLHyDsUF3A=;
        b=MHK+EesdFzca/KnaLcvgoti/dcZVOIMz/YBzBasAFqqbSZvLYzlKOD4zacW3uiR5CV
         ue9QOvulfGmmh/IV1N2J0tu3J1p9iv5c7wX7vfhQzGU+yj815Wo89NWutQEi0/JSFeyT
         tr+I0M7xzuNtYqvBcmuz/R1KFspMA5yo6nahPdkxqsa/3OaFz7+8XCurn2zaLkamBq8w
         VuZisoMd4LmyyYyOnES++zpqcJCYbRIcufs62yycM0nIMRLrgRa/v+yM1xavuLnKAtMb
         r2kTUYnAhVEaqJ8bbE/0H4ASek9Kc6MqXnkw514yRed2E5UW8Ff9WYAoFWbA3R17ywey
         Yrbw==
X-Forwarded-Encrypted: i=1; AL+hErHHymuaHgt7onZSLymKtFqrZwM/eT/nNq4an/r73Irolpk0Ssej5XrrInW9KV48trw7CarR4tawOyGNNQ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DqeS1ZL9J3m7DqES3YkkrTcjUnszVn3lLoOjyX3OpYLd52vDf
	70ubEsxtqNglQ7Tj2wbIvkrqo5TMmQI5EFPmtE+J4OYOIFewIFZR/lnW
X-Gm-Gg: AZFdTZcSw9AhRNFtZlCfSh6HwyEZ4J5XKgYSJ9dc2ki4SP1nJq/TDHKdZ9rZjgGW0iX
	bsqCvMJa2/zNYRw5ne7MhXTBZaQqv4cufivX6hd+SiZYRVfHbFBSGOq6HFFIwC2hHvgK3Uln8N7
	qU9QsKtXo7tH+ohin38dGv0vAD82Jm9GvuIaMzLm9AZVUVzwZI8nhoB/jENIMz+utTOreOHhJ42
	3ueHS0/fjc6mSm9dCdGKc3VCY0mlP2R2/ktfp+ysYaDslkaywIOHi26+K7ha3kGaWUNFUNsYqJ8
	mdbPTxupLm3AJWPMMBbgV8YjOlWEfBlpNQJEBV7N9GdvDLyk4twdKg2HcqSh8mqeq1IyGOz9RZd
	tem3tZ/9HveJYGPtOi223SblP+N2BWu5FaegeutKHIwJ07z1w/EOzRnV+h0l1dgg6LTQ3VLjGEy
	vKMeKOwdHCOH2reXargX4T3mwk6EEqIop6p6RvQfDaRBfOcWMxVl4FEKhhLdCL/93PfnenVweS+
	HZpTMzP6RhaOIMRC8aQK3HTeGgALH8YhwpvWDTZ4LnVKCBdb2AtqVf6yj9ExSBmuSJVjZZR/SVx
	jn3bgj6VchdRrVBzMS/Vo4+llTIkMLNjS1df0fKTr4l2X2ePeWrgu1TY/xm4YcS6j/OkqBtdPU4
	367kvPWkadJADiEIy7/tExT3Jt1f6yjToHZp/sEIXdlgBckXai5iE+tc=
X-Received: by 2002:a05:600c:6708:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bb88940848mr615457285e9.33.1796062385822;
        Mon, 30 Nov 2026 10:13:05 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:05 -0800 (PST)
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
Subject: [PATCH v17 2/8] clk: en7523: use devm variant for clk_hw_register and fixed clock
Date: Mon, 30 Nov 2026 19:12:47 +0100
Message-ID: <20261130181255.693022-3-ansuelsmth@gmail.com>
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

