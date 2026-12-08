Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693602;
	b=HPKE+mmOvFGVbpTbqaLOVlMrKsy/RBcIfrAvPk+hUNp21GAnvrVrr76aOm9dDLAh9AWN
	 a5WDZdVFA2KLo0Nbqcv+d3rnajxgFC7EwEi4fBSab4mTtMQBiT/2+4kGrOtlS6gw9zkLh
	 +WiWlOnnO6BNTOG5Amtty0PSa7vTjG2FD+5WdDNpofpojn3mAzKE9fNOykkORal6teW6I
	 /WYqo3bGpiYKTArFIoSr7ZNA4vqVQIQR6BOl7aTPgRSfgk7hICwGpCMs0g8ToeMZMXbee
	 uqGpP0c0FXIAy6+mGw80KSg721sVg0q13JvzMlAjdhYwVD87KZ40EKh0OETH7PQg4RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693602;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=AYNhSiFy4IrOs47bs1k89+jOn8v20cCkdWruhjAvccY=;
	b=nJEiLhKT+DaGJPxyI1+tzqs3dJyryXErd9zxiCbydc+4kX+sYtJoysJbHljxlAmJ6MrO
	 M57qYL+fC6KdzywX+pEKpAYLMZ6KhtDbHdu86Q8dwPlwzybbYuv7iCu/Nk/k9vndXyygu
	 Iiqcns3hQqomkSd+Wseyj9RGbsQsm7fevU7Yq5UndHkKJfyBrhTV4WmtzOcKsN5epkK3i
	 ADpOQO1rYUcnAl2c0DRueDY1BinXZ/okyVKw8bjQKBiL1S9xcuUMBR6GkJpxtqCOzXIfk
	 giVtuDqRwjyXx4+o7P/6A47wJTuD21nTaJ+Tm/BR9/AJPCt7cXs5J62Q+1ZdKeENCWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DH4qJDhl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D508F606A31D;
	Tue,  8 Dec 2026 01:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DH4qJDhl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693602;
	b=QPxQJ2F9C98kgUYEfPP4CXRFBvWkSNUG8Df1WcmfViZloxIChcLvboxK7fT/wFhfIyNN
	 MWUO9WTkdSi9XL7PdPKsPP0TEEmQDT4R5BIwbNZN5Fl6S66S6pyn93ue25NtZP9wEVZx4
	 Gin8Tyb70T+UlDCKE1SCo+easYWUZCdSBGMAIiVmtCvKoVctYyiKEhi3oGfvaSbse3aM4
	 0IwwKAilYuXWTMggeUNnuhFPvmAWnbUrfW0kTb5H1WRaElJ7/pgA7hXGK89w2DOLcpTlH
	 JUkMUw+iG905pUIiUBunOXfTH00EuA6bt56ddAjnMoN6amQx9bsuuEXvCjuIWKyjehA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693602;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=AYNhSiFy4IrOs47bs1k89+jOn8v20cCkdWruhjAvccY=;
	b=a+uB3QLNLjALWseQUDkpe6X+9g7WyC5i3/1c2vkOTs/zDQVC6Svz8LjnqbsXKE1W8ny1
	 Fj05Fz3XElZNQPoJhb8Nk4bG07V+ijcOGj5huRWcDo6XtRpdin/ZCIslG4jI5xAWmXVPX
	 UttLFHQ1VTiqSlvjRFdNPFzv6ZExgHw+EGioSegDVwsIKso9bLT4Hov/yzU6ckFhiYWmd
	 a2fL70vqu9B9Eoyo5cAj3n1hov5I/ealyvw6XsxD/outfXXXuMANDKUgam5uIUY+uYivY
	 dnNxZbSZNsEAePu//3IcwPcXxLMQz/jwsnCDLA9wnfNXcTYE4pa4ElcFxKFD8vB8h8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23AB31F0092B;
	Tue,  8 Dec 2026 01:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693602;
	bh=AYNhSiFy4IrOs47bs1k89+jOn8v20cCkdWruhjAvccY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DH4qJDhliRL+pOx+A2tuJEeYUgOb0DwR2x+fftdUjURHr5I/7VmOaaWjMRZmTkBVP
	 IjZEzQpiFPDEz0LgO3+jQgVEpJjlXzKW68+rA7Sf9j+kKcz+oUpwTvKbVGY4o5qKl4
	 fcdOZ4lEeYBXsZ5DRKlso2KkYa0snk1GI0GW8ED3yMZ0GT5LIj3aI5dUN09fob5Lpr
	 9wx2T5KgdWH3yEfrS/6TNFd0uYY6dDnVgef5MfRaERO/Sb2UDTTTtVwzSmvR1+UiNN
	 +tfDthfDRD35HSG6v4woeajSYiC1ScFVFV2rprRQiFSquTbiUuqbAtzoEU6+v3CSaE
	 lMJn28Rw9vVjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E4445105A;
	Tue,  8 Dec 2026 01:33:21 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: Add Surface Pro 11 5G variants
