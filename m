Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538371;
	b=OVsLhaIKj5oQrumNRkgInYhtxvMlY+UIU5Dxqi8Rrbpws2b/L4W05pSNx40DIGRyocbK
	 CaFqYB3PHU3YTWMTXACMUO4WRtor31xYisUZlKect+soq7jpEgpHH+Fh9eh3i3C0U1Wqk
	 bx1gzgT89ZrrRQZ3vkbEhkKNQ6n8Y0lGKkLmrMH0SVj5WcRnFNHmZbEqDEBHbubdKBMS4
	 GgKNZnVpGlDg/GObOQ5yMkSFTw3+GjSw8p+FOuz37UTAgLETl0IZwbs4eBXXUollTFkIw
	 txkkETGB4OcDkfDT/dq1MVLWR7mv0p0L8nX3vdo0aaUhU/anVF5lykAkn/Dpf++TQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
	b=teA5f7paoy+9Dvlhy8xwcADwWfNtjyoz8WKiuInOhvXbUcfke2JrmDz9h8cFOuUGeN6K
	 MWQLSi3l5hqFjm0SXyMC2dXjrP3aSKd3oM2EB0Yy5PrdW0FpQr3zdoW1sO2q/SoaoLuUt
	 BnqsUhF3+aARGP5Lrt/kCV/EvonxqB7OYgGc30DxeHC8cZtv5WoM43ZUSsklZxcKPi46V
	 N7S+qYiA32EtKF+QK9+mNroelUhlzJNl2+RF0u4OxfW/qB13vcI8S2FQgcriOp7mfrHmC
	 yDcPgNxVYkqjFE/bmwVJEESboISOFITp97o2m4k2BodFhivNwWtVIIsHcBoPGp8VkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QPsq2OJm;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5AB606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5AB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QPsq2OJm
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so11852625e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538369; x=1798143169; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
        b=QPsq2OJmeE6drdGBad5jCLshh8ufdQUsDZbiY/7ydtRmme/+YPfvmfCepPLbrxIj+8
         wuuoEgFE2Nsj6wISQQbz718zOIAn2tzmXwjIe2FWNoWpyKKzWX9nDMc+pXhSKeIO9VEZ
         /Zz+l66Ns5g89PLb4Xa7E7hYwcMrRPWY8VnTnGTPFUUe1IS+rQRckAoLtXWSoif3LMZG
         4JVO0rC0WNlaHo3MNIlDYBc0OfwvbWK7Q85E8HVm/pQvAKjmsnB12+Y8R5N4F3n6YG0L
         +zaIxh9vAdBfoixQOGkXSuZIx3i+CdjO2FlbRAZKPiZrynukZ9DWI6ruBqgZP1BIhHW1
         x0xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538369; x=1798143169;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
        b=TEhrjJoqHSt9LM15RUbJ7VYRVB+v2Spav/SU/ZZqc2gSLGgu8LAt23h2hV+kaom3b8
         +acvObq6Saipb+aFt7TVl2Wh3ps347MKC8RKl89unUCdD2jC44gzQZj3Me89qZhZ6EPL
         PwZaTVU7WLm2n6Kb6moLG/77rh/TUjIsuGMaR3RPA79jXd9bHUOGEhSU0DGBEovkTR8c
         vMgWDgG2GXOd+3WDSa0SkYakxKRW3ZDJiq/PacGzvXEjcAJXxPR8W5mar90rWOexLoSQ
         Ovp7PJYricMOlP20lwCZ4NmRK1jQWWdmq1HPNL/0C+FAVS5J3/x4wX1Nqa3namBblldF
         T9vg==
X-Forwarded-Encrypted: i=1; AL+hErHL5VRr6o0EbHD1OXaztrDAzf99fcESTiFMbhkpmIthyaLFCpHle0NVTRu5XblfrwVmiLqRVqU6JYqKP4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgIQR2kYYtKlJKuZmcBCMJJlko3byr5elt5a4+M5Zy1HqyEsBl
	uGvBntGkXyrAiCwJamTf69POZBl/nN5Od/zPUmUBAqvwm22zAOt8gBpczYXpRttumPI=
