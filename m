Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511139;
	b=MzbcdNiVY3dXLDH1CuhJlMvyQYXHZNot+HyX0DWbLWNPKDnllo/8sGDI8870RCdsrgKB
	 I6Ja+rsDBbbIXFuqPvQ7ApGuyykecr71q9m8RQvBa83uWXmzBjYUOek1e7jAEu6LNguQl
	 meqXX6ED5NQsihwzsMiv8Fb6PtsNb34ZmRq/RQM+Big6v9kZrUP4A+dw1Dtcggl2+2v9x
	 TfzLjYCHMm8kai4zajb907XunFdfzg3xWcuDFZpAVciEHJJo7xg2+k2EGh5Wu4i9uIUj+
	 TEBU5HIJV7cuzX7hgEtKvbHfgVg1T+zerrqxfDPMFGbk13Wy0bXe1L5uYyB0z0ravzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JAukDsm5Wlg9CcpCT44jQGeG/cqWHHZxaKLmTqVzZbY=;
	b=undnEgNFzX1qaTeBgtL4oWlYTd6TH+0ZkxY5zZMMYbCFdgCehxj+FhpIgSbB/ijooqWl
	 sT6qhVf3878y8Y8GGfG2B26LcSZzfGe7XNfx47QPE/BUbgz4hLrXq44FN58J7VuEKytGt
	 TCOTZyPC2glIURZSRDUdh2xz4gyV0cLX/AelEWu3+MwQ8uVRo+kTNK+2HTdJ/E20M9osk
	 qpks0T1D6BMp8rvqPhc3jTsFYUQbVUznXlBIFhKqajE4kFRJAmA82VfowfOa51CuZTC2F
	 I86aNRXsfZuzJiiMtYPgBhkyLq15aNkJImcTwIWmHel3gEzPMVaxaEY9FgLCNKShJOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Lu0Vx8Md;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F98606A337
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F98606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Lu0Vx8Md
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb606491faso11567805e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796511137; x=1797115937; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JAukDsm5Wlg9CcpCT44jQGeG/cqWHHZxaKLmTqVzZbY=;
        b=Lu0Vx8MdHi62uy4SBQVsxsGjUIZd5C8ym6uSE1ZSfHGNBOVgv4EFiMBNdvYaZ3tNPt
         4cVYApbc23DA35Dl3j6ktoM0OYhBQyazr0KzfQuwsXm123g0nrh0Rs5ybZbqWl5g4Evz
         I6zG8b9iLC42Ul/t0wilglZ/+2i7uecOpfLvFWxCbIGtkZ7/lnBUrIyPD48203W06n+R
         Ew2UMhEuHQsxJ1s4nidAy+BEZXUfxTIcWxbDf+ML5xJV+mcGIFYxkLxn9nApIa11xpKH
         wLH12pSvONgMaCAnqFfUn33d7w1qPtnWkCtUw6S1CFnEg7Ps9OK2i8y2QqDFSBs/H082
         OaFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511137; x=1797115937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAukDsm5Wlg9CcpCT44jQGeG/cqWHHZxaKLmTqVzZbY=;
        b=Ydd9zhruquh9qnPPk+U3rChNEe0etLttmHTFAIyNrSeqGs/cuPh8Vu/Oh0sY5zUFXr
         fJXzY2CYBbfZLQtELAUta9w7ST8EzuswLDIwi6J+2NZM18Zek8RSC6TLc7eCMgRzqcWl
         ojKqvq0uUlWcK7LTf94+s9IlPl7S/+6HIHa17aZx63G484hTRutXm13hXAVq/8KZmTRq
         99X4zK3b3qA3yLLIDT+oV504S76Xyd/ir7l6fwPO2JZnGLPOTU+aToZzHuZ2u+o5QU5j
         0eRBHxcYotKH6gFoIKexoVogLoVYd3JX1HrMezFXJjyc9hQ/qWPWYjbjdmLTw8+KuvnX
         KhqA==
X-Forwarded-Encrypted: i=1; AL+hErHAD/A0wk2CNWPpn4Q5kgXaA/EAf9rfUGGMuDad7AsIQinRvmLA5T7CB3w2o/V5J1p+CZk6A7J9ZSO8VNQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f2PB3LkkcvAU118Lt4lrCCArENlYnhoKwcEmAJgb1hvMi3999
	0Ktqdm9BdssVH5NI8DzLnfFud2pnPc2/t1XsQuRP7FL5QUia/AH62YnX2Aqq1zTJBg==
