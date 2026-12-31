Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699554;
	b=1nYZhDKaAaHmdkUgC3Cx+dWZc491kSjEbcqe6zquV9W9vDbih1ipxQwNBvuVkx+nQPqj
	 fkxSEa2YKpcW5rCqSjyNP6ExCzQW4AN7HnkrAur+gf/seb3ZL1O/zaY3gmPUNjfEVFrip
	 l1CGJFz9N/iurpR/xgMWK04MmR6Ls0WwmeBh+A+tyhUeJT1R61XWCjuyZDUye24a7a/db
	 Z6Yd+HtJwmUx8HpE8YoDSR+juWCJdNvdRUOPAU5szneuyOZDdPFYhg8eAcrttpmJ7GYXZ
	 q9Al0+4LTlxnRRuPpL3joeabfFP/wcEHfbP79yxMaZ73Xae2XPp8K5e9wcp/NkABEqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699554;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=RkVvtEOHCkyAgC5qNx0MGIHg/dghcgH1K3wjI6y7vjo=;
	b=Uy9A4YXYah4ufXHmkoxQGjQY2NGsMgOqF1kztWvBTXKCNxz2CAi5i8E4BeqRBIXJ6HZv
	 9+fyLFG7n0QlewI2HkrG1duISk8KDEoyM8G2tIOHAbSxgfxo41xf8WOR6AUXsuAsk2Cf2
	 qFRtkdej8JdTc+A92lClq3VGaVlPHc/vk50Pw6tLtVjiOcT8K8uPKYJQ6r+pdMXcTSdcn
	 hAqe453MW951p7JDAmc787fQ/Ol5jG4FwU7N4ejbKLhPl0ne1LmGVRuPhtYNjaUNg6mqt
	 6ZUA4pXrPNFkw664DtqkE5XE5Qh8X2G7u1yrusbq0J3/cjlM2udpjvHswz5V9+gkC4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6BA606A31F;
	Thu, 31 Dec 2026 06:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip4t1798699495t9fcb14a1
X-QQ-Originating-IP: zvsTP9JSsIf9ULqFcHHejMnE9fchqHlUR6e7ZHtwIq4=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 31 Dec 2026 14:44:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4390782785766858356
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH v2 0/5] arm64: dts: qcom: Add support for Radxa
 DragonStation 6
Date: Thu, 31 Dec 2026 14:44:29 +0800
Message-Id: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WR3UrEMBCFX6Xk2pEkTfOziPgesheTZOJG3G23y
 daVZd/dtoqICOLlgZnvzJxzYYXGTIVtmgsbacol94dZyJuGhR0enghynDWTXGohWw5ewVCM1RB
 rAUVSKZ4s6eTZvDKMlPJ5xT1uP3Q5+WcKdWF8Tox0PM0+9WOM7akUXH02zd2XTQlWWn4eYAiZ4
 DhzYRLAwcqEXnuXpNUPI8Yz3oZ+f7+g/wClF6yVDhBfQwuTBAHSJRWcpRSE+h8LTzH3Q4Qd4bD
 cJQC15CH5zgSTfrA8FoJZ7HPdNCZ5wwVpqwPK1nXBC6dRmVYLo5zrOhM5dTqwJb5dLrUf39ZyJ
 rGm9XsPazSmi8YrhUryb++w7fV6fQcx+XCo5wEAAA==
X-Change-ID: 20261230-b4-ps786-dts-4e2440f8e6fb
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3941; i=sophon@radxa.com;
 h=from:subject:message-id; bh=FZfb95yT/oxwbUfdb3CFmqgoUhIhJTUNJqr4iDVHPeQ=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmP++5x/mXRcztPBlS8Z35ewQXi9vhzbNa/jxdV13ks
 eXdv8ctHaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACZyUJeR4Xm1TcH/kxw1Ok3X
 D36+ebApvTRqEu9DFzmfzqs5wiotRxgZph3fskVp05bmhw/PGbZeKDMsreO0OaZzxryDy+PbM60
 pvAA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MSyoPQEuxKCuGE6Y67qa//G54+QNLPbR1WDaSAwjgP4p4WFngGuLTEAL
	M4weDyPv6gLZV2E6smEz3Ct/0LbDZGyCa86A4NGV04hFfTy2g40t02Zsml309bLsvjEP2AX
	Iwj4oq85z1qb3FFiql94xiUeSbFGRySFLzImuIRrQVmxnnRkh3VzKg97n0x8OFSe8rVe4a/
	NJ5GTSwVmQx7yBAjgff8EDpAgotBJIT8ImN6TLqCVinGJvpDKkP7MATr1lt1SFCyw3+lmfj
	ZdYbfgg0OXT0pLRc69odxW9AXGYBRrxExyb7GGYD5jjyMVn1UPHl77jbAN0FBBXWtV2odxR
	1jd8OnM/g8Gf3AaTC+XQKQy6f/+FER6C88D6MHWWUUKQOYG4BBMcCy17gEBN3B3LWHV3g0R
	6uGgPUjz859X40i6Dsej1aZU+sf/GYJlsrEVv2VzPVYHeWLV363t3mQRTSDwB/sxaUh3R8N
	KRYThPZGoUBqi4I4fUFHnVwD7rQ8LTsa6AVga6KTya3DUTQBoVOS2bnBzVfY+Qk0jG8/8NK
	PyezkcESEtOK8UrqpuBKewHExeEhb+wURvMB4DUtynIjzd2ewazsPQotHQlqy4TtatS13PI
	lAH+LTrs4AziYv4vNysVS3d4CU39nA8Bob2cOd0ljnDMqZT9WSFJvsYRCBNtGfs1bgaZ4PB
	RMuj8ykQJ4FbZMAdM5UoU98fenuyJt8v1AaGKaK0FryaXn+VVYxQLrFfvDplmhPvmAjzrVm
	bw5hsB/z2qlEagSu4oJhqebMKE20c9wjCtDnGRLUi3PzMMMDj1qxWRHX+dmkuTimZwnJaTu
	4vyAZVfMlRwmItIhKF/12+6bm5PzQj6eS85NsJoqcZNLaEGCQUXboC9JxTIkm4NlWcwPJth
	ITeEt7VK+2qTAs4br8h3olwNw21WH87r/o53Dcfa9sFa5igXI/rmiTeAGzW0FvfrdxHV6Vy
	cv4xGlrrZbKrwAPuyFJBGwu4v47Ib+xyECp4NAp8LjXUVdpDLEbwY0DxiF9qI5wQYqca2Oz
	HkZdczGMKcl82WSb/7tUO3kDzspuZn0o5RZkd+2vNOmTONu++c
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

