Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795979870;
	b=Pw7sYGrzjDeOcipDzoOP+EcljBxxgB/VAq4/ZMoolrLlB3jUJ2gUN3x1sm3HnhTwDc+g
	 DAMM2QlrE7vCIWtIa3SCXiyLHGC6Ai3d5ucGy7Lxyy1vxR63qhsXAB1vxcEBzI/84I68K
	 9iX2/mF4Ke+GcBaWkrKBxzZ24STPs1MkmCM7qJbQFJwU8Xxuml3SGJi7ZOSQrstK9Ay6q
	 QGYNhTyQZXIUxJaMapCJu3onkMuNA0wYCTmRiUMaSKn+Ve+UoPzUNBKrQ91ovkiibw7qt
	 IH5CP7hT1oyYJoSpUla/8VbSxSxpAV6xlTqg3bvU+Thj6bp0kG9ltkHZi7zAe+PfioQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979870;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Fld+XT3KNrvQnrrjKJ6pZlCjxxHrm4xu46GAl5Jhr+g=;
	b=qe6Zj4cf9s11vK93ol2xgDCBy3rsAQhBQFMoGWnIosmOwTT7Q6u4kujX/WS9ViWdis11
	 s4tIKzMG7dVk7OYVDfe3/+rS9QaLt+apt3iHdDk/5bAHHfA04obxaDVgR/6Dt31zcpZMO
	 fvMi5clbxGBUx13M6NPiUyyDq1ytB1KQzTmeNI/56l40HcOgMl1d9MGjnpGQiId9RYQCr
	 +4mx/un8c5zWmH6w3dLGFPuy4972arxcnbppmm/KmX62xZdzh1NRNNHA3jLvpIYqZK1pE
	 +nglAvryADj5Jn0UotfBGcUf1FnxkCYpsl0Q1gVF5k+jFgOC3VnpZ0J8ganEx355ixQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haxYSQ7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB48606A31C;
	Sun, 29 Nov 2026 19:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haxYSQ7z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795979869;
	b=U/FxAkgQ3IjVZ2v3HBfjHmUyXJr8MUYie3zLj1wcZQJnucLLIzSlLJ21KltH5Ld6yO2C
	 w9i7h87oSINTk0YbGFnShLGoCJ2jkGMqWkQP6TBGpq/quH6jF2muBvIcX/06S6zhQg7qt
	 bUuygaBfjQUzocfnpiY1d7KKqlktibs44mNcorsAlwPIwaniALxeSIkKi3CESk8JGhltu
	 QnJGCRcvDJmTYAE8oGsu8tx+raew7eAjYihrC7EtbaNm0apnRWFj1usYCA5A3l88rhjJy
	 j11KprQjlpjdlzhSLtCnc3f7cSPwy2AoWkbTHgn9IN5oemCyv+fjjEwCuAe7wkcxM1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795979869;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Fld+XT3KNrvQnrrjKJ6pZlCjxxHrm4xu46GAl5Jhr+g=;
	b=lBUjkz6R3VJRuuuHm0pwhIN1Nmb4L115U2iJB/wc8e0RCODD04otfA2+De8vAzPcGb4E
	 F9jLgzqOva5k4YbllyKx2S+iCHK9sv2RaztKynkWPmklvfJk8OpsrYOl4tN9GliOmItXh
	 TwzAw+NIBhnfD5JdV3yUleLkhJGNvuQYjwjuclSwTw+usr91E6uNPB3SbpRFXvag1N2Fw
	 9LCTaUk49UaeQTuq5LWLH5ytG5m92sFKCUcdBzJpSc+Hd7AY397dYkM7Y1HvVJewE/Xc2
	 UYAt5He6oA0Pjl5TBOALl8r6GeUF7LVLyeqbFEdgnbfsSCFhUd6A9IIWqznPEKXgM6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 390B91F00896;
	Sun, 29 Nov 2026 19:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979869;
	bh=Fld+XT3KNrvQnrrjKJ6pZlCjxxHrm4xu46GAl5Jhr+g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=haxYSQ7zWAirHqoaKwceps/TFktf5kdVA3ctdPnNX44wyy6JrPFXhmpLFPdKe2WFz
	 qMsCwfl/2JlrgKrJGTA/8lAY80fEHVNTtL4CxJ64k11oFQjaE/SwAOInMoFsi0loB5
	 9Op8w5+NUOHa05ELdFMQSf1vYVE9i4FDVuvQVZYh8NBYgFI0xQfj3S3+s+iwNQKjDn
	 YAWbG/wnrePVhpfZEhhTz7RAybvBVnJO615dPniQUOT8BWuC5R/Ehb2iIyOytIkZA1
	 42Pqux1SarYmJRgpRXvVxZcpxEY5GJsn2QuZ8NZhy00qQ/10/+CXnyXBsV0n0gQrnI
	 QTEwHpGX7K0+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F1654E577;
	Sun, 29 Nov 2026 19:17:46 +0000 (UTC)
