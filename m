Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398764;
	b=Txv8sHVUHWQ3cLSXQdxBW6IEjq29OO/EqkDKtDboPjwSL7CPZnc7pbUaQF80bK4fSYYe
	 mGT1vbPS6d01w3lOzKZYXy1ly1sFiK9N1cEhEqzq8fL4eHKub8GzrTiHSnPU6H/egIpjE
	 p39dmVMLMim//ZPKlfcjqFuzMGImk9jN2po4MFW/u6sHGZFBuHlQARjugM5MLTq/Q21u7
	 iB3e4PYGrISwCxr6yi/iRKhNiackrq6iNqnifyfLvlt01zHHoHIC+PUesbc6PA9xmCtif
	 ytAtczWdUqJUjlT1J/+EE7Pi2+JlXlXJAY2yaSQiqnfGQonGMsnYmHPzYQ9E6DINQdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qE4UcDfJRWlKgXajJ+IHdj712XfCI+hL1bf/zEb9nek=;
	b=YWjiSO5GTgArGStWGQzUIG9Bm2TVn7UQHQ8UPUjPW//gkqOwRg/pOAHOG5nCvVSMefJi
	 Z2CKqMqCzdv2YL9e0Ng4r1fM6TYCWds/yrYj1xRqvE6e14pS/oDCvfOTTBu/ZP2KKhlqF
	 nE0wzvGS4kgg5l+SKhIteti3HYSRuQJNu0mUydiaiPxxCoGGOojENpS4RBTAu6BvOoPzv
	 BR77CK4m1KWdAMvWFRZlxNYc8a0waP4Hf6/l5gHTft3UoJEoLXbHjxNMh6KeWbLNVJhe3
	 +IGa2+36Xq8dO/RQBSSe8x39NRaF76QcAN09+bO1XdRHsvY3f2Mu1k6VEaykBeaOhnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1k89wWJ;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B56606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B56606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1k89wWJ
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8643d4fae53so648638a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398763; x=1798003563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qE4UcDfJRWlKgXajJ+IHdj712XfCI+hL1bf/zEb9nek=;
        b=w1k89wWJr5iUNRlIVJFH1Eeq/VA4fLbEGHTybUC/Bx9YwAKrh4pjxawdj7glvZstFV
         +Y7u37IxXfon/p/J2YdRI7wxkdQNPkkH/vv6IPpl6FF3APAONJ4YG7Msu15w5IlpzttJ
         KC09PzgZm28Ot9qIO4izrKR0bc3UulgrbKGfRtVoLUnDBQNcpRJfE+xJgYCky0p9Yijq
         jOY9ICOed+y96vZX841SE971GGcPDfrJ25v5eVHRoHOs741xAiV7SN1ozvYEMPZV52IM
         OttUa8Sdg5Y3v2F1uaANHYMTfhWByVKasA3OyScJoUIibsnntaZDtTnA7IjUtdF9b3Nk
         x+QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398763; x=1798003563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qE4UcDfJRWlKgXajJ+IHdj712XfCI+hL1bf/zEb9nek=;
        b=PvfNBmoUh5lWiwTyTp3WCkDbHPU9R1Ub+jtwvNafiv49A7it6jh5D3eqyp+JinKV6f
         XMgvrxAJ9ounE1ZWgwAp0paP1JATTTJBdoPJw4wXPKTCcZ1tO9NgxtO3sIZJ/KeCbTnF
         qDeKg5Ex9T1ujTulsms/xIdNJzLR1q5TTFqBEhvxhUHTp+bxpOEqu/WqgtDmvg11eYwh
         4j9V4Rx45Mwp73g4MbMe49Wva6M5g8/mtXZkcoZCB9zaLAdZuJETiN6dCwIUoYA+Pafw
         HL8mbBJH8ULzeq/R3wcEFEeJT+0QIQQTZJ73su94J7RU/F76sLeDSxLDdxjLSb7k5H4c
         L9DA==
