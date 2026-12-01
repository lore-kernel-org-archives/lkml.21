Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104767;
	b=TSfH3+hVHtJe/jNI2mHk95bXAfBJjo9hIEcAnlV08l1u7h8zFKAWLcjdFF36eKXucN40
	 4Su7sqwJhZGS6BQje6QsxsNyltWnL5+hk0b4JANNbM7BFUPeOhkWopkgDyoZdysh5Zkuc
	 N63EFkHDdQq5Fluof04I4C0341yYHzQPKOgzPSobm8Zb4VXUbGDxwyVXnm0dfU4hcH55t
	 a28mA0I0yDAWO1QgxC/M09Ot2gxSl1RNi0V721o0JPbWnb2JKtOKTOP/zKhchQZqTVFyX
	 w/1/Di8P6Ga5WV2BYO+UbO1Bp2ZINSIPKcTcO0tbc+koV8EYhSaFQRWYhBqeYCwzgGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eJ3MfGM/WGlTKm7iks9yQ17+7eh0jn2YFeuCKEpSZNM=;
	b=N+3tziEvko7kNzS7Bg4LM7oMneEOvpwKoddfV2XOiK1iw8cc6JC88+e+cWZctJLK7FVM
	 EyRrl1s1ScGMn9pmh1HW7BGtXsbZx9zwOOuVOf3f0mJ6YoOli67Kb04KcLAw5Cskm9DVA
	 lu3Y6zZu8zTgnigp+hHDpY73ZQmwuXsAAXtNEfc9SmbrN1EdgOfTPw1NGYaAgrBauO2sJ
	 Jtkznw2UqmuYyMh+89phyZTv2gLmh9dA68VEJw5WpUpmsldiVwz+VkFJ0TSDwQNm1hgIz
	 c5AWhh81wVwa/jvfV2SR2XaCR1wWlRSVaQD9XRzE1vS8vy+SBHV16XXnxAHb47MYuvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDueEVwq;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C30A606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C30A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDueEVwq
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4665475c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796104766; x=1796709566; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJ3MfGM/WGlTKm7iks9yQ17+7eh0jn2YFeuCKEpSZNM=;
        b=GDueEVwqzgPEgpbVpaTlP5mMfF/VkMRHHlGpCXOUk9rePCzRD7R3SrZz7xH91NBkWd
         3rTab/LvzEf3xM4ssnzxYkOhSAH3QXVd4VG6ZALT8+WnmkWtby5KKnC45ze807C6lJT8
         87Bhk1Vd7yX74xwzTscNGMK40UfgkNhaemEZhTFdxGkzA1iPBHmAzmaLuPoMQs+vrtmM
         t1HVgP/vhe0hWSPibpdUANMLOOgjAlkUloP17vgRE+Pr80/kt4jzqwS0soXVW2VgE0Lg
         rBscpXmXfDo/bokbDSq831BEXcGhhWtlDvrJs55YA5YuWLO9tjYJEiojFGEcWThiYqot
         VEMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104766; x=1796709566;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJ3MfGM/WGlTKm7iks9yQ17+7eh0jn2YFeuCKEpSZNM=;
        b=LnvFHAoYQSwJjpajwWG9Vq7Z/WVBqfsavWi//IJzICYlBbH/diOfGPBTmx5BrY5LA1
         q5nXdAKFSSR/o0zZHQrkrzJ734KHBqUH9Fwe3yL44L5TcnoRTap0NPdQvoHIdGRtXKQg
         BRyC+2VF3yEVzf6tBSxkoRNrAotT7r8nM3LMKPcepD505I8zUQflBjDDZ6QAqUKd9Zxc
         yvamueubg295EMyPU6MOZIO0CPnoCMrAasM2cSFyAIwCMwiPBxIZR8mPwvL9xWMiCLAv
         W01Co7/tLEZJZYmYcBUFHVUuccwbzo3VRBZO8Jc0YC7vbAUs1eGhPC76F1BJBPiJuNmq
         C9lA==
X-Forwarded-Encrypted: i=1; AL+hErEjlPj4XwLwqP/fWWq/p0qCcsuLZpdgqBBZT15uFikS6782xozVE3eX966RsOv4fnAW55uB+tcuvL8NNwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9P8q0LKyzeb/YgT9dy8tb5MXhEEAxW+Jhb4jtTeyrITauAF5dR
	sv5tuwtSOdqr4AmQ2kfMJxg7eW1dk6PYOlC8stdcm6bqBH5voMPj+R55
X-Gm-Gg: AZFdTZdMAXa2IzifFty2uDaE9W+HkY2+jyHq3dqnk69oZ1UItjxYsNYOq/vlh3JKnV9
	kVXD58dHTslDcwt8nHyH0cJLXn3bxtJrU9xXLGNhdgitQOxKbToxxvPuL2TOTGe8rsjW2WHsTa9
	p1Y3oaJMtuCcFuu0Mmt614bhIYLMVlJsj8Vxd+MbvG+XDjnnkXB5vRzq97uxi9MvlhTHB1yhlNH
	whaND6LImBRDRQoSZeLHZsRZcOVHQvK9l6BQCKHSpASmCcaQEzwNRtLw0/7ijeRVqjHg2HIfAAy
	Nf+2XjcDAp/Hf53cuNh5fKbMFwtdmElPh0P4qI+R44Rv60VG0oL+v6gy8ibMVuTBOXrUmFlHUx5
	ukb11zyKx89ZzBZrLSCYOEJIzmNY9/1z9eSLdoUnqbQOsMnld7x28RqqmjPgDCtZX1PE2x7EYJh
	wb+HaaVUwRal+e6uG72LFRQ70FySDSa8y9QHXjGBmreHce6GRB4r1x6AopZhovucdChGRO13gu0
	tvyQcw3R8PLaT6ArnK8Dm94JZSogYPhV6+Dci3sWxzac70ISE5SM/sHKumaMah47gJWlueHJ6yp
	aBTvN1L5tWR0BMXDUKSutoOTkbLeLJmDTVDiy3Ari+cYZQbVYH7ExEen/b4/WiQ9ye/DeI7iAfO
	wMnBz9dwFrprMw6x+
