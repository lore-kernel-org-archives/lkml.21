Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349146;
	b=XI30TzqQcWbxmsatMX9wUYh7J7N7tyhF6zYeVREXD1f9d9yIRvFBAmwWwR0JQDtro+Sp
	 bPyKxWTGqykngnc1c6enYya1SeTq6PHSlupYYk0ttEQfOOwkcPzBz6awJAmW5rhso59+7
	 iXOKG8NVG6r//IzKyC+x4rm4Ta6CTHWckjW3xDOP1sSVQpy/RS9Yz4lzksA14h0iube73
	 hyUyDXU6KeCwM54bFhNB0AkGHa3GHwxA8m5n2CiggBTc0IL5F2boA55rROPfMwB9bgokJ
	 ZhJaIUqXyO4TLkF1NE9Bk24YcAKSCETHSNKQ98O7+/9FLEq4/XT3IhR8cDMkwUr6M4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349146;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=++5dXt0ugBqxlxEcVqvskQbsfHJ2bc7Qgeqd4q9nZ2s=;
	b=aJEP+gbTD+06xGKdmBIxOLHqOWmara27LD48dHZGApGJ0V5ZK2WxXqY9YI45hpKLcfnN
	 TPK/rPOlb8lOn1jwi4/ilRaoH2oVDWAt54kgZQCzVBfhG4jKY2HCE0KL9MtEn6uBNkR/5
	 ygk5BtrhERhMdPQNaWocfhcVbUFQx2rZER7f9W6rNWbWbqaU+1GLY2Hp8zgLlIldjW+Ch
	 rnu4D6sZAvg0WD7tsF1VVLM4h3pcPW20wNffoXy0GkI+kf1zr0c+9Cn55rrbl8Gb9ZMKQ
	 ZPpZ5tH8Y9TXc5VKgjJsFypSsUH3Pdq9aevp5rFOhuUxQRdfPF+QVy/nac7/1BcMlPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b="S/HaX+ry";
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D457606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D457606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=S/HaX+ry
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 2026121515385501d59dd23e00020742
        for <linux-kernel@vger.kernel.org>;
        Tue, 15 Dec 2026 16:38:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=++5dXt0ugBqxlxEcVqvskQbsfHJ2bc7Qgeqd4q9nZ2s=;
 b=S/HaX+rycmMVLLz7dBCt2AVL2KRgXjbNenVvcu5/YCdiZfI9BwCan36cg1iOFKo3DLYK6l
 f7cD0EP8+9zh9oYxH8Xj7nNPUAHNWAW7S1VaGjDJ57oiIkusAVm0LGG+by1yiSiAiCMwS6I8
 UBtWdmUNgdpPvaijrM953LmFrqoBVFD6MppbVAEWOxj1r076QVZXvewfoRGC75NOkJVenOmc
 DZRBueai44+5cn5+TbZ6CUntSTJVhBES6w+m+FKqOPSmFsHe+tQriethimnlvxrbjyQWVQFn
 L7zyX5zbt3I3Zv/41nDjymH3Vv2ogT7M7M1mxsgXHQnWPkj8NgKvuhKw==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	thierry.reding@gmail.com,
	sam@ravnborg.org,
	victor.liu@nxp.com,
	miquel.raynal@bootlin.com,
	maudspierings@gocontroll.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH 1/2] dt-bindings: display: simple: Mention the reset GPIO
Date: Tue, 15 Dec 2026 16:38:39 +0100
Message-ID: <20261215153840.352578-2-alessandro.zini@siemens.com>
In-Reply-To: <20261215153840.352578-1-alessandro.zini@siemens.com>
References: <20261215153840.352578-1-alessandro.zini@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer

The three panel-simple bindings accept reset-gpios (panel-simple.yaml
and panel-simple-lvds-dual-ports.yaml through panel-common.yaml), and
panel-simple is about to use it, but their descriptions still list only
the backlight and the enable GPIO. Add the reset GPIO there.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 .../devicetree/bindings/display/panel/panel-simple-dsi.yaml     | 2 +-
 .../bindings/display/panel/panel-simple-lvds-dual-ports.yaml    | 2 +-
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
index e1af3cbddc354..bd293c18a5673 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
@@ -13,7 +13,7 @@ maintainers:
 description: |
   This binding file is a collection of the DSI panels that
   requires only a single power-supply.
-  There are optionally a backlight and an enable GPIO.
+  There are optionally a backlight, an enable GPIO and a reset GPIO.
   The panel may use an OF graph binding for the association to the display,
   or it may be a direct child node of the display.
 
diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-lvds-dual-ports.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-lvds-dual-ports.yaml
index 68beb476fb487..56f1bf9277f27 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple-lvds-dual-ports.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-lvds-dual-ports.yaml
@@ -15,7 +15,7 @@ description: |
   This binding file is a collection of the LVDS panels that
   has dual LVDS ports and requires only a single power-supply.
   The first port receives odd pixels, and the second port receives even pixels.
-  There are optionally a backlight and an enable GPIO.
+  There are optionally a backlight, an enable GPIO and a reset GPIO.
   The panel may use an OF graph binding for the association to the display,
   or it may be a direct child node of the display.
 
diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecde..95eec3eee143b 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -13,7 +13,7 @@ maintainers:
 description: |
   This binding file is a collection of the simple (dumb) panels that
   requires only a single power-supply.
-  There are optionally a backlight and an enable GPIO.
+  There are optionally a backlight, an enable GPIO and a reset GPIO.
   The panel may use an OF graph binding for the association to the display,
   or it may be a direct child node of the display.
 
-- 
2.56.1

