Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458746;
	b=KiPMkzl8LpbtRYdmBBKB5Hgqc6ITxR8NS4teHOHkJR0uZX2PZU0sZI+zujhVGT68WqKv
	 tFWeWZGd0DbzT1VQn8iOgUP7btCggYL0njgKVIiul1CUieH8wjOLCC3d0RnUTb39E7Qb0
	 noRRmBz0ThLcQ+3X7vaoymTPBaHWCOsj2zNyVZpRzgQ+rK2fM+6dplQwsoSQM6WIfZ8Yz
	 5vyrSDxU7O7MJo97MV+8IWFp1hVbt9UrbbVWtpGybiIBpC+/fmK3ba1maoiYP0s3QOSXp
	 yAZdXfaHWsU/GVoiHDPhpePnrTgtBVeKvXss+Ki3uQvNL3NAFtz/O2UoWG+6eU4b37A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OcC27m3L3ArPdTB/XiA6Ram+61bR6nIkwDbChOd7DLs=;
	b=dQPjX/HiGslCAT+e5PfYNxh2LuIBmoa/1eh3QesRJNpjKR5BuTxN+YpaPsvg6nG+Jw3H
	 IhkjsVBx5zCqfYIISsIY2qnjVvMGwCkzoOtZLoOAUR1wHTBfeOv9BL63XRQits7DlRdSe
	 Bg5rEb99tYojcOJMRl7ed9XdGuPDwvL+lPJueCQDKkGBiFffBbeQx63d9+vdhB1hMX0wb
	 ZuCvxBZBCWDaNTxMjjN5JBTfWlnm+o2Hx3sTrAaQI6SoufNclXh1TWMBR1O4QF45utYrD
	 BdIxt4FDPqxnJPvSY8+2eucvky8hgvzs0bK5AhwC9vRgbFDiNQjPWlw+IMJb1EI0+cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlSOXrWp;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F710606A6A6
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F710606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlSOXrWp
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55410acdb0so18774366b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458744; x=1798063544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OcC27m3L3ArPdTB/XiA6Ram+61bR6nIkwDbChOd7DLs=;
        b=GlSOXrWpml4X+QEgjq6vB1KZMlaGJMhvWLlhB1lRXBcJrCj6AJRda/XJRzcrOT26hW
         0KhOxrCc8ZXNaJNNN0yfwEPPJE8e2oJ9kX7EQQlzvGKUmY6Hl4lrLK9FjNtr/Zkcsq7F
         dZo1eelcP5HCw0FYlDF8r7hVlW9DtSLWJ4+nCoY2VOmHRvkmkmriN2FSaN4qJgaQ3jnG
         IUyEYpLrykMKbiwLgbLHc0zf5Zr/UQko70Fiu7E8gMW5Fi+7spsJkIof/hsVgkag51uP
         iCpG0maKf+V1lCoHBcxcc69pScTZP4k4WYDkjtb/7hgvf+cwcodEf6NxHQ1dxQIwB0Ih
         eCIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458744; x=1798063544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OcC27m3L3ArPdTB/XiA6Ram+61bR6nIkwDbChOd7DLs=;
        b=uz7VWWnexa08koMXfxQXIRN6JSeQgokdVAjPHSeZXS9v/NhwdUD8xGh9ToVJAgzCVp
         yLjrCOdC9kRUj6OsuKROsL8vuAUdp6oTQSwS163VdR2se4eo3TLYuPrEQLVbikG66nyk
         bQ0ReL3Td2K+oDAyUooYJuHPkcac/+Ol8wrpdTI8PDddE0h4Uj08YCAmffBEpqqLH1OR
         4erW6V2MB/PFkHjIOTwv0DxFa+Tbkycei99DtEwFXBTQOVibahQ4k2uEaVNAbyBGwl80
         ka4W5WZV2sRwWBlpQAHmQzsfcFE85UKkPHetVkYDGu5raUzFtszqjOFQvrNCNBppHWrX
         LWQw==
X-Forwarded-Encrypted: i=1; AL+hErGNmHJ8R24++6xKF2aECMJpNl6QFFoDrMDShBTnq9yReaGNEnGnY78+Xa9b0c8UoMSUQ8cpVgESZ0/OY6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi9IYatiJ8Y0ZNzhnwUOwntn8/fEcE0SHNEEu/Y0jrQZ1q+3Td
	DSP6k43xXzpnrr8Vq0dLLiXxcO89rQ/8RR49bvGonbIhOmQ3yImuaKsI
X-Gm-Gg: AZFdTZdPteZ7FOBNUcnpa9rHMmL6ZOT10gxpLZ5ggqZ0XjPnzklYUqj4fCeo+a5DYkZ
	VPQUSdStU8av2oeSTnMi9l/4qHJrfZvmd9oXgG2RvWCSUButzBerkrJfqBjBuh1q+mMQ84JHvVb
	VbXrWZxWZdNyGlB+y9BDEMYLQgFZS7UucDtLhA98q+3SXRa21Lev3GNHC44pwK6z8qMh3W5BkuK
	DG2t96honKfOgrMUmiZb/K9f4pPGOlH9G8xxpB9b+oEtATrsVJTPM/rX8ot4LksxypdJ7+271TY
	fcxHRouwsNqHE/JjpAh4qmh8Q86Fn/T2VFOBPwe8FdZLOYnVmMU57KRB2X2sIK/4z3sQ9zznzzY
	ZIS1jo0lP5ENfmLPPuGRvePjEOvqRcrCIk2NjA9I3RuJnIMan2BQQycgWcnUEa5yUdTYPHJCJYe
	2krZHYxnuiKvyepODWr3AwS8mZSJDrOr3oL0kM3pL5nbT4KA2tC6MWXqrOzB32HpaMtDN9957xO
	SNDORIi/OBxHXK3QAxJ7zkaVxQdXqeyyJuhLSoIUFfI4Gs+qGHAl9/4Yk6k4+onVjbrg3v+oBO/
	uFRMY4qSKm7c3K6NPKIap2lr5XOjh8vPVVTZMYS40hXGrYy1oBz2d4pfPn9jGHe50nFXGA==
X-Received: by 2002:a17:907:f816:b0:c55:4874:e8e8 with SMTP id a640c23a62f3a-c5674ff9799mr245730566b.9.1797458744341;
        Wed, 16 Dec 2026 14:05:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm117723166b.73.2026.12.16.14.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:43 -0800 (PST)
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
Subject: [PATCH net-next v3 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
Date: Wed, 16 Dec 2026 23:05:35 +0100
Message-ID: <20261216220536.320251-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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

The BCM53134 IMP port can run 2500base-x, e.g. to a BCM6755 SoC.
Advertise it for this port and force the 2000M speed bit for
SPEED_2500 like the vendor driver does.

This SPEED_2500 case is not limited to BCM53134. Before, other chips
printed "unknown speed" for it and left the port as it was.
Northstar and Northstar Plus CPU ports are not affected, they are
forced to 2000 before.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 4ba1b0dab1d1..436a7075a68e 100644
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
 
+	/* BCM53134 IMP port: 2500base-x to the SoC */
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

