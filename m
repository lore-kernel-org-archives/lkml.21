Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077560;
	b=5DFQMNG56qpHoG5qYUHIPQtM+KBS6sIDCnJ1KInakqsG6193+4nURxsOFQCVqMVb77I+
	 rFctGDeIM+4evRER48m0CIe2gULHCylUloQ+Rlyyqwe/FqTW8EAsWbHGyB0YxP4xfVkAB
	 gCix++/j9/JHunIyE8rqvn55BLgdD1s5iFTu0BVGP1YJBVpIzjA+9EcHe8Q8L8NskI7O3
	 Q2bVzqKGrVKU5RpGBXuqHj7G/pfMy0dC7nZ2XnNwo209LfrwVqyKmNX86DhJ3Dv2r7Z4E
	 2XvsdD467IpedhGpZr6QFBsqJEFu4VnBbHeuua5eGQ1ZZX9yhFZ0wB58fazBCVDur6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=INaZXay+RpjsRN5hyuGs/1w6fnwSiZ30Txt3Zuv1pJA=;
	b=ZRfMbPa5M+z3l8FbDc6dO2FqbUvUG2ct3awZxqIElSM/PKSYt31R32kS9DhmBo1Rla7U
	 rw0Hf0aY7eYVo6wabOnciROrPaI8GN1eC+dUzMLxDDZT2G1cZwFxOlpsW2Pu8lEjvyEXO
	 W41pSV85CIzKaZvkiPVTmPe0BxRFXjRV3E+e0g2GJgGxNlS8sS4FfVC5t1AgitUoZuQgd
	 kMDFxosLCE22LEFccN9a5bxdVDDza3EuUxFR8gaRqB9Cre265FUVTu2JXf8BVw9dchGsn
	 NbvLvUvy9WbwV7ZRH1rWF8HAn0K6scyB5xGpJV6yMSEN+2vg8f1/rXIGdkQGOupB0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkqMBtet;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BCC606A339
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BCC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkqMBtet
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso41108f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798077558; x=1798682358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INaZXay+RpjsRN5hyuGs/1w6fnwSiZ30Txt3Zuv1pJA=;
        b=YkqMBtettpXllP10M3YXIPIzpJBNllV60y4CWaR3UaughlTps1lv7tFU3tlUUquWu9
         o0eRsEUPRJ1hibBolLw2Z7ye6TuFV9KzJ6RHxsogJ9jbZIJi3jR6RAh04Mv/8AJBVo7M
         1W+R2xEm3+gbqG8gjbqmxg2do1jXbqdk7Y+H/hDOWL5KOTTL99N05N5hS8TeNyWvcvkK
         njDyBqH17dyRAn4GpDAHr3966sClo3F/biT4A3R9rPdpRd7P1hYebCyxu5d/hE0Hn/xP
         SIBHxoc3vp8wC3viQnUpk7dlDj76fM0noGCuVzEeZYdM5XQ5yDOVwH2f4aXOCsra0yJV
         b9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077558; x=1798682358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=INaZXay+RpjsRN5hyuGs/1w6fnwSiZ30Txt3Zuv1pJA=;
        b=vGT3u5yQqte9hlAHRg7QdGO19cHstiOvT3CXMIfIf98KdzpEspA2uVmZx2pL3NnbdE
         Wj4plYfOVOp4bqM7//HFPjJH92xxGABAX5LYephDmFXCYf6fg1PXd4ydC6/dVABQ/Unq
         2+nmSrKfQLlkDCPS0Lsv2KKzy060s81y2hcMMle5N0oWOfL2ggig7+smof9ubgUD8EvX
         9qyiqJ6xB37bjnDfRBrf3teZ2y5pac8LXKC2p4natkBE5A7vg/W59SCtbmyEobDrhFCS
         GXRgCyoUDnv+12zPIrKRBGM7y1kMCQ4GU4MVROco+OUlC1xC65LnmXI9nz/metUZ4oTq
         H04g==
X-Forwarded-Encrypted: i=1; AL+hErG6UijZUBlC7gBYwomjFW9u7hY6jMU0DmTFYj7qaIYXx92wgzR5E9yZ6mVQTBDP5M6GxuejOpMGpwGHmAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkMEahYAQn7hgHd0FE/FKzIkHIID1TI8ibnwxSfFW9oRmoSdmO
	8ds/USSDc9nQmpXb3xh3Z7IOl6axi+Fd+O8CPew8B4q5BDAH0vOeYMGA
X-Gm-Gg: AZFdTZcJh0D6wJj4qrpnaxrYZS9GHjGVFhcVYBXm7/pxnHxZuX1i54nXMqhi/JVZQ0W
	zAaJvjcdIeg83HCwaiZKMhr7K0aV5xACKEKA4vSDkGrE8ewjnyDbl0R31YgSIb3Qh7zJonQYrls
	R+hUFS03yqDtTei06LN8QMMN9nChBst1mxoR3JKa7XmTXHbaltby0dcOsrys7MEqM/IVxkS2Ida
	u0GbU6DW7Fvtkicy1jtk2co0FSH9wGJB/fwt9I4qh/shjtNhJ+itjlKLl0Vcl02++tFtdE9mxPw
	0kqPex2QK9Xkf1L07lQpTOWQ93mVDkvm77y1+ykeWmCCCiBYeoVRlmKyaD1sb0Q+AibSm3yg0BE
	hyPNhlTaUPW0BeLOxrq5FBw68F9Byt90AC+4h5yNhG4360X7DkrKdlwyCdNLL12fmrclb64/PsD
	6fnRKa9c5EzEM85OeEfnB/AJe1AH8LPOH/LiholJ48Fbi6vwHR1/Ji7kz8O9HftQ421fY15k+Ow
	A/i68gwq1SRNc1dRVn1rC7Tiq7Aq9s58d9sp3f8mdMS7Ct9Zn/+gF8vl2fj8aYAIamBE9UcqrDx
	jBN/+KRkzWUyfHiYlQP6OqRhlRC3JzfvQakh3ai3hGp/yanwZQphLsQFz4KUPjS4LiMQg5u6xzU
	k1B4r5rqOwefo0xbGxLhKLbQ7fw3Qskr0Ysw=
X-Received: by 2002:a05:6000:29da:b0:4f1:4e5f:a525 with SMTP id ffacd0b85a97d-4f14e5fa7ccmr1532241f8f.12.1798077558465;
        Wed, 23 Dec 2026 17:59:18 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm18273532f8f.26.2026.12.23.17.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:59:18 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] platform/x86: x86-android-tablets: Isolate optional GPIO IRQ clients
Date: Thu, 24 Dec 2026 02:59:10 +0100
Message-ID: <20261224015911.1697193-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
References: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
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
index 5cd200489..9f7dc08de 100644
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
index 6e6534f8f..489ba68da 100644
--- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
+++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
@@ -53,6 +53,7 @@ struct x86_i2c_client_info {
 	struct i2c_board_info board_info;
 	char *adapter_path;
 	struct x86_acpi_irq_data irq_data;
+	bool optional_gpio_irq; /* Client driver sets the IRQ trigger. */
 };
 
 struct x86_spi_dev_info {
