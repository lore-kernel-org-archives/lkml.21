Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528755;
	b=yCsxvqjkLQQagcLvItRgkZT/mjHF+YktM03xgVZQSPWPt2ZWAAaxuj597nHrzV83F11f
	 emX8ZMk9/SijsKi6NEQipFkf4tljd4znursLFM3RTH7HJw+3bNxz1I03WFJUQ+AEk9wjx
	 4cUFzD4nHZfO0JgeebqEax8nCTOhLGPjquuXKpDXeDw/7r+yxKMFloct/H27+mJKWaO/+
	 31eA6/FTbAAeJll8BZ6TXK++efPoB7llF7URCq4ImM5vQMbnr7n8JeoK/ZmW2NGGqXQ7r
	 45G4+PDw3oRW+VZT2k20URhidDOp1e6P954MW6MO2Ww9su6d17lhfrJZ7SYL9O6cUGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
	b=OUCeZelw8EJVr7nCKmyMfrgI5ED+0Q0qkmW/nsIRSHfL8e7u0HHCBmlM1zJFLG1kYNDd
	 MMMFGAiaUp1FqS8QOVqqnxIqwx7I613LzLZAoi1sAd0RNaGWTPxTVdpTDZcHk9BnEEnbr
	 2lYav3LxLdSQySV7JDBPZG47nm4YzkSM2wl0n6jaVvQBAZ6MgGyUb4ZyxCv1pNtIc87b+
	 oUYgADu29bHh6KDwkZTFRaRCRqgx0Q+9n+AldXCLDdl49yBI0ZRaJKkODV3JrjP6g9hNo
	 SYpJX6enwzsSN+FIQ6Kz3sfNSJJ7pGLAcezJSftT4nw5p6z7UUxLFeGLZjw8rOUvnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ya1XZRr8;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5FF606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5FF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ya1XZRr8
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2309849c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528754; x=1797133554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
        b=ya1XZRr8zzd+EX+0nJ7REyVVo1sea8bSGkW0pTOsJYSK1Tj5EeF4VegCV/i4QgT+sJ
         KJvai8cHFbnMKWuO3CorvcRHfwPVFD/VWDHg5kENWzFBv3oIL1+wAzyJ+3B1yXqJBXSB
         jZiISAo6qOKa85DdMTPKTolveOkMFdS+YKPO8s9dvykOKzmQhjhjiFkVCWFlp09E4cqN
         uNQAh6NVFEQ919yfaSmWo6STPl2/KcKiXEKyGdv1XXXIswFOlTfU2zxydOYwa5ZwINWq
         LFN1aEEKh71CMM1MGIQu6BhfwS/4sALlG2GlZkM32+DA/oBHnKE9xmdRIzWegRj7034Y
         NeKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528754; x=1797133554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
        b=1LN9ZXr3hkn+GZAFeZ7EFi8dwKspdNFrysuW+mGWbSag8gy4+ULG+v7vtEqWiMk9qE
         sVYw+g7wxCZ1MP6GTJjPDK4fUM5BdMmBXP5Z5R+2SGlAR0s21RsbIxwsDiYpAwqj+T6q
         IXDAbaXvxawCItQYZhuTtysOjshutoPj7T0IrgaCrMnDQGGyg5qT9ZEYGIywY+qf+KI1
         PHeMxGQNmRbYGsQraKqizhLXnD87Nw375R2n1SCWbqCa0n/HBxS9OJ56QC+1dVAFvjwG
         7oo7Z3D12HQgatc+FXWhyRi7Urm0uYslHZGcbUzYQK7Z3RYssrhoMb7PAW5G24mlAcDk
         csaw==
X-Forwarded-Encrypted: i=1; AL+hErFSm2LWCHkIYayW2idyBVx68eZD+fs/CGkogmu0lvzIrhzkM9StNyfNH2qB+quYswRbhTj7qui1iVh7M0U=@vger.kernel.org
X-Gm-Message-State: APuU4Z++jmF9ccaVZNTpergn2Z7OyO1eVgKHoqdH9CYCY/IJ/9RtuKJE
	CWhKWkKBM8kxxRueRtzkkbu7rXIYguqErAyX/fyHb5lZKg8Gvh541gg3
X-Gm-Gg: AZFdTZfYxuir2OjcZ/dW/nCZWSqKVbpO3Q/BHn6am3sLfMc81Q83wAntihFl2XNrPaw
	8BqXSrKmfDClKltbUmwNtuaTNjKLa+UyAZbzO2vFaVcIlu537AdAoqmhGEnE7WSNprOO0KsRke1
	MczJKMkTA9WcrSn6ibgriqLweiHR/Ed7UpD+ceF8/tfDvtQf5eQZM+vtGIo7KQCak8/FJ8ZTY2W
	+YeCY4VeYxaQP0T85jc4MD1LYNG8/9FI5bNWVvK76Qz4rkJqHAWeuGTMvWXecayuDc+DEfYVe2G
	Jd9DoPygrGcXf8NdxymuRbFzUCqOug/JqWHLZHq50DUn+105HglElaCYKjfJQZYDP7hWjcGiUGh
	gg+ZGvq0UR2/fRiKbcy+OUe08eeKzGKvx/kO1kFNjxXLXRR4g2C7h5ZC2XT5KoPa2tud+TveBMV
	7Q6DIee8gAlE4pAOSeUDybMMlX7wWYDxjvTZBYKLyQlXvqTluRgNlOJ4W0OZs0es25Npz94P6Ai
	mIyBg35dLen3+6PknDBa+1Nos2medUVULtrHPFadZBWEdNtWFe8fPY50Il6sGKNY/rPdLvaj8b6
	Ig46j4zuhEmFZZGu0iPqTnanWn3Ai0v69i4yZ4U=
X-Received: by 2002:a05:701a:ccd5:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1b5d724773bmr5484924c88.29.1796528754132;
        Sat, 05 Dec 2026 19:45:54 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:45:53 -0800 (PST)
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
Subject: [PATCH v2 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sun,  6 Dec 2026 11:45:42 +0800
Message-ID: <20261206034545.183825-1-jerrysteve1101@gmail.com>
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

