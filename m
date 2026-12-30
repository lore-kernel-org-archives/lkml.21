Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619117;
	b=rOaaLQqMxRDdKj6qKduT1mMw9SL+vxKvKqKsiPhHiDQRARcRGju2Yv48J3WdU5xJnLpJ
	 r7JSRXFL4K0cxupnb2jRMHZBVJwxeB/7FyOH8FiKJrlapqNKlrosktt+iuDasoWI+KToz
	 v+43yAlKmqDDIBJPxb2Z0K70M2j5phcFDETRhUhQ2o9iw0rUhRf5OWlpXaGktzGRm81fk
	 pUPAzme1/4KFHhz5nTjiStJ/xz4WjX/U+2vMjCThrh8LKosyNwZq8JlrM6u5r3Ow60jpt
	 4RUzs5SKMFVED9JcMDqeYGQpVJBUOkF9VYMDFuQ12JuJWqN72nm9ecdv7t2OWZaG8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tn+nW7yr6FiA8Wu5KbPM94Mw+wEevrUEAk7sYH/1qlI=;
	b=ZS0sU5U3Mq6gPGOFEopUE8m3qnJBJjGb1p7J5SwrYG4ydbs75vs5bVhDvOMOr6EktQFo
	 gpF+Tg3fjYH72UifBzpbNwBhJgMkGy2U1EdWVmIYKrUC9xfgmwFBoKH5es2mJAIQVvSYa
	 FgM3jf+KHrqjNRfPC02lgQZTMNSIJ5ZNe1+8HLjDKyCahxYvcEAy5YDmPiSN5yJE46I7+
	 iit50+CbIV00DLiO5XccPKL7/ZxJaWsxeweNxDTN0LKFNxj9Jml5QNQ+k7OG7PgD4D4EQ
	 BLjGiviVrxAiW4/ec0GgVGKCCX8Ha8M8aj3+XPHpHZ2aqau44j66SUd38k56fo/qtLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpYBh8u;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE1C606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE1C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpYBh8u
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7309e15a4so57155145ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619116; x=1799223916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tn+nW7yr6FiA8Wu5KbPM94Mw+wEevrUEAk7sYH/1qlI=;
        b=XMpYBh8u5SHHjDzoe1D2KxSSWtvOz5H0JbpZR9cSIII7wfHCI8pfQIRQK6SnidcbWO
         h2ynFHYue9Vf8XZOcocU38U3axu/pUXdDUa3KOCDmf/sag5+JTJQWZR0ntfR1FpMYbtj
         veB/zdFZoA9m4vWLk4zJzTPhJtwiUBi+6u0ttzMaQclDGfR32a3DCImqnIL8yXD/NLVy
         P3Icei5DuphoXRf74lSAHumFybYrqJRDQBAKJXYkNfoy2RKC3u7cIiOovccTShm/FWxS
         Uvb/8N2TpnXNrnP1S/mfgKtZnb3u93wgVQE83Z4hHIp0BKeDMmVO3mZpeWWi6Rbn8R3/
         xPyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619116; x=1799223916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tn+nW7yr6FiA8Wu5KbPM94Mw+wEevrUEAk7sYH/1qlI=;
        b=s1pm8KgqZE+suvwgTreas9US/d5IaTvgCGK14WzYvLg0H6qhLw+rPLPK9rRE0IrDrq
         Iy1mYEMo/IqeOwldTu1kR7G0HFTccDaq4Qu0f4NuE3ATRjwjUIoXh3wDU7Sei9EI5z3B
         GM5B1IQw4QRBZUF98dTujyCM8Lnsyzp6lKK4PkPLrTp0mMSwCXdUR4fB6n+hMRr7GtNh
         fo239/6+/mOmdgxTfVEETidUmX2NJVR6wDtV6zkF71KrdYvwE+bT2k8VKMfTFEqZifJG
         /wfCWz82w1i/WlLYvmrfdLfIIJnZhkH0g35BmHak9PQEqSyVg4p4GaO+GSFZ5RPeDLHa
         kJsA==
X-Forwarded-Encrypted: i=1; AL+hErG87RbjCrAWG7aZjDBZn0f4bJxsv7gS3861Mf+lDQL/l7zjxo2Oq80k5T8db72M5T7qYWFPavCjhD4IfJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwpc36EMPSMcufAPvaJxKWz7dQXwVEiT9szdxXcwguoOst8O9H
	6o604j6/JEt0B+rJBVZPAd+wMx7py3JVrUFh5pOSO2o6dnSa7jeLR+W1
