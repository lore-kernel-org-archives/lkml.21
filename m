Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708020;
	b=oYrxdSvlGQIthsPblwrvZpoD/OG2Haft84QYCzyMXrppyE585mKjhPxAFwtBiasJ0D7i
	 juQSWINrXBmLMrvnFfcFCiL13ODnMkA0OAWSWLplMtP/ZJ426uMYN+4FtqQZpDFxtvCec
	 cymXjHJX06ROUpVvNFUxtXv05Ci4f1F+0ilSn3heiim+o/0vUphJGQfygZQIuBuBfh/FI
	 UnT1F6bo9QrfPUonnLRUKZ5yZvdNsaw4sJEG2nEXtPyjxVXsn5zw1BWNiBS63VEWeBfar
	 xlU93CeDvAhaIrF1bfyI/dew38zeVOmSt2dO5aYoMpOGffO+F7Tq9Ve7zeEvoE/eopw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708020;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=fN2vif5SxwBHObwWFFNsQ+OSpeAyuHuW87XDS9/oZKg=;
	b=fXqjJdSUAZ7LppVtMYbf21TTYQcmOGhT+sqH1XP7tze2kFw1UJvOh/ofLAU+nDx4JpZO
	 r2JQ3AuB0ounHOM+6wc9GGcRnJwK0WV/cO6ySHRbZFvaGMPduhmA+/CC3P7uIlHIzNsDa
	 h+d9FVU9gVq5qWeI/mWraPz6fEij/BNp6dJIh6/xLnAgt5g0/3keq0nwsVoTHYfEciLN2
	 wDAACf/3G5YHDpZOgNdO3qzzliAOJ+PlOvvRG84vmQOtbJrFY8NiNPlxefi+GL3UVv67P
	 nBWPRwLw17BiAkCPhmhSlNGgloqEsPsNQQbHBnNEslv+gyfT5W9k8espU0lp2UzmUkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="Ou/sSruh";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6801606A32F;
	Sat, 19 Dec 2026 19:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6801606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Ou/sSruh
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jsDr03pqqzMkyp;
	Sat, 19 Dec 2026 20:20:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797708016;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fN2vif5SxwBHObwWFFNsQ+OSpeAyuHuW87XDS9/oZKg=;
	b=Ou/sSruhctfUE40smRfKo0EGZZV8EeT5c9tEg6VSE3SqbK3uCVPylQ9clfMwM9Xc3zfITO
	Tz+lavnhIRierG0YdWtPJu7xQc1Yy29IN/F2fkD337H8UfpWKBKL5Ic0U5WFvB3lbrFM8s
	ILNaI5orIkFcFjCw/lJ+sRUTFDaCn+sT8VgAYhWCentMS6AzMhmOeSUSrGZsnfEG31fxyR
	05D8S47JV6myoa/OW+GdxM19KIt9wtMTjp/5IdvPmQcsle+YBizlft47V2mRFxjjaoPlj2
	p8DvwkYaR+3tWk2WqMNeqC2P3zuXKdhPX8BpRh6B7eo+qaRYu2fzn6mTGse2TA==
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
Subject: [PATCH v6 0/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H
Date: Sat, 19 Dec 2026 20:19:25 +0100
Message-ID: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-META: rz96h9qhhx3cdagsh636mzhksasg41g8
X-MBO-RS-ID: aad97a568793fbbc50e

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
 drivers/phy/renesas/phy-rcar-gen5-mpphy.c     | 1076 +++++++++++++++++
 6 files changed, 1270 insertions(+)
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