X-Gm-Gg: AZFdTZcjdxNYJxcf/KkfOUbOXTWr2JF6993S5TwimYs0XCASEagtKKEkbkXGs4n7lR7
	00JnOzlj0Pohh0MzpNRDgkceugFwzQiMe5ws3TPozE1OJzb58O6yTdlSSzeR/RrKiWkDCvpCFMy
	s7YNdlBoWX3IH17LKnqQk63tpHlz2oQw8FlJwKi/n0a4hyPAz9XmJozibjbvFDQ4BedSaQQuU0z
	FPPjDR7sDQg8FJYuQA01pGAZhOEC6rfdCNYrvPpc/pL3YmoimGZzo/Omkr6iNb7RXd4TLRRlvVS
	+oaeQldIguGeBWqXDZgFuzwVO4WW8iiUbwvuMgei2QQUF3GFsUgKPRQOUkMFQa8T2jaNQNEDMcy
	2wSoP8/kGmBRT9rv92aV0tisqKx9NAFqtSVFxJt97xyYlX2UGL31Oc8jQDWu/JplcZA0r/21H/L
	r+dP8R4MYqWlKMdCMzrPWTsLVJ8cZhH0ZpG29RY8HP0ue+3CvVBnFWJYufG6FDQpD4znLgFJmzd
	g0RDWtwt46lPC9t6WHM/dhRXzdlPSbchYsaeb3eFaXzsSrZk9hz3ePSXa6hMTcFgxDEyxQyxYGp
	wYBTqQDZkSji4mugw1L0L6LhM22AQC4YsIXuo6NIZDw5uVgcu0ecc2KV4BzzmZPSaOb5eQ==
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr55194135e9.4.1797538368554;
        Thu, 17 Dec 2026 12:12:48 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm250889925e9.11.2026.12.17.12.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:48 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH 0/3] arm64: dts: allwinner: a733: Add DMA and SPI support
Date: Thu, 17 Dec 2026 21:12:41 +0100
Message-Id: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDQAxA4atI1g04GX/Aq0gXUaOmUJWJLYJ4d
 0ddfov3djAJKgZVskOQv5rOU4R7JdCOPA2C2kUDpVQ4ciVy6T12X0ZbFFlykp6bjMlDTJYgvW7
 3rn4/tl/zkXa9HnAcJ1kcN0BwAAAA
X-Change-ID: 20261217-a733-dma-spi-ae52efab4a23
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=959; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=qcgPdhSzqmWf/SbOParjMASa0ujKWNanMbHxb8AC/UY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvbvOdX/zuzSn9xWFurtxye+Z86Xeds+LUivmV7/3
 Oczp6JFRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACby/C4jw9VDEXufdFXu/3H1
 ivjW0Ctc340MFIrdPx1oCw9fyaPPLsTwV26a/KGgu/sO/3ZXWaacpfOXZ5V9Sa7UR0vpOg3Nb/y
 fmQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

This series adds the DMA controller and the SPI controllers to the A733
dtsi, then enables the SPI-NOR flash of the Radxa Cubie A7A.

The DMA controller is part of this series because the SPI controllers
use it. The request lines of the UART and I2C controllers are described
as well.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Jerome Brunet (3):
      arm64: dts: allwinner: sun60i-a733: add dma support
      arm64: dts: allwinner: sun60i-a733: add spi support
      arm64: dts: allwinner: cubie a7a: add SPI-NOR support

 .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts   |  15 ++
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi     | 154 +++++++++++++++++++++
 2 files changed, 169 insertions(+)
---
base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git sunxi/for-next
change-id: 20261217-a733-dma-spi-ae52efab4a23

Best regards,
--  
Jerome