X-Gm-Gg: AZFdTZd4rc83+tfnSB1TjAND5WCkNGQJlttB3/pILOA+RSE5YUzzTJlaLbLMq2JrilJ
	X+DOlohJS9g7MnbdH3Lv3vAvRBCEgmoqp0COTLiao0yfQCwaPXZncyYvLc4iD3PGlxbB2Z12zfG
	NXqBFTYLAQiTz4P0rIHBUWI489SiS408bu/q7L8ZoXukuTYyyTbMVzOpZpeW4EJuEjCCE4dM8K4
	3zTYrQegCD6pf9kJn7wvMZ+fy7/Wm4ieRBpU+m3WSEvQEwRzj3qlFe4cJ+D05iL7KtPWZnT64N/
	q3oRcJEdS1ROVBWW5aW9oZFf+hiXkeK6nZS0rgLd5ixlKZ/nTTHEylCIcUWrLM3q0IefkJ4BUvx
	V0gwEQeJkQaQK7Nwb8/yASY3vaQtQijvHeUUrL0avEYNKJ0bulxuTGPGKth3HG0zanu1MCC1qRV
	/xC5JdjSww6IH1Yf1ka3Td6L0pL7ClC7Y/3I2uwi9ZCTaywA8664Z2oerMtntzhF7Q9U+m1MySv
	Gb4Jtio0N8p/+oZ5Vr4pXs2dYLJ7nVAn0G+F8w6DVtUZAAlEPgkeb3H+70Q1y0G8ebc67pFkWZW
	UQBEhwVylwUaDj9jquWw+u2lCfcIf4S/c04UsrusBuRE0ZRZpiAntnRSsCmVeGy2THJ6ssQK0En
	6kKxVfIlwb3HQj+reE4nASg==
X-Received: by 2002:a17:903:46cf:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f77210dd4emr219653085ad.3.1798619116003;
        Wed, 30 Dec 2026 00:25:16 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:15 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 12/12] iio: gyro: bmg160: support interrupt trigger type and open-drain
Date: Wed, 30 Dec 2026 16:23:33 +0800
Message-ID: <20261230082334.1664618-13-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMG160 interrupt pins support active high or active low polarity and
push-pull or open-drain drive, but the driver ignored the DT trigger type
and always requested a rising edge while leaving the LVL bit at its reset
value.  Boards using active-low or open-drain interrupt lines could
therefore fail to deliver interrupts.

Parse the DT trigger type and drive-open-drain property to configure the
pin and request the matching IRQ flags.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index 8686d748b1e4..ccddd7a29191 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -1058,7 +1058,6 @@ static irqreturn_t bmg160_data_rdy_trig_poll(int irq, void *private)
 		return IRQ_WAKE_THREAD;
 	else
 		return IRQ_HANDLED;
-
 }
 
 static int bmg160_buffer_preenable(struct iio_dev *indio_dev)
@@ -1141,20 +1140,35 @@ static int bmg160_trigger_probe(struct bmg160_data *data, int irq)
 {
 	struct device *dev = regmap_get_device(data->regmap);
 	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	bool irq_active_high, irq_open_drain;
+	unsigned int irq_type;
 	int ret;
 
 	irq = bmg160_get_irq(dev, irq, &data->int_pin);
 	if (irq < 0)
 		return irq;
 
-	ret = bmg160_config_int_pin(data, true, false);
+	irq_open_drain = device_property_read_bool(dev, "drive-open-drain");
+
+	irq_type = irq_get_trigger_type(irq);
+	if (irq_type == IRQF_TRIGGER_FALLING) {
+		irq_active_high = false;
+	} else if (irq_type == IRQF_TRIGGER_RISING) {
+		irq_active_high = true;
+	} else {
+		dev_err(dev, "Invalid interrupt type 0x%x specified\n",
+			irq_type);
+		return -EINVAL;
+	}
+
+	ret = bmg160_config_int_pin(data, irq_active_high, irq_open_drain);
 	if (ret < 0)
 		return ret;
 
 	ret = devm_request_threaded_irq(dev, irq,
 					bmg160_data_rdy_trig_poll,
 					bmg160_event_handler,
-					IRQF_TRIGGER_RISING,
+					irq_type,
 					"bmg160_event",
 					indio_dev);
 	if (ret)
-- 
2.56.1

