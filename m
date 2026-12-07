Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647727;
	b=iOPxeYwnO2pJN3zKqNXVqoTChkt2MjT3bUik+CabMwGFU9EJNYmEHljGfaY0sjcdsNgP
	 ZAnuBDvYeuugjtHFAI80elg/xmQH2ZltXYS+uXKxvz0Zffoq0PfT8DG87Vh3t5DSm+wqj
	 ny2QyZbDKt5y342x0evA1mi4w0OEa1wYkSiu1VkFUzZXCesU/6vszXM7XN72z4P1OLkwE
	 p46e0A1Yw9RSDt/75zRX/HX4nNGxRbr8DkhAR7xSiyC/Gu8jFHeojuBkZef//b7aCtQdY
	 0CbdtftJBUrx1/soYxcrhZIh+qANHwvO4Fs1VKuPdENRooCAMsUbniquEz8PAa8Er3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
	b=eScOqmPt5yA5uj7AAmxPIKvrSq+EMnOqWg9CcJ9P1RL2EeXSq7h6GwtbOzSdfEey4Rby
	 N0MFJ2IEhZwKa5O476EBs+tp6/ESvkChOVtuy8QFznkxCN5JJUiopLPXsnMheBI/ARyzw
	 A+wm18OUFnqXisys7g4+Ql7ZcgFbfTl7ODB3kTnLcnTIP5xpt0wzQZMNm2hY5jswQfmPH
	 HaLsgSLBfcC6Vp++1of+/v7p+eWidg+wmNQvD7QHfgjLcLfXAoelCUWB5Wb+Efwlxd0IE
	 7I+soDD8Id3DcdyBLMdps80ib82pTBVugglA/vt1LYSj9v4flwC86/5ijJuOIQlC0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dat8cxgL;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB68606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB68606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dat8cxgL
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2071554a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647726; x=1797252526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
        b=dat8cxgLmtLT5aQ9A7Bfz0MQZF40xqbjAdPUc25pEVONFXE5Ztxhr5e+vEOlvxy7SB
         QU9eXMShvKvCNU7jY8EAO4ZsIAwDyejg/8uTsYlq+PEMbcVI7UcaRIzqPSoaaOXT8FbA
         R02j23c9aZCLGGE4DQjFWVf0GqI3y5Sa4gbVTsBxyHmjYn5PggVVp0oa24ftPs+0NADk
         INpiODDSQIZBRHg7VCaVj+YSL7Kw/OfRLus7zqatTYo19KKJIwpjMzk3eVivS2hyj/Ye
         Wixvnh4ozBh5AKvGD6cO7YCFcrst8zadldABqIS0T3DRYZ5bLtmiF5vxjdAA4jLjjvHW
         aG4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647726; x=1797252526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
        b=z+D9VEzyQakXlauokbWbdWbNxfUTb0o6WddFK3+ch25CJdeOQWhYY5UwRyaxP/SFxH
         xY9hFToiftxkUAN0Yro1M4WYtfrxvFrEObDjwj1I9j/4o4RLwLKJuVQVtDKI8UfIG6f2
         vCaUedSdxJWHVZqh1rShzCXSqvCSNLgtP0nCIJaibsTH/kkSEmWOxehYFCXzj0Ujn6cG
         PIvQ8ZQaj/vHwu4FB8lQBLNIQEeMi2pcWA5ApvC0Ysp+mCSxF3HpFWYLQlVp1T4kxjxG
         jrnhNmkBXDsJvyzaq7IFX5tTM34rum98FWw6jvExp8LtSsbQybXoYCQlhqRbE+aQ3HmZ
         WHbg==
X-Forwarded-Encrypted: i=1; AL+hErEYyDJFhJe/oGTQFyNL7pUlCmDqPh+VuATpSGuPFmNH7zz/GWPI7cMf/p9UiwGk3KMkgO4Txf7q8zg51pU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Y9z2eoP4tbnfwE/LpSjtP7IYuSBjdaJDoTAxtaFZON34G4gV
	tKhlEY+VaxRhgELzBTnDLIdT9tSPzSd/DcBi2SU8RX0KcJgkUFAh3EMa
X-Gm-Gg: AZFdTZeYQ1HtbtsHYmj5g8gxMYvLSC34Ysyieoz5Y0xDRVownLm+Afu8SSdglD2jET0
	yUp7GhLieC215pfKCDYzzY1F9MMUQIh1D8/7sf46L3A7e8ga6OfWgrGP577Wg29tN2TyI/SFKPp
	mYR+5CsO1saX5u8RN6rjlkVcTojRZRoBRSGdU6dDnXa4qOkNpXp2SS9R2SY5umgM2/ocBgV+zph
	DIu8cj+u0LWrIhBR+zCtgDVkYBLIv4SPo9D30qdeUgiQRDo3UG3Is5/EqSfwYBewlTn4cHbnh/g
	kzv9UAD5y345SLwENbQ1jS4PasduSD0WOeiSCcvj+UmaEqILV0NgElMgA5WenQvadNErNLUIUn1
	ktVcC/07xUD6LtFWUqD1qjc2Q7OOIoZn4TWggT25dRk6mqYCtIuWkcpchtvCj2fTzXS0UB5+X8V
	bTjtk7mmo/uzakWpTpz+MauwISRdrLY3xp6+TrXpWACUFFIEW0CWFTe6JHPnpOKKrvOM/LckHbp
	rc7/ZeFXOmfEHvIXM5COhQcbC825t6XPS7d4ud3ba4wcPuXKyDrhR+uj1BjBcXa8I4opgLa3+U9
	19bsmtXfZGa4YxS2kgPDKhS9ASBJS5K9tINXaWI=
X-Received: by 2002:a17:90b:5190:b0:3a8:3f1:25db with SMTP id 98e67ed59e1d1-3b5cba76899mr9740622a91.16.1796647725769;
        Mon, 07 Dec 2026 04:48:45 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:44 -0800 (PST)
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
Subject: [PATCH v3 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Mon,  7 Dec 2026 20:48:35 +0800
Message-ID: <20261207124838.434594-1-jerrysteve1101@gmail.com>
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

