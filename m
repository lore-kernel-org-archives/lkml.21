Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626238;
	b=gKaRKCM5IyT4CsgWRBpfHuC70AlvBL+l0A0O8OV6yk0f8I8KgksQIDFVdlTN2A3wBc66
	 RsEyUE9gzt6mrdLZxrN8EH4RSQAAz8mTM/ECih35nt6GBcSRPDxnwFKgfwNvzyopoiEpM
	 2UF1NIAyPjwh8z9oGl6yEL76M58H963h8qUoqlrarbmnwINc2WisWqGG1zeeXmCqoDIa7
	 KbpiMdwJ0vOe1b1GUjZfjt1ga4eC9KOfG73APfiFnNp/lmCHMhtWLneRWjLqgOyjp2sJ0
	 vh2OqS/YLWWYzlAtN62mmGeLIBIMR9TUlRmp9jp+AuO5dwn8bWuclg7MyzdCSl5pgLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626238;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=n5kxYTE+d+25hOQlQZQgyqhaFmzZ6U8xST+7rQYcMuU=;
	b=2knEkbdu8cxw8R4LaTJ31pXZQNsGNAxJrPSzHGLtp8D04CTjQdFJZ+7WXjNbJiIxzi7W
	 FsSbbUpEUBo8uYzGLSniGaJyP9jkB/ukdXznXGEecKyM5+qm1A/UTT9i8kY6leSex5D6/
	 q9gUbXJe2/IkRBG/LAn6bpY3RXi6LGd3wKikrRy9E0YyOU2pkHUcajC4LxaAosRidPDLb
	 VSPBRoW29yZl3JRwkiT5xuqQaUHkTKNsFALyDAWeIjdILe+HIp1XS4DcrVIP6jBVFoDbZ
	 eW5ttVg3daDwsy1ZTUG7r6WZ6FzBDHBDEPY7wfOykwf5Ym7PnMOpFAYvaqofulk+Sog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8666F606A684;
	Wed, 30 Dec 2026 10:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8666F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798626186td39aec00
X-QQ-Originating-IP: 2MTSkyP0f8hh72PwTlXSiZKKrEqNeAb/YAzK7Ta0NY0=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 18:22:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2635535058650642086
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH 0/5] arm64: dts: qcom: Add support for Radxa DragonStation
 6
