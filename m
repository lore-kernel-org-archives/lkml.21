Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826024;
	b=t3Z/ct7sNYkuq08r4L4Di9NPMSM9N8kDCcErFNPCzpPl50onDio0/g5rV3nCbOm5mvJz
	 avDj7wnnH2u0q+Cyz50Pi827RQ3BzeXP3ruImBMi61GIcFOrtimnpz6Zk61ELY9OQOzWF
	 cADRbAU90LtlIuyvFf/nk6HP8qg1GdKK6nQiG/2UBp/MWh5R0gOFYGAgyn4kYby2Es7jy
	 EokgWNV5GeJC4mVnOvW1I7SDEzJfQgIErNo+FDARsABcKfDa9tCYr7dHJh1kGXTyCArna
	 sb8+owzEfCWT02GsmCmHU9aN4Gn5czDv4HyudRJsoEfJGYFgT8BtpWnWT6OkpC1/cgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
	b=0tf5ue48yNcP8Rt0+o8xjM1tPaUjIc5M8Z/aU2g78DEaCSJ4T7MV0cS/JHZfSzS5FLwO
	 wHlYfni9PR9YWJ48KfTaPenEfIpCAHbEswHdxdL+UjJUwFBoG4CU+vDtSt+23K6Nz5cH6
	 VbuRP/XdXz/2LVf5H8DUZwLx9We16eTqtsN7JlcY2LyaIv7tHE0a6WkJHk7fnAr7O/Fm3
	 8Od1SS1sYIj7/kVt0RRmk0rLGQwLZuizHNqpy35UHUrsB47yhquYC2aBrHO5G+7hDUcG6
	 ajsmscGTLl9fJ51k9RWmtazcvyTlaUmw1YGrI92B3uZ7tIk2WJ1ToFb6Fi7tKktoFSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9dS2ize;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED4C606A684
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED4C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9dS2ize
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso523037a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826023; x=1797430823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
        b=k9dS2ize6dALy3Oa7lhlZQdyeDHZrHrfoQyl2kp5Mc/in643HXzLTQXt/gjpVMPLfG
         s4gblosRwlMRFBQtJS8TbHBsTbwXDT/AiOkfDY6m0Z+63ir02M2fdAS8YPFy482lEZ58
         iwdREe8faDT+0Qf6UUEATDdcutG1M2Rx1FJlJ9n1xCSq6BQrXv4qgb3adnbuaCiEO4Q0
         mzBGbBQQI3csaIYO8NeUA372i6gGK4AHOoIBG9CUiEJPXvaCSg4v6FaKlCjUMoyG8Tkp
         1Uzok7w+MsuoTBLBF4hZQnwVeH67KzaZIhTHCaEgqN0f6MtCVzmOg+sm2thfxME2WCRf
         jFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826023; x=1797430823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
        b=UN9ROt8XAN4pz1kn3ptVDe6Pop2joadY1FmDc/rLizDV2jPFbv+JuqeT6WTM+/ijeg
         vLuJHAeDjgX6r2c2i+g5ApTsMgBJq1gwZYtfQV2ZCDE/4WVTqUtqW5xaCw0biTEe0B5R
         Z3D3t+kMBe8E1XQBLqgkXRCjKJr9JkD5CnXpgSfN4TQV/W7N89nBM4cgHgOShfXlFuTt
         fkPwFNYHdIH4766ox9QeSjNrCGdnAUy0w+v+O8mUI7qP01zvbq+I2tu+tK+7JlwhiIRg
         UN9HKTX31gGmSCfOLbSm4qIGNp4Ta1KRf8f26fNFD/ocVtv6xHiR8/MkctO93h5EPYPv
         e4mA==
X-Forwarded-Encrypted: i=1; AL+hErFCNs2gYpWU6Xs6ulzFBHBf5j0ic4S+tb2FooC2cxCU0t/FsKDe+7nFxxXrxqvSNOX9tZkf818M8hvU57o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHroC+AJiKVvVwkDJ3Rg93nPxIe4iuH2dh9rhIrjxRKIjgVhjf8
	Q9Ffm4ALp9kuYSz9NVip7Z6kWvN2qrBqQ34af2xDSKyJXEyrG7gqDofk7vlIXu18IZo=
X-Gm-Gg: AZFdTZeAz5p+RTFJD+J73x0Pg2xaMNtLCvfyLZTiQTGTOHh2Z7qofqiayM/sMQu8e9k
	CwQyh6Cf9DE7V9mM3bmQJUrAFig6TuxsVUWw2SeOQ8rNb52SN7FYDE8Buh1enmJQ1Xb6xiJpfX+
	Ex/K+XmgQ/ugsZiAugDsk9K8D/mfkSZZMz/NcVpAMygLF3/vowR6s+q/uD2PsEXuG603I+WfOZu
	Rsx/tIXbQqR5Rpe9BgSPZ2bUi8y4H2pxza7RC1p9ge8TPSt4ghtPPyzuEnZrBUB0onr0/+48GJ+
	Q/4VE4GltZRQwZlPXtzDhWiY7zOzGd+bPmQUee//xv+7on03AIadT1pU3knWGzY0O3pi6x+AxIx
	Mn/vLfaeyAAfL9bq+8BoGMZr14x1VLL6eHm6hHkWcBT83JdOOS4BY52j8alezqQKFddYQEXBhy1
	lSotcXsbRbBRroT29wmZ/nIxvaZM5ivJxQTZ0zdFC+nnm8iYtqLcQyxEE5Vy3XeZXbI/XoidcA1
	9mncO/TvoTnafvLga868LN+obgjrZDz/I6emWaxutNLKweuGWlt4xH8SDqMf0IB8b42ZCkPq1ic
	FoYCORsiBg4Wn7LK8y1oU2f7hd1MN+iZ+sLiTuc7r8Hx288bmrzAVy/HHcgARWT6qJln8ZSDVel
	pleC0requVgM1gGE=
X-Received: by 2002:a17:90b:5803:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b86f35a6a0mr3457000a91.21.1796826023260;
        Wed, 09 Dec 2026 06:20:23 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:22 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v4 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Wed,  9 Dec 2026 22:20:12 +0800
Message-ID: <20261209142015.722249-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Changes in v4:
- Fix the Acked-by tag of the vendor-prefix patch.
Link to v3: https://lore.kernel.org/linux-rockchip/20261207124838.434594-1-jerrysteve1101@gmail.com/

Changes in v3:
- Use generic node names for the vdd_arm and vdd_logic regulators.
Link to v2: https://lore.kernel.org/linux-rockchip/20261206034545.183825-1-jerrysteve1101@gmail.com/

Changes in v2:
- Add the new DTB to the Rockchip Makefile.
- Add the ethernet0 alias and drop the redundant serial2 alias.
- Use generic node names for the fixed clock and fixed regulators.
- Add vin-supply for vccio_1v8 and vccio_3v3.
- Drop regulator-ramp-delay from vdd_arm and vdd_logic, their settling
  times are already described by regulator-settling-time-up-us.
- Add compatible = "ethernet-phy-id001c.c916" to the PHY node.
Link to v1: https://lore.kernel.org/linux-rockchip/20261205121507.52434-1-jerrysteve1101@gmail.com/

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 258 ++++++++++++++++++
 4 files changed, 266 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

