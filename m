Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797908131;
	b=m5NgAA8v1at954ojaNb7zNLYp0gczT8Molf9RpG3MCqaN1cg8nVzaoF7GdBc9yce/m/c
	 dWzuKUML2mE8O38rkTdjOo4dAGi/+Xww7NTUtGxIvYb6GZBqP6a96+Lp+70/HfB+bzia6
	 bTh+AUEFahNQmaFaoDsCmvI8JDZlCgNLigNYCmVE7njinUkf3tCbzGc13/5z0AiVSwFIW
	 UBYSrfjxaM99NkEPTX7qd2/ekKuTmq/w9BGne1Xq3uxVs425XAyYpOEXS2YcPQ8y1Ji1v
	 fWtCAm8SF9lBMFQQj+xOx04gDq3qtXVKG+bGVEU+ZSRImPYMcz1ZVnqHsfQVXtvB7iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908131;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jz2UVJQzlBgwld0v/V1XPrFs5N3KRAH4oA/cs61wiAc=;
	b=XJUCWKOpgoYtgmvtWg3+snaUsR9NlB8JQhQ8il0eFDCvR98WIyeFwkNlD5RUWZlRJWLb
	 nXTjKF3ZmEy3sKzsT12DBYXKsUqNWPtF2PlvgRjHKtjG+INOBbuaNUfBR/LxaYAoIeEZh
	 ZvWjB3Vqv5Pj8VxKoNXrOgvNACzDHBCXHaWxt025IRsTIy/apy7qTTP9V/52HDX++usCg
	 UIV2U/6j7180Ab4uNTyhLcVHBdeyeOJto1PBxyoFILVE4aDAew5cZCUNC+qSA61F3lX5m
	 x8/5kk1aQCpvs9v7I2ynRi04yu51LhRyjxB11ZcoaA8VQEpR8snr/zoPI/GIG425n3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLn0sUT1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333D0606A31A;
	Tue, 22 Dec 2026 02:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLn0sUT1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797908130;
	b=IGELO1/TwpSnW3Gg16eDd6ehRv9ilR5IXEgXLvebZCeTZe8oL+3vjfMw0Ha05VX1gIBB
	 FkBdFVqX2ltLetiSljeVHeO0lnH8oxL7fGXnAwhb9w5B6ts6SLkxYQ+mOyzCbFSnl1JBi
	 e/VwvVRh7YJ63Xb04Sgz2KROFZwPMlFkJ5jGwvD7fm8+FhpzcNzdRxckljaSEpPmkDGZi
	 Zpd/u/yRBOXQXGDcli099jDV0lcY9aLMExZAItgLjj5AsBKLySimFvqDFI69loHju6Ixi
	 ZwzLkwdwdwNuSGKClY+uYzDY4D22RjBhLWyjOaKqUzmZ/KQRBfdjbeZ49rNNIRtCTkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797908130;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jz2UVJQzlBgwld0v/V1XPrFs5N3KRAH4oA/cs61wiAc=;
	b=V4VPqVhgIT9SKKS4BQyIpqr1Xrq4swNRWbNsBqh7fvqao6X1yq2Cd3CTOJBXXkdzt02j
	 8R1C8dDulIz/Ms/4Q9bsHvOz/5sOAbdHbnIFstljEvnLZ4dE8A2okF903szC/B9rfn/mI
	 m+c3y3q5R8BW4ZsYG4BpVaJaT2XperE/NkzslqUFio0OEPGRL64qCBrSSrXy0//J6Nl/T
	 NaMvbK4nLahjxYcb2JhAu7pKCqYnw3Hm50Rn0YGE78xFQwiqXNBDPhgd4mx6OGJgKS5jB
	 tmMZQW9hzGpKJSOfckVo+D9YOtJ7Wm4iB0KabITPONqfYsSnn8KzAoxs3Om3MC/dTXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D8341F000DA;
	Tue, 22 Dec 2026 02:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908130;
	bh=jz2UVJQzlBgwld0v/V1XPrFs5N3KRAH4oA/cs61wiAc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZLn0sUT1D1x/Dw7y4ML53ELBy+v5IerdY/i8pZYsIqxfOltAxubvCM/8ZxDpO0hFp
	 LzVfBsPvdOJLTy516QpTA6MLt9My9eP0iFInOPXYVCPcIw3Ev73T30rqbtiWPkHmPJ
	 M3811Mr7W+Ux1ii+4QFJmba+Dr7blcw4gpOHsIhYMsu9u7sGi4QjB3ZX70eSEi1PoD
	 bbzKlko5OIQmvVmOqZQzhINyKcatGfwpNgqwa9XZvIrF9mm5NfY/5MCS6xRt/l3x4p
	 cvLrYwsEgq4GPP8qLLIzfFr+zmOfpwZzlTAqCoRZx2BAa/pqVn0CjT2ZHfUqBn3Y4B
	 XDvH8VaPg8jQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5F810565E7;
	Tue, 22 Dec 2026 02:55:29 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] arm64: dts: qcom: Add Surface Pro 11 5G variants
