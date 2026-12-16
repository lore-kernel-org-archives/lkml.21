Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420254;
	b=Y8Uj1TBMryvhsotWaGI0TvoWbuPIntbm7xlosBPa+l11o3AyxApCVfJYH1481lliP3eD
	 MTLtP+4VdCbw7C2bAmUCfgRje8aIH8WW+guIyUSdn64nde1lMKQp/ZLUcaR+ogKO+CWEH
	 gzX2OK5GXhWYuAjXP66smcojF4RqB8dRGs76wooHLDptU4WeJANAusb8sKsYvoUDdaGgq
	 42ge89lMK9j3jBRr+bNv3kE30rPOa+rsRVpFhcT62j81EACnF3bWQVNEKThxULjWcekes
	 Y45LF8wHvr/wZq6V1f4sOP0Jjo5/GvO+rSeWLzU1LmXMMQ+zVIY9xrGJ+rR/6cZfgxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420254;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0nlegYrm9BeGOfKefLbegQ9XX5tAI65Hxqi2OXweO98=;
	b=NcVIAWMQvkw+5vhd2ZzOWxoU9ve8p9AqR5NoMLHrTb48i9zFUXE3up8RvEnmbnbjckLB
	 N8j94gzSzyGnzuE0BRnbHoIpwDL+9jOJdj0ppGW+Hg5s+bOzlTWdkroMxt0SQjttdhD6z
	 3LDEj/fm7vUEP7fr5rFcIOtQZfRsKRhFuUE1ViMQKyduQ2zgn52Sj6doewYqrzoV65yN9
	 X+eGO99u5IZxjXCbhKg+tfU2ohJW14CIWpCB0zVLuEPKuSKgmdxaVpkO7jcmYZHd+35VX
	 RZcWwxorhz2SihzCJo2RZYXrlqNuMtzt4dDeHCE7r/p+4SwoS/ODcIp1ZSkgMPMXT6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kK6Adf49;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236DD606A31D;
	Wed, 16 Dec 2026 11:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kK6Adf49
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420253;
	b=Pno05U7VZdr6MLacQVd2RUzrGWdzSoUW1Cw7rHP7OZf71aclsLHSumJSEBcn8jLZkTQK
	 xIrIcNVLKXJW3nDm5k9pwPauMAIdOZrfL1uJKlgU7aHyS/EgH1Yd2lL1OqBeuLN1vP63w
	 v5pWf8pfG6aUeb2ImK9ffqDBIvNZCX54poPcl6bAd6JoJLOFKQMNBv+ob5L6D959IcmbG
	 tJP+q5DA+p+N1en87dxC/pwG/AT25FpSjYxpw+wkbfehquIZQzjN/m+vEC+d3VQDwFrxZ
	 ZNX+duVebTj7ZFDY+S8H/j/X2zA4AukpJJxFO5o0nLtSytrYE5k5GYv8+N+B19YKiiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420253;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0nlegYrm9BeGOfKefLbegQ9XX5tAI65Hxqi2OXweO98=;
	b=dhXzzOgHxQLaeatL1oULqYE3wtXiEVsn0CYkJ8CRBH21Wb4b+ypoSLAM3U/VqsXOzkrJ
	 izs+eqszJ+vXR4t5Aap3wmkNM5t/Js7uZ6z3vHo/S7sS1ASbm/gBF44WJ0qAj3lrTm1KD
	 dKbBOrbGbY2U+nzeMZpt/L4d6JtksreaXjYVzXALLnPtU8O7pba1JW/qkorqcq0QJShtp
	 KC1JxrHPdY7cNERo7KkzU13YE76dbrVabKefC2b2LWJDTSvRjWH2nwWW4yHpvjh4drSBE
	 0NOVxs4IesKlNnDxJEv7h/Uu//LpDOeraCnQSobzA/JUDawulJ0vEJHv1YblmfFoExQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1EE2F1F00936;
	Wed, 16 Dec 2026 11:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420253;
	bh=0nlegYrm9BeGOfKefLbegQ9XX5tAI65Hxqi2OXweO98=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kK6Adf49PMVVu+q6irD4SqP1eIGcFFV+fKSp0J4I3T+LLDiIr454kMkMlNKbGf8uT
	 +4LjZ8xQ58u0fBOQII1fWDlMot/UBqzfLG2jjKwchD4d+ntR1jd5CzPKXUHes2SoLd
	 ge110yvrEATZHC0oZ2rIJ2kE9JZxfkGX+5dUv7NYpFtwRKyPMdYJvUPYb1Of28IA8L
	 fJLG7zFZ1AXNR4y36OBGC81r71W1bUsFubgYnXtI5ZJFrRzgMt4qzVZg7GHo91l/6+
	 UdWzpCPpeLNH4BlV3GPI1lX+pV97gzncC5qIBL22uru93quYjQFIdY2KvrO6uCVs8e
	 /zGoqZF55L3Ng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 706965464F;
	Wed, 16 Dec 2026 11:24:12 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Subject: [PATCH v2 0/7] arm64: dts: qcom: IdeaCentre Mini 01Q8X10 Hamoa +
 Purwa
Date: Wed, 16 Dec 2026 12:23:45 +0100
Message-Id: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6DIBREr2JY9zeIWqGr3qNxgfKtP7HQADVaw
 91LPUGXbyZ5MzsL6AkDuxY787hQIGcziFPBhknbBwKZzExwceGKN7CWOUE9oI0e4UmW4OUxRho
 30I2pamWkauqRZUMuRloP+73LPFGIzm/H2FL+0v+8SwkclJatlEK1Vd/f3GzCMDk3Bze/Y/4cz
 j19WJdS+gLSMgXb0wAAAA==
