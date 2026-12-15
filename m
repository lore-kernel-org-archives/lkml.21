Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360455;
	b=YLAXL4z7aF9uJPJnQMaB1+lrbNOQZcaUPgXVUsMCCYR/GhDj1vB5XCRSO2uu953ZgRkx
	 Km1V5r1NRp3VC3rHZrdB+mKnuUKIfXa2EOgHkbJmct9ho27yX30BkdAoZAYJmL0C1iccx
	 q6N3JnBxy/cG7/kM8zD6idfYVToec+aqF9MFcOLbIJ/R0FabjPCt7nOhYEMa61c0Jj8cR
	 GcSLAHIoZ07+pJA0jSG1GxjAYmUOW1J8P7gkUnY4o1j2QJqLQRFem9m2wHOpk/kmTv7wy
	 8n1qW8smHG7Qb3dAenN1aSwtHbzl6SrH92mvxVLgaPeMN3DG1FhhYwxObVnB2Iymitg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360455;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=/vXWVHKO65jCXZHnLf4dxlCqwn8qoMwSej/pttkFWNo=;
	b=QUPft72gcaE3JC8OMniJZn6WNg0Un14rXrUBivuZ9ube3JZrIRQVngYaQhflLAyDrgm1
	 kIaMee6IXnP6pIJ9/rKuZFWEv16qPu82oW87iqttLkNpkYoqRxaBPOHTWCccvc1t0Fz7s
	 wZzsH1rCPzAbqjh13JU5ViGg2301xVKBWDISs64kAfP9aNRORlG5MeB+2nShFZ4oV0/g4
	 KO0Tgi1Re0AshrvVXCdaSyePLss7LAdFv/ME20hdbiYWOE7Xgso9/sG3bIKTUuckeLogg
	 OAOongXSaqs7QuxC82ktt4Cb9FsCLo4KyNdN+yBzG7kJhsVTEVDFtU/j8v4WRMcyWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=vs7MicMM;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC57606A31D;
	Tue, 15 Dec 2026 18:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=vs7MicMM
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jpmJ42T2BzKmCt;
	Tue, 15 Dec 2026 19:47:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797360452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/vXWVHKO65jCXZHnLf4dxlCqwn8qoMwSej/pttkFWNo=;
	b=vs7MicMM83Y4Ey9i/4iUKqBSMRen29tM6dOrtSSl3KR74uCFHMbxs7kgrIH0oKf3OokEJw
	aWFJ1EJcoToydU9V15+TyuXwfnvVqUMGteUUomRjN2nWuuo03XGkGvceRL3A/LvVDuR+mT
	iNo7G7YDHaTqgVL/Z1fQ/EBbKiN5CBQPFwsWe9RLiu+ABGRgOkHxCQRgFWSEAFfbjMvs8V
	cpaKk4rnSFQzRGs6JAgq4B8I7MxzT+rsFB9MWhkvnAfU5H9x7pYMnDy2uSb5wifuwBB68Y
	lJNl95g3jCVhpvRdKBWSLMFjEYtM+L4Dwc2/G8YqdCYs65chLMjuGh34p0SllQ==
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
Subject: [PATCH v4 0/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H
Date: Tue, 15 Dec 2026 19:46:20 +0100
Message-ID: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-ID: ede63a09e3eb27127ed
X-MBO-RS-META: 9k8bjy85zzc15n7j6si3ynk3frywxq9m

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
 drivers/phy/renesas/Kconfig                   |    8 +
 drivers/phy/renesas/Makefile                  |    1 +
 drivers/phy/renesas/phy-rcar-gen5-mpphy.c     | 1057 +++++++++++++++++
 6 files changed, 1250 insertions(+)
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

