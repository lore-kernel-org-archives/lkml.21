Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743384;
	b=BhC9jNfCg9iNXAHgoJTWv0jEMWzEm4Z3ndZr9EBJMayfiIiuhbyu5rBbARBiUtIerzUu
	 dgXyHBWfrhJsNJ/+t1uAqKrfZkL9Jjm9k01qH1o6G/R/+Vn7JPm8BJ9MVc1QfOI/eflzM
	 2cnlCI1JMWnByHmGYG9MJNHifJXDBOPA264VMgo5gOljb0Y0PGG/DOII7ePffGzWpw/hq
	 25WzJxJ8gcmvsIYNCdWgsbOFeIZPOlIS0QyIxsc0LjN/zBtHnWaYhs5/h3TOyISr71LXQ
	 hB2aDYdXyMaXbQGy06CkDUigAQb4aEWfQGI8yl0WWWg5smBNN+V3GqFYanqMDsUwotQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743384;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7DPv7zPC+e++hx0TAfYCG1411e63Jl4upuUjODXaQJo=;
	b=5Ha7XAW26IYZ0Bj5u+QptVMHSbQcXd6ZKH3LzTEFvI28pWbq8bhzOpgpIc17ifWgYk2p
	 V1rP2YVoBJSMpS/RpjQFwvtEFAR144V/RMmZuX8aSI1RndlQOBIzGIsM+gEZuH0w0PEbj
	 rkMDgVx5IUJROGklD9RUzvlu2zF5D9fbajzwsBTl8d1pJOuToB8kFlDeXTS4HDD5h9JxK
	 DD6jW2gR5EnxVpt9t79EqKT86QnRPsBT2Fpiu+bNwJZm7MEMB3Az3kyx7F74cCFWzZyOo
	 tpCD/CLcxKcw8hfvuav5scZ2KK1TQtLbxLtRQguBcGNOu17jci8XeH7Iy04jCUH5bsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MbESjgdZ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB6360A3824;
	Tue,  8 Dec 2026 15:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB6360A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MbESjgdZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2016A4E41904;
	Tue,  8 Dec 2026 15:23:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DE90560259;
	Tue,  8 Dec 2026 15:23:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7E50711EA0CBE;
	Tue, 08 Dec 2026 16:22:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796743379; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7DPv7zPC+e++hx0TAfYCG1411e63Jl4upuUjODXaQJo=;
	b=MbESjgdZuC9UIgkX5sibxJHzSlK6ff/ozrVDWJhm35hNxD1PUx0J+NlyNGqIoeJDMaDZlC
	gJiLSBcFbus5VTr1C1NW/Ygc6CyfN1IHKGfkQ74L1GWpQBJGF8pbxapPzKeM5XSDVO/+Y2
	llsxp6GdSt05ENf8aBcjSPVgtlFDI7c/7vuEwEv7F97R9v+pQAZCayUd5qkVmdpxwcb3Ta
	Jstp2jgohBNaijhOgBLyw+qEwB9c68xGRN4h0v8hWdcpraYjdy/Z0vna2bqYpRxo5sa8Dd
	QhHFU+jdESGUodfdmV2UIu1NmlyUM6nINuK+zFYyp0xl35V0RIBZoFB35v+udw==
From: Kory Maincent <kory.maincent@bootlin.com>
Date: Tue, 08 Dec 2026 16:22:40 +0100
Subject: [PATCH v4 1/3] dt-bindings: ili9881c: Add Saef SFTO340XC support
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
Message-Id: <20261208-feature_sfto340xc-v4-1-f1d2d843788f@bootlin.com>
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
In-Reply-To: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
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

Document the compatible value for Saef SFTO340XC panels.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---
 Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
index 616cf988efa1d..b28a990a4cb88 100644
--- a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
+++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
@@ -24,6 +24,7 @@ properties:
           - mingjun,mj070bi30ia2
           - raspberrypi,dsi-5inch
           - raspberrypi,dsi-7inch
+          - saef,sfto340xc
           - startek,kd050hdfia020
           - tdo,tl050hdv35
           - waveshare,7.0-dsi-touch-a

-- 
2.43.0