Date: Mon, 21 Dec 2026 21:54:43 -0500
Message-Id: <20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23MQQ6CMBCF4auQWTumrUDFlfcwLAodyyRCSUsaD
 endraxd/i953w6RAlOEW7VDoMSR/VJCnSoYJ7M4QralQQnVSiU0xlVKbBzaDTthL6R0TcZ0UA5
 roCe/D+zRl544bj58DjvJ3/qXSRIF2loZ3Q4krkNzd7Ph13n0M/Q55y9tZhbOpAAAAA==
X-Change-ID: 20261207-sp11-5g-dt-90d3e274eaa9
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Dale Whinham <daleyo@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797908129; l=2236;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=ZeQ/vUwKSQ09lOKp3DrcZcbOi/6JokuI/rMOieqVbfs=;
 b=+x2QqS7E+8o14cBhxMX2rz8hlekn0CPIJm+9ytDD3g8gXEn6IFsqZAcHuGjV9ulFadE0Is4GH
 s8Fn5ozuo55Df6KNFHUGCo1LqemYdfoRb04hI+P+GNTzlViZtWYmOhj
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com

Add device trees for the 5G variants of the Surface Pro 11 Snapdragon,
both LCD with X1P-64-100 and OLED with X1E-80-100, which have a SDX65
modem on pcie5.

The common x1-microsoft-denali.dtsi describes the modem hardware but
leaves it disabled. Both 5G board files include the existing non-5G
board file and enables the modem hardware, pcie5, and the modem power
rail. Separate compatibles allow bootloaders that select a DTB by
hardware ID to distinguish between the 5G and non-5G variants.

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
Changes in v2:
- Drop x1-microsoft-denali-5g.dtsi. Describe the modem regulator, pcie5
  supplies and pins in x1-microsoft-denali.dtsi disabled by default,
  and only enable them from the 5G board files (Krzysztof)
- Collect Reviewed-by on the bindings patch
- Link to v1: https://lore.kernel.org/r/20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com

---
Haipeng Lin (2):
      dt-bindings: arm: qcom: Document Surface Pro 11 5G variants
      arm64: dts: qcom: Add Surface Pro 11 5G (LCD and OLED)

 Documentation/devicetree/bindings/arm/qcom.yaml    | 13 ++++
 arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
 arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi  | 71 ++++++++++++++++++++++
 .../dts/qcom/x1e80100-microsoft-denali-oled-5g.dts | 24 ++++++++
 .../boot/dts/qcom/x1p64100-microsoft-denali-5g.dts | 24 ++++++++
 5 files changed, 136 insertions(+)
---
base-commit: 3aacab7e565ecdd591d174b67a33e07d5da23ed5
change-id: 20261207-sp11-5g-dt-90d3e274eaa9

Best regards,
-- 
Haipeng Lin <jimmie.lin@gmail.com>


