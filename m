Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619024;
	b=5eD6InFl5fhPzC6HsCToYcnFbhX7STvZpaWURmdwbe5Cqd7+u3ZZd+afuO4ZUYCzpVXT
	 OxPAGdV4e4LgWenXoUwyLfBZNMshqY1UE7iFiocDqaCPaq2G1HblwWv6l3GObLbhvIfpl
	 jvmhFyqr1SIxktGD5YuicPxZ7PVNiKjEWFLkL+USrCdvZSPJXoqr5z0IdJPD8kqyOV4f8
	 LTHCj5wBslIzs82JoQf3/ee8EuVSJI1AUss8Mb6a76bQcSH0h47JVkdBMeB1eL/6DDCrq
	 fNO2H/xKnI0cms8CFjk4N6qz81A2AayY0bt7m05FseI69JciSYXXbeqXJ8gYvUbpAvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
	b=P62VE9WDbv1YK0aUckcDeXiCq1HUtnrXOOnrwArj9SUXHBzQq8+EaLplV7OCHjnCbOPU
	 KaeEg43uwKcCnMN12f+NYIQ4AosLuFRg1kAgKNLkbXOwI1LZHLPBrjIM6Z/CBXa0NwsuQ
	 o+pmRgkvb5qy/92LcniXcwUGXFHUYiErfdN8N0OdQIuX1AuRHimIjo7HlKRQMBRyoevMU
	 HDOwIrgj7xARTiTg5tCiFEJKFazN8RhgScv+YVmtmSurbcW9OyXMYTnJU7CZm8uCjplIa
	 lC6SCC6YjUis1FqboyVnpoL1HBeiTOWQ3a/zCdxPCXJYARACKMi8rxS6XngfSDLz30w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KknpkywU;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D1C606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D1C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KknpkywU
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f151f8c807so3983650f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619022; x=1799223822; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
        b=KknpkywU4L0zibcC7/F1oARjD+XTbvggGPprhOVFMpb8Jqgz3NrTzUGCNP+12o7Rng
         j11zL2Jd7rBEdF9GC6WYwo2MVMS7A82kebrLY75hyQEGqRSO78smpbCV/UYL9sWvyTKE
         twDo7m0VvnDxNKrUC8+X2T0tNCK3wZHcUK2GV0yPWGeOBYNMy2GXRI81aCQpIik2TEs/
         ERFxcZlXe7zgpXtBGZ6u4fiXCoIaY5pM9BUH3BJQfWa7uoR6Uvbax+PnydCsxeM+KtGw
         c5Kpf9j/vQ4ISHmEjCjLzGvvFzlXssNpxalz3rF6qLjZWe3qKy4pdOH4aqOgmnK8+QY2
         lDqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619022; x=1799223822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
        b=C3bzXhaPqRJrrb5vRhDLaOgwHdFp4Mrr1FyH3M5xwYnUg9eTp7Ng8wzFBPV0sfe4Mh
         FnFwo+xPx3H35vNImQO0WicFgzNdajVTTxuiHQA0jN/7tLfABN3VnT30Q6Lf+lW8vW07
         ZWxgHBrv5RrS4r5TEIyfoPfpnmClwh0xa1ZcqCldvGWf1uAbqdLL35/yxd7cPgWu6Cks
         srBTZIG09hxN9OODhhb/zaFLtosgddFvkioICA6fxWAWuglLyWED5GdFDAZcBI4gUXEG
         6DlfGybSyZQ3tRZgqrUZgTcwA/Dmk8Yg53wGqT9nSb/RNpd1btCt0gz3R7yWXoAKfFrR
         gxMQ==
X-Forwarded-Encrypted: i=1; AL+hErEahxPs8IFI6PL6VV0ng8mZXPKvswzzSZlceV4LkOErw7KU1yZlEGNokPvs90Xl7c0+UHVe8H+4udFkKv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeDRopupCBQJ+qOG4Zz0+UAJf8h9aTjjxI6Oo+e47ZLkHxm5uY
	WCOLEO9sPd0qthqsqBD/siCSoYg6vKHwI9bW3fYVJiNiTuagpyB4f/HQ
X-Gm-Gg: AZFdTZeWFG3Fx5Qeesrg/Ee30iXrMam5Q34yvCebcrTPPfFFzPrkOgOsID6XJHkY75e
	k+BbHFcUzB5mp3x5/Mmj5TSbuDTnKLIiUvA4WImrnJzSx8br716/MiqvvH0h07JloYSV1wR5rmq
	/wu6foOqkPhEl/EUqdT+J/nUZmFqHvBcEROuUV2BFJUSTtJLOWyrzevgUnHmqgc1Ub7tLyqgGBS
	dRxZxZwwLLpnptgAKdkOVlCAlLpL7AAHfvkHzDyvVo2RPtcQPzUSIvJdduzPEyw7Wu4vFRejkMc
	WWtI3pBRm7Z0diEeI8zOKADreTaGHQnYI330L5uqrtDeVT/FI4MjmL/3tKI74QFaXZJr+BI8X7M
	OBWykizOZCrYcnvfPWxDZSvnm98Nh6RFxPCz3UCdWfLnqD/VD2LMs5yzuBxQBqMyA5qHt/+DDRM
	eL7KAn9k9d2Cpxd+63susJLk5vr5f7Tz+1xT5WpYUqBTLZB4OpD2VVCl7WJuhBAKR3X6AZmRyKw
	a0JWJoBtJRNCREbMxM1FWvvtjg5xEu6qSzUjaib1ksqSLzBV70aCymP1y5zU4TJPVUCUP4Zm6bB
	aovam0EeR42sxwxyyx9TWrCWpToSh7LUI8P87x3hsv3ZVs8o
X-Received: by 2002:a05:6000:220e:b0:4e9:3ada:a5dd with SMTP id ffacd0b85a97d-4effe8bb430mr42328456f8f.10.1798619022296;
        Wed, 30 Dec 2026 00:23:42 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:41 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Subject: [PATCH v5 0/3] Add Magicsee C400 Plus support: vendor prefix,
 board binding and DTS
Date: Wed, 30 Dec 2026 09:23:27 +0100
Message-Id: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA1kohX0KuJiOvNbI1rLpBWh9
 O6OuvwW7y3kKAanY7NQwcvcnkNFu2koXePQgy1Xk4rug26FH7G35ACnnQiP99m5PXQ5xKDQLFT
 DseBi79/0dP7b5+6GNH1PtK4fnJ7gy3YAAAA=
X-Change-ID: 20261230-magicsee-c400-plus-59bd1a12e2d0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2

This series adds support for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box. It includes:
- a new vendor prefix entry for Magicsee
- the board compatible in amlogic.yaml
- the device tree source for the board

The DTS has been tested on a physical device: Wi-Fi, Bluetooth,
Ethernet, GPU (Panfrost) and SD card detection all work.

Signed-off-by: Josema <jomadeto@gmail.com>
---
Josema (3):
      dt-bindings: vendor-prefixes: add Magicsee
      dt-bindings: arm: amlogic: add Magicsee C400 Plus
      arm64: dts: amlogic: add Magicsee C400 Plus

 Documentation/devicetree/bindings/arm/amlogic.yaml |  1 +
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 ++
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 4 files changed, 44 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20261230-magicsee-c400-plus-59bd1a12e2d0

Best regards,
--  
Josema <jomadeto@gmail.com>

