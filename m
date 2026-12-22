Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797941221;
	b=4WKbPoayPhK6LMkVxaS4XMBIyLoIQ0uGZI4cYCEok3Y4ZGcV/H5SH/296kDpc1a8BVqN
	 tbFr+xC/LU2l16cBhT/ch6LicMemhwuzgZcH1RI5KiBPgc52MTkqud80QshtTYGSeL93O
	 AgmJ4G5BVTOZT0FyWpmsVnx3ZhEF3o3Nk+JhbrCqBwxpd0HyN8aX4NNed1HdRmunHQ/wB
	 Qg7qkpcnehWsi+hEX3aJB2ZwnlD4G+rHB5MKnOHotKyC8chdAq3EX2U8vRrXFUTvzzMSu
	 R2na3/RUzo7AEVdrhZeQ/5MUzfkRzeBFPyD/UJ9gBH5Hs4pk4e6B5eveDFhvw88iUjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941221;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BFasf3bqcXIAlOKeVnTNJyotxZTTLn+kubhXQvSFTMs=;
	b=EHmH32TRVZVj1jrZjvEEbUoZ+sGerbvN+Qfyhy/93yLOS9HDyWPebwtkZPOgtJF8g6XS
	 7HDFdA8TjFD01qfQ6T9bUXmxE8q+kPdnpgQOHrgmypBd9jIlizuN6s0Rpz1WXXb+OCgaf
	 mSSOktz9MBvQ9R8i2pIjlukWWtGWCxwTPh/YSqPapzLNzQSwYvCKjD57GFzcEOxb71rv5
	 rJH/NgZT6qOZT9QJFYEH1ClNAABUPH4s/0PgSB6ImJiI7nXffJx/pgMdZL5girzzerB4S
	 XzCp2Dv0P3Yi5FXEq3gb3nncJtIAn7wXPvIYMryBVptD5iC/mbgWOOD02Oy6hQIiw6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6ZiAeeo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2251D606A31A;
	Tue, 22 Dec 2026 12:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6ZiAeeo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797941220;
	b=x1f7sc2kSYkLXgK31uuWC2rv64OdqpWpK1IOjUED6s0fGRrEUE7BL9oM4+1+4Cxp6fBl
	 JXK+C9jOl/6exd0pDGy0suVeQcji0z2stoImgv3E7gGVmW6OB90fqgoYjGuKWM7pkGHu0
	 eL5yn0janCv54fld1T6MjY0uc9aohrendZddODQaqLFnswi5RmmrQGo7TFbmXvSMbaoNv
	 jOZ4LAXKpGcrWXeuxn49LRnDCD9n1zlXNH5h702GDUNouIRic93ZoP58raxu2qFP5HBOU
	 8djCtlD0rndtnDWWqr2gQDbrmnBkzejgbmov4vM5IshLUraihkDiaHFSuZgfhlwLFgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797941220;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BFasf3bqcXIAlOKeVnTNJyotxZTTLn+kubhXQvSFTMs=;
	b=zlw91RImIsNXpKlWP35ibKL7tZ8DD/QSE2t+MdSwLGpOpVVWjocCU69gzBTDV8HmyxBb
	 SSAj0ld2b+sP/9VvT7WpIuqgt37PYvOfBwJkO0vtPLZwqRODnvYPvUXoQt1/g/rEeryFn
	 RMb7FDOsIMCBMFkC1TcI8ZBFRfVXIM7x849s+qerNc//LaE6EsNboUSjptGbDQj+F5q7X
	 TIFSsyshYg+DNdhBJg0/txeyukruHYhNLUlwV7QyQEUYjS0zNqP4UAVoWA9iPiOoa/Rmv
	 M/Q0RP7yJidMwr0O0vwU8qVp/xQJqA5d1mzwEyHChxYKM0dJXX8JD0CRFauOO/omkmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 38C291F000D9;
	Tue, 22 Dec 2026 12:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941220;
	bh=BFasf3bqcXIAlOKeVnTNJyotxZTTLn+kubhXQvSFTMs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=H6ZiAeeoZv5EqEBci45kkaxTJ31tv0I6VGlTUOmu338Xv+xBdjLlMZPiMm0/ixlxU
	 EnaiNKbCNwXKju4y2tQUmYjrczvyWFAQT/OIm+ENSaHLhdIlcaSJiUKihHKQfbLBYt
	 s4/uNNZuE1MzlNsd6cc3qsaWWZRMpZDEA//liYeBDjy5VBz4MYn/PScsbwnNjKfxMU
	 fr9tL+4lDmrCIv3EuhWF9MCJReClFzVQiQvGrN/Kq2xooFcEbiEeOSsmqb3LEld+ab
	 1NiPROxh9I2uCfx4PKpYpMrU1mogOs0UO0p3E+Z0nlIMfZwKUcOCT1jXG9qtt0xyvP
	 c+RVMd6DiCWrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A911556773;
	Tue, 22 Dec 2026 12:06:59 +0000 (UTC)