Date: Mon, 07 Dec 2026 20:32:59 -0500
Message-Id: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eICQ0Nd03TdlBJdS4MU41Qjc5PUxERLJaCGgqLUtMwKsGHRsbW
 1AMc7fkBcAAAA
X-Change-ID: 20261207-sp11-5g-dt-90d3e274eaa9
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Dale Whinham <daleyo@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796693601; l=1805;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=J/fAjYgRCPlxiNWT/HSfyQnFSzmeRkZp/NedztCgAb8=;
 b=M3jOnILHDOfazTyM/kWAkbjxYnlQr32iWNFV16k/AywKLpt/JH7yO82PE41eTSEFdBhAfsk6y
 tsNEENK3hp1BrIk5vyEA85EmPaqBzoFb6Ak6cQcyLEHRpsHdgqU4Erd
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com

Add device trees for the 5G variants of the Surface Pro 11 Snapdragon,
both LCD with X1P-64-100 and OLED with X1E-80-100, which have a SDX65
modem on pcie5.

Both 5G board files include the existing non-5G board file plus a
common 5G fragment so that only 5G units enable pcie5 and the modem
power rail. Separate compatibles also allow bootloaders that select a
DTB by hardware ID to distinguish between the 5G and non-5G variants.

The modem runs MBIM-mode firmware but use Qualcomm's generic PCI IDs.
The matching MHI configuration has been applied to mhi-next:
https://lore.kernel.org/all/20261204-mhi-sdx65-mbim-rfc-v5-1-d98d85fa2d7d@gmail.com
These device trees do not depend on it for building or booting but will
require the patch for the modem to operate MBIM and data channels,
otherwise it only enumerates on PCIe.

Feature tested on the Surface Pro 11 5G LCD model on qcom/for-next with
mhi patch above applied.

Tested-by from OLED 5G hardware are welcome, it uses the same Qualcomm
reference pins but is untested.

LLM assisted with patch drafting and testing on device.

Thanks,

---
Haipeng Lin (2):
      dt-bindings: arm: qcom: Document Surface Pro 11 5G variants
      arm64: dts: qcom: Add Surface Pro 11 5G (LCD and OLED)

 Documentation/devicetree/bindings/arm/qcom.yaml    | 13 ++++
 arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
 .../boot/dts/qcom/x1-microsoft-denali-5g.dtsi      | 83 ++++++++++++++++++++++
 .../dts/qcom/x1e80100-microsoft-denali-oled-5g.dts | 13 ++++
 .../boot/dts/qcom/x1p64100-microsoft-denali-5g.dts | 13 ++++
 5 files changed, 126 insertions(+)
---
base-commit: 3aacab7e565ecdd591d174b67a33e07d5da23ed5
change-id: 20261207-sp11-5g-dt-90d3e274eaa9

Best regards,
-- 
Haipeng Lin <jimmie.lin@gmail.com>