X-Forwarded-Encrypted: i=1; AL+hErFxaMSchd7XS5KJBtUaG0UVaQ+6k/qVUAiXTMdIKceLzpDge3GImR+5MyIRIWKYuL5C69SNL440UGl/TIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uELuwOoGo/cNK2LZSO0haGRT8j7sjtbj7UKShih4NLzFFkrZbFM
	iwM0ZG4SndhhZfA2Xd5QndXbxTeT6NMBruVDt0GfA54ygrhYd1Q6BgeG
X-Gm-Gg: AZFdTZdGIxhnJloHneh6JIZxWrV6H0oL3Qu/MMsbCkA6yVxWw7s0Z59vnc5XyNJ1u44
	x+uZnskw6+dxReQLEuIKzzmfNj3UofUtTEoL/oRF0Uo3JJj1Z5s6WbE7kmgtik0YCCwVNHRxnYm
	+/4mtpc2I1aa6niUaQov3nQzP0CTf//9w3fFTIsPjH48t+WLqxOX6shxc/9AytlszZhoO+DyfAH
	PPdgI2Lsvr5nEGGzaIQRMHB3eWAMdNhDQ9jJpy9h/vQSEkrE9sAk2aWNwF8RE7oIhZDz9z3gSM2
	kgODw/lmjEVAUOHMddewICeDV5dsluQHKLw8V2WkAyGHNhaO1jRIzUi5i6qy9p7JrlNUhn0Ycm0
	a9odFRFiDxaiskzI8AkgFZl1Fyz7yb1YfLtjU7wusOHHqtg7hQpsHCwBqmxDAVJa4NGObhlh6EV
	boy2RlLIgOx1RMYebOlZbcqyCGn2R2JKh6Fil1Nub+6ht1qFMzh92QiwKgHiWXoMBRR+VnjNagQ
	ooaDIk+Y7RmBXK7Z3QJxolMhM0JG1Cy9JNxKJkNgjHTNnhqX0DjTtBdUPI1IA82AoL2gaEZG7pK
	0bHTDXBUeuGEUMHmTXyej8sjnWUzlnDJOAeqsq66v0NSYVbwqGWw37alA2y6pUkCPFxEAa+sLfB
	5gk8KpOr1EIUmXXQcGYN9mAIOru/q6u1zWVIuBYg2G7jau6AOqz4Hm0F7d6u17+KPPfflXzat06
	eG8a1BwcJftJceUfBGHE9fEVwzJVkxPMeyDdDY+twpPHF61m8lAL4BceczAaYITzN5rmi98iusl
	h6Y
X-Received: by 2002:a05:6830:270a:b0:864:4466:cd0b with SMTP id 46e09a7af769-8661cc896c6mr865705a34.22.1797398763612;
        Tue, 15 Dec 2026 21:26:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:25:00 -0700
Subject: [PATCH v10 8/9] dmaengine: dw-axi-dmac: require an IRQ before
 registering the controller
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-8-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

If the interrupt controller is not ready, the DMA driver can bind
without an IRQ handler. Clients can then submit transfers but never
receive completion callbacks. platform_irq_count() returns -EPROBE_DEFER
in this case, which skips the IRQ request loop just like a zero count.

Propagate the error so the driver core retries probe when the IRQ
provider is ready. Return -ENXIO if there are no IRQs.

Fixes: e32634f466a9 ("dma: dw-axi-dmac: support per channel interrupt")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 61880143468a..676b6a277600 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1524,6 +1524,10 @@ static int axi_req_irqs(struct platform_device *pdev, struct axi_dma_chip *chip)
 	int irq_count = platform_irq_count(pdev);
 	int ret;
 
+	if (irq_count <= 0)
+		return dev_err_probe(chip->dev, irq_count ?: -ENXIO,
+				     "failed to get controller IRQs\n");
+
 	for (int i = 0; i < irq_count; i++) {
 		chip->irq[i] = platform_get_irq(pdev, i);
 		if (chip->irq[i] < 0)

-- 
2.53.0

