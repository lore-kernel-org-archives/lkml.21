Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631432;
	b=j4KzoZ6cn9K9twhLP9VxcqvyfuO8X+sXFQgNJByIp+EkOfsNKQtS6GK8/1UrXz81zGqp
	 QZ/zqHnXRMZ8xBEiOQc+aVVRYmT2vkKdlC1tyr+Xo1CffZJ0TvoXARIHbvt9NJVcmnLjM
	 9jn2KB0/e2NzLmSFwsGOOf9smvHDZIPw5/2XNHSSN5tbRZrGTN8+PNFWINr6iIqqCfc1Z
	 B+F9hXp78UvR6FXEX3/bfi++Hb1Zx3+Ev8zPPl8un7QySZawHVGHQWV6bG8/zcaJwWtaR
	 KKfkl8/SZdEUsb2y4ITBQIVpwv2GZUxGRJsH1iSer3laHNerladzAY15Fsn8YlKwkbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631432;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=Jvk/EWBxNY3Z8u61Nyv2js8825ur2MQOe16JWGsGfO0=;
	b=Gl7R3PWFwfMGyjDhIDUCGYv45qlLrDBqhQP7u2Fe6cWxJ+tbPTGdJmTruoTghYsrAvrx
	 kWsRPLFnRoIAxZlRog8wktWaIFbQSPl2OUmy1s8XNGN6eksCztIIKRF1Eaa8lltdEFoKb
	 jiFM+2DY9rz8zz7gYLyGFiAkJndr0hr7YmU+L3xvdboAPpZBLkMLr1VXTIDrM9zXgDuFh
	 Fg2Eg/6du04z8DeLd+XENpmMjIlUB9xWdk5vsZrYa39iYG6fU2bPRGSDOuqJScdvKddw6
	 NXU9B9M+dkK3PaE7n9HSz+I87HQySr6OCzXZxPc/71lu1+8chPwsDAUiiCRKneyttXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=UOxYh0iq;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7186E606A334;
	Fri, 18 Dec 2026 22:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7186E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=UOxYh0iq
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jrhW24mK2zKnBK;
	Fri, 18 Dec 2026 23:03:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797631422;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Jvk/EWBxNY3Z8u61Nyv2js8825ur2MQOe16JWGsGfO0=;
	b=UOxYh0iqPo/eNaI1IeX0u8TeSVgtUWuT1QyVHJksSGdReLWnSGGBarQcXrZtJSjdIQVpsM
	n6KdxA+fJb7YChkpzTvaCRs9VtrmYc9OMyYeWGRXipXwIDvOKLYIwoXMGd0a4ZBqWCf0Et
	Ly1RQTZc+1WqcS0evOkzEUXf5TdTuuwkB4qEDsVt/bcy6GgYCJD2bsBx9jvemHl7CAFiMw
	c/Ocuux0euY4isBNeW1I39MigTzVPHVa2tVgzu1tBcApNUaXqwjs8dqal2G+HxRwDMwI2E
	adF3qOMnBjeA2s8fOfSSF61H4KWh1VoGGkLMynKB+uF58Ry9rYTrO+Mu1+novQ==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-phy@lists.infradead.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Hai Pham <hai.pham.ud@renesas.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Phong Hoang <phong.hoang.wz@renesas.com>,
	Rob Herring <robh@kernel.org>,
	Tam Nguyen <tam.nguyen.xa@renesas.com>,
	Thanh Quan <thanh.quan.xn@renesas.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Vinh Nguyen <vinh.nguyen.xz@renesas.com>,
	Vinod Koul <vkoul@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v5 0/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H
Date: Fri, 18 Dec 2026 23:00:55 +0100
Message-ID: <20261218220333.547237-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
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
X-MBO-RS-ID: cdcb717b351b89d170b
X-MBO-RS-META: bgqs3cayaqdbsfsb1rssis7axc65kz5r

Add Renesas Multi-Protocol PHY driver for R-Car X5H (R8A78000) SoC.

Marek Vasut (2):
  dt-bindings: phy: Document Renesas Multi-Protocol PHY driver for R-Car
    X5H
  phy: renesas: rcar-gen5-mpphy: Document how to obtain firmware

Thanh Quan (1):
  phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H

 .../bindings/phy/renesas,rcar-gen5-mpphy.yaml |  150 +++
 Documentation/driver-api/phy/index.rst        |    1 +
 .../phy/renesas-rcar-gen5-mpphy-firmware.rst  |   33 +
 drivers/phy/renesas/Kconfig                   |    9 +
 drivers/phy/renesas/Makefile                  |    1 +
 drivers/phy/renesas/phy-rcar-gen5-mpphy.c     | 1070 +++++++++++++++++
 6 files changed, 1264 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
 create mode 100644 Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst
 create mode 100644 drivers/phy/renesas/phy-rcar-gen5-mpphy.c

---
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Hai Pham <hai.pham.ud@renesas.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Phong Hoang <phong.hoang.wz@renesas.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Tam Nguyen <tam.nguyen.xa@renesas.com>
Cc: Thanh Quan <thanh.quan.xn@renesas.com>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: Vinh Nguyen <vinh.nguyen.xz@renesas.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: linux-renesas-soc@vger.kernel.org

-- 
2.53.0