X-Gm-Gg: AZFdTZfhQSMRyBDXhDLLCIEGGis/0JVMWKsdxzIwMG/91HRuFUt71mM+7bIHJPiAWiX
	HktRZxZ5nrk+u+f6hapcdhW6sMLAnt63EqE02NO0SpXNe8TO9eKLhoQ90u7u6VuideX60DACrhh
	Gkea9SKsy8I9ovW/dwaY+mabwUFi+kz39ZZQokiyMGs2DwX318pcUwDo8jn/M0bjrOO852Y8qbj
	FT6x4q0nTWGqivgYxyFc/rZ4sVvyg756esqHNGvsB2znLeu07v3ieBCo2ac1ZjxZVUmOIHei39r
	EpV0N0IBm0GkDoF0FGQZWjaPTYYzJ6gggIk3q3iET3xuiJbtA7Ft+2PYMVuatj+f18nLB9Oj/UX
	PPJPPgLdo3Vgv1Nbee5BYdX1uofpnvqYHbdTsQG0NAZxOFXibOa0e11KN3V/Fj7TrTmsWj514Rt
	6lqza15GfBOxmpBGICZ+5UQPI7OSkwRgxMrqr2Se/OdRY/+FayjZcwoHjQwetLAniM2W1ZRkwkV
	gyjCjXNJzCW6hFd67G93j2/ppA0aJ2jHhhP+yQbYbYTbcA0gqfLuu0llYTFl1VdWr7VlOzJc6j2
	bKcsmh4oRJeXsVU5YSnQh2rteUmUz7zaCt/Si6VkPsXwmlQK6UiWVfxTOG9PB1za+yPxHefatg=
	=
X-Received: by 2002:a05:600c:c08b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bbeb8d1104mr87721665e9.18.1796511137376;
        Sat, 05 Dec 2026 14:52:17 -0800 (PST)
Received: from [127.0.0.2] (5073F89B.static.ziggozakelijk.nl. [80.115.248.155])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm163082845e9.2.2026.12.05.14.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:52:17 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Sat, 05 Dec 2026 23:51:42 +0100
Subject: [PATCH net-next 5/5] MAINTAINERS: Add HPE GXP UMAC entry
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
Message-Id: <20261205-umac-v1-5-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
In-Reply-To: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=d+KsFGcsHjtSurcndVzTo+lc2kyExSau7XRRhPdjUTk=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrFJWbmbtjxjID8EcLTfDKuiSWiaSoSNxaVjuNV
 6Nno3GRYEmJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxSVmwAKCRBimpLMgN6T
 y8BkD/99V68le+fMuZh0zzjUTfE04l6vpkIPfkET4vEECoxag1JuqNQxeN9VrP2lM4HXpHaLEOi
 5EOb+zOjQd04SmEpMt2FJcKsZJm6IeKcf9IQllbeG/PtIi0KTjTQ88Zd0Smn4Z4GLHF83L1IHYn
 FO+TmuFScFGmQWvTHZgFyR5AZ8GrjLXDZ66akXl0jnXcPb3qkYvKKSlYjc23/jKT1x604cme8QU
 Xw/URgZy8KLBfd+UMGr03KLR4oq6SMgQm3pOszG9zjd50fs+Pud9ktFwZwH2Gze9KADXvUetD6T
 +WBUqGtRRR8Jc+nBCosE9m0EDJc33MwC1goOyqws7cwut56oh3TEAd/OXJvqG5stSu03e1QqvhR
 8Ypc7NkxMmTJn8DJh3uyyREKtje2pxDj4ZWEt5SAYVk8Pfp2iLt9Re6mT9MlTUMrA+P3iVdIG6p
 su5pTcyqkYbgIEeiekPRmRAs9SkkYRJAwO3x8PxRTzhnROo81ojxOJ5yboj3i9wP3jn25lBILbt
 /mXQoPtKlbg/hc2A+/gJKWJTzxGCvFDwZA6sVG+TC1jR39cF5ndMD2jMPbPoCfUb8a8xb/y8gvv
 G8DiohmM1x6+iCIT/v7FspgjOlT6O+PBxiPFHzPSPuQQ2ix3S9B2aFKA1I3vhiGKMdOotlzQqMQ
 916nmKr7a6O0Txw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36b6d..67468e22c5d2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12282,6 +12282,15 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
 
+HPE GXP UMAC DRIVER
+M:	Michal Gorlas <michal.gorlas@9elements.com>
+M:	Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
+F:	Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
+F:	drivers/net/ethernet/hpe/
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained

-- 
2.56.0

