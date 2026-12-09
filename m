Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852174;
	b=WqH3fUmS8ijhgZ3Sx0RArqtIARzfPdcelmRG8DLg8R/CrC1qrwDDe0cRiFu1TK1bg/t4
	 VCdyZEJIPc4AJBfMuw1PcYaVU3iz66TigTnQuZq0kcF+wPyH1MAr1FMrll6I/mTtoDjjN
	 /KeC8iJSl805QHaUsE4SpVvJ46BaXufj47g3/U0bmjOOnDv+02dR402rQ0jqaG9XHiZAG
	 zAsDqD1L2f6AOoSbgOlJO5WWMiwYzz1Ys4HeNJFtSNXg38NPqyaNNnCkHTn4jx1CmApSS
	 KU3kkqnkzsbq4V8Qmxq/aP9wftF8CLo8ph18RJt6S4zYbgwEeiqXkIrtbxrHmaQ8UKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T0PuXkNHyekO6fTWiVDiJDBq14rBwxnpQlCQXmveGhw=;
	b=2izSJ5BbkcAT0uY7lSQT4glrZtjFPmOA9KTTZzAbZQQVN8y/p7+kUcZ39zWTfI8543ft
	 SHdzm5XrSMd8NBWpnc9oMW7vLOaE8TXbV4kfpUcoaaD7jkrpsxxPRWQw1iqA/7nouzURB
	 UT3Gbb/hYjbwR+Qn8U6brYc90bRoEyo3JEYJkjaun+ZD+j63mN0/3+Rx+R1rZdj+A98Y6
	 ZFyQMAvi8vXnaSk2bSVUMya/gu4qgkTUGmzMt28I0bddKtgGxPs4mHBIu/WoaLTz/xmy8
	 nZ6zpRmJGxYgSQ8dEYSrzk3/whqQuQ3kDalMroxUzUsziKmdABDYVIHVhOhAylXockQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckzgkLta;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAFA606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAFA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckzgkLta
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1957243a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852172; x=1797456972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0PuXkNHyekO6fTWiVDiJDBq14rBwxnpQlCQXmveGhw=;
        b=ckzgkLtaEjL1q6NGXoJswJbPYQYCcNPF3xcuoasyRp8HbqX7gI3W9s/CZigRiQNX7W
         u9yRoZWo3W2MT+gM7QCyzo2etTGerhOSQCr4Chjb2nbic/q1DTCNoSOweii3eJF/9rI/
         0GKzr+iw0/FNg1Z7zNjEVnjSb2MbcYB+/0wNO9z8E5g99rYxZ/iTtJC1kR8yXI92oFq2
         ed7RruL6vfslwmc4Q7lXoHZ30us1RT0xEqMKHmbcoU40ld9YJqCYLA5DU24e6ePrrciN
         RhGrfqwzwO2f9LJ/xva9bk5Dsf0SCZuRo52miOIVPI2JlvD9vJFzzP6BWXTonvNG/Lvy
         fddQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852172; x=1797456972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0PuXkNHyekO6fTWiVDiJDBq14rBwxnpQlCQXmveGhw=;
        b=GpTIYAHtpdOvqY/kvP7j9n5f+POk5y4o9ms07+LrFnhMFya5dhcCV+7qzlOGnDir9X
         AWkclzCmglifIAIDFztI3wpezNlKTmyo5uzPmkSIt4tBK1dZ/T8uqKugon0O8uE9FAgi
         bD8RsKM5SJ1pRUePgPlmVBpXbefGH6msjQ1P4MFlW48j10r2DPDbufzD3qh+zyQCeGIc
         Vjn8wPuUSm4wZ4Kd1ZvXTKRJYFTy5oAvtG1bl8q92w+yizAgKGU514ulMqhKVZbuufiA
         Id53eEN/r7zvkyM4jXL7adlctWBduFHpe9xsZpakPo/0HhHjOshAPDwiCxzesMKhCKfZ
         JCNw==
X-Forwarded-Encrypted: i=1; AL+hErGxf54uOBtPJXMuuCrUVmGcV7Lenoq6TwbL34MTd+AUze/7R/zR0pS/0CpiUUlcbF1yqMU+NzatyAWVIlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPvpJAi71BrTZDx+yKR6MJSnO5ViT44b6sBmkavCsQ4CN/lHM2
	i//0P58q/efgnrXtLfqzGmqIL6xgOFFzMIL0dZwwqL9K5gtRjdYzLU79
X-Gm-Gg: AZFdTZdQYJe97sowOhmwxUYarCJ7hzYbn2+36iVr62X84jhIicnf1KYyULGc56eAqi5
	bJP8Tuuqm7HBh2+g2z1vTyMyRi5ae+u6LXP55Hwy+A08RgPlq0XzetFLlfqdm93jo9lMaUrs9ze
	m4zTiZd4erSqvwQI0d7ma3whoi5X+yK4Wsn3geo3Trly7u2CbsTIXcqlkWZg2TFgpdBKim657W3
	ewZ5W/90YhD1Smbu48wSD5A5pJFYIBA7wd+0lEzfDrnaK2YEDB0dGR/njJPO5b9QxYltwI2mAT4
	cu/rNI+/YC2kmGblR0hbJ3gh3mL8TE/ocDzNnln9HczKLWKc2yoGMgTlNOm7CXcD2ObEDmIg24Q
	BtYunZUOL34DIpqOk+fl7ExH9lAjLtB0RHjXtLBebnWU4cEWIt2veUc8tgIKq5CBOir4dEF683+
	rUbabOhdY8SxByb5oueVU1ThzJkGfl7IKaeqlaNtaNrz/j1WXUkdKUfzzkjMYTpF/lMgyPQuX1j
	MOCWzNqfUwqR+D9eWnA9snJTKjxtmo8wgA9/M0u/ICmlBV0BDj8/TWUKHyxwRtoDDdXjj21UzpD
	RigGyqVogyInlt547CmUEsJ66Tdn
X-Received: by 2002:a17:907:c23:b0:c55:9bbe:99d8 with SMTP id a640c23a62f3a-c559bbe9b4fmr240517366b.37.1796852171608;
        Wed, 09 Dec 2026 13:36:11 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm112087666b.74.2026.12.09.13.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:36:11 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
Date: Wed,  9 Dec 2026 22:35:39 +0100
Message-ID: <20261209213540.409737-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209213540.409737-1-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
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

The BCM53134 IMP port can run 2.5G SGMII, e.g. to a BCM6755 SoC.
Advertise 2500base-x for it and force the 2000M speed bit like the
vendor driver does.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 4ba1b0dab1d1..5344071b2e2a 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1457,6 +1457,7 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 		reg &= ~speed2000;
 
 	switch (speed) {
+	case SPEED_2500:
 	case 2000:
 		if (is5301x(dev) || is58xx(dev))
 			reg |= speed2000;
@@ -1635,6 +1636,13 @@ static void b53_phylink_get_caps(struct dsa_switch *ds, int port,
 	if (!(is5325(dev) || is5365(dev)))
 		config->mac_capabilities |= MAC_1000;
 
+	/* BCM53134 IMP port: 2.5G SGMII to the SoC */
+	if (dev->chip_id == BCM53134_DEVICE_ID && port == B53_CPU_PORT) {
+		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
+			  config->supported_interfaces);
+		config->mac_capabilities |= MAC_2500FD;
+	}
+
 	/* Get the implementation specific capabilities */
 	if (dev->ops->phylink_get_caps)
 		dev->ops->phylink_get_caps(dev, port, config);
-- 
2.56.1

