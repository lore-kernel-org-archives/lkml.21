Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148065;
	b=5VLc73J+B32fLVGsA05/ZT/Lm2/LQpxdFlCb6IYf6bPbpjugxenHMtS3dOFbQ6WkgaOM
	 TkJ9jxjhlTwjp/sCw50KHyt6SvkKO3C0TebBvHbBfLfPtb38GSgCmCrQGSKUGRCB//Io8
	 +AzB56oi8suk1r4ixQ+u6YQogYJsoqK4gUwaOCqPl9+oUj0YKp96oCNsFoDzM6a7E8QBc
	 YluabZA36lmfCm9pr/MDCIsl8N3x6A9MA0XY2qtG5b7oecU4uMcDipqH0AnenkV/oM7DP
	 8GbRKPof8Xj8nkDuTW4AXHZjc6fUsccbzQz5WrL8M2R1bctqzxq9kEkAIbJdKL0PtYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yENSqWIkoS4qGs9vtfz2kmvIL1J3umGelvoekbvYr3o=;
	b=H7hY4ApPPKI8RJiNIW7dXFsB00jyjFPYTGEl2bBvSnGcVL8iQ35AS0/lAhCBWja0lDUy
	 OvddkOPbYWPfOKrXDOCu8IThPlweNWAbYME11IRTaNWhJ+Sg9jLe8+o8xg3yytHVR1Y1n
	 kAayhmz+bZNeYZYEHQcvDfVm9nTpOIpEWve0ZsehzOIe/w9kW6X/EcC2ysiXYsVa+YUHt
	 fGhXVtwoToseTXanxFN7c12UXxSQ2bxELzHjXdqwDL9dVwBubqUqealSLeTk+MFB8mwk5
	 9XYRZsQOzXZFlrTEuFo0cY1a0Neked/4rXhum1dJgg7LeZovc9onvo1FlcKqdYpbsNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqlykiWq;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681CD606A696
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 681CD606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqlykiWq
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f1540b4945so255522f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148062; x=1798752862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yENSqWIkoS4qGs9vtfz2kmvIL1J3umGelvoekbvYr3o=;
        b=gqlykiWq54o+q41UCDy42EerpC3b2a7+3DDOj7GMj5T+aymxDBVo/H0ORvjyFrUBvn
         Q4/xCGGURuzTjNyNXd2YmFiOmJfUnT6Q07XgkztGJZzABYY+lY7MNDPiT13Sw7PbzsyE
         kh1vqQ+jEUv6x0cC6Mil6JF6Mcl3y+AOzP6YQzezlmoqetQNt8XSOZYxaqDzAFub0QPz
         bxdJEchAHQ7lw8gjQ9Hv37WbVkkfwNQGxQWj8gpUK1bVSqsAK/PWId5Zpoi+Qk9Cw9Zs
         /lXBkIz/svyLw7M0DCL/Yu+KoG8rU43+vvSuYBCmwly/YMqvCY0VfENUzILZh5XEb4f+
         Wg+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148062; x=1798752862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yENSqWIkoS4qGs9vtfz2kmvIL1J3umGelvoekbvYr3o=;
        b=lrnJQf3HP8lrmHRlaU2U5KBnKUnvFazDmCT/mmcz62F5BK33tcuJLo9+cX/XLGPhH0
         MYqRxEkpxVDambIZW1W/RQjfkfXqLMTY410K3zpd2fp8t9K1akm1AKycDK+f2PA6QSV8
         EA2C4QRqG2TKGaiKtnPOx/BNbfpD5qt95sWrVilmpCGp951D0NpVw5Sn97Rmoer24MmY
         cbuzQlmXD56I/uvx9EmVFmHjhX77ij3QOFMrf8NWmk9XJJlkF2jFaInHM/fhgkNkFFYc
         XAKLyoLuJusLWQrhh+n91FGFRRDLBK9Kobwas0LnpR9l5M9maN1Vuc7HFhbmmTJouybi
         fpwQ==
X-Forwarded-Encrypted: i=1; AL+hErFAtqRyCL4ZuZIvLmxl1NXsBYYcg1J47sBH7ehjZEt/Cr6DYo6xY6A4nfuJivschL+Wr2zbG4YjnA7HZ3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/yhhHzBatoFwRiZma/Trqpk90X+dTdAH27uou5497hJSxsk8L
	xsEdNnrZdA29fW9SSpdgX0by55nTFZVS/dEiKPgzHk2KGvk+9doUfmw1
