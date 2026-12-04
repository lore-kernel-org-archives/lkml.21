Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404521;
	b=gNNjMQgDFBARc3TRVhnPpEAPDe2a3Y7lk767ovO0BNFkmORDg4OMc6YBdbOhlFV09lh+
	 Pak9HEOKbZuUZ/ES+ErXfYAcb0C9g5scUfYgZms9lOBk2HyZ+LkxCgs82NWKTTI8whKLH
	 SFBHATUtBMKhhv0grcA7L0/SDDDIxGPoGH+xD7mHhMFLAgrL6Wp162dpV/5rF0goPf450
	 QQpUD8RzDV9yCixea/8CpaD87Y4dBS/rg05Co6/117VY+6mb72I5VPOiKnDcf8SUF/Tts
	 liB+ESWoT4imPWdYSccWEH76MP4oj9cP5USU/RcSCbFdB2Z71RPnVjpco1s2q3k0Deg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404521;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=t+3Cnmtqq6Z4CNfNspLYtuW+KuL5s85ziEp/zpdzQDY=;
	b=AFbmwxAlxBvQulunaTO8ZuE6o/JdjFwhVt468f0OxNgyX9AKdDecSDuFENcHNvM2Pw8I
	 qVDcXOa9XiNlQFqNqne6eaah/1hNPbOJwOImnul54rB6pZ7ThAj7k6ykZJ3SNQJg3LpTy
	 WYVABKwWQwhJR6jWUZwrUtVfVWdcaFXzBBGI/UtbmFeCfnn2BqOYhyoAwkYcw/6Fauywg
	 /QMnU85ol7XD1wyYVD/vaBYR1s2/qAHJRL2li1i35WHbvQxdrWpGpf+YaZ0O3f79Rzlep
	 x2d5j17XLVB05CpB7qZWRLnZGjwtwxZ29vdncBna3cIzuRpSvsY49maUsmA2xB29NsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Btw07vZW;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF71606A332;
	Fri,  4 Dec 2026 17:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF71606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Btw07vZW
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5F3451A194C;
	Fri,  4 Dec 2026 17:15:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 317BB603C4;
	Fri,  4 Dec 2026 17:15:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6517A11EA08A6;
	Fri, 04 Dec 2026 18:15:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796404507; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=t+3Cnmtqq6Z4CNfNspLYtuW+KuL5s85ziEp/zpdzQDY=;
	b=Btw07vZWdwhsJnIU96n/U6n+2zZHKveF/rYHmTN54B4ZlzWylOQa3czGw1mro16aRt688+
	0yTiZh8+K7ZaVmPJ6dM+j0VdghOp283jbUXLt6ab1SYXZWBxqWurw71znDv/3UXMgEpdLB
	Q+d1fejMdPL8GmN7k7MKHMnaiN7zeiivRcQt5IpkVbqQP/2oCi50uZBlT2ydZI5L4MAFyT
	2KS88YvcDOfk/JHKqfGs0IeebgAd8JLP5poQAfWNQgm61ZSBbQdE9zRUNZygtssWZSW6En
	5xy2c1bjWDFuIS5B1+PTASHq46MSXKnybXFQqCvL1t9hiOqFMyPpIQP5xWvLNA==
From: Kory Maincent <kory.maincent@bootlin.com>
Subject: [PATCH v3 0/3] Add support for Saef SFTO340XC panel.
Date: Fri, 04 Dec 2026 18:14:53 +0100
Message-Id: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAA31EmsC/23N0QrCIBTG8VcZXmfomW6zq94jInRqE2qGmizG3
 j23bgq6/H9wfmdG0QRnIjpUMwomu+j8WKLeVagf5Hg12OnSCAhwQkFga2R6BnOJNvmakanHGhR
 wyRVvWYfK3SMY66bNPJ1LDy4mH17bi0zX9aMx0v3RMsUE25rUmiohhWiOyvt0c+O+93e0ehm+D
 GD/DFgN22rZUAHawq+xLMsbLrWKM/gAAAA=
X-Change-ID: 20250129-feature_sfto340xc-d2b25a5b5748
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kory Maincent <kory.maincent@bootlin.com>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Add support for Saef Technology Limited SFTO340XC LCD panel.
Add alongside the number of lanes configuration in the ili9881c driver
as the board on my desc use the panel with only two lanes.

Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---
Changes in v3:
- Remove the patch trying to fix panel-common binding as it was not the
  right fix.
- Read the number of lanes from the data-lanes property of the remote
- Link to v2: https://lore.kernel.org/r/20250424-feature_sfto340xc-v2-0-ff7da6192df2@bootlin.com

Changes in v2:
- Add new patch trying to fix panel-common binding.
- Read the data-lanes parameter from the port endpoint and use
  drm_of_get_data_lanes_count instead of of_property_read_u32.
- Link to v1: https://lore.kernel.org/r/20250408-feature_sfto340xc-v1-0-f303d1b9a996@bootlin.com

To: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: luca.ceresoli@bootlin.com
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Kory Maincent (3):
      dt-bindings: ili9881c: Add Saef SFTO340XC support
      drm/panel: ilitek-ili9881c: Add support for two-lane configuration
      drm/panel: ilitek-ili9881c: Add Saef SFTO340XC LCD panel

 .../bindings/display/panel/ilitek,ili9881c.yaml    |   1 +
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c      | 261 ++++++++++++++++++++-
 2 files changed, 258 insertions(+), 4 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20250129-feature_sfto340xc-d2b25a5b5748

Best regards,
--  
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

