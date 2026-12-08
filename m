Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743382;
	b=l4in27/Xg8EO/ef/NOMtXDvtnH7u6vgDj9AafwPS9/8uvy5mS5Rc55arl0v3sWWYEGW5
	 nPip4RY4phMgWDvNbFuyeF6fIABH4y5x+Jxtoa/SnYWeR9JoSZ5L737U6Oyr0+96G9ggV
	 KIlIrqRGJi+zpwTUkfgwnptBohsAPpA8e/8mp80F+jOJ1Y33u+YhCU9uXXqYZDq+LxpUi
	 3g17FUGM5sg1J6R+ZSXTKmCDJyIvXzOVpZn0TUcIrZx9YLJjbO4lYEq1gGW7BTeCGRruN
	 WjCLDNQZwtnpAr6UZPGKJI1u7zSexkxga1oe1WeRN71xnS7oVEKsRojC9H154GuRMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743382;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=afHNj4YTqReB7y+ShCQU9SmEjTYIwiaXooxTbOam8kI=;
	b=3o7ugp1M++6RLWev/GqdvIBlFJETDik8DUUGX+AoYapzAbg6srCgxVl5wNRLk9hs8Pg3
	 LbV/n9h7XVm6zhw8OQst8nqzhHzb4+vckEge/HD+1wTH8PMVbarfr73fMacB4IXmDV7SZ
	 jBgRrBUvtp1+U3hui+7P551O/o0/qnX+k7fyhMlyYy++oZ0YmcIi6LpYYQeishRHefPa7
	 zAa/TPmRFH3f1n2f53xyofleXa3+BD2xbG9s9leqzWKrzDiOVvCDB78e2Oa0viRlbvxFY
	 +70G/V+iovQah3SiXkfF5biEOFP8gS+5zlrgRXvfz366OxOTYgWXgQUd5y9UXZ9860w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UNsWmjZZ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C5560A2610
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C5560A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UNsWmjZZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E0541C08C97;
	Tue,  8 Dec 2026 15:23:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3A7DD60259;
	Tue,  8 Dec 2026 15:22:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A228A11EA0861;
	Tue, 08 Dec 2026 16:22:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796743378; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=afHNj4YTqReB7y+ShCQU9SmEjTYIwiaXooxTbOam8kI=;
	b=UNsWmjZZJM5p6aRQqaPzHur5xu/swt4dAoLhs3x6ZVVvwX4wHScOL1Q5xkXKNn5UW68zqj
	KNQKDZS4kR427PU4Os4k7K3LkpeuQIGHvVlfFHg37gL5r5c9kI20D+Jdxhw5xhBVR/2AEw
	9+iKQdqLxFOEink+FIrKExkhvHTUnq4zuPsSlQP9dZGVFmknw1Ifz94CBUpKDChQaRlW6W
	2+fi3pMU93+EoSD7YDq/tedkdGrwIl3Mm1li5f9Yy23RiwItzwFr1Ypq2rZK9VPYgbekOq
	2oHps1Al3VYv2asTJOwAE8ZN6nGfh8uzF+6qdc8ezpVHvgEabCzkn69IlQr6zw==
From: Kory Maincent <kory.maincent@bootlin.com>
Subject: [PATCH v4 0/3] Add support for Saef SFTO340XC panel.
Date: Tue, 08 Dec 2026 16:22:39 +0100
Message-Id: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAMAgGGsC/23O0QrCIBSA4VcJrzP0qNvsqveICDe1CTVD11iMv
 Xu6CKJ2+R843zkTiiY4E9F+M6FgBhed71Lw7QY1reouBjudGgEBQShIbI3qH8Gco+0942RssIY
 ahBK1KHmF0t49GOvGxTyeUrcu9j48lxMDzdO3xkm1og0UE2wZYZrWUklZHGrv+6vrdo2/oewN8
 GUAXzMgG7bUqqAStIV/g32MggJZNVgygNNSmczAzx/zPL8AJHDkszwBAAA=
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
 devicetree@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Add support for Saef Technology Limited SFTO340XC LCD panel.
Add alongside the number of lanes configuration in the ili9881c driver
as the board on my desc use the panel with only two lanes.

Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---
Changes in v4:
- Renamed the delay variable
- Add missing '\n'
- Link to v3: https://patch.msgid.link/20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com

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
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c      | 259 ++++++++++++++++++++-
 2 files changed, 256 insertions(+), 4 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20250129-feature_sfto340xc-d2b25a5b5748

Best regards,
--  
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

