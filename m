Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796831685;
	b=krZIYI0LxrmhZ81x/d4XvG4YQ9x8I+3ZDs3LKqTjPOTwTN5a6fDXYD0JUmVtLWyjJmyC
	 z6yM/vHSUaEK9FDocWG+PxQkraklCatX/soPtLKFJc8EAv1zjHGU870Lg2Jw8tuLhWUlL
	 bkjDrh4bNruqb271+QL0ZsQtQj23MuOg8TI6DZ9Dy7hCjeerOkWcCJdXaQTao/+qr1hhL
	 wC/5kKqhiDtD14uVI4jpbda2BQXJN6Zwdsjw1xFmxj32ZMD18WYDbK/mRV7fnOWxK8llV
	 tS1bN6n8mQdtB5n0gc1meWtMSRmGCo5CnB0T70ZbB/CIdXYA498NUsodqCukagVBpnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831685;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9GmZeiIMmWZsEc50QOyUlv5L/+QP21J72uj9aFTZ5Qg=;
	b=pCbH973OGLpADmUdBo0a2TnKDF5VmdqhBoU1ISUD/rKok6A5G8pYXuX/UZFMU6L3mfLV
	 o7HdwTMscPBeZKsQoML9CJ7DsRtBNIWklI/n5hU0hcPOzywSLqVeDdZbUBUtKPzxk2FyY
	 JVveKk3DOIRQ+bqTpLRKT44QbQYHHlvMEWLD6Vrx7eF08yJPxfvocoLSK6HjYo4pQfltS
	 sTRiQngAKswafkNV+lqP2GThw9CmvjTRB755H588G8UlIL9KTFCXXMmSHYiAUhGECyIfX
	 UxWX1ojB8Efr6prE3EMvuJq0LFD+qgY7vMpGE3M3nlNXMFGtv7ZFW2+GdEAWfQoQLcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr1J5cXA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5657F606A335;
	Wed,  9 Dec 2026 15:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr1J5cXA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796831685;
	b=tFP4byNdpSeZxT6vJUc4PTEubjnqSF8IpF0bz+b+P50Ma37W9bTkGQzFq3YB/aKJwarN
	 GWmlBjZOZWcpBLH1v/KrOsheJecglbxBW2exmVehhgP8H41dekmq41rjc+sSX8YdDf+NU
	 pH5pHahNQX5JTFcdTMOb1NaghHpTcDcZXR/6u+UBw4uPzzcT2S6UU9aITQ/3vGZdSNHpB
	 DehmqMs7t5bab6fcRHai3t8gf3ctTT7fQDpAesSx7TWak+9jdj75TJsPQkSwoXqfrcORg
	 mnphGgSoZxWbXvKwOz5GpiHQM7wDghKilf8XqlI1tu7/T9dICfG/S5u3/TfwYQZvTIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796831685;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9GmZeiIMmWZsEc50QOyUlv5L/+QP21J72uj9aFTZ5Qg=;
	b=t+6dl/h8BPp0oeV7/AAYiAxVd9P9EGeItpjb/DxSOCqQdsijQa4GjD0N52b4W50Tt3Hh
	 SckqwB+U0ScpbDxtWg3N79QCuLJortwjPwxM5zjp+m9VvA9RAwvPocviJN1edHRWZwC8F
	 ShDw096GESsBFzX0kbYiXAAQne/6Y9C3QbrcjUl4YE83Fgp9+Zgze8nzm0zoU2EuZXjXw
	 C4sBOogA7GCPpEQ72iLaXb5JiJgq/7Du0R60+J1S/kReNNARIb2ma1GayaBnrf00SdAri
	 cdKifawuoaQWy1bjL2fBuRwBkGPvEh0P0cF+g3hwGWTn1sKfWYKJPuhQHqgkThQcwkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D5C51F00936;
	Wed,  9 Dec 2026 15:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831684;
	bh=9GmZeiIMmWZsEc50QOyUlv5L/+QP21J72uj9aFTZ5Qg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Vr1J5cXA7HIOaE2krko6C7dTS9Ufr/GKUWbhhoNZmiww17SdefX71lhyw4hAhrhUn
	 k7cXaEtpvumnQuKPzXZemtjpcx0MbjhF76xeHi7XandQ9lVd0kKfJtj6nvZqcxqxpo
	 NLI0onhy7hGLipPvmJ/FghdxHFtZRGBYrsznBP8HGRx1r/h8wwYR+DOi+b9cDSEuhv
	 mzl0G45RZ7tsJMBgeHjLSZCtFY2TYx6DcdPg3hfqFZ7MS1FVp3VZslg4xnTJFkVhOk
	 PNDMj8Ywh9GPaUgdO5ApDV7qKTNMZ+1NtZmUeMRXzUvBtL686GH7oBujJQTAkIsQqU
	 efvgA2VLOuxGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00CF651A0E;
	Wed,  9 Dec 2026 15:54:44 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH 0/2] drm/panel: Add Renesas R63350 MIPI-DSI panel driver
Date: Wed, 09 Dec 2026 16:54:39 +0100
Message-Id: <20261209-renesas-r63350-panel-v1-0-7b15fc57c50d@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm1SOgGDVzEuhqFgCRlJq8aEc
 HdGXb7F/xu4mIrDpdrA5K2uj1xQnypI95gnQR2KgYnbmqlDkyweHa0NoSFcY5YFibpA6Tz0HBh
 KupqM+vltr7e//dXPkp7fF+z7AUb3YrR4AAAA
X-Change-ID: 20261209-renesas-r63350-panel-00930c7db232
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796831680; l=1324;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=iKjnSKxs/snN56SuVtlhp+cKpOsXVTk00W35ReBj07k=;
 b=MVqbbWuouE0H/4ELryerud/04ex1OapjFjNHbymIGX0jXN78QHZioejmd4iDCTRQbSNo2fOgL
 Snbugq5trLGBADgszkg4eFDVueM0M/J7rigELXSVAtCDMVzjLM7Ru0v
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This series adds support for panels based on the Renesas R63350
MIPI-DSI LCD DDIC, starting with the 1080x1920 Tianma panel found
in the Motorola Moto G5S (motorola,montana-r63350-tianma).

- dt-bindings: display: panel: Add Renesas R63350-based panels
- drm/panel: Add Renesas R63350 MIPI-DSI panel driver

The panel initialization sequence is based on vendor device tree
data for this panel. The initialization sequence, timings, and DSI
configuration were hardware-tested on a Motorola Moto G5S
(XT1793, MSM8937) and validated with dt_binding_check and W=1.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Devon Openheim (2):
      dt-bindings: display: panel: Add Renesas R63350-based panels
      drm/panel: Add Renesas R63350 MIPI-DSI panel driver

 .../bindings/display/panel/renesas,r63350.yaml     |  73 ++++++
 MAINTAINERS                                        |   6 +
 drivers/gpu/drm/panel/Kconfig                      |  13 ++
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-renesas-r63350.c       | 255 +++++++++++++++++++++
 5 files changed, 348 insertions(+)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-renesas-r63350-panel-00930c7db232

Best regards,
--  
Devon Openheim <devopenm@proton.me>