X-Gm-Gg: AZFdTZe5AFxo/QmSSe/QtfUrVEQbYk56IGejm3N4IBS0X6JrCw8e6MAxRoHEkmbFFyg
	vV4qsDK7mS2r4d77s8YjuKramJBP6jPRU7CeYKYUDHKOpNTbslB0ipptsNILyIFUMxT3mUAbC/4
	4qKlHV1xAwm3DZnIezeenCGgO7mhLO6gmQXn7Sqqug7PZhyEsx0Dc9m2F/KAIrK0wJKQrmBaix9
	3BytsNu+O20j07byD2xGdItxZYzbto0GeDXkJ6p5arUUMg7+08o1P8Msgmoz1DkLu6lePfgjPyT
	p72O+2UUBc1CLiIgjjSTD70/B4m6xG9PNyaV0fMmwr1x5v5VzICF3M6dlbmsz1AUvwyxm4A87rs
	iGM+hL+ey+XcHEeWWmnZF7V0k9eoLqzGQYdmtjjDHQNMa8D6W3Aqruoc1gJLc6G5D3Un7h0j5/g
	NIEOUYNxfWQTYQuqMs7xx2qazy7ACEmnS5Xh7YkxYNmOlqhhGVRvy9MCQE+bJlD0E1p4eS3xq7N
	4uYWJObdRAx4ycfNfBQ0+dkPM157wzkzBTzc/oOpjUTvgyHTg/qUkZKyjC/UhW2xtn5rTOaqM0w
	XOV3yAKz/uU9WUcq9jDPfScJCLP9Zjf8bI+O0BuaEWaAFqokYDegWNj87aj6Wsl/WaqpI1BG+ej
	amN5nDMwTIMg3YBLkFKYO/85XDmTw1daNYiomsOKLB3uKXtAI+JGfYEyQ
X-Received: by 2002:a05:6000:41de:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4effb7b554dmr19762517f8f.3.1798148061751;
        Thu, 24 Dec 2026 13:34:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm22703787f8f.48.2026.12.24.13.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:21 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] platform/x86: x86-android-tablets: Isolate optional GPIO IRQ clients
Date: Thu, 24 Dec 2026 22:34:11 +0100
Message-ID: <20261224213413.404893-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
References: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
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

A failure to instantiate an additional peripheral currently tears
down working clients as well. This one-shot platform probe cannot
retry deferred GPIO dependencies. Let boards mark a GPIO interrupt
client as optional if its driver sets the IRQ trigger on request.
Release its GPIO on failure, including failure to map the IRQ,
and clear the failed slot. Avoid changing the trigger before the
client is registered.

The Yoga Book needs this for its headset detector, which depends
on a GPIO controller unrelated to its existing fuel gauge.

Sashiko highlighted the failure path. OpenAI Codex assisted
with implementation, testing and the commit message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/core.c   | 32 +++++++++++++++++--
 .../x86-android-tablets/x86-android-tablets.h |  1 +
 2 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index 5cd200489ee..9f7dc08de5b 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -203,13 +203,29 @@ get_i2c_adap_by_pci_parent(const struct x86_i2c_client_info *client_info)
 }
 
 static __init int x86_instantiate_i2c_client(const struct x86_dev_info *dev_info,
-					     int idx)
+					     int idx, struct gpio_desc **gpio)
 {
 	const struct x86_i2c_client_info *client_info = &dev_info->i2c_client_info[idx];
 	struct i2c_board_info board_info = client_info->board_info;
 	struct i2c_adapter *adap;
 
-	board_info.irq = x86_acpi_irq_helper_get(&client_info->irq_data);
+	if (client_info->optional_gpio_irq) {
+		const struct x86_acpi_irq_data *irq = &client_info->irq_data;
+		int ret;
+
+		if (irq->type != X86_ACPI_IRQ_TYPE_GPIOINT)
+			return -EINVAL;
+
+		/* Leave trigger configuration to the requesting driver. */
+		ret = x86_android_tablet_get_gpiod(irq->chip, irq->index, irq->con_id,
+						   false, GPIOD_ASIS, gpio);
+		if (ret)
+			return ret;
+
+		board_info.irq = gpiod_to_irq(*gpio);
+	} else {
+		board_info.irq = x86_acpi_irq_helper_get(&client_info->irq_data);
+	}
 	if (board_info.irq < 0)
 		return board_info.irq;
 
@@ -543,7 +559,17 @@ static __init int x86_android_tablet_probe(struct platform_device *pdev)
 
 	i2c_client_count = dev_info->i2c_client_count;
 	for (i = 0; i < i2c_client_count; i++) {
-		ret = x86_instantiate_i2c_client(dev_info, i);
+		struct gpio_desc *gpio = NULL;
+
+		ret = x86_instantiate_i2c_client(dev_info, i, &gpio);
+		if (ret < 0 && dev_info->i2c_client_info[i].optional_gpio_irq) {
+			dev_warn(&pdev->dev, "skipping optional I2C client %s: %pe\n",
+				 dev_info->i2c_client_info[i].board_info.type, ERR_PTR(ret));
+			if (gpio)
+				devm_gpiod_put(&pdev->dev, gpio);
+			i2c_clients[i] = NULL;
+			continue;
+		}
 		if (ret < 0) {
 			x86_android_tablet_remove(pdev);
 			return ret;
diff --git a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
index 6e6534f8fa6..489ba68da88 100644
--- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
+++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
@@ -53,6 +53,7 @@ struct x86_i2c_client_info {
 	struct i2c_board_info board_info;
 	char *adapter_path;
 	struct x86_acpi_irq_data irq_data;
+	bool optional_gpio_irq; /* Client driver sets the IRQ trigger. */
 };
 
 struct x86_spi_dev_info {