From: =?utf-8?q?Alexandru_Andrie=C8=99_via_B4_Relay?= <devnull+alex.andries.aa.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: sm8350: Add Xiaomi MIX 4
Date: Sun, 29 Nov 2026 20:17:28 +0100
Message-Id: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-0-4711c4fec4bd@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQ6CMBBA0auQWTtJpyoBr2JY1HbQMWlLOkBIC
 He36vJt/t9BuQgr3JodCq+iklMFnRrwL5eejBKqwRrbEtkel0nnwi6ixu58NbiJy1EwB0m4EvI
 YyLcXb7reQI1MhUfZfoP78Lcujzf7+VuF4/gApnJ+4oIAAAA=
X-Change-ID: 20261129-upstream-sm8350-xiaomi-odin-v1-efd1c64c0890
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexandru_Andrie=C8=99?= <alex.andries.aa@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795979865; l=1283;
 i=alex.andries.aa@gmail.com; s=20261118; h=from:subject:message-id;
 bh=F/Kq38xn87H6TZZNt8FpOqb+KRmsVtOGPHJXWi3TDFQ=;
 b=ECh2zn8kKnPuHRiaPCOe7mPMuGpAfCxwJ+AD8j1VAYZ/yOPcKnc3wq6PkYerItoDUdLh5H18u
 GU7+MXbJSW2BPVd8yWJalcQd9u54+X1wqFpIMGu/d8B/FnwUWKadKc/
X-Developer-Key: i=alex.andries.aa@gmail.com; a=ed25519;
 pk=kNAqgavfB7uUd1mA8o8TszhGxzyqBwY71PGO/oK4v84=
X-Endpoint-Received: by B4 Relay for alex.andries.aa@gmail.com/20261118
 with auth_id=1564
X-Original-From: =?utf-8?q?Alexandru_Andrie=C8=99?= <alex.andries.aa@gmail.com>
Reply-To: alex.andries.aa@gmail.com

This series adds initial devicetree binding and board support for the
Xiaomi MIX 4 (xiaomi,odin), powered by the Qualcomm Snapdragon 888+
(SM8350) SoC, enabling hardware supported by upstream drivers and
bindings (regulators, PM8008I, PMK8350 RTC/VADC/thermistors, keys,
flash LED, UFS, USB 2.0 Type-C OTG, WCN6855 Wi-Fi/BT, GPU, Iris,
remoteprocs, NFC, and SPI IR LED). Display, touchscreen, audio,
haptics, and cameras will follow once their dependencies land.

Drafted and validated with assistance from Gemini 4 Neon (via
Antigravity). Verified with dt_binding_check, W=1 CHECK_DTBS=y (0
warnings), and boot-tested on hardware.

Signed-off-by: Alexandru Andrieș <alex.andries.aa@gmail.com>
---
Alexandru Andrieș (2):
      dt-bindings: arm: qcom: Document Xiaomi MIX 4 (odin)
      arm64: dts: qcom: sm8350: Add Xiaomi MIX 4

 Documentation/devicetree/bindings/arm/qcom.yaml |    1 +
 arch/arm64/boot/dts/qcom/Makefile               |    1 +
 arch/arm64/boot/dts/qcom/sm8350-xiaomi-odin.dts | 1396 +++++++++++++++++++++++
 3 files changed, 1398 insertions(+)
---
base-commit: f4585067150b85e33f60876149a6e742928da75e
change-id: 20261129-upstream-sm8350-xiaomi-odin-v1-efd1c64c0890

Best regards,
--  
Alexandru Andrieș <alex.andries.aa@gmail.com>