From: Anuj Tripathi via B4 Relay <devnull+anuj.tripathi.oss.qualcomm.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: mahua/kalambo: Update tsens thermal
 zones
Date: Tue, 22 Dec 2026 17:36:54 +0530
Message-Id: <20261222-mahua_kalambo_dt_changes-v1-0-021a4fa31b3b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAN5nKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3dzEjNLE+OzEnMTcpPz4lJJ4iLJi3VQDM1NLMxNL48S0FCWg9oK
 i1LTMCrDR0bG1tQBONy1aagAAAA==
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, anuj.tripathi@oss.qualcomm.com, 
 manaf.pallikunhi@oss.qualcomm.com, gaurav.kohli@oss.qualcomm.com
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797941218; l=1268;
 i=anuj.tripathi@oss.qualcomm.com; s=20261222; h=from:subject:message-id;
 bh=DAlkqVHOQ5iq60sX1Obt1FwCTfdCYYLV5v0TvDdZb0s=;
 b=Ht1Twjb0F8rtOD0fGbC/64NgWLGlDBIQo9folP+oxtrgY5Ls6tAUerQPM3HNi7Kgx/oCKI5E7
 pdBurswsIC6DgJZZ78/1Zrf7t65vB6JTPNNyaV+mOKvTnGvAylcE8gB
X-Developer-Key: i=anuj.tripathi@oss.qualcomm.com; a=ed25519;
 pk=1JuZ92kX+aAIZW1F95wqhbVN5B1IIE+XmkGFlma26bw=
X-Endpoint-Received: by B4 Relay for
 anuj.tripathi@oss.qualcomm.com/20261222 with auth_id=1961
X-Original-From: Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>
Reply-To: anuj.tripathi@oss.qualcomm.com

This series fixes the thermal zone description for Mahua and its
derivative Kalambo.

The first patch adds GPU cooling bindings to the Mahua-specific GPUSS
thermal zones, which were never wired up for GPU throttling.

The second patch drops the thermal sensors and thermal zones that are
inherited from Glymur and Mahua but are not present on Kalambo. To make
this possible, labels are added to the affected thermal zone nodes in
the Glymur and Mahua DTSI files so Kalambo can delete them. It also moves
the remaining GPUSS thermal zones to their Kalambo sensor channels.

Signed-off-by: Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>
---
Anuj Tripathi (2):
      arm64: dts: qcom: mahua: Fix GPUSS 2-4 thermal zones
      arm64: dts: qcom: kalambo: Drop absent thermal zones

 arch/arm64/boot/dts/qcom/glymur.dtsi  | 42 ++++++++++++++---------------
 arch/arm64/boot/dts/qcom/kalambo.dtsi | 41 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/mahua.dtsi   | 51 ++++++++++++++++++++++++++---------
 3 files changed, 101 insertions(+), 33 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-mahua_kalambo_dt_changes-e06596493afd

Best regards,
-- 
Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>


