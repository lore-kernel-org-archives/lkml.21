Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681649;
	b=y9BXFyD280X9tvj+5ayQs2O9J4lHjpupvxKyNAkgZVqv2a/1kPi8tBp0soj0AQhBJMsw
	 nK/cK3PDxIKlVryxutxuacFDpTA6U2E4wWJbFtlmWiVR8l6lu7mbTnuNQUAm2AxzPZ/k5
	 Lb73P/YJ0Ea0ZLi671qMed5alI2c+gCkKC2xNONEACkQzq1ih1nj93SzFLL74WcrU9H+U
	 VCvKVykxCFVFtzCmQMHTC6IoRGrb/eygbHDYV91nI+Hfl8YsrJ9frZafk7jHmmTmdKAwL
	 VSUypySS2skLFwfQ+KGMB7wo47A5PVnZmKnBVkvMgKaiLVxG3kv/4FamFctTuSq727g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i8eDEF+spYlSJuWYUpgrqblIVp8b9jT4WecyQVgp37Y=;
	b=rDkkwacikYLF4u7O77CB+nL5SQ90ftzLvlRU2I+g8llY2f1hJCckfGsfnWjJsDXbwT05
	 9tdkJLgXdjYVHOsEc0qEzjJKUDbhRiny0kctPqm80U3g1SaxwoG8W9QH1fZAsyAZjrEpZ
	 +MZlsxvRjwG0oeZa7P1DM4HHSdH/4AaUNqHQ4rjSo1nzBH5zclql87HnqYKt6HNiYcjA0
	 NKkPxkNIpWBqxZ8pOwZFiLpPNIrTcsLmJuR+rTWSOxcTQ8iRiRhXL2xFnzEi+Rb4nyRQy
	 3jGvIY0n2RJHIgkRb2WMVNEELvlkhDKO0z3iczshQokplXpr8dOJ+tj6ft9Y2XMN0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdFjEO0c;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CCD606A6BC
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00CCD606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdFjEO0c
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso34872395e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681647; x=1797286447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i8eDEF+spYlSJuWYUpgrqblIVp8b9jT4WecyQVgp37Y=;
        b=GdFjEO0cZ8JOnaJgy6Jcf/XM27rLZkJnWm2VcA/XItZjxg9ip03tenf4BsyuftdWei
         kmCPUE7kMSz7u+ADDW2A7Lov9VCmgk64xnwTzxyCEkKytMRJAqk49YaF7SYE4ViDw5q0
         k4SH/cpmb3BJ3L9F0lJYOUIBPiP2ZYFR2KmvxpWDjzZiBoGWMrmtYEy7iSghJVvBjyoR
         Y/4xhX5MaamDhFoeMY+jgL7SBwmP6MmGo7OYFLc8MvsWjyIMa2+evefE62VpKqVWo/8E
         nnjpOiBmRureCHgU+Emky1uneMY9x1u6HBEOwH8mdc++uJO/ErHTzxzWk6rf08+0/C92
         TwgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681647; x=1797286447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i8eDEF+spYlSJuWYUpgrqblIVp8b9jT4WecyQVgp37Y=;
        b=qjjWnXW704enO8q2qEURwJoEiVwOnu6MxmSFHDels5fp8a6VozpSTaL9f1noAZTTpk
         CxSHxgxFQWn1TKUvyTlzhpjrYBU9CyL/TlAEXvWX0lJlxMQrFgl50YnYnR1E2CHqmBKr
         jHT5/jbFAtJ7YAAgiUkN1F9R0PqsfAJ295pP1wpjHqvFahK7IjrlzN7J5barYN4KlJlY
         49xtKM87RCXxpMtpi5jj9pcFiULOs1jIx3POdSmg5zGSJldO3OAtnjez20Fhqi7Sw3a9
         dSSZUDFAJ6YVWY+DIalRMiFFXusgLfSp29lZlDoWU8eixb8ZoWv9Wh3IRpm8OK/peg+x
         qEjg==
X-Forwarded-Encrypted: i=1; AL+hErHTjvI0sfvwA5sYaTI6LOaT+WYcJM7xe3e3xteKLXv4zJVkZCxxtVDxoFKkd8XkcKyonZ9oM/QKmIKDKY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pZAEz4phaT5kZMyPS8FZ4vC204gqd5BtMoT9f47U7ORsqWzKI
	Rnm1J6OhAcQyo6d0wCQOBIQAmX8/R/W0vc4gHx6keZ5d9um8svRZbGCu
X-Gm-Gg: AZFdTZfJbVyKqfARnBc9W6UBrQDtmaIP0I2TKZjPeSo5xyIbK2+b649j5H7cdwH3ar7
	bKPmNCWTueHsFj4d4HclU7JaN+Zeq/943HL6wrROT+6Mb/pVBSqcYC6Zb/QavPP2wI3wUCZ4AjK
	Uyvrx+BVDM0sVWi7DVZvFmc5PH3P8zLjJUxYNtLrcdEM35FZqPmBp5b7lRgNCJZuyssS4IgpmDe
	IU1FBVWIzLZmyDkaBArOZSRrSYRprd5B6IbYYLLZs+pob6oB6pqYtOcjc2wzhFWTtmLrjQCu+XS
	0a+oaNld8k29N123ZbBogU2kvCU8ap4fJ58Njt0EcHKdP18obh/cX8ZejcMwIPtVzy7OMJYBbgw
	rSslsDBlMCQ+XVa9JwTUl0BjTJA3TqKEyrH6xZaHJfO56BV+BPtZV6IJq5zVAqsbnX0LB+WRax6
	P3WlvTfdb9t/euTluADFR849Svi7py5qMMJTo7vd9yJb4TKndNc1oPVp1YBLMnHmrz76KAOkZPs
	51LBHkMDXQpvZyv5z8jtd97Pfd65QXFBYM9w0Cr543A66E9kJk4GtoYmJPF7DywA7ofbHX2fs6o
	JEsE8fnkO3CHEcClBw3m9vCmgQ==
X-Received: by 2002:a05:600c:6285:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bbeb60138fmr230315995e9.0.1796681647411;
        Mon, 07 Dec 2026 14:14:07 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c13d36sm21957605e9.3.2026.12.07.14.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:07 -0800 (PST)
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
Subject: [PATCH net-next 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
Date: Mon,  7 Dec 2026 23:13:51 +0100
Message-ID: <20261207221352.64396-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 8db025195218..2a18a6393103 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1458,6 +1458,7 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 		reg &= ~speed2000;
 
 	switch (speed) {
+	case SPEED_2500:
 	case 2000:
 		if (is5301x(dev) || is58xx(dev))
 			reg |= speed2000;
@@ -1636,6 +1637,13 @@ static void b53_phylink_get_caps(struct dsa_switch *ds, int port,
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