X-Change-ID: 20260905-x1-ideacentre-mini-prettify-a5d349d8954f
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420251; l=3867;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=+nfrxdrmD+Tze2hTHAYnSR459IFhUxae/r8CTtIigpU=;
 b=lNQkTKLNB5tA80949SObet8iHIV3oqKzgZFNpSl3lnY2vbGyf9PiEauzzQ/H1GfNICphvu5V+
 y/e16QLDvXKCbBV5aXitFpZOJqlVgs0wnTtFdwiylRbsqn2lsVJUGWM
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz

The IdeaCentre Mini 01Q8X10 (board 91B6) comes with Hamoa (X1E80100) or
Purwa (X1P42100 / X1-26-100). Same chassis, different silicon, so Stubble
and the DTB loader need distinct compatibles. Split the board into
x1-lenovo-ideacentre-mini-01q8x10.dtsi plus thin leaves; both keep
lenovo,ideacentre-mini-01q8x10 as fallback (already on the qcom_scm
allowlist, no change there):

  lenovo,hamoa-ideacentre-mini-01q8x10, lenovo,ideacentre-mini-01q8x10,
  qcom,x1e80100

  lenovo,purwa-ideacentre-mini-01q8x10, lenovo,ideacentre-mini-01q8x10,
  qcom,x1p42100

The rest fixes the common DTSI for both boxes:
- Hamoa EL2 DTB, like the other Hamoa boards.
- One 3.3 V rail (TLMM 18) powers both M.2 slots, so one regulator
  for pcie6a and pcie3.
- DMIC sample rate on lpass_vamacro (no mics, but it provides fsgen).
- Drop the unpopulated PTN3222 repeater for usb_mp port 1.

UCM [1] and AudioReach topology [2] are online, too.

Tested on:
- IdeaCentre Mini 01Q8X10, Purwa (X1-26-100), 91B6
- Hamoa: compile-tested only

[1]: https://github.com/alsa-project/alsa-ucm-conf/pull/843
[2]: https://github.com/linux-msm/audioreach-topology/pull/74

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
Changes in v2:
- Rebased onto next-20261211
- 3: Makefile fix, v1 clobbered the purwa-iot-evk-el2 rule. Delete
  pmc8380_6_die_temp too. Konrad's R-b dropped (patch changed).
  Reported by Sashiko [3] and Mostafa [4].
- 4: Makefile layout adapted, R-b kept.
- 5: rewritten. v1's PMC8380_3 GPIO5 + 2 s delay + always-on was wrong.
  TLMM 18 gates both slots, same as on the IdeaPad Slim 3 15Q8X10 [5].
  One regulator, no delay or always-on needed (Konrad [6], Sashiko [7]).
- 6: sound-name-prefix hunks dropped, hamoa.dtsi has them now (Konrad
  [8]). Retitled. Tested-on tag is plain text now (Konrad [6]).
- 7: rewritten. The port 1 repeater is not missing, it sits at 0x4b,
  not 0x4f (Konrad [9], Sashiko [10]).
- Acked-by Krzysztof (1), Reviewed-by Konrad (2, 4).
- Link to v1: https://lore.kernel.org/r/20260905-x1-ideacentre-mini-prettify-v1-0-9a87882973bb@oldschoolsolutions.biz

[3]: https://patch.msgid.link/20260905094245.0320B1F00A3D@smtp.kernel.org
[4]: https://patch.msgid.link/ap_qwdz-3WibXRjq@google.com
[5]: https://github.com/jglathe/linux_ms_dev_kit/issues/112
[6]: https://patch.msgid.link/6f14d260-b8c2-438f-957c-8a169e19bce7@oss.qualcomm.com
[7]: https://patch.msgid.link/20260905093608.2DBF51F00A3D@smtp.kernel.org
[8]: https://patch.msgid.link/1db9a798-4935-4fe7-a2a7-a66791e75a6a@oss.qualcomm.com
[9]: https://patch.msgid.link/60638819-77e0-4d7e-84d0-00afa430b398@oss.qualcomm.com
[10]: https://patch.msgid.link/20260905093945.555901F00A3D@smtp.kernel.org

---
Jens Glathe (7):
      dt-bindings: arm: qcom: Distinguish IdeaCentre Mini 01Q8X10 SKUs
      arm64: dts: qcom: Split IdeaCentre Mini into a common DTSI
      arm64: dts: qcom: Add Purwa IdeaCentre Mini 01Q8X10
      arm64: dts: qcom: ideacentre-mini: Build the Hamoa EL2 DTB
      arm64: dts: qcom: ideacentre-mini: Use one 3V3 rail for both M.2 slots
      arm64: dts: qcom: ideacentre-mini: Set the VA macro DMIC sample rate
      arm64: dts: qcom: ideacentre-mini: Fix the usb_mp port 1 repeater address

 Documentation/devicetree/bindings/arm/qcom.yaml    |   11 +-
 arch/arm64/boot/dts/qcom/Makefile                  |   10 +
 .../qcom/hamoa-lenovo-ideacentre-mini-01q8x10.dts  | 1190 +-------------------
 .../qcom/purwa-lenovo-ideacentre-mini-01q8x10.dts  |   45 +
 .../qcom/x1-lenovo-ideacentre-mini-01q8x10.dtsi    | 1180 +++++++++++++++++++
 5 files changed, 1250 insertions(+), 1186 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260905-x1-ideacentre-mini-prettify-a5d349d8954f

Best regards,
-- 
Jens Glathe <jens.glathe@oldschoolsolutions.biz>