The Radxa DragonStation 6 [1] is an all-flash NAS designed for network
storage and local AI workloads. It has six M.2 slots for NVMe SSDs and
two 10GbE ports.

The system combines an SC8280XP-based rCore-Q8280 module [2] with a
carrier. This series describes them separately so other carriers can reuse
the module description.

Two TC9563 PCIe switches provide four of the six M.2 slots. This series
uses the existing PCIe switch support. The integrated dual 10GbE Ethernet
controllers are outside its scope.

The CH7218A on the HDMI path needs power for HPD before the first
modeset. The bridge change can go through the DRM tree independently.
The QSEECOM entry enables EFI variable access on the module.

The DTS patches depend on the SC8280XP PCIe QREF series [3], the USB
controller conversion [4] and the Audio PD remote heap reservation [5].

With a monitor connected at boot, next-20261229 also needs the MSM
DisplayPort fix [6] to read the EDID. With that fix, HDMI returned to
3840x2160 at 60 Hz after three DPMS cycles and six platform suspend
tests (pm_test=platform), including three with no test delay.

OpenAI Codex assisted with checking Sashiko's review against the
schematics, revising the bridge and DT patches, and running build,
board and fault injection tests.

[1] https://radxa.com/blog/DragonStation-and-DragonBay-AI-NAS-Systems/
[2] https://radxa.com/products/rcore/rcore-q8280
[3] https://lore.kernel.org/r/20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com
[4] https://lore.kernel.org/r/20261230-sc8280xp-flatten-dwc3-v2-1-29f4c98efc14@radxa.com
[5] https://lore.kernel.org/r/20261230-sc8280xp-audiopd-heap-v1-1-a620cfb57c7f@radxa.com
[6] https://lore.kernel.org/r/20261210-msm-dp-prebootfix-v1-1-e41513b19782@oss.qualcomm.com

---
Changes in v2:
- Use regular system sleep callbacks for the CH7218A, order them
  against the display controller and retry power-up at modeset.
- Bind CPU throttling to the existing 95 °C passive trip and keep
  the PMC8280C critical trip at 115 °C.
- Clarify why the PMIC RTC is disabled by default.
- Keep the Ethernet PHY I/O and core supplies on.
- Let the E-key socket control its 3.3 V supply and mux UART2.
- Describe both USB-A connectors and the hub supply.
- Use LED functions and enumerators instead of labels.
- Explain why the video codec remains disabled.
- Link to v1: https://patch.msgid.link/20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com

---
Songjun Li (2):
      arm64: dts: qcom: add the Radxa rCore-Q8280 module
      arm64: dts: qcom: add Radxa DragonStation 6

Xilin Wu (3):
      dt-bindings: arm: qcom: add Radxa DragonStation 6
      drm/bridge: simple-bridge: keep CH7218A powered for HPD
      firmware: qcom: scm: Allow QSEECOM on Radxa rCore-Q8280

 Documentation/devicetree/bindings/arm/qcom.yaml    |    5 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 .../dts/qcom/sc8280xp-radxa-dragonstation-6.dts    | 1502 ++++++++++++++++++++
 .../boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi  |  717 ++++++++++
 drivers/firmware/qcom/qcom_scm.c                   |    1 +
 drivers/gpu/drm/bridge/simple-bridge.c             |  152 +-
 6 files changed, 2374 insertions(+), 5 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-b4-ps786-dts-4e2440f8e6fb
prerequisite-message-id: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
prerequisite-patch-id: 693302682a8f23631b9f2af8a7ee96a66b141be7
prerequisite-patch-id: bfa91a2e53da909cb51a49757b6cc756417b449d
prerequisite-message-id: <20261230-sc8280xp-flatten-dwc3-v2-1-29f4c98efc14@radxa.com>
prerequisite-patch-id: c9ec5852c9d63a3187b800bc2ecf18b3bb60990c
prerequisite-message-id: <20261230-sc8280xp-audiopd-heap-v1-1-a620cfb57c7f@radxa.com>
prerequisite-patch-id: 16194a569ad62ac5645b29a64087cc4e46e1dc93

Best regards,
--  
Xilin Wu <sophon@radxa.com>

