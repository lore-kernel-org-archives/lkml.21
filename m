Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914832;
	b=SqeM33cbkDRGQ5xbnAeMZ79WCdKlwX5/KVq6Gp7WaMSbUug5xF6Y+YjcALW098WP8rrc
	 g6gQcXeZ44pmm3ciYIxuE2TRGtQgwitgTvax5uCZQDkx1JHZ5DzUN/w772z4fhcFCA3NE
	 FyNv0nvqRF+UBiddRrVKftxCxGpQzeZQzHjyI2pJhkdkYPDegl4VxMvfJ6u3CDjvxhIGL
	 343HEm6airEFIBWAfBtTIJV0emY4e08skTkIOdO9lK3xnrzQgN4IgS1ZsbQrHqeYfz7KX
	 NnLjTQeeThZJf0WCQIsTz/D1gJbhk7ANs0t+uTI7eXJdlfglXB/3uFy/If5rBlq/dkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
	b=2qoi/i61RPntpmKN7L6QpQEFP6U1/MDs9VoEbN4HOgPxd+enHEIl+j09J+SjXKdbKr9v
	 etW9OfJUB0LIhicPD/iAg/D4N6wyyzAzzRb8P4D6ogYw8qCm8/R/6lbN4quh/sz1/VScy
	 ZKy1582hKJKYd+7VpSTQ2ajKw9T0kJrKWcK1KhKQI1uOuxjeGUCD/69sQDZi7YFRp4NHl
	 6sijUPcORYIcGvE6NM74lIfoaR/71ucHNYF8GzFa35fiKp00CyILPGIx+Ft/LzLHVhY2K
	 jdQlk1aMo339YJSRLQ0X1eM3+ju2IPDKMxs7KBBu9Ejr53ToETB6fCFFADAR7XIsvUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sszo1g2S;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9275360A382D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9275360A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sszo1g2S
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so600483a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914832; x=1797519632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=sszo1g2S/WIoTXxtOF9QT6UiHA+5zXnEhC+W1Dodi7KGB1aFxdIjCEENjzKbmfLJRB
         eu0a9fA+CKVP7/vgBwTvO9Cb+GtdRkXiv+1I4yE+E5OaK4PSasNUrU6bYYXtDggq1DfN
         pvDCpwynuNYicXQvV0kRb6LjOUB0gVSGtSHV4xhMWEYHgvbiGnsxph1LGXRrcHd5/a0w
         mEa20QQkaQd/38NIHVAG8j/yk+ZcapEHpmjYtZUC1n2QtKj+4naU01xl4L/jjrFEa51g
         2BvJNGka98PgAulW/bjH8PlWFhTeumu7lOBJzhOdGVd35jtKUEraaHIytx+3igPlvrKe
         av1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914832; x=1797519632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=NL3g4STUL0XqIBMaNYppNbwiy+nAhmrBiiS3Ya0X+2dHPyT35UJE+VYZJlIrp+d8jg
         ZqU9epEue8p6G7ZUwfJYkhTaEB2bsYdvDBu7w71pyZsVWEsMrTSyGaqX0AIx7CTmeYRZ
         VpOyOfdaweclBu6ObVKrXCMTmc0lmdXO+Sa1aUP0o7bV1ZYdhNmJiyz2uHbhR7IwIa3V
         TfEU0R7iloJz5BpaAZdQ0wfnuPoVYoI6xuUcd93b4NC3v/hkZWICwFEHRifDJIQ9Qwa5
         elqOwVKiHnrHXXtDxE2cP7eDTfkesMToQ6TCJUke+EQgEKVjBGHRBxtniRmKSD+1bKcy
         lb5g==
X-Forwarded-Encrypted: i=1; AL+hErEXEuXUEzNkzBbHbBLh8x3ExrljJqFOvtl7S7EURnQijwjLDBm6tL5VHTMiwZgCbGzYjF85L4H2D0OyuQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQTB/FUXFPhA8hAQ/g8X+M52PZiKgO9QCJ7y0PoxLr5GfQrNpp
	mqX4cjxcjLq/oKD7CZRua3roBlA4egXCoUqctHMZxO3TKGk2E3RqA+Ir
X-Gm-Gg: AZFdTZdx1lCvy5QeTyttxzRH4hqhjndWYLnr0JVttD5v3NAvk3KBS200jh2fM+HX9wo
	kGR1rJ8RDeeKT9fV/xCZd/gOngr7Jp18AbjuGFH36sR7S8+zHpxSK+kD/0A4D7i3od019/0xO8Y
	UTc8tWU/Ef8f8uSOTO4exGpNGfJHPA9liga3IQcasC3ceaCbFi+lDv3I6Dd/sTI9BnsGfsnYJGA
	JbYyxNgEefkSSB5YQx+oKAd4pWeghjjr1smnShVha59P7MtaJM0yWQE5GInp3NVEN8d+Ub7MvZZ
	bQT/K487yX5Y+6t8GzQ4g39woagbgkFY3M8Ru47Dr22l5+TfwB8lC25kwe9O07GU5jUDo00TfOQ
	ZCPj5Vr8nuEKOeVOyVraUOWjHvFcJvlYeTjcrvBuryBok8LwErkdCLGPrYk1C40czkxYqLW61VT
	m2LNRiBbjV+2v7C/cpyYV9VGXMBj2TunyzllFviBh5YwtUbtETvn2oCCRX/BxfssUYUvnrWQ74H
	CJZYP75HeN/39R1Q4LwQN0AkHS+qi0zSQ71cInsTAmS8dOiJsZQL5U0jrNMhcfOfy+wu45SKMUK
	YTfcdfEOPGDHKaD4t1oq2xWCSg0br8OYYdBxdMy6M7APQgSuYmeAapeoQuSJHF6N9tIOuqWwRwj
	tkFrtVxNvkttpmgTjgWkdGf36wCcZMZgbUgRIa5a3
X-Received: by 2002:a17:90b:580f:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b89cf5da2fmr1930291a91.14.1796914831856;
        Thu, 10 Dec 2026 07:00:31 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:31 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 3/8] mfd: bq257xx: Add SC8886S register and type definitions
Date: Thu, 10 Dec 2026 22:59:58 +0800
Message-ID: <20261210150003.853955-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its device type and
the register field definitions shared by the MFD core, charger and
regulator drivers: the 12-bit charge and OTG voltage DACs, the OTG
range-select bit, and the manufacturer/device ID values.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 include/linux/mfd/bq257xx.h | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..3f718c5b90c9 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,32 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* OTG Voltage Control */
+#define SC8886S_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886S_OTG_VOLT_STEP_UV		8000
+#define SC8886S_OTG_VOLT_MIN_UV			3000000
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_OFFSET_UV		1280000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
+/* OTG Voltage Low Range Select */
+#define SC8886S_OTG_RANGE_LOW			BIT(2)
+
+/* Charger Voltage Control */
+#define SC8886S_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886S_VBATREG_STEP_UV			8000
+
+/* ID Information */
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886S_DEV_ID				0x66
+#define SC8886S_MANUFACT_ID_MASK		GENMASK(7, 0)
+#define SC8886S_DEV_ID_MASK			GENMASK(15, 8)
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886S,
 };
 
 struct bq257xx_device {
