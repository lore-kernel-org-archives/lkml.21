Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154984;
	b=4IRcYe7PonQsvLwgZzix4MEzxSst4/OAnRqsd3WE5l0wAPpXzhzr5yzA6N2GjSlt27h5
	 9gnAeKPPtZtSOR+CBRF5sI3OZkNQTNRKu00iw8uxmQdViHcBYTVvSQWnCvaBFqLM3D70d
	 MBhB7gjtYRIqpOqLmNaTLVEBk70M2Akq9GqY4Gi+wmoi+Doc57npk/i/BSh4Ff9p3gC9A
	 lvlVtQ7FYopZtKgzJAha+pQj2eIaph05z9EuFcjoCZdnQ777AOhRIj07Q+u4NQE3FwpTe
	 UIn98sMMveAv3jZhqmAFev+I4Q7+QnJWozm5e9V5XfIWWs23nxV0/iDvrS5vq/NSvFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ctpDxVvWuOMg8DpyrURB7MXsuaXjwK8GogKbeOGiYlU=;
	b=K6/PWQBj9NIBfPge52lYCEeIKHBMxk/kPvTkRnPJ1pKjlIAdDUsDKQRcIl4YWU7gnQ+R
	 A2uQP6a5jC5ZFt6Me343WycDzpZuFcA3mdpjsBgl2sJRSHPT8J7P2kipjlW0DgViCnVQx
	 Zx3j79JaE8rhZOCZoGp0F6ZN8bBr5DLev2L1UEZyYwVorhCbw17MPMAkZkTXOlCE2uexy
	 G/rAfGYVemFNtZmCxRDCQDW/AEQeUFzxhN2jLLKRr1/NQb7MukycuFRX/KeqE7DonUuKJ
	 OS/vhiHUFkxOGIGmmoh/0Lnvvr5t8/7GxwC00WHazPKR7Xh+TbelEuyd8GqDMc6QIoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U0UD2Th/";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52913606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52913606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0UD2Th/
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2488735f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154983; x=1798759783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ctpDxVvWuOMg8DpyrURB7MXsuaXjwK8GogKbeOGiYlU=;
        b=U0UD2Th/j2psZ7niaWzS65W0aX893LFvgW/42qvJby58ilRV2kjgWAL1HmPDRxdXAX
         yrWuuriAN2y4Dln2pZvrKmVMxufVo9yZu0qkfqzBujyC9l6i1RPdXj0PD8mUNl36TnOK
         3wKVeVf8q4cayiuK2vJPU9clEoslvF6KyXkYNkYOpCi3qyPmtiuft9YFKNCS5xtm8OVs
         uym1eW+UkocMtgKXuD2qiFw8B5enZBNPoTh6Sr3dXEeC2WTaYk18Rt4JaFCphd4EUGPc
         k7ekzKbVEQBKgpL4HpEuF6qOK84J5XWQ/lVp+fNfmIqG0ghmBSJrMZXoesB4Fmz3gKxT
         CD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154983; x=1798759783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ctpDxVvWuOMg8DpyrURB7MXsuaXjwK8GogKbeOGiYlU=;
        b=Rl6Yqc/r4rAzCVe8Ax8kULaUMGe9sHU6y3L2XVFtbTPqH5y3OFj55DGCJo7lYsoLoV
         Wxy0YjM8r842coQ7qj5MWVl3ZA4nUEUonrxtHIb9tvMYR4thdbuYgaozv3jRk5ZVro+C
         WETvL6qLA3x2ysAZpUcNTOLv76yGBC0jd7ikgVWE1RgeIUxS82vHHnBcf6N48GleIeQd
         rZ4/CqZxzy/W2ph3nbdK9bOqzjuj3c72DRk9LynOPFCevJUABSe17okv+6k5g4I9Jp16
         +znuNZyYAFfRQKJ5x/8E0VsCF8Rs797/x/5yJbgdUYn73y10b1yMoFx3hJIpdj5F1i5U
         SNTw==
X-Forwarded-Encrypted: i=1; AL+hErGQwDEw3y8wjpY+CiicpxBdwBSfxm49BhSWzQoyd8fmC5wXzFHlFVdUJQFUoDW3+W8awwYdJKGiFcd6FjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9jkBTVnCMMRZbuFmRKYhFYYSkZJVZxi8PFOozF9vnOrWznSil
	B+mOh2GAVYvABYWvDqsophsNNvAfWoOXi2k0+GgYl8eplAXPTxUIm3YR
X-Gm-Gg: AZFdTZez6e+PlJky4QvZpHIg8cbAOv7mUb0Rrzro56mh+ohM3Mqj5w7+ior399nuE5D
	bSJLH1ZV8mdVT8AP/YVXYOhLltTJuurth3uf3RIK0PEfFOx/UvfKUvFCNG5CbvGuz7x1PkShwhw
	ofGNiXgTGTLXssdC3Oq2KysSpMbehrgZyYWxRdp9ggMiC5JgWDUBncjUvwt+53A1UCC0G2JdrP+
	+6tPz/hEzsW2uBrxCa84cxoA9J6fnajCm9YhbqRz827agpCe8tfrbbXwmPW7dCZt/6ucEkrbkl5
	830mTXS8FibGZ7CWWydjo9JPeccSKRhiZf5R2goGepz7S3K9JZ2QXelfaF72SYytm22FU/zg1Ex
	/Z/Cb5X40VF+aUrX8ECCl+P22PKq/D4i/RvBgew79b94TPrTsMkAAbMaNUPiuRY4TOTTw9sHjgj
	2C/EGhx7UAPlUuy/Mjzrn95L+hQlSBaBHd8L9QrKALIJuQI71BMAlIqUUaFS+SIaKWj+awHwCf8
	X9013S36s5WGVynYklPxyvej8/YkumzlB8EE497kLaikhicZaUnt+p7yjBhV8ZUg3cIIT4OCE03
	0RtSlf9pCFfX/18agAE2NA4tbQgDWadwBTAlXF3xhuTuf+vcB8RvLV6WE9Oeyi7EYYxd+xTiWY4
	S2EweCGOrw0PC+xezPGm+drzZ43OO0ZxVIaU=
X-Received: by 2002:a05:6000:615:b0:4ef:920d:4d5b with SMTP id ffacd0b85a97d-4f0066a8a95mr17716465f8f.32.1798154982620;
        Thu, 24 Dec 2026 15:29:42 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm24695550f8f.34.2026.12.24.15.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:41 -0800 (PST)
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
Subject: [PATCH v7 1/3] platform/x86: x86-android-tablets: Isolate optional GPIO IRQ clients
Date: Fri, 25 Dec 2026 00:29:33 +0100
Message-ID: <20261224232935.572695-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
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
index 5cd200489ee2f..9f7dc08de5bed 100644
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
index 6e6534f8fa6cb..489ba68da88fa 100644
--- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
+++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
@@ -53,6 +53,7 @@ struct x86_i2c_client_info {
 	struct i2c_board_info board_info;
 	char *adapter_path;
 	struct x86_acpi_irq_data irq_data;
+	bool optional_gpio_irq; /* Client driver sets the IRQ trigger. */
 };
 
 struct x86_spi_dev_info {