X-Received: by 2002:a05:7301:391c:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-3856fd59fcemr34868499eec.15.1796104766090;
        Mon, 30 Nov 2026 21:59:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm68633957eec.0.2026.11.30.21.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:59:25 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 21:58:38 -0800
Subject: [PATCH 4/5] regulator: arizona: simplify Device Tree property
 parsing
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arizona-regulator-v1-4-727bc83b897c@gmail.com>
References: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
In-Reply-To: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

External DCVDD detection in arizona_ldo1_of_get_pdata() was split across
two branches depending on whether the child ldo1 node existed and
whether of_get_regulator_init_data() returned non-NULL init_data. If
DCVDD-supply referenced an external regulator while
of_get_regulator_init_data() returned NULL, external_dcvdd was
erroneously left false. Both regulator Device Tree helpers also wrapped
regulator init data parsing inside nested child-node checks.

Consolidate external DCVDD detection into a single comparison against the
ldo1 child node (setting external DCVDD accurately even when
of_get_regulator_init_data() returns NULL) and drop the DCVDD-supply
phandle reference immediately afterward. Flatten both
arizona_ldo1_of_get_pdata() and arizona_micsupp_of_get_pdata() by
assigning the child node directly and relying on
of_get_regulator_init_data() returning NULL when the child node is
absent.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/regulator/arizona-ldo1.c    | 32 +++++++++++---------------------
 drivers/regulator/arizona-micsupp.c | 25 ++++++++++---------------
 2 files changed, 21 insertions(+), 36 deletions(-)

diff --git a/drivers/regulator/arizona-ldo1.c b/drivers/regulator/arizona-ldo1.c
index 388400a34470..2c1bf034095c 100644
--- a/drivers/regulator/arizona-ldo1.c
+++ b/drivers/regulator/arizona-ldo1.c
@@ -186,36 +186,26 @@ static void arizona_ldo1_of_get_pdata(struct regulator_config *config,
 				      bool *external_dcvdd)
 {
 	struct arizona_ldo1 *ldo1 = config->driver_data;
-	struct device_node *np;
-	struct device_node *init_node, *dcvdd_node;
+	struct device_node *np, *dcvdd_node;
 	struct regulator_init_data *init_data;
 
 	np = dev_of_node(config->dev);
 	if (!np)
 		return;
 
-	init_node = of_get_child_by_name(np, "ldo1");
-	dcvdd_node = of_parse_phandle(np, "DCVDD-supply", 0);
-
-	if (init_node) {
-		config->of_node = init_node;
+	config->of_node = of_get_child_by_name(np, "ldo1");
 
-		init_data = of_get_regulator_init_data(config->dev, init_node,
-						       desc);
-		if (init_data) {
-			init_data->consumer_supplies = &ldo1->supply;
-			init_data->num_consumer_supplies = 1;
-
-			if (dcvdd_node && dcvdd_node != init_node)
-				*external_dcvdd = true;
+	dcvdd_node = of_parse_phandle(np, "DCVDD-supply", 0);
+	*external_dcvdd = dcvdd_node && dcvdd_node != config->of_node;
+	of_node_put(dcvdd_node);
 
-			config->init_data = init_data;
-		}
-	} else if (dcvdd_node) {
-		*external_dcvdd = true;
+	init_data = of_get_regulator_init_data(config->dev, config->of_node,
+					       desc);
+	if (init_data) {
+		init_data->consumer_supplies = &ldo1->supply;
+		init_data->num_consumer_supplies = 1;
+		config->init_data = init_data;
 	}
-
-	of_node_put(dcvdd_node);
 }
 
 static int arizona_ldo1_common_init(struct platform_device *pdev,
diff --git a/drivers/regulator/arizona-micsupp.c b/drivers/regulator/arizona-micsupp.c
index a887b899cf6c..49717c1348ee 100644
--- a/drivers/regulator/arizona-micsupp.c
+++ b/drivers/regulator/arizona-micsupp.c
@@ -222,26 +222,21 @@ static void arizona_micsupp_of_get_pdata(struct regulator_config *config,
 					 const struct regulator_desc *desc)
 {
 	struct arizona_micsupp *micsupp = config->driver_data;
-	struct device_node *parent_np, *np;
+	struct device_node *np;
 	struct regulator_init_data *init_data;
 
-	parent_np = dev_of_node(config->dev);
-	if (!parent_np)
+	np = dev_of_node(config->dev);
+	if (!np)
 		return;
 
-	np = of_get_child_by_name(parent_np, "micvdd");
+	config->of_node = of_get_child_by_name(np, "micvdd");
 
-	if (np) {
-		config->of_node = np;
-
-		init_data = of_get_regulator_init_data(config->dev, np, desc);
-
-		if (init_data) {
-			init_data->consumer_supplies = &micsupp->supply;
-			init_data->num_consumer_supplies = 1;
-
-			config->init_data = init_data;
-		}
+	init_data = of_get_regulator_init_data(config->dev, config->of_node,
+					       desc);
+	if (init_data) {
+		init_data->consumer_supplies = &micsupp->supply;
+		init_data->num_consumer_supplies = 1;
+		config->init_data = init_data;
 	}
 }
 

-- 
2.56.1.911.g883d8bcb20-goog