Date: Wed, 30 Dec 2026 18:22:53 +0800
Message-Id: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOy07DMBBFfyXymkG24/gRIcR/oC7s8ZgakUfjJ
 ESq+u+kLWLBBrE80p1z5swKTZkKa6szm2jNJQ/9DuKhYnj0/RtBjjszyaUWsuYQFIzFWA1xLqB
 IKsWTJZ0C20/GiVLebrrXw53LEt4J56vjezHRadk7833GOirF3zpt9fSTKWil5dsII2aC0+6FV
 QAHK5MPOrgkrX6ZfNz8Iw7d81X9hyh9+HmmHuIn1rBKECBdUugsJRTqfy6/xDyMEY7kx+tfAry
 WHFNoDJr0yxV8Idihy3NbmRQMF6StRi9r12AQTntlai2Mcq5pTOTUaGSHy+ULtgrd2p0BAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3039; i=sophon@radxa.com;
 h=from:subject:message-id; bh=vF6OQOBoNwIm7cNGwLTQ6m+5eNnnYc5ZkxJwEAFIXs8=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt5seXDwudXnZ6cXcscc5DavnTrt3ZrnMT/ZEc9m67
 dP4LZtrOkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEzkiAQjw+c0Aa+5q6SN3unw
 ZRrKvkxdqJz54/7E24kHLAQ57d+XMDL8T5RZIHWpa1bXd/efmybmOwSVid3xyspdv/aTnZxS0xk
 vPgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Mr60+xGCU1pWGVKVTxK4k/NgsTTW4fzTwbykIPvJq9+dpMnyEGVTf0eM
	VCcl85KRd+Pu7oxZiYQAagxY5wMWtG4eqGFCq3kkKZWbuTU/7j4aH/dzejQ7IuUEZoxa3j5
	wBVizxZHdzq9pGQYYEnhexCT2Tfyx3BEhw01VQMgrSfB87Qh2obSoyPslzUW+41IFmogbeH
	CLfHmelfqtGPVWdyhZ3v16whoYLDN1PBwKrafuK4frz52FoYEddLeAXrqnaBBY8d/R7wvHE
	RCxX/h5X6ScHl0ayE28XQOL9wfayHew4fOmiN6m5B2gzb2+wcA6d2V066qwyBZTvqSMuzsE
	5bBgXwnlyemH/JVa/QEGTYGjcxbbud/hrGv7gE6IqpEOE0aDD7a5V8Ug6JkjyikQGApKFRQ
	wDb5QfGlphjDKl07M0ljMJAL5w/eo0cQxdjSzbU2WacjLZojyFRgujhjZ/ThBhmPPi12hMX
	72kYz6jUKAlThqr8vvsPLAPTqkdstztGdrUUF3PmiPgQ9GpwBCcosp21YG6ywtqb2xw3/xB
	KkG5mNcuGbD6CA7mliY+7c0jAnnEnOf7pqkayZWVGr8bKGtgeGZ4z8+jBWY+A8l4FwdvRaT
	Py/wJMfNpDGu8aHIdLknxLL+08nrSfgcbN02GFDTQAc88dFvx3FD6jXDN7h4QxFObuyPJxa
	CK/Zuw3lgyODlirbLB66eesI+lEQKXp6ftlKLMJjktxcKkbSLUnzqjSWlvAfcdvSuEqSc5p
	DatWkASIbu+O32HGfutojuG9nSEtQGJ95fnIuuY4OA7DVZUcwbQGU/dDe8HGi6eOMGnZ1VN
	RiGjid/kgP4B7cS8MythyjRs1bf9Wcd7SPdzAkcnqmxUJbjOa7fqiUbLBuzAr7Wpw4zTzlF
	Y0O/4AoSK6ccu/E6qPn35Ndf6Mx4xkWFl9dqeGoruKILMBWqm0ZySddxJmOWeFepkT+yzqp
	Gw89z9z5xrZm9LRn/GtTkJfXPwFtJj08km01aK0ugBySl+JL1kLI7U1K9RBeDgR7Q4gVNoX
	8l9i1K6cavjIqQQVBlqcUnQG16iRQVY0t+nmSZqf0zoweO91LJLBo+PZg1TylBBs7k0azCL
	PkX803yQ643
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

The Radxa DragonStation 6 (PS786) [1] is an all-flash NAS designed
for network storage and local AI workloads. It has six M.2 slots for
NVMe SSDs and two 10GbE ports.

The system combines an SC8280XP-based rCore-Q8280 module (RM782) [2]
with the RC786 carrier. This series describes them separately so other
carriers can reuse the module description.

Two TC9563 PCIe switches provide four of the six M.2 slots. This
series uses the existing PCIe switch support. The integrated dual 10GbE
Ethernet controllers are outside its scope.

The CH7218A on the HDMI path needs power for HPD before the first
modeset. The bridge change can go through the DRM tree independently.
The QSEECOM entry enables EFI variable access on the module.

The DTS patches depend on the SC8280XP PCIe QREF series [3], the USB
controller conversion [4] and the Audio PD remote heap reservation [5].

With a monitor connected at boot, next-20261229 also needs the MSM
DisplayPort fix [6] to read the EDID. With that fix, HDMI ran at
3840x2160 at 60 Hz and recovered across DPMS off/on cycles.

[1] https://radxa.com/blog/DragonStation-and-DragonBay-AI-NAS-Systems/
[2] https://radxa.com/products/rcore/rcore-q8280
[3] https://lore.kernel.org/r/20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com
[4] https://lore.kernel.org/r/20261230-sc8280xp-flatten-dwc3-v2-1-29f4c98efc14@radxa.com
[5] https://lore.kernel.org/r/20261230-sc8280xp-audiopd-heap-v1-1-a620cfb57c7f@radxa.com
[6] https://lore.kernel.org/r/20261210-msm-dp-prebootfix-v1-1-e41513b19782@oss.qualcomm.com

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
 .../dts/qcom/sc8280xp-radxa-dragonstation-6.dts    | 1454 ++++++++++++++++++++
 .../boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi  |  725 ++++++++++
 drivers/firmware/qcom/qcom_scm.c                   |    1 +
 drivers/gpu/drm/bridge/simple-bridge.c             |  114 +-
 6 files changed, 2298 insertions(+), 3 deletions(-)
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

