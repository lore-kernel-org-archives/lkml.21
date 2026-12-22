Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958826;
	b=qmHwS7TpOh+TkyVrh+etS6PRVUCBgZgbLLJqIAXgCbpgitwxVuYCV0DKqAVYG2pt3n2h
	 JW/9mTuZMGIfgLyBqe0BlVU5+3IxaT6Oo7tKduuuwrL3qcPwFMVuyYlT0H+z76yDmV3gm
	 JnxytV+6J+p0hi+vq8pPf8c6kowbPU4s3Ts1Oe38iuggJ7ffE4cywHxNAJF55SEC7rmqj
	 cF6phWxF6yeRLslqIB2JcKsgypbfOoBCOHG1fN4I+WDRF/8JNKuTFJrA12lPtb19+69JR
	 ZT85uVO3qstXgsJ1qIjBh2UmmvOzQY9U1A4RKx9Vfw6MOsbtoXrnAXzQyc60KNHpm0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958826;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=EGT9ikh8XWHf+pBRS/+o3pFyGnBk05xAkBNoiSvox60=;
	b=Ei1o1DtjypNoNMhyjzA6huT71iOVWNG799SFzM5Y4Ep9OvJL7KG1ywWEUjUAHAMzclWh
	 AO/4aZhS2Au0eE0a+RBwEZW3F2ovkArPemDueZTRWzrM5g0QEOSQWDjaxsQwp5lkuaE5Q
	 FZZ49eEa9xaGw15ly7QM3xDbfbxLHnDv0jw8gp6YL13dQi79zFMl+p3Ra1S1IoXEYnwtY
	 u844X33tOMFUe+sMoQ23bn5YWI8A3ZJNmKjcYQFAK+OctGNvxYDXP5H7l+mtPZgJr+IPX
	 7aM+toCcjP9LAzkE2y8atoLaTxx17efneNEeZfm/kEzAL5c9pOsSjdYDHX1xjK8Y/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=AKq8bfRS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p9xM02gP;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE10B606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE10B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=AKq8bfRS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p9xM02gP
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 299A07A01C1
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:00:24 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 12:00:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797958821;
	 x=1798045221; bh=EGT9ikh8XWHf+pBRS/+o3pFyGnBk05xAkBNoiSvox60=; b=
	AKq8bfRS5A3Iel9zOZ5U0qsfrGzB14Li9Q6//M8YoIsUttyy4D0H7Ldp6ipukNVA
	Hxe6Qv8SfI96QzB+rObKjvcCPz6T4UtBfPA6IK/8XgtmHnW806wS5R8azoiRxvAK
	hh38UzaDVU0xw6IJm3tdWH+u2D23cJhw+9gBdOqUQcJpAFLDSDrliuBT/dpifh4e
	17jN/1/Lmv6GUF/UwvV0okGnzOgLOXx1A8jagoh2QvktGM6uP3v8vaQoL0TpeiBV
	+dpWcW0hVwhXey/ryIWVp5SByS1S/zMzRodnQqT8noLQ3zSw5Q8IvgrFji6KXILb
	tnocU6CiWf6hFsB2KHsPfg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797958821; x=
	1798045221; bh=EGT9ikh8XWHf+pBRS/+o3pFyGnBk05xAkBNoiSvox60=; b=p
	9xM02gPKDAmPd5LxQErMMZHUOQGNFFoaM4TUFIG+tVNP5dQvK7aveRIkG6hVq1mn
	2U3VoRW6uH5NeHm3ALCRcmV9F5jcRK0aX+Th9V+Ks4ihp/fYbQDuPCje7QLlNZ/L
	yNSxnoPzuFAoQfek0Ba5QnIn6eRXmbmj2UYi55y9UwmHE3nWkynq2AMluVBARtuu
	ki+nS2IJN3goCYWRa45n8jr6W+tqxwRFarFrH+0EvAmyxizZIubEedyYo7f2Xq7q
	mWGmBoQjr6Z28HJZnIZYibbfBvzifEIGKceEr+wXSHOa7ihPxovOto//27+4DS3t
	x48/LyJ/k/M+3rfYCUk+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797958821; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:L+4ZCd+VE9fSgrkjKSdvqox8EVTyndH3qB8IyuC5rsAw3Fs
	Zw+tKGGliqQ4y4eyGftwf0ywP7THgWo1PTMDzrhY5fYavxU8M/wpfDuJUh4VGOTr
	q7sDKNERAWmZ6zST/UbGpQzi6Xr+lauE75PSnsyBlqwsSg1nnhR8gR19O4bj3r6u
	NZx3jlV/faNxTDeCxch7BycEE+SJqCJHGw3EIvq4vkRwSMK5V9tZZYiWBfFn4MsG
	9QpZ0Anspq+grxixcf06S0KKj6OowTUwTGx093du4hkbukNhLjI15tOtk6+k8n4H
	m51zG0NMxb0y8PzZ9EitOkxhajJVTsif+9pnYbA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:M8XvrTfhZeiuPV51YzNeM46C94H1yTayD2yH7//yP3U=:CCyS1vAv/VhKgUgckkut/IQOkhfpxWUKxFPsXpe8stQ=;
X-ME-Sender: <xms:oqwqaxsgqlODGXu1dVLIvMgbx4xGd9SUY0-XMmH9_7g0yDT6ZkoC-g>
    <xme:oqwqa1TBula7ClgkKpDz9ZH-808sJJTuq2ZLb7ppxAl28xWgIyAxw2BPwqcA_YxbJ
    J8-bgXlzw3hkBt5kvYWvM-RpqweR22VM2VjIN371BBw9Yz9Y8-zhSA>
X-ME-Proxy-Cause: dmFkZTGeetqMb7q2DS2kXCXPFOqVKfsgRHTj6B3RH2fW4/h49aE+qEF1cLCtnnPzoriQ9J
    LMITzmfhvO4tmfd1XvhbTfQ8mRvIkpOnZ71YzPDSX1QUVqqExSCtkvyOKWQBZoxIJ4SMEX
    396nsZvJYB7j2zPUdqfdMLV/fjJMeXL2vVA0j6Tdzkbe1XamThwHExngbk6ZlY8Qoszo+5
    YvGq/j6STjz3oSv2+Rn0PfgfCM4GtgPXRzquPYpB5jgmowrJUK0Zztv29ayUl/slAks5cO
    5aYVMEiqC1QwQQD8GwsljXLr7emTTwKwgtm25JgOLFIKa9AjECpPzGZniBvywXKVdahNmo
    m6rt4sraCVqsPg168qTKyI2ItO66BxwckU1vP9387l2mxkTEO+SJyJZ2hnPbBYXvLuIW2a
    uhjSCoYVcfFv5pBRHQMjyelYSJ8QGwffYO3BOWdZWpIj6a23yDsu6FEuayt+FcIiWBWY19
    M5qKSH/EoZtZCiop/CjPKwZ6Ep5e6KwvQrXTeiqEzlxTQWQQGCb1LNT/bU918CzABcqHWp
    ZRhUD2ZuPl/R2H2FVQcpJlbZRdTbOyjIDqsbDxvRG9YwXEFqMjDoUq0ik5h3KDS66dH/vY
    8TndY5J1n3mg/PzjPnFBwUKwsLEIHRAiSCqvNmZ5ZYy4s2WYyxQWE9ze1z4g
X-ME-Proxy: <xmx:o6wqazZkg3keuh_p2ttWmp8K6MbXMJfqTW6kqAb-cEjNwmZ-lgb2bA>
    <xmx:o6wqa5QV7xnNZwEGwXtgcnVtfific2cTnukq6Vnsbqf7NjNPIxcBag>
    <xmx:o6wqa-S6sbc3XLmSmWqoXRVgiMU4xRrGxcK9TLyvBW_0gF8uEOak_w>
    <xmx:o6wqa1SVZmy9zE43nVKF2FG_ceVJbPBFSfRTp9YCrvCsnnBcAmy3lg>
    <xmx:pawqa1g05Ggq8uDBhCJPI2lNgQWusmKTxWPXLeWBLxCHNktN_pCCfdET>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7B6F632A009E; Tue, 22 Dec 2026 12:00:18 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:59:58 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 soc@lists.linux.dev
Message-Id: <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
In-Reply-To: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
Subject: [GIT PULL 1/5] soc: devicetree updates for 7.5
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9=
cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-d=
t-7.5

for you to fetch changes up to 4f023619e772f45ee3b6379dbc92fda0e64cbc84:

  arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs (2026-12-18=
 12:03:11 +0100)

----------------------------------------------------------------
soc: devicetree updates for 7.5

This is another massive update of devicetree files, and dominated
in both size and number of patches by the Qualcomm Snapdragon
platforms on arm64, with about 450 of the 1500 total devicetree
patches.

On Arm, we have several new SoCs that are all part of existing
CPU families:

 - Rockchip RK3506 is a low-end embedded chip from two years ago,
   featuring an unusual number of three 32-bit Cortex-A7 CPU cores.

 - Qualcomm Kuno is another Cortex-A7 based SoC, this one with only
   a single core

 - Allwinner A733 is their currently fastest SoC and the only one featur=
ing
   "big" cores in a long time, this one is used on a few single-board
    computers and Android tablets.

 - Apple M4 Pro, M4 Max and M5 are used in laptop and desktop computers
   and are added now that the Asahi team is making progress getting
   more recent chips working.

 - Qualcomm Maili is a new SoC using eight Oryon-3 cores.

 - NXP i.MX937 and Qualcomm Kalambo are variation of i.MX952 and Mahua,
   respectively.

For RISC-V, the story is a bit different, as there are four completely
new platforms that each come with their own licensable CPU cores:

 - MIPS Boston is an FPGA based development board for the p8700
   RISC-V CPU core.

 - CVA6 is another FPGA based RISC-V implementation, this one from
   the OpenHW Group

 - Tenstorrent Atlantis is a SoC platform using 8 high-end RISC-V
   Ascalon cores made by Tenstorrent

 - UltraRISC DP1000 is a "desktop grade" SoC platform using UR-CP100
   RISC-V cores

In addition, there are exactly 100 new boards. About half of those are
for the new SoCs already listed, the rest are unsurprisingly based mostly
on the usual i.MX9, Snapdragon, Rockckip and ASpeed platforms.

----------------------------------------------------------------
Aaron Kling (5):
      arm64: dts: qcom: qcs8550-retroidpocket-nova: Remove pwm backlight
      arm64: dts: qcom: qcs8550-retroidpocket-nova: Enable panel
      arm64: dts: qcom: qcs8550-retroidpocket-rp6: Remove pwm backlight
      arm64: dts: qcom: qcs8550-retroidpocket-rp6: Enable panel
      arm64: dts: qcom: sm8750: add cpu OPP table with DDR and LLCC band=
widths

Abduwaris Nurmemet (1):
      arm64: dts: rockchip: fix SDIO Wi-Fi on the Sakura Pi RK3308B

Abel Vesa (11):
      arm64: dts: qcom: glymur-asus-zenbook: Drop the CMA region
      dt-bindings: arm: qcom: Describe Eliza CQS eMMC and UFS variants
      arm64: dts: qcom: eliza: Add FastRPC support
      arm64: dts: qcom: eliza-cqs-evk: Move sound card support to Eliza =
EVK generic
      arm64: dts: qcom: eliza: Separate common CQS SoM and eMMC configur=
ation
      arm64: dts: qcom: eliza: Add CQS EVK UFS variant
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe the HD=
MI port
      ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to WiFi pwrseq
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add touchscreen=
 support
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe WiFi/B=
T M.2 connector
      arm64: dts: qcom: x1e80100-dell-xps13-9345: Describe WiFi/BT M.2 c=
onnector

Adrian Ng Ho Yin (3):
      arm64: dts: intel: agilex5: add USB3.1 controller node
      arm64: dts: intel: agilex5: remove usb0 in Agilex5 SoCDK
      arm64: dts: agilex5: add support for debug daughter card

Ajit Singh (2):
      dt-bindings: arm: qcom: Add Vicharak Axon Pro
      arm64: dts: qcom: lemans: Add Vicharak Axon Pro

Akhil Narayanan (1):
      ARM: dts: imx6ulz: Configure UART2 pins on BSH SMM-M2 variants

Alain Volmat (4):
      arm64: dts: st: add delay on imx335 reset gpio on stm32mp257f-dk
      arm64: dts: st: add delay on imx335 reset gpio on stm32mp257f-ev1
      arm64: dts: st: add delay on imx335 reset gpio on stm32mp235f-dk
      arm64: defconfig: enable STM32 camera drivers (CSI/DCMIPP)

Alastair D'Silva (1):
      arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain contr=
oller

Aleksa Paunovic (8):
      dt-bindings: riscv: cpus: add mips,p8700
      dt-bindings: riscv: Add MIPS Boston board compatible
      dt-bindings: interrupt-controller: Add MIPS P8700 APLIC
      dt-bindings: interrupt-controller: Add MIPS P8700 ACLINT MSWI
      dt-bindings: timer: Add MIPS P8700 ACLINT MTIMER
      riscv: dts: mips: Initial support for the P8700 Boston board
      MAINTAINERS: Add entry for MIPS RISC-V SoC support
      riscv: defconfig: Enable MIPS SoCs

Aleksander Jan Bajkowski (1):
      arm: dts: xilinx: parallella: Enable QSPI and NOR flash

Alex Elder (1):
      arm64: dts: qcom: qcs6490-rb3gen2: add endpoint buses

Alexander Koskovich (8):
      arm64: dts: qcom: milos: Add Iris VPU v2.0
      arm64: dts: qcom: milos: consolidate IPA properties
      arm64: dts: qcom: milos-nothing-asteroids: Enable UFS
      arm64: dts: qcom: milos-nothing-asteroids: Enable Bluetooth
      arm64: dts: qcom: milos-nothing-asteroids: Enable WiFi
      arm64: dts: qcom: milos-nothing-asteroids: Enable IPA
      arm64: dts: qcom: milos-nothing-asteroids: Enable panel
      arm64: dts: qcom: milos: Add Adreno 810 GPU and GMU nodes

Alexandra =C3=98stermark (3):
      arm64: dts: socfpga: agilex5: add the service layer interrupt
      dt-bindings: arm: altera: add Terasic DE25-Nano
      arm64: dts: socfpga: agilex5: add support for Terasic DE25-Nano

Alexandre Rapaille (1):
      ARM: dts: qcom: msm8974: Fix WCNSS wifi interrupt trigger type

Alexey Charkov (4):
      arm64: dts: rockchip: Describe the Type-C port on RK3576 EVB1
      arm64: dts: rockchip: Describe NanoPi M5 Ethernet PHYs by their ID
      arm64: dts: rockchip: Drop NanoPi M5 PHY reference clocks
      arm64: dts: rockchip: Enable ALDPS on NanoPi M5 Ethernet PHYs

Alexey Klimov (3):
      arm64: dts: qcom: agatti: add LPASS devices
      arm64: dts: exynos850: add ADC node
      arm64: dts: exynos850-e850-96: add soc thermistor node

Alexey Minnekhanov (3):
      arm64: dts: qcom: sdm630-sony-nile: Set pin properties for volume =
down
      arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen interrupt flags
      arm64: dts: qcom: sdm630-sony-nile: Add missing SD card detect GPIO

Alice Guo (1):
      arm64: dts: imx91: add U-Boot bootph properties

Alyssa Milburn (1):
      arm64: dts: apple: t8122: Add PCIe device nodes

Amelie Delaunay (3):
      ARM: dts: stm32: add iwdg1 node on stm32mp151 SoC
      ARM: dts: stm32: enable iwdg1 on stm32mp15x ST boards
      ARM: dts: stm32: enable arm smc watchdog on stm32mp15x scmi boards

Amir Dahan (1):
      arm64: dts: qcom: sdm845-lg: Fix dark corner in backlight

Amit Kumar Mahapatra (2):
      arm64: versal-net: Add SysMon and thermal zone
      arm64: versal-net: Remove cdns,is-dma property

Amit Sunil Dhamne (1):
      arm64: dts: exynos: gs101-pixel-common: add USB-C PD timer and rev=
ision properties

Anand Tiwari (2):
      arm64: dts: qcom: hamoa-iot-evk: Add eDP display overlay
      arm64: dts: qcom: purwa-iot-evk: Add eDP display overlay

Andre Przywara (2):
      arm64: dts: allwinner: a133: add ethernet aliases
      arm64: dts: allwinner: add Radxa Cubie A7A board

Andreas Kemnade (1):
      ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor

Andrei-Alexandru Bleortu (4):
      dt-bindings: net: wireless: qcom,ath11k-pci: add QCN9074
      dt-bindings: arm: qcom: add Ubiquiti UniFi U6 Enterprise
      arm64: dts: qcom: ipq5018: enable the PRNG by default
      arm64: dts: qcom: ipq5018: add Ubiquiti UniFi U6 Enterprise

Andrej Picej (2):
      arm64: dts: imx8mm-phyboard-polis-peb-av-10-etml1010g3dra: Fix dis=
play glitches
      arm64: dts: imx8mm-phycore-som: Add CMA reserved memory region

Andrew Gigena (1):
      arm64: dts: qcom: sm8150: use standalone ICE for UFS

Andrew Goodbody (5):
      ARM: dts: omap: dm816x: Fix pinctrl range
      ARM: dts: omap: dm816x: refactor and align MMC node
      ARM: dts: omap: dm816x: Update USB node
      ARM: OMAP2+: ti816x: Remove hwmod code for USB
      ARM: dts: omap: dm8168-evm: Correct SD card pinmux

Andr=C3=A9 Draszik (2):
      arm64: dts: exynos: gs101-oriole:: Revert "arm64: dts: exynos: gs1=
01-oriole: add pd-disable and typec-power-opmode"
      arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time

Antoine Gouby (6):
      ARM: dts: imx: Add generic HDMI overlay
      ARM: dts: imx6dl-colibri: Add HDMI DTBs
      ARM: dts: imx6dl-colibri: Add Toradex Capacitive Touch Display 7" =
Parallel
      ARM: dts: imx6dl-colibri: Add Toradex Capacitive Touch Display 7" =
Parallel with Touch Adapter
      ARM: dts: imx6dl-colibri: Add Toradex Resistive Touch Display 7" P=
arallel
      ARM: dts: imx6dl-colibri: Add VGA overlay

Antonio Borneo (4):
      ARM: dts: stm32: move arm smc watchdog to stm32mp151 SoC
      ARM: dts: stm32: add watchdog0 alias on ST stm32mp1xx boards
      arm64: dts: st: add iwdg1 and iwdg2 support to stm32mp231
      arm64: dts: st: enable iwdg2 on stm32mp2xx ST boards

Arnaud Ferraris (1):
      arm64: dts: qcom: sdm670-google-common: set chassis-type property

Arnd Bergmann (43):
      Merge tag 'zx29-dts-7.5' of https://gitlab.com/stefandoesinger/zx2=
97520-kernel into soc/dt
      Merge tag 'vexpress-updates-7.5' of git://git.kernel.org/pub/scm/l=
inux/kernel/git/sudeep.holla/linux into soc/dt
      Merge tag 'qcom-arm64-for-7.5' of https://git.kernel.org/pub/scm/l=
inux/kernel/git/qcom/linux into soc/dt
      Merge tag 'tenstorrent-dt-for-v7.5' of https://git.kernel.org/pub/=
scm/linux/kernel/git/tenstorrent/linux into soc/dt
      Merge tag 'samsung-dt64-7.5' of https://git.kernel.org/pub/scm/lin=
ux/kernel/git/krzk/linux into soc/dt
      Merge tag 'samsung-dt-7.5' of https://git.kernel.org/pub/scm/linux=
/kernel/git/krzk/linux into soc/dt
      Merge tag 'amlogic-arm-dt-for-v7.5' of https://git.kernel.org/pub/=
scm/linux/kernel/git/amlogic/linux into soc/dt
      Merge tag 'amlogic-arm64-dt-for-v7.5' of https://git.kernel.org/pu=
b/scm/linux/kernel/git/amlogic/linux into soc/dt
      Merge tag 'thead-dt-for-v7.5' of https://git.kernel.org/pub/scm/li=
nux/kernel/git/fustini/linux into soc/dt
      Merge tag 'stm32-dt-for-v7.5-1' of git://git.kernel.org/pub/scm/li=
nux/kernel/git/atorgue/stm32 into soc/dt
      Merge tag 'socfpga_dts_updates_for_v7.5' of git://git.kernel.org/p=
ub/scm/linux/kernel/git/dinguyen/linux into soc/dt
      Merge tag 'imx-dt64-7.5-part2' of https://git.kernel.org/pub/scm/l=
inux/kernel/git/frank.li/linux into soc/dt
      Merge tag 'tegra-for-7.5-dt-bindings' of git://git.kernel.org/pub/=
scm/linux/kernel/git/tegra/linux into soc/dt
      Merge tag 'renesas-dts-for-v7.5-tag2' of git://git.kernel.org/pub/=
scm/linux/kernel/git/geert/renesas-devel into soc/dt
      Merge tag 'zynqmp-dt-for-7.5' of https://github.com/Xilinx/linux-x=
lnx into soc/dt
      Merge tag 'omap-for-v7.5/dt-signed' of git://git.kernel.org/pub/sc=
m/linux/kernel/git/khilman/linux-omap into soc/dt
      Merge tag 'v7.5-rockchip-dts64-2' of https://git.kernel.org/pub/sc=
m/linux/kernel/git/mmind/linux-rockchip into soc/dt
      Merge tag 'riscv-sophgo-dt-for-v7.5' of https://github.com/sophgo/=
linux into soc/dt
      Merge tag 'spacemit-dt-for-7.5-1' of https://git.kernel.org/pub/sc=
m/linux/kernel/git/spacemit/linux into soc/dt
      Merge tag 'ux500-dts-cleanup-v7.5' of git://git.kernel.org/pub/scm=
/linux/kernel/git/linusw/linux-nomadik into soc/dt
      Merge tag 'realtek-dt-v7.5' of git://git.kernel.org/pub/scm/linux/=
kernel/git/yu_chun/linux into soc/dt
      Merge tag 'tegra-for-7.5-arm-dt' of git://git.kernel.org/pub/scm/l=
inux/kernel/git/tegra/linux into soc/dt
      Merge tag 'sunxi-dt-for-7.5' of https://git.kernel.org/pub/scm/lin=
ux/kernel/git/sunxi/linux into soc/dt
      Merge tag 'sunxi-dt-for-7.5-2' of https://git.kernel.org/pub/scm/l=
inux/kernel/git/sunxi/linux into soc/dt
      Merge tag 'tegra-for-7.5-arm64-dt' of git://git.kernel.org/pub/scm=
/linux/kernel/git/tegra/linux into soc/dt
      Merge tag 'ti-k3-dt-for-v7.5' of https://git.kernel.org/pub/scm/li=
nux/kernel/git/ti/linux into soc/dt
      Merge tag 'v7.5-rockchip-dts32-1' of https://git.kernel.org/pub/sc=
m/linux/kernel/git/mmind/linux-rockchip into soc/dt
      Merge tag 'v7.5-rockchip-dts64-3' of https://git.kernel.org/pub/sc=
m/linux/kernel/git/mmind/linux-rockchip into soc/dt
      Merge tag 'apple-soc-dt-7.5' of https://git.kernel.org/pub/scm/lin=
ux/kernel/git/sven/linux into soc/dt
      Merge tag 'riscv-dt-for-v7.5' of https://git.kernel.org/pub/scm/li=
nux/kernel/git/conor/linux into soc/dt
      Merge tag 'qcom-arm32-for-7.5-2' of https://git.kernel.org/pub/scm=
/linux/kernel/git/qcom/linux into soc/dt
      Merge tag 'mvebu-dt-7.5-1' of git://git.kernel.org/pub/scm/linux/k=
ernel/git/gclement/mvebu into soc/dt
      Merge tag 'mvebu-dt64-7.5-1' of git://git.kernel.org/pub/scm/linux=
/kernel/git/gclement/mvebu into soc/dt
      Merge tag 'riscv-mips-dt-for-v7.5' of https://github.com/aleksapau=
novic-htec/linux into soc/dt
      Merge tag 'aspeed-7.5-devicetree-0' of https://git.kernel.org/pub/=
scm/linux/kernel/git/bmc/linux into soc/dt
      Merge tag 'aspeed-arm64-7.5-devicetree-0' of https://git.kernel.or=
g/pub/scm/linux/kernel/git/bmc/linux into soc/dt
      Merge tag 'nuvoton-arm-7.5-devicetree-0' of https://git.kernel.org=
/pub/scm/linux/kernel/git/bmc/linux into soc/dt
      Merge tag 'aspeed-7.5-maintainers-0' of https://git.kernel.org/pub=
/scm/linux/kernel/git/bmc/linux into soc/dt
      Merge tag 'nuvoton-arm64-7.5-devicetree-0' of https://git.kernel.o=
rg/pub/scm/linux/kernel/git/bmc/linux into soc/dt
      Merge tag 'qcom-arm64-for-7.5-2-resend' of https://git.kernel.org/=
pub/scm/linux/kernel/git/qcom/linux into soc/dt
      Merge tag 'qcom-arm64-for-7.5-3-resend' of https://git.kernel.org/=
pub/scm/linux/kernel/git/qcom/linux into soc/dt
      Merge tag 'arm-soc/for-7.5/devicetree' of https://github.com/Broad=
com/stblinux into soc/dt
      Merge tag 'arm-soc/for-7.5/devicetree-arm64' of https://github.com=
/Broadcom/stblinux into soc/dt

Artem Novak (5):
      dt-bindings: arm: marvell: Remove duplicate DS212 compatible
      ARM: dts: kirkwood: Remove duplicate DS212 compatible
      ARM: dts: bcm2835: remove redundant CM1 LED node
      ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi=
 Zero
      ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi=
 Model B

Arun Iyengar (11):
      arm64: dts: allwinner: h616: Cover the codec RAMP register
      arm64: dts: allwinner: orangepi-zero2: Let the PHY add the RX delay
      arm64: dts: allwinner: h616: Add GPU OPP table
      arm64: dts: allwinner: h616: Throttle the GPU from the GPU thermal=
 zone
      arm64: dts: allwinner: orangepi-zero2: Describe the SPI NOR supply
      arm64: dts: allwinner: orangepi-zero2/zero3: Set the SPI NOR suppl=
y by label
      arm64: dts: allwinner: orangepi-zero2/zero3: Read the SPI NOR over=
 two lines
      arm64: dts: rockchip: Fix the order of the RK3588 AV1 decoder rese=
ts
      arm64: dts: rockchip: use rgmii-id for the Orange Pi 5/5B ethernet=
 PHY
      arm64: dts: rockchip: add the SPI NOR flash supply on Orange Pi 5
      arm64: dts: rockchip: Add USB-C DP AltMode for Orange Pi 5/5B

Ayushi Makhija (1):
      arm64: dts: qcom: sm8750-mtp: Set sufficient voltage for panel nt3=
7801

Balaji Kalkonda (1):
      arm64: dts: qcom: eliza-mtp: Add WCD9390 USB-SS mux for DP alt mode

Barnab=C3=A1s Cz=C3=A9m=C3=A1n (3):
      arm64: dts: qcom: msm8917: change prng compatible
      arm64: dts: qcom: msm8937: change prng compatible
      arm64: dts: qcom: msm8953: change prng compatible

Bartosz Golaszewski (7):
      arm64: dts: qcom: nord: Add the SPMI PMIC arbiter
      dt-bindings: arm: qcom: Document Nord Ride Embedded board
      arm64: dts: qcom: Add initial support for Nord Ride Embedded board
      arm64: dts: qcom: nord: add GPI DMA controller nodes
      arm64: dts: qcom: nord: wire up GPI DMA for QUP I2C/SPI engines
      arm64: dts: qcom: lemans: fix iommus SID mask for ethernet nodes
      arm64: dts: qcom: lemans-sa8255p: add ethernet nodes

Bastien Curutchet (1):
      ARM: dts: ti: var-som-om44: add local-mac-address property

Benjamin Hahn (7):
      arm64: dts: imx8mp-phyboard-pollux: update gpio-line-names
      dt-bindings: arm: fsl: Add phyFLEX-i.MX 95 Libra RDK
      arm64: dts: imx95-phyflex-libra-rdk: Add phyFLEX-i.MX 95 Libra RDK
      arm64: dts: imx95-phyflex-fpsc-g-som: Add temp sensor overlay
      arm64: dts: imx95-phyflex-libra-rdk: Add M.2 Key-E 88w8987-bt over=
lay
      arm64: dts: imx95-libra-rdk-fpsc: remove devicetree for old Libra
      dt-bindings: arm: fsl: remove outdated PHYTEC i.MX95 FPSC

Benjamin Kelenyi (1):
      arm64: dts: qcom: agatti: Make the ADSP remote heap no-map

Bhargav Joshi (3):
      ARM: dts: omap36xx: Add unit address to ABB regulator node
      dt-bindings: bus: ti,omap3-l3-smx: Convert to DT schema
      dt-bindings: bus: ti,omap-l3-noc: Convert to DT schema

Bibek Kumar Patro (1):
      arm64: dts: qcom: nord: Add adreno SMMU nodes

Biju Das (11):
      arm64: dts: renesas: r9a08g046: Add CAN-FD node
      arm64: dts: renesas: r9a08g046l48-smarc: Enable CAN-FD
      arm64: dts: renesas: r9a08g046: Enable TSU
      arm64: dts: renesas: r9a08g046: Add USB2.0 host/phy device nodes
      arm64: dts: renesas: r9a08g046: Add USB2.0 function device nodes
      arm64: dts: renesas: r9a08g046l48-smarc: Enable USB2.0 support
      arm64: dts: renesas: r9a08g046l48-smarc: Add overlay for ADV7535 D=
SI-to-HDMI
      arm64: dts: renesas: r9a08g046l48-smarc: Add overlay for ITE6263 L=
VDS-to-HDMI
      arm64: dts: renesas: r9a08g046: Add SDHI nodes for RZ/G3L SoC and =
SDHI1 pincontrol on SMARC EVK
      arm64: dts: renesas: rzg3l-smarc-som: Enable SD/eMMC on SDHI0
      arm64: dts: renesas: rzg3l-smarc-som: Enable SDHI2

Billy Tsai (2):
      arm64: dts: aspeed: ast2700-evb: Reserve coprocessor, IPC and VBIO=
S memory
      arm64: dts: aspeed: Add syscon phandle to AST2700 ADC nodes

Birk Skyum (4):
      arm64: dts: qcom: x1-hp-omnibook-x14: Power the DMICs from MIC BIA=
S1
      arm64: dts: qcom: x1-hp-omnibook-x14: Add the DisplayPort audio li=
nks
      arm64: dts: qcom: x1-asus-zenbook-a14: Add the DisplayPort audio l=
inks
      arm64: dts: qcom: x1e80100-romulus: Add the DisplayPort audio links

Bjorn Andersson (5):
      dt-bindings: arm: qcom: Add ASUS Ascent QN10
      arm64: dts: qcom: glymur: Add ASUS Ascent QN10
      Merge branch 'arm64-fixes-for-7.4' into arm64-for-7.5
      arm64: dts: qcom: sm8250-xiaomi-elish: Fix compatibles
      Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display panel"

Bob Hui (2):
      dt-bindings: arm: rockchip: Add ALIENTEK QuarkPi-CA2
      arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2

Carl Lee (2):
      ARM: dts: aspeed: anacapa: Remove unused EEPROM
      ARM: dts: aspeed: anacapa: Add NCT7363 fan controllers

Cenk Uluisik (1):
      arm64: dts: rockchip: Enable Wi-Fi and Bluetooth on Orange Pi 5B

Cheick Traore (1):
      arm64: dts: st: add ADC nodes on stm32mp231

Chen-Yu Tsai (22):
      arm64: dts: mediatek: mt8173-elm: Fix DA9212 compatible, node name=
s and labels
      arm64: dts: mediatek: mt8173-elm: Fix DA9212 regulator names
      arm64: dts: mediatek: mt8173-elm: Tighten MT6397 regulator voltage=
 ranges
      arm64: dts: mediatek: mt8173-elm: Tighten DA9212 regulator voltage=
 ranges
      arm64: dts: mediatek: mt8390-genio-common: Fix type C port mode an=
d connection
      arm64: dts: mediatek: mt8390-genio-common: Split out USB hub enabl=
e pin mux
      arm64: dts: mediatek: mt8390-genio-common: Fix swapped USB hub lab=
els
      arm64: dts: mediatek: mt8192-asurada: Add ramp-delay for MT6315 re=
gulators
      arm64: dts: mediatek: mt8195-cherry: Fix ramp-delay for Vgpu
      arm64: dts: mediatek: mt8186-corsola-voltorb: Add MT6319 ramp-delay
      arm64: dts: mediatek: mt8192-asurada: Fix swapped regulator ramp d=
elays
      arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub port numbers
      arm64: dts: allwinner: h6: orangepi-3: Use common sun50i-h6-orange=
pi.dtsi
      arm64: dts: allwinner: h6: orangepi: Move CLDO2/CLDO3 to Lite 2
      arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common d=
tsi
      arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to comm=
on dtsi
      arm64: dts: allwinner: h6: orangepi: Move LED pinctrl to common dt=
si
      arm64: dts: allwinner: h6: orangepi: Add cpu-supply to all CPU cor=
es
      arm64: dts: allwinner: h6: orangepi: Drop unused usb0_id_det-gpios
      arm64: dts: allwinner: h6: orangepi: Drop board model and compatib=
le from dtsi
      arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and=
 3 LTS
      Merge branch 'sunxi/shared-dt-ids-for-7.5' into HEAD

Chin-Ting Kuo (1):
      arm64: dts: aspeed: Enlarge AST2700 EVB kernel partition to 12 MiB

Chris Morgan (4):
      arm64: dts: rockchip: Add icm42607p IMU for RG-Vita-Pro
      arm64: dts: rockchip: Add cpu-idle-states for RK356x
      arm64: dts: rockchip: describe PCIe RTL8111 ethernet on Indiedroid=
 Nova
      arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro

Christoph Niedermaier (2):
      ARM: dts: imx6ull-dhcor-maveo-box: Remove unused SPI device
      ARM: dts: imx6ull-dhcor-maveo-box: Correct PCB number

Christoph Rudorff (1):
      arm64: dts: qcom: msm8916-samsung-j5: Add proximity sensor

Christopher Hoover (2):
      arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
      arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s

Christopher Obbard (2):
      ARM: dts: omap: dm8168-evm: enable MUSB multipoint support
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop serial std=
out-path

Chukun Pan (4):
      arm64: dts: allwinner: a523: drop redundant status=3Dokay
      riscv: dts: spacemit: correct regulator for BPI-F3
      riscv: dts: spacemit: sort nodes on BPI-F3
      arm64: dts: rockchip: enable Type-C for 100ASK DshanPi A1

Chunkai Deng (1):
      arm64: dts: qcom: Add header file for IPCC physical client IDs for=
 Maili platforms

Claudiu Beznea (2):
      arm64: dts: renesas: r9a08g045: Add CAN-FD node
      arm64: dts: renesas: rzg3s-smarc: Enable CAN-FD

Cl=C3=A9ment Le Goffic (1):
      arm64: dts: st: add iwdg1 and iwdg2 support to stm32mp251

Coia Prant (8):
      arm64: dts: rockchip: fix GMAC clock parents on 9Tripod X3568 v4
      arm64: dts: rockchip: fix GMAC clock parents on Graperain G3568 v2
      arm64: dts: rockchip: fix GMAC clock setup on BPI-R2 Pro
      arm64: dts: rockchip: fix GMAC clock parent on Photonicat
      arm64: dts: rockchip: fix modem power supply topology on Photonicat
      arm64: dts: rockchip: add rk3568 XPCS node
      arm64: dts: rockchip: add rk3568-photonicat RGMII PHY LEDs
      arm64: dts: rockchip: enable SGMII LAN port on rk3568-photonicat

Cole Munz (1):
      arm64: dts: rockchip: add rk3576 cache hierarchy information to CP=
U nodes

Conor Dooley (4):
      RISCV: canaan: Deprecate (oficially) the K210
      MAINTAINERS: Add openhwgroup to RISC-V MISC SOC entry
      MAINTAINERS: merge ANLOGIC SOCs into RISC-V MISC SOC entry
      riscv: dts: microchip: add beagle qspi pinctrl configuration

Cosmo Chou (4):
      ARM: dts: aspeed: bletchley: Sort i2c device nodes by address
      ARM: dts: aspeed: bletchley: Fix style warnings
      ARM: dts: aspeed: bletchley: Add second source PCA9532 LED control=
lers
      ARM: dts: aspeed: bletchley: Add second source ISL1208 RTC

Cristian Ciocaltea (1):
      arm64: dts: rockchip: Add RK3588 VOP2 resets

Dale Whinham (3):
      arm64: dts: qcom: x1-denali: Enable IRIS video codec
      arm64: dts: qcom: x1-denali: Add missing pinctrl for eDP HPD
      arm64: dts: qcom: x1-denali: Add PWM backlight for LCD

Damon Ding (1):
      arm64: dts: rockchip: Add rk356x eDP controller and phy nodes

Dang Huynh (1):
      arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro

Daniel Carter (2):
      dt-bindings: arm: qcom: document Asus Vivobook 16 X1607QA
      arm64: dts: qcom: add device tree for Asus Vivobook 16 X1607QA

Daniel Drake (2):
      arm64: dts: allwinner: t527: orangepi-4a: Add PHY enable delay
      arm64: dts: imx93-11x11-frdm: add HDMI support

Daniel Lezcano (1):
      arm64: dts: qcom: x1e78100-thinkpad-t14s: Add thermal zones for PM=
ICs

Daniel Scally (3):
      arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
      arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Add ISP and IVC nodes
      arm64: dts: renesas: r9a09g057h48-kakip: Enable ISP and IVC nodes

Daniele Briguglio (3):
      arm64: dts: rockchip: fix LED colors on yy3588
      arm64: dts: rockchip: add GPU and NPU power domain supplies on yy3=
588
      arm64: dts: rockchip: use the I2S0 MCLK output gate for the yy3588=
 codec

Dario Binacchi (12):
      arm64: dts: st: add firmware reserved memory to Engicam MicroGEA-S=
TM32MP257
      arm64: dts: imx8mp-icore-mx8mp: enable the watchdog
      dt-bindings: arm: fsl: support Engicam i.Core MX8M Plus FE C.TOUCH=
 2.0 board
      arm64: dts: imx8mp-icore: support Engicam i.Core MX8M Plus FE SoM
      arm64: dts: imx8mp-icore: support Engicam i.Core MX8M Plus FE C.TO=
UCH 2.0 board
      arm64: dts: imx8mp-icore: add Engicam C.TOUCH 2.0 LVDS display ove=
rlay
      arm64: dts: imx8mn-bsh-smm-s2/pro: add boot phase properties
      ARM: dts: imx6ulz-bsh-smm-m2: add boot phase properties
      arm64: dts: imx8mp-icore-mx8mp: add boot phase properties
      arm64: dts: st: add boot phase tags for Engicam MicroGEA-STM32MP25=
7D-RMM
      arm64: dts: st: enable eMMC on stm32mp257f-ev1
      arm64: dts: st: add mmc aliases on stm32mp257f-ev1

David Heidelberg (20):
      arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable gpi_dma0
      arm64: dts: qcom: sdm845-google: Move panel pins into common
      arm64: dts: qcom: sdm845-google: Add dual front IMX355 cameras
      arm64: dts: qcom: sdm845-google: Enable PMI8998 camera flash LEDs
      arm64: dts: qcom: sdm845-shift-axolotl: Enable sound subsystem
      arm64: dts: qcom: sdm845-samsung-starqltechn: Update panel compati=
ble
      arm64: dts: qcom: sdm845-google-crosshatch: Add display panel
      arm64: dts: qcom: pmi8998: Add node for PMIC VBUS booster
      arm64: dts: qcom: pm660: Add node for PMIC VBUS booster
      arm64: dts: qcom: sdm845-google: Enable vbus support
      arm64: dts: qcom: sdm845-oneplus: Enable vbus support
      arm64: dts: qcom: sdm845-shift-axolotl: Enable vbus support
      arm64: dts: qcom: sdm845-lg: Enable vbus support
      arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable vbus support
      arm64: dts: qcom: sdm670-google: Enable vbus support
      arm64: dts: qcom: sdm845-google: Fix battery minimum design voltage
      arm64: dts: qcom: sdm845-shift-axolotl: Fix battery minimum design=
 voltage
      arm64: dts: qcom: sdm845-google: Add MAX17201 fuel gauge
      arm64: dts: qcom: sdm845: DP output must have sound-dai-cells prop=
erty
      arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to charger

David Lechner (2):
      arm64: dts: mediatek: mt8390-genio-common: add the panel vddp-supp=
ly
      arm64: dts: mediatek: mt8395-genio-common: fix the panel supplies

Dawid Glazik (3):
      dt-bindings: arm: aspeed: Add Intel AVCRP and JNCRP boards
      ARM: dts: aspeed: Add Intel AVCRP BMC
      ARM: dts: aspeed: Add Intel JNCRP BMC

Dawid Wr=C3=B3bel (1):
      arm64: dts: qcom: sm8250-xiaomi-elish: add BT swctrl-gpios to qca6=
390 PMU

Demeter Barna (9):
      arm64: dts: qcom: sm8350: Add CPU capacities
      arm64: dts: qcom: sm8350: Add CPU dynamic power coefficients
      arm64: dts: qcom: sm8350: Add the EPSS L3 provider
      arm64: dts: qcom: sm8350: Add CPU OPP tables with memory bandwidth
      dt-bindings: interconnect: qcom,msm8998-bwmon: Add SM8350 CPU and =
LLCC BWMON
      arm64: dts: qcom: sm8350: Add CPU and LLCC BWMON
      arm64: dts: qcom: sm8350: Flatten USB controller nodes
      arm64: dts: qcom: sm8350: Vote the GPU memory bandwidth
      arm64: dts: qcom: sm8350: Add the inline crypto engine

Dennis Gilmore (1):
      arm64: dts: rockchip: Fix adc-keys wiring for Orange Pi 5 family

Deomid rojer Ryabkov (2):
      arm64: dts: rockchip: Fix VCCIO4/VCCIO6 supplies on NanoPi R2S Plus
      arm64: dts: rockchip: Enable SDIO Wi-Fi on NanoPi R2S Plus

Detlev Casanova (3):
      ARM: dts: rockchip: Rename rk3066a HDMI audio card
      ARM: dts: rockchip: Rename rk3288-miqi HDMI audio card
      ARM: dts: rockchip: Rename rk3288-tinker HDMI audio card

Devarsh Thakkar (2):
      arm64: dts: ti: k3-am62l-main: Add DSS & DSI related nodes
      arm64: dts: ti: k3-am62l3-evm: Add HDMI support

Dhruvin Rajpura (2):
      arm64: dts: qcom: nord: Add PMAU0102 and PMM8650AU PMIC support
      arm64: dts: qcom: nord-ride-embedded: Add PMIC ADC thermistor chan=
nels

Diederik de Haas (3):
      dt-bindings: arm: rockchip: Add FriendlyElec NanoPC-T6 Plus
      arm64: dts: rockchip: Move sound cards to board files for NanoPC-T6
      arm64: dts: rockchip: Add support for FriendlyElec NanoPC-T6 Plus

Dinesh kumar v (3):
      dt-bindings: vendor-prefixes: Add ADLINK
      dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
      arm64: dts: imx95: Add ADLINK LEC-iMX95 board support

Dinh Nguyen (9):
      arm64: dts: socfpga: agilex5: add FPGA manager and region nodes
      arm64: dts: socfpga: agilex5: Add SoCDK TSN Config2 board
      arm64: dts: altera: Move all SoCFPGA files to dts/altera
      arm64: dts: socfpga: stratix10: fix i2c node for emmc and nand card
      arm64: dts: socfpga: agilex5: add the pinctrl node
      arm64: dts: agilex5: define the i2c0 pins for pinctrl
      arm64: dts: stratix10: define the i2c1 pins for pinctrl
      dt-bindings: edac: altera: agilex5: document new edac support
      arm64: dts: socfpga: agilex5: add support for the ECC manager

Dipa Ramesh Mantre (2):
      arm64: dts: qcom: hamoa: Enable CDSP cooling
      arm64: dts: qcom: shikra: Enable CDSP & Modem cooling

Dirk Chen (1):
      ARM: dts: aspeed: anacapa: Add MCTP I2C controller node

Dmitry Baryshkov (6):
      dt-bindings: arm: qcom: add Qualcomm SDM845 HDK
      arm64: dts: qcom: sda660-inforce-ifc6560: fix ADV7535 interrupt pa=
rent
      arm64: dts: qcom: sda660-inforce-ifc6560: fix ADV7535 interrupt pin
      arm64: dts: qcom: add device tree for SDM845-HDK
      arm64: dts: qcom: sdm845-hdk: add display card overlay
      arm64: dts: qcom: msm8996pro: use the MSM8996 Pro CPU clock compat=
ible

Dmitry Yashin (4):
      dt-bindings: arm: rockchip: add Forlinx FET3568-C
      arm64: dts: rockchip: add Forlinx FET3568-C
      arm64: dts: rockchip: add Forlinx OK3568-C
      arm64: dts: rockchip: add FIT-PCIE-SATA overlay

Drew Fustini (1):
      Merge branch 'thead-dt-bindings-for-v7.5' into thead-dt-for-next

Drew Fustini (Tenstorrent) (1):
      dt-bindings: riscv: add Smrnmi extension description

E Shattow (2):
      riscv: dts: spacemit: k3: use com260 8gb memory configuration
      riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration

Eberhard Stoll (5):
      arm64: dts: imx8mp-kontron: Fix GPIO label assignments
      arm64: dts: imx8mp-kontron: Fix GPIO labels according to OSM spec
      arm64: dts: imx8mp-kontron: Remove obsolete VDD_CARRIER regulator
      arm64: dts: imx8mm-kontron: Fix wrong label for SPI_A_SDI_(IO0) pad
      arm64: dts: imx8mm-kontron: Fix GPIO label for PCIe_SM_ALERT#

Ekansh Gupta (4):
      arm64: dts: qcom: glymur: Fix fastrpc compute-cb reg values for cd=
sp
      arm64: dts: qcom: kaanapali: Add memory-region for audio PD
      arm64: dts: qcom: hawi: Add memory-region for audio PD
      arm64: dts: qcom: lemans: Remove secure FastRPC context bank

Emanuele Ghidoli (1):
      ARM: dts: imx7d-colibri-emmc: Enable the VGA DAC

Enzo Adriano (3):
      dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
      arm64: dts: allwinner: add A733 SoC description
      arm64: dts: allwinner: add Radxa Cubie A7S board

Erikas Bitovtas (4):
      arm64: dts: qcom: sm7125-samsung: add initial device tree
      arm64: dts: qcom: sm7125-samsung: drop unused label
      arm64: dts: qcom: sm7125-samsung: add grip sensor
      arm64: dts: qcom: sm7125-samsung: add thermistors

Ernest Van Hoecke (16):
      arm64: dts: imx8mm-verdin: Share the UART_4 MCU overlay
      arm64: dts: imx8mp-verdin: Add Cortex-M7 UART_4 overlay
      arm64: dts: imx95-verdin: Add Cortex-M7 UART_4 overlay
      arm64: dts: imx95-aquila: Add Cortex-M7 UART_4 overlay
      arm64: dts: imx95-toradex-smarc: Add Cortex-M7 SER0 overlay
      arm64: dts: imx8mm-verdin: Share the NAU8822 BTL overlay
      arm64: dts: imx8mp-verdin: Add NAU8822 Bridge Tied Load
      arm64: dts: imx8-apalis: Add NAU8822 Bridge Tied Load
      arm64: dts: imx95-verdin: Add NAU8822 Bridge Tied Load
      arm64: dts: imx9{1,3}-lino: Add NAU8822 Bridge Tied Load
      arm64: dts: imx8mp-verdin: Add Cortex-M7 remoteproc
      arm64: dts: imx8mp-toradex-smarc: Add DSI to HDMI adapter overlay
      arm64: dts: imx8mp-toradex-smarc: Add Toradex Capacitive Touch Dis=
play 10.1" DSI
      arm64: dts: imx8mp-toradex-smarc: Add on-carrier 3.3V regulator
      arm64: dts: imx8mp-toradex-smarc: Add Toradex Capacitive Touch Dis=
play 10.1" LVDS
      arm64: dts: imx8mp-toradex-smarc: Add Toradex Capacitive Touch Dis=
play 7" DSI

Ettore Chimenti (3):
      ARM: dts: omap: dm816x: Add specific pinctrl config defines
      ARM: dts: omap: dm816x: use dedicated SoC pinctrl
      ARM: OMAP2+: ti816x: Remove mmc1 hwmod

Fabio Estevam (3):
      arm64: dts: rockchip: Fix the BT clock-names on rk3399-hugsun-x99
      arm64: dts: rockchip: Fix the BT clock-names on rk3399-leez-p710
      ARM: dts: imx27-eukrea: Remove invalid spi-cpol

Fabrice Gasnier (6):
      ARM: dts: stm32: Use hex timer addresses on stm32mp13
      ARM: dts: stm32: Use hex timer addresses on stm32mp15
      ARM: dts: stm32: use hex reg for timer2 on stm32mp15xx-dhcom-overl=
ay
      arm64: dts: stm32: Use hex timer addresses on stm32mp251
      arm64: dts: st: add ADC nodes on stm32mp251
      arm64: dts: st: add ADC support on stm32mp257f-ev1 board

Fabricio Akio (3):
      arm64: dts: qcom: sdm630: Add interconnect paths to the BLSP I2C a=
nd SPI controllers
      arm64: dts: qcom: pm660: Add the charger state change interrupt
      arm64: dts: qcom: pmi8998: Add the charger state change interrupt

Fenglin Wu (1):
      arm64: dts: qcom: Add PMIC support for Maili platforms

Fil Dunsky (2):
      arm64: dts: meson-gxbb-odroidc2: read the Ethernet MAC address fro=
m eFuse
      arm64: dts: meson-gxbb-odroidc2: use color and function for the st=
atus LED

Florian Ager (2):
      ARM: dts: imx6ulz-bsh-smm-m2: Enable USB OTG mode on BSH SMM-M2 an=
d SMM-S2
      arm64: dts: imx8mn-bsh-smm-s2: Enable USB OTG mode on BSH SMM-M2 a=
nd SMM-S2

Florian Fainelli (3):
      ARM: dts: broadcom: Add the NSP SATA IDM registers
      ARM: dts: broadcom: Use noncoherent SATA DMA on BCM958625HR
      ARM: dts: broadcom: Enable SATA on BCM958625HR

Francesco Dolcini (47):
      ARM: dts: imx6q-apalis: enable SPI1 and SPI2
      ARM: dts: imx6ull-colibri-iris: enable SPI
      ARM: dts: imx7d-colibri-emmc: Add missing touch display overlays t=
o dtb-y
      ARM: dts: imx7d-colibri-emmc: Add tdx vendor prefix to display ove=
rlays
      ARM: dts: imx6ull-colibri: Align backlight brightness levels with =
Colibri iMX7
      ARM: dts: imx6ull-colibri-emmc: Add Toradex Capacitive Touch Displ=
ay 7" Parallel
      ARM: dts: imx6ull-colibri-emmc: Add Toradex Capacitive Touch Displ=
ay 7" Parallel with Touch Adapter
      ARM: dts: imx6ull-colibri-emmc: Add Toradex Resistive Touch Displa=
y 7" Parallel
      ARM: dts: imx6ull-colibri-emmc: Add VGA overlay
      arm64: dts: ti: k3-am62-verdin: Add SPI alias
      arm64: dts: ti: k3-am62p-verdin: Add SPI alias
      arm64: dts: ti: k3-am69-aquila: Add SPI aliases
      arm64: dts: imx95-verdin: fix i3c2 pinctrl group node name
      arm64: dts: imx95-aquila: fix i3c2 pinctrl group node name
      arm64: dts: imx95-verdin: fix vdev buffer reserved memory node name
      arm64: dts: imx95-toradex-smarc: fix vdev buffer reserved memory n=
ode name
      arm64: dts: imx95-aquila: fix vdev buffer reserved memory node name
      arm64: dts: imx95-toradex-osm-dev: Fix USB_A source PDO to 900 mA
      arm64: dts: imx93-imx91-toradex-osm-dev: Fix USB_A source PDO to 9=
00 mA
      arm64: dts: imx95-toradex-osm-dev: Remove ETH_A PHY interrupt
      arm64: dts: imx93-imx91-toradex-osm-dev: Remove ETH_A PHY interrupt
      arm64: dts: colibri-imx8x-aster: Enable I2C bus
      arm64: dts: imx95-aquila: mark +V1.2_DP as boot-on
      arm64: dts: imx952: Add GPIO5 lines 18 to 20
      arm64: dts: imx95-aquila-dev: Keep DP_PWR always enabled
      arm64: dts: imx95-aquila-clover: Keep DP_PWR always enabled
      arm64: dts: imx8mm-verdin: Fix I2C pinctrl group comments
      arm64: dts: imx8mm-verdin: Add SPI alias
      arm64: dts: imx8mp-verdin: Add SPI alias
      arm64: dts: imx95-verdin: Add SPI alias
      arm64: dts: imx8x-colibri: Add SPI alias
      arm64: dts: imx8mp-toradex-smarc: Add SPI aliases
      arm64: dts: imx95-toradex-smarc: Add SPI aliases
      arm64: dts: imx95-aquila: Add SPI aliases
      arm64: dts: imx8-apalis: Add SPI aliases
      arm64: dts: imx93-imx91-lino-common: Add SPI aliases
      arm64: dts: imx93-imx91-toradex-osm-common: Add SPI aliases
      arm64: dts: imx95-toradex-osm: Add SPI aliases
      arm64: dts: imx93-imx91-toradex-osm-dev: Fix SDIO_B definition
      arm64: dts: imx95-toradex-osm-dev: Fix SDIO_B definition
      ARM: dts: imx6qdl-apalis: Add SPI aliases
      ARM: dts: imx6qdl-colibri: Add SPI alias
      ARM: dts: imx6ull-colibri: Add SPI alias
      ARM: dts: imx7-colibri: Add SPI alias
      ARM: dts: imx6ull-colibri: Add RTC aliases
      MAINTAINERS: Add entry for Toradex boards
      arm64: dts: ti: k3-am62-verdin: Add RPi Touch Display 2 5-inch

Frank Li (22):
      ARM: dts: imx6q-dms-ba16: remove undocumented property fsl,receive=
-dpll-mode
      ARM: dts: imx50-amazon-yoshi: remove undocument property min-frequ=
ency
      ARM: dts: imx6dl-b155v2: add touchscreen size properties
      ARM: dts: imx6q-gw5400-a: fix SPI NOR flash vendor prefix
      ARM: dts: imx6dl-prtmvt: remove redundant panel compatible fallback
      ARM: dts: imx53-smd: change compatible string to dlg,da9053-aa
      ARM: dts: imx6qdl-savageboard: remove undocument avic,tm097tdh02
      ARM: dts: imx6ul-tx6ul: remove front compatible string karo,imx6ul=
-tx6ul-sgtl5000
      ARM: dts: imx6qdl-tx6-mb7: remove redundant pixelclk-active for si=
mple panel
      ARM: dts: imx6q-h100: rename port to port@0 for mipi_csi
      ARM: dts: imx6qdl-sabrelite: fix typo vync-active
      ARM: dts: imx6q-novena: use interrupts replace irq-gpio
      ARM: dts: imx6sx-sdb-mqs: remove pinctrl-0 and pinctrl-names
      dt-bindings: display: sgd,gktw70sdae4se: use unevaluatedProperties
      dt-bindings: display: remove #address-cells and #size-cells off re=
quires
      dt-bindings: embedded-controller: remove #address-cells and #size-=
cells from required
      arm64: dts: s32n79: add @addr for *-bus node
      arm64: dts: imx8mq: remove #address-cells and #size-cells in dsi@3=
0a00000
      arm64: dts: fsl-lx216x: remove #address-cells and #size-cells from=
 pinctrl node
      arm64: dts: imx: remove unnecessary #address-cells and #size-cells
      arm64: dts: imx95: rename bus@4c100000 to hsio-bus
      arm64: dts: imx952: rename soc to soc@0

Frank Obergfell (2):
      arm64: dts: freescale: imx93: Add MIPI DSI controller node
      arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock parent and HS200 c=
apability

Freimut Diener (1):
      arm64: dts: ti: k3-am625-beagleplay: Add EEPROM supply

Frieder Schrempf (4):
      arm64: dts: imx8mp-kontron: Fix GPIO for DL panel standby signal
      arm64: dts: imx93-kontron: Fix ETH_B_TXD GPIO labels
      arm64: dts: imx93-kontron: Fix UART RTS/CTS pad names
      arm64: dts: imx93-kontron: Fix GPIO labels according to OSM spec

Fugang Duan (1):
      arm64: dts: imx8qm-mek: configure ENET0 pad compensation for fec1

Gabriel Fernandez (2):
      arm64: dts: st: add RCC support for STM32MP21
      arm64: dts: st: add optee interrupt on stm32mp211

Garrett Giordano (1):
      arm64: dts: ti: k3-am642-phyboard-electra: Add gpio-poweroff

Gaurav Kohli (5):
      arm64: dts: qcom: monaco: Add passive polling-delay for gpuss ther=
mal zones
      arm64: dts: qcom: kodiak: Enable CDSP & Modem cooling
      arm64: dts: qcom: lemans: Enable CDSP cooling
      arm64: dts: qcom: talos: Enable CDSP cooling
      arm64: dts: qcom: monaco: Enable CDSP cooling

Geert Uytterhoeven (8):
      arm64: dts: exynos: gs101: Drop CPU masks from GICv3 PPI interrupts
      dt-bindings: clock: renesas,r8a78000-cpg: Add remaining PERW clocks
      dt-bindings: clock: renesas,r8a78000-cpg: Add remaining RT clocks
      dt-bindings: clock: renesas,r8a78000-cpg: Add all PERE clocks
      dt-bindings: clock: renesas,r8a78000-cpg: Add all HSCN clocks
      arm64: dts: renesas: r9a09g056: Move wdt1 node
      arm64: dts: renesas: r9a09g057: Move wdt1 node
      Merge tag 'renesas-r8a78000-dt-binding-defs-tag4' into renesas-dts=
-for-v7.5

Genevieve Chan (2):
      dt-bindings: arm: altera: add Agilex SoCDK multi-QSPI board
      arm64: dts: socfpga: agilex: add SoCDK multi-QSPI board

George Moussalem (7):
      arm64: dts: qcom: ipq5018: Flatten usb controller node
      arm64: dts: qcom: ipq5332: Flatten usb controller node
      arm64: dts: qcom: ipq6018: move DR mode to board DTS
      arm64: dts: qcom: ipq6018: Flatten usb controller nodes
      arm64: dts: qcom: ipq8074: move DR mode to board DTS
      arm64: dts: qcom: ipq8074: Flatten usb controller nodes
      arm64: dts: qcom: ipq9574: Flatten usb controller node

Georgi Valkov (1):
      ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom

Gianfranco Mariotti (1):
      arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard =
compatible

Gianluca Boiano (2):
      dt-bindings: firmware: qcom: scm: fix CP_ADSP_SHARED VMID value
      arm64: dts: qcom: sdm630: fix ADSP FastRPC heap assignment

Gopikrishna Garmidi (4):
      arm64: dts: qcom: Add Kalambo SoC
      arm64: dts: qcom: Add Kalambo CRD
      dt-bindings: arm: qcom: Document Microsoft Surface Laptop 8th Edit=
ion
      dt-bindings: arm: qcom: Add Mahua QCB

Gregor Herburger (2):
      arm64: dts: broadcom: bcm2712: Add reboot modes to firmware node
      arm: dts: broadcom: bcm2835: Add reboot modes to firmware node

Gustavo Arambula (1):
      arm64: dts: imx8mn: Fix SAI3_RXD_PDM_BIT_STREAM1 input select value

Han Gao (5):
      dt-bindings: timer: add the FU740 CLINT
      riscv: dts: sifive: describe the FU740 CLINT
      riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1
      riscv: dts: sophgo: Enable the RTC on SG2042 EVB v2
      riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert de=
lay

Hangxiang Ma (4):
      arm64: dts: qcom: kaanapali: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: kaanapali: Add CCI controller nodes
      arm64: dts: qcom: kaanapali: Add camera MCLK pinctrl
      arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add DT overlay

Hans de Goede (1):
      arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Fix touchscreen p=
ower on

Haoning Cheng (1):
      dt-bindings: arm: fsl: Add BSH SMM-M2B board

Hardeep Sharma (2):
      ARM: dts: qcom: Add initial device tree for Kuno SoC
      ARM: dts: qcom: kuno: Add unit address to memory node

Hardevsinh Palaniya (1):
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Sony IMX576 front came=
ra support

Harini T (1):
      arm64: zynqmp: dts: Add RTC clock nodes for ZynqMP

Heiko Stuebner (1):
      Merge branch 'v7.5-shared/clkids' into v7.5-armsoc/dts64

Henri Ommer (2):
      dt-bindings: arm: samsung: samsung-boards: Add Samsung a20e
      arm64: exynos: Add support for Samsung Galaxy A20e

Henrik Grimler (17):
      ARM: dts: samsung: exynos4: add or remove empty lines
      ARM: dts: samsung: exynos4: order *-names properties
      ARM: dts: samsung: exynos4: sort all properties
      ARM: dts: samsung: exynos4-cpu-thermal: fix indentation and sort
      ARM: dts: samsung: exynos4210: sort nodes by address
      ARM: dts: samsung: exynos4210: add or remove empty lines
      ARM: dts: samsung: exynos4210: sort all properties
      ARM: dts: samsung: exynos4210: use operating-points-v2
      ARM: dts: samsung: exynos4210: align all multiline properties
      ARM: dts: samsung: exynos4210-pinctrl: align all continued lines
      ARM: dts: samsung: exynos4210-i9100: sort properties
      ARM: dts: samsung: exynos4210-trats: sort properties
      ARM: dts: samsung: exynos4210-origen: sort properties
      ARM: dts: samsung: exynos4210-universal_c210: sort properties
      ARM: dts: samsung: exynos4210-smdkv310: sort properties
      ARM: dts: samsung: exynos4210-smdkv310: sort child nodes
      ARM: dts: samsung: exynos4210-universal_c210: fix alignments

Herve Codina (Schneider Electric) (1):
      ARM: dts: renesas: r9a06g032: Add support for timers

Hiago De Franco (2):
      riscv: dts: sophgo: make sg2002-milkv-duo256m-eth overlay generic
      riscv: dts: sophgo: add Milk-V Duo ethernet DTB

Hongyang Zhao (1):
      arm64: dts: qcom: qcs6490-rubikpi3: Add audio support

Hrushiraj Gandhi (2):
      dt-bindings: arm: rockchip: Add Vicharak Axon Lite board
      arm64: dts: rockchip: Add Vicharak Axon Lite board

Hung-Chun Tseng (2):
      riscv: dts: spacemit: k1: mark boot-critical SoC nodes bootph-pre-=
ram
      riscv: dts: spacemit: mark K1 board boot devices bootph-pre-ram

Icenowy Zheng (3):
      dt-bindings: clock: thead: add TH1520 MISC subsys clock controller
      riscv: dts: thead: add device tree node for MISC clock controller
      MAINTAINERS: matches th1520 in filenames for RISC-V THEAD SoC

Igor Belwon (2):
      dt-bindings: arm: qcom: Document Xiaomi 17 Ultra devices
      arm64: dts: qcom: Add support for Xiaomi 17 Ultra phones

Igor Opaniuk (4):
      arm64: dts: qcom: qrb2210-arduino-imola: name the QUP firmware
      arm64: dts: qcom: agatti: add an EL2 overlay
      arm64: dts: qcom: agatti: add the Embedded USB Debugger
      arm64: dts: qcom: qrb2210-arduino-imola: enable the EUD

Igor Paunovic (1):
      arm64: dts: rockchip: fix hym8563 interrupt pin on Orange Pi 5 Plus

Igor Velkov (21):
      arm64: dts: rockchip: Add vdd_log and vdd_center to Kobol Helios64
      arm64: dts: rockchip: Enable HS400 enhanced strobe on Kobol Helios=
64 eMMC
      arm64: dts: rockchip: Enable USB host0 on Kobol Helios64
      arm64: dts: rockchip: Add the buzzer to Kobol Helios64
      arm64: dts: rockchip: Add the front panel LEDs to Kobol Helios64
      arm64: dts: rockchip: Add the GPIO expander to Kobol Helios64
      arm64: dts: rockchip: Describe the Ethernet PHY on ROCK Pi 4
      arm64: dts: rockchip: Add the GPU to Kobol Helios64
      arm64: dts: rockchip: Label the fans on Kobol Helios64
      arm64: dts: rockchip: Add the battery charger to Kobol Helios64
      arm64: dts: amlogic: meson-sm1-odroid-hc4: add the fan tachometer
      arm64: dts: rockchip: Enable SDR104 on the Kobol Helios64 SD card
      arm64: dts: rockchip: Describe more of the power tree on Kobol Hel=
ios64
      arm64: dts: rockchip: Enable all CPU OPPs on Kobol Helios64
      arm64: dts: rockchip: Name the GPIO lines on Kobol Helios64
      arm64: dts: rockchip: Enable SD UHS-I modes on ROCK Pi 4
      arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm inte=
rrupt
      arm64: dts: rockchip: Lower the SPI flash frequency on ROCK Pi 4A/=
B/C
      arm64: dts: rockchip: Enable SDR104 on the ODROID-M1 SD card
      arm64: dts: rockchip: Add the watchdog reset to RK3399
      arm64: dts: rockchip: Keep the PCIe power of Kobol Helios64 on

Ingo A. Kubbilun (1):
      dt-bindings: arm: qcom: add ASUS Vivobook S16 S3607QA

Ioana Ciornei (8):
      arm64: dts: ls1046a: describe the DCFG_DCSR space in the guts DT n=
ode
      arm64: dts: ls1088a: describe the DCFG_DCSR space in the guts DT n=
ode
      arm64: dts: ls208xa: describe the DCFG_DCSR space in the guts DT n=
ode
      arm64: dts: ls1088ardb: describe the on-board SFP cage
      arm64: dts: ls1088ardb: add the SerDes lane to all ethernet ports
      arm64: dts: ls1088ardb: describe the on-board TI retimer
      arm64: dts: ls208xa-qds: describe the on-board SFP+ cages
      arm64: dts: ls208xa-qds: add overlay for on-board SFP+ cages

Ivan Pfarher (6):
      arm64: dts: allwinner: h5: orangepi-zero-plus2: Add LPO clock for =
AP6212
      arm64: dts: allwinner: h5: orangepi-zero-plus2: Disable USB hosts
      ARM: dts: allwinner: orangepi-zero-plus2: Add LPO clock for AP6212
      ARM: dts: allwinner: orangepi-zero-plus2: Disable USB hosts
      ARM: dts: allwinner: orangepi-zero-plus2: Share common board parts
      ARM: dts: allwinner: orangepi-zero-plus2: Add AP6212 Bluetooth

Ivan Verbovoy (1):
      arm64: dts: qcom: sm8150-microsoft-surface-duo: fix da7280 pinctrl=
 state name

Jacky Huang (10):
      dt-bindings: arm: aspeed: Add NVIDIA MGX Vera C2 BMC
      ARM: dts: aspeed: Add NVIDIA MGX Vera C2 BMC
      ARM: dts: aspeed: facebook: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: ibm: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: nvidia: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: ampere: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: asus: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: inventec: Declare SPI NOR flashes on boards
      ARM: dts: aspeed: Declare SPI NOR flashes on remaining boards
      ARM: dts: aspeed: g6: Remove board-level flash stubs

Jagadeesh Kona (1):
      arm64: dts: qcom: glymur: Add support for AV1E clock controller

James Clark (1):
      arm64: dts: imx8mp-frdm: Add overlay for EQOS PTP event pins

Jamie Gibbons (1):
      riscv: dts: microchip: update SEV kit memory map

Jammy Huang (1):
      ARM: dts: aspeed: g6: Add missing uart nodes

Jan Sch=C3=A4r (1):
      arm64: dts: rockchip: Enable HDMI RX for Orange Pi 5 Ultra

Janne Grunau (11):
      dt-bindings: mailbox: Add Apple M3 compatibles
      dt-bindings: nvme: apple,nvme-ans: Add Apple M3 compatibles
      arm64: dts: apple: t6030: Add NVMe device nodes
      arm64: dts: apple: t6031: Add NVMe device nodes
      arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
      arm64: dts: apple: t8122: Add CPU frequency scaling and OPPs
      arm64: dts: apple: t6030: Add CPU frequency scaling and OPPs
      arm64: dts: apple: t8122: Keep ps_apcie_phy_sw always-on
      dt-bindings: PCI: apple,pcie: Add M3 generation compatibles
      arm64: dts: apple: t6030: Add PCIe nodes
      arm64: dts: apple: t6032-j575d: Add PCIe device nodes

Jason Pettit (3):
      dt-bindings: arm: qcom: add HP OmniBook Ultra 14-kg0xxx
      arm64: dts: qcom: add HP OmniBook Ultra 14-kg0xxx
      arm64: dts: qcom: glymur-hp-omnibook-ultra-kg0xxx: Use glymur-cob.=
dtsi

Jasper Korten (1):
      arm64: dts: qcom: Add Samsung Galaxy Book2 Go

Jay Buddhabhatti (1):
      arm64: dts: xilinx: versal-net: Remove CPU idle states

Jens Glathe (3):
      arm64: dts: qcom: x1: split PAS remoteproc iommus out of x1-el2
      dt-bindings: arm: qcom: Add Lenovo IdeaPad Slim 5 variants
      arm64: dts: qcom: Add Lenovo IdeaPad Slim 5x 14Q8X9

Jernej Skrabec (11):
      arm64: dts: allwinner: h616: Add CPU cooling map
      ARM: dts: sun8i: r40: bananapi-m2-ultra: Limit eMMC clock to 37.5 =
MHz
      arm64: dts: allwinner: h6: orangepi: Add regulator ramp delays
      arm64: dts: allwinner: h6: Add GPU OPP table to all boards
      arm64: dts: allwinner: h6: orangepi: Enable CPU frequency scaling
      arm64: dts: allwinner: yuzukihd-chameleon: Enable the GPU
      arm64: dts: allwinner: h6: orangepi: Raise CPU regulator max volta=
ge
      arm64: dts: allwinner: sun50i-h6: Add AC200 companion chip
      arm64: dts: allwinner: tanix: Enable Ethernet
      dt-bindings: arm: sunxi: Add Orange Pi 3 LTS board
      arm64: dts: allwinner: h6: Add Orange Pi 3 LTS

Jesse Casco (1):
      arm64: dts: qcom: glymur-asus-zenbook-a16: Describe the IR LED

Jia Wang (7):
      dt-bindings: vendor-prefixes: Add shenrongda
      dt-bindings: riscv: cpus: Add UltraRISC CP100 compatible
      dt-bindings: riscv: Add UltraRISC DP1000 board compatibles
      dt-bindings: timer: Add UltraRISC DP1000 CLINT
      riscv: dts: ultrarisc: Add initial device tree for UltraRISC DP1000
      riscv: dts: ultrarisc: Add Shenzhen Rongda M0 board device tree
      riscv: dts: ultrarisc: Add Milk-V Titan board device tree

Jianfeng Liu (3):
      dt-bindings: arm: rockchip: Add ArmSoM Sige7s
      arm64: dts: rockchip: Add ArmSoM Sige7s board
      dt-bindings: arm: qcom: Document Xiaomi elish panel variants

Jianping Li (5):
      arm64: dts: qcom: talos: Make the ADSP remote heap no-map
      arm64: dts: qcom: kodiak: Make the ADSP remote heap no-map
      arm64: dts: qcom: glymur: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8750: Make the ADSP remote heap no-map

Jianzhong Xu (1):
      arm64: dts: ti: k3-v3link: Add overlay for IMX219+UB953 serializer

Jiaxing Hu (2):
      arm64: dts: rockchip: let TCPM own the USB-C VBUS on CM5-IO
      arm64: dts: rockchip: Add Bluetooth to ArmSoM CM5

Jie Gan (5):
      arm64: dts: qcom: shikra: Mark tpdm_dcc device as failed
      arm64: dts: qcom: shikra: Switch CPU ETMs to MMIO-based probing
      arm64: dts: qcom: kaanapali: enable ETR and CTCU devices
      arm64: dts: qcom: shikra: Mark cti_riscv device as failed
      dt-bindings: arm: coresight-tnoc: Allow arm,primecell-periphid

Jie Zhang (2):
      arm64: dts: qcom: glymur: fix Adreno X2-90 GMU compatible
      arm64: dts: qcom: mahua: Support GPU and GMU

Jingyi Wang (2):
      arm64: dts: qcom: Introduce Maili SoC
      arm64: dts: qcom: maili: Add base MTP board

Jisheng Zhang (1):
      arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs

Joachim Eastwood (13):
      arm64: dts: rockchip: fix sd min/max voltage on rk3588s-nanopi
      arm64: dts: rockchip: enable mmc-hs400 and add supplies on rk3588s=
-nanopi
      arm64: dts: rockchip: add voltage iio-hwmon device on rk3588s-nano=
pi
      arm64: dts: rockchip: move vcc_3v3_s0 to nanopi-r6
      arm64: dts: rockchip: rename sd power pin from rk3588s-nanopi
      arm64: dts: rockchip: rename usb host power pin on rk3588s-nanopi
      arm64: dts: rockchip: rename gmac1 reset pin on rk3588s-nanopi
      arm64: dts: rockchip: rename pcie2 power pin on rk3588s-nanopi-m6
      arm64: dts: rockchip: rename pcie2 power rail on rk3588s-nanopi-m6
      dt-bindings: arm: rockchip: add FriendlyElec NanoPi M6V2
      arm64: dts: rockchip: rename rtl8211f node on rk3588s-nanopi
      arm64: dts: rockchip: add support for NanoPi M6V2 board
      arm64: dts: rockchip: fix pcie wlan chip on rk3588-h96-max-v58

Joel Stanley (5):
      dt-bindings: aplic: Add Tenstorrent Atlantis compatible
      dt-bindings: imsics: Add Tenstorrent Atlantis compatible
      dt-bindings: riscv: cpus: Add Tenstorrent Ascalon
      dt-bindings: riscv: Add Tenstorrent Atlantis platform
      riscv: dts: tenstorrent: Add Atlantis platform

John Ma (2):
      dt-bindings: arm: ti: Add bindings for PHYTEC AM62Px based hardware
      arm64: dts: ti: Add support for the phyCORE-AM62Px

Johnny Liu (1):
      dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP

Jonas Karlman (10):
      dt-bindings: arm: rockchip: Add FriendlyElec NanoPi NEO3 Plus
      arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board
      dt-bindings: soc: rockchip: grf: Add RK3506 compatibles
      ARM: dts: rockchip: Add support for RK3506
      dt-bindings: arm: rockchip: Add Luckfox Lyra boards
      ARM: dts: rockchip: Add Luckfox Lyra and Lyra Plus boards
      ARM: dts: rockchip: Add Luckfox Lyra Ultra board
      ARM: dts: rockchip: Add Luckfox Lyra Zero W board
      dt-bindings: arm: rockchip: Add ArmSoM Forge1
      ARM: dts: rockchip: Add ArmSoM Forge1 board

Jonathan Schmid (1):
      arm64: dts: rockchip: Pull down the eMMC data strobe on RK3576

Joonhoe Kim (2):
      arm64: dts: qcom: kaanapali: Describe the UFS MCQ registers
      arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed

Josef Schlehofer (2):
      dt-bindings: arm: samsung: Add Hardkernel ODROID-U2
      ARM: dts: samsung: Add Hardkernel ODROID-U2

Joseph Guo (2):
      arm64: dts: imx95-19x19-frdm-pro: add boot phase properties
      arm64: dts: imx8mp-frdm: Remove unused realtek properties

Joy Zou (3):
      dt-bindings: arm: fsl: add i.MX937 FRDM board
      arm64: dts: imx952-frdm: model CAN/GPIO selector as gpio-mux
      arm64: dts: freescale: add i.MX937 FRDM board support

Judith Mendez (1):
      arm64: dts: ti: Add k3-am62p-wakeup.dtsi for AM62PX efuse GP_SW1

Juerg Haefliger (3):
      arm64: dts: qcom: x1-hp-omnibook-x14: Consolidate pmics and chassis
      arm64: dts: qcom: hp-elitebook-ultra-g1q: Drop omnibook-x14.dts in=
clude
      dt-bindings: arm: qcom: Document HP EliteBook 6 G1q

Jun Yan (1):
      arm64: dts: allwinner: h6: taiqicat-a01: Enable Ethernet

Junhui Liu (2):
      riscv: dts: anlogic: add clocks and CRU for DR1V90
      dt-bindings: clk: sun60i-a733-ccu: Add Allwinner A733 support

Kaipeng Zeng (2):
      dt-bindings: arm: qcom: Add Acer Swift Go Pro AI (SFA14-11)
      arm64: dts: qcom: Add support for Acer Swift Go Pro AI (SFA14-11)

Kaiwen Zhang (2):
      arm64: dts: imx8mn-bsh-smm-s2/pro: Adjust CPU thermal trip points
      arm64: dts: imx8mn-bsh-smm-s2/pro: Increase backlight PWM frequency

Kamal Wadhwa (1):
      arm64: dts: qcom: glymur-crd: Mark L4C regulator as boot-on to sav=
e power

Kanak Shilledar (4):
      riscv: dts: thead: beaglev-ahead: Cleanup with dt-check-style
      riscv: dts: thead: th1520: Cleanup with dt-check-style
      riscv: dts: thead: th1520-lichee-module-4a: Cleanup with dt-check-=
style
      riscv: dts: thead: th1520-lichee-pi-4a: Cleanup with dt-check-style

Karthik S (3):
      arm64: dts: qcom: qcs6490-rb3gen2: kodiak: Enable secondary mi2s
      arm64: dts: qcom: qcs6490-rb3gen2: Add sound-dai-cells to lt9611
      arm64: dts: qcom: qcs6490-rb3gen2: kodiak: Enable DP audio

Kathiravan Thirumoorthy (8):
      dt-bindings: sram: Document IMEM found in Qualcomm's IPQ9574 and I=
PQ5332
      arm64: dts: qcom: ipq9574: add support to get watchdog bootstatus =
from IMEM
      arm64: dts: qcom: ipq5332: add support to get watchdog bootstatus =
from IMEM
      arm64: dts: qcom: ipq9650: Set PCIe RCHNG clock to 100 MHz
      arm64: dts: qcom: ipq5332: add reset to SDHC
      arm64: dts: qcom: ipq5424: add reset to SDHC
      arm64: dts: qcom: ipq5210: add reset to SDHC
      arm64: dts: qcom: ipq9650: add reset to SDHC

Kel Modderman (2):
      arm64: dts: rockchip: Move SD card regulator to Orange Pi 5/5B
      arm64: dts: rockchip: Add headphone amplifier to Orange Pi 5 Pro

Koichiro Den (1):
      arm64: dts: renesas: spider: Add overlay for PCIe ch0 endpoint mode

Komal Bajaj (2):
      arm64: dts: qcom: sm8750: Add watchdog node
      arm64: dts: qcom: shikra-evk: Add GPIO expanders

Konrad Dybcio (22):
      arm64: dts: qcom: kodiak: Use ICC tag defines
      arm64: dts: qcom: sc7180: Use ICC tag defines
      arm64: dts: qcom: sc8180x: Use ICC tag defines
      arm64: dts: qcom: sdm670: Use ICC tag defines
      arm64: dts: qcom: sdm845: Use ICC tag defines
      arm64: dts: qcom: sm8150: Set active-only tags for CPU interconnec=
ts
      arm64: dts: qcom: sm8250: Set active-only tags for CPU interconnec=
ts
      arm64: dts: qcom: Unify Glymur/Mahua regulator handles
      arm64: dts: qcom: Consolidate Glymur CoB power grid
      arm64: dts: qcom: glymur: Drop L4F0
      arm64: dts: qcom: glymur-crd: Fix L8B0 voltage
      dt-bindings: arm: qcom: Add Glymur SIP CRD
      arm64: dts: qcom: Consolidate Glymur SiP power grid
      arm64: dts: qcom: glymur-crd: Move DP0/DP1 to common dtsi
      arm64: dts: qcom: glymur: Add Glymur SiP CRD
      arm64: dts: qcom: msm8953-flipkart-rimob: Fix panel compatible
      arm64: dts: qcom: msm8994-octagon: Remove ad7147_captouch
      arm64: dts: qcom: sdm845-tama: Enable RGB and flash LEDs
      arm64: dts: qcom: msm8996: Add VDD_MX to QUSB2 PHYs
      arm64: dts: qcom: sm6125: Fix QUSB2 compatible
      arm64: dts: qcom: glymur-zenbook-a16: Add Embedded Controller
      arm64: dts: qcom: glymur-zenbook-a14: Add Embedded Controller

Kordian Chmielewski (2):
      dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on =
BCM4908
      arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer A=
X6000 v1

Krishna Chaitanya Chundru (3):
      arm64: dts: qcom: nord: Add PCIe PHY and controller nodes
      arm64: dts: qcom: nord-rrd: Enable PCIe controllers and PHY
      arm64: dts: qcom: nord-ride-embedded: Enable PCIe controllers and =
PHY

Krishna Kurapati (7):
      arm64: dts: qcom: talos: Mark USB controllers as DMA coherent
      arm64: dts: qcom: sdx75: Mark USB controller as DMA coherent
      arm64: dts: qcom: lemans: Mark USB controllers as DMA coherent
      arm64: dts: qcom: sm8450: Mark USB controller as DMA coherent
      arm64: dts: qcom: qdu1000: Mark USB controller as DMA coherent
      arm64: dts: qcom: kodiak: Mark USB controllers as DMA coherent
      arm64: dts: qcom: sm8350: Mark USB controllers as DMA coherent

Kry=C5=A1tof =C4=8Cern=C3=BD (4):
      spi: dt-bindings: brcm,bcm2835-spi: Add dmas and dma-names
      ARM: dts: broadcom: bcm2711: Add DMA to spi0
      ARM: dts: broadcom: bcm2711: Add DMA to i2s
      ARM: dts: broadcom: bcm2711: Add DMA to sdhost

Krzysztof Kaszubski (1):
      ARM: dts: imx7ulp: Add TMP6 PWM node to i.MX7ULP

Krzysztof Kozlowski (33):
      ARM: dts: rockchip: Replace spaces indentation with tabs on rk3229=
-xms6
      arm64: dts: qcom: eliza: Use GIC_SPI macro for interrupt-map
      arm64: dts: qcom: eliza: Correct number of TLMM pins in gpio-ranges
      ARM: dts: broadcom: bcm7445: Correct indentation
      ARM: dts: ti: omap: espresso-common: Fix magnetometer interrupts
      arm64: dts: apple: Correct white-space style
      riscv: dts: microchip: Correct missing space
      arm64: dts: qcom: Correct white-space style
      arm64: dts: qcom: qcs8550-ayntec: Use hyphens for nodenames
      arm64: dts: apple: Remove undocumented, unapproved aliases
      arm64: dts: rockchip: Correct double space in rk3576-anbernic-rg
      Merge tag 'v7.5-rockchip-dts64-1' of ssh://gitolite.kernel.org/pub=
/scm/linux/kernel/git/mmind/linux-rockchip into soc/dt
      Merge tag 'renesas-dts-for-v7.5-tag1' of https://git.kernel.org/pu=
b/scm/linux/kernel/git/geert/renesas-devel into soc/dt
      Merge tag 'ux500-pd-v7.5' of https://git.kernel.org/pub/scm/linux/=
kernel/git/linusw/linux-nomadik into soc/dt
      arm64: dts: Correct white-space style
      Merge tag 'qcom-arm32-for-7.5' of ssh://gitolite.kernel.org/pub/sc=
m/linux/kernel/git/qcom/linux into soc/dt
      arm64: dts: st: Correct white-space style in stm32mp2xxx-dhcos
      arm64: dts: freescale: fsl: Remove undocumented, unapproved aliases
      dt-bindings: arm: qcom: Fixup sorting of Eliza SoM entries
      arm64: dts: qcom: msm8937: Fix CPU4 thermal trip point type
      arm64: dts: qcom: sm8150: Fix missing wake-gpios in PCI
      arm64: dts: qcom: msm8916: Disable disconnected DSI
      arm64: dts: qcom: msm8996-oneplus: Disable disconnected DSI
      arm64: dts: qcom: msm8996pro-scorpio: Disable disconnected DSI
      arm64: dts: qcom: Remove undocumented, unapproved aliases
      arm64: dts: qcom: Remove deprecated hsuart aliases
      ARM: dts: aspeed: Correct white-space style
      ARM: dts: mediatek: Correct white-space style
      arm64: dts: mediatek: Correct white-space style
      Merge tag 'imx-dt64-7.5-part1' of ssh://gitolite.kernel.org/pub/sc=
m/linux/kernel/git/frank.li/linux into soc/dt
      Merge tag 'imx-dt-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/=
kernel/git/frank.li/linux into soc/dt
      Merge tag 'visconti-soc-7.5' of ssh://gitolite.kernel.org/pub/scm/=
linux/kernel/git/iwamatsu/linux-visconti into soc/dt
      Merge tag 'mtk-dts64-for-v7.5' of ssh://gitolite.kernel.org/pub/sc=
m/linux/kernel/git/mediatek/linux into soc/dt

Kuldeep Singh (1):
      arm64: dts: qcom: shikra: Add OPP-table for ICE SDHC node

Kyle Hsieh (6):
      dt-bindings: arm: aspeed: Add Meta ventura2 board
      ARM: dts: aspeed: ventura2: Add Meta ventura2 BMC
      ARM: dts: aspeed: ventura2: Add LTC2305 ADCs
      ARM: dts: aspeed: ventura2: Name the COMe presence GPIO
      ARM: dts: aspeed: ventura2: Name the USB-UART bridge reset GPIOs
      ARM: dts: aspeed: ventura2: Name the 88E1512 PHY reset GPIO

Lad Prabhakar (10):
      arm64: dts: renesas: r9a09g047: Drop GBETH filter properties
      arm64: dts: renesas: r9a08g046: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g056: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g057: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g077: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g087: Drop GBETH filter properties
      arm64: dts: renesas: r9a09g057: Add ADC node
      arm64: dts: renesas: r9a09g056: Add ADC nodes
      arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Enable ADC
      arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Enable ADC

Laurentiu Mihalcea (1):
      arm64: dts: imx95-navq: add USB1/USB2 nodes

Laurentiu Palcu (3):
      dt-bindings: clock: nxp,imx95-blk-ctl: Add LDB bridge child node
      arm64: dts: imx94: Add display pipeline nodes
      arm64: dts: imx943-evk: Add display support using IT6263

Le Qi (1):
      arm64: dts: qcom: purwa-iot-evk: add missing DP2 audio link

Leonard Lausen (2):
      arm64: dts: rockchip: Enable Wi-Fi on the NanoPi M5
      arm64: dts: rockchip: Fix GPU domain supply on NanoPi M5

Leonardo Costa (20):
      ARM: dts: imx6q-apalis: Add ready-to-use DTBs with HDMI enabled
      ARM: dts: imx6q-apalis-ixora: Add 3.3V_SW power regulator
      ARM: dts: imx6q-apalis: Add Toradex Capacitive Touch Display 10.1"=
 LVDS
      ARM: dts: imx6q-apalis: Add Toradex Capacitive Touch Display 7" Pa=
rallel
      ARM: dts: imx6q-apalis: Add Toradex Resistive Touch Display 7" Par=
allel
      ARM: dts: imx6q-apalis: Add NAU8822 Bridge Tied Load
      ARM: dts: imx6q-apalis: Add Toradex OV5640 CSI Cameras
      dt-bindings: arm: fsl: Add Aquila iMX95 with Lotus board
      arm64: dts: imx95-aquila: Add GPIO pingroups for the Lotus Carrier=
 Board
      arm64: dts: imx95-aquila: Add Lotus Carrier Board
      arm64: dts: imx8mm-verdin: Rename Toradex display overlays
      arm64: dts: imx8mm-verdin: Add Toradex DSI to LVDS adapter with th=
e 10.1" V2 display
      arm64: dts: imx8mp-toradex-smarc: Add Toradex Capacitive Touch Dis=
play 10.1" LVDS V2
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10=
.1" LVDS
      arm64: dts: imx8mp-verdin: Add Toradex DSI to LVDS adapter with 10=
.1" display
      arm64: dts: imx8mp-verdin: Add Mezzanine with Toradex Display 10.1=
" LVDS
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10=
.1" LVDS V2
      arm64: dts: imx8mp-verdin: Add Toradex DSI to LVDS adapter with th=
e 10.1" V2 display
      arm64: dts: imx8mp-verdin: Add Mezzanine with Toradex Display 10.1=
" LVDS V2
      arm64: dts: imx95-aquila-lotus: Add internal voltage monitoring

Leonhard Hesse (1):
      ARM: dts: imx6ulz: Adjust BSH SMM-M2 Wi-Fi and Bluetooth pin setti=
ngs

Li Yang (1):
      ARM: dts: ls1021a-twr: disable USB2 by default

Linus Walleij (24):
      ARM: dts: ux500: Rename power domains node
      ARM: dts: ux500: Add power domains
      ARM: dts: ux500: Remove DB8500 EPOD regulators
      ARM: dts: ux500: Give memory nodes their unit address
      ARM: dts: ux500: Put CPU cooling properties in a map node
      ARM: dts: ux500: Correct HREF thermistor and pin group names
      ARM: dts: ux500: Remove bus clock rates from I2C peripheral nodes
      ARM: dts: ux500: Use the standard battery chemistry property
      ARM: dts: ux500: Correct STUIB magnetometer supply names
      ARM: dts: ux500: Encode Sharp proximity hysteresis as bytes
      ARM: dts: ux500: Give DSI panels their unit addresses
      ARM: dts: ux500: Remove unused IIO channel inheritance on Janice
      ARM: dts: ux500: Fix SD regulator node validation
      ARM: dts: ux500: Correct GPIO key descriptions
      ARM: dts: ux500: Correct the PL011 functional clock names
      ARM: dts: ux500: Correct the STMPE interrupt pin property
      ARM: dts: nomadik: Correct the camera I2C unit address
      ARM: dts: ste: Use valid I2C bus node names
      ARM: dts: ux500: Correct memory-mapped controller unit addresses
      ARM: dts: nomadik: Correct cache controller and clock unit address=
es
      ARM: dts: ux500: Move the pin controller out of the simple bus
      ARM: dts: ux500: Move addressless devices out of the simple bus
      ARM: dts: ux500: Connect the AB8500 ULP PLL supply
      ARM: dts: ux500: Use the HASH1 peripheral clock for HASH1

Liviu Nicoara (1):
      arm64: dts: qcom: x1e80100-dell-xps13-9345: Add thermal zones

Loic Poulain (1):
      arm64: dts: qcom: monaco-monza-som: Add ADC thermal channels

Lorenzo Bianconi (1):
      arm64: dts: qcom: qcs6490-rb3gen2: Enable TC9563 embedded GPIO con=
troller

Louis-Alexis Eyraud (1):
      arm64: dts: mediatek: mt8370: fix CPU map core ordering

Luca Leonardo Scorcia (1):
      arm64: dts: mediatek: mt8516: remove cpu3 armpll clock-name

Luca Weiss (9):
      dt-bindings: arm: qcom: Add Samsung Galaxy Book2 Go
      arm64: dts: qcom: sm6350: Add memory-region for audio PD
      arm64: dts: qcom: milos-fairphone-fp6: Enable display
      arm64: dts: qcom: milos-fairphone-fp6: Enable Iris
      arm64: dts: qcom: sm8650: Fix swapped CSI*PHY & CSI*PHYTIMER clocks
      arm64: dts: qcom: sm6350-lena: Use QCOM_ID_SM6350 from qcom,ids,h
      arm64: dts: qcom: sm7225-fairphone-fp4: Use QCOM_ID_SM7225 from qc=
om,ids,h
      arm64: dts: qcom: sm7225-fairphone-fp4: Add parent supply for regu=
lators
      arm64: dts: qcom: milos-fairphone-fp6: Enable GPU

Lukas M=C3=A4rdian (1):
      arm64: dts: qcom: mahua-t14s: Enable GPU and GMU

Lukasz Majewski (3):
      dt-bindings: arm: fsl: Add an entry for Cloos CBASE board
      dt-bindings: hwmon: Add National/TI LM77 temperature sensor
      arm64: dts: imx8mm: Add Cloos CBASE support

Luke Macken (1):
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add Elan touchp=
ad at 0x15

Luo Jie (3):
      arm64: dts: qcom: ipq5210: Add CMN PLL device node
      arm64: dts: qcom: ipq5210: Update xo_board to use fixed factor clo=
ck
      arm64: dts: qcom: ipq5210: Fix xo_board parent clock

Mahesh Rao (3):
      dt-bindings: firmware: Add interrupt specification for Intel Strat=
ix 10 Service Layer
      dts: stratix10: Add support for SDM mailbox interrupt for Intel St=
ratix10 SoCFPGA
      dts: agilex: Add support for SDM mailbox interrupt for Intel Agile=
x SoCFPGA

Manivannan Sadhasivam (5):
      arm64: dts: qcom: glymur: Move the PCIe graph nodes to the board D=
Ts
      arm64: dts: qcom: glymur-crd: Move the PCIe slot supplies to the P=
ort nodes
      arm64: dts: qcom: hamoa: Move the PCIe and UART graph nodes to the=
 board DTs
      arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe the PCIe=
 M.2 Key M connector
      arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe PCIe M.2=
 1620 LGA connector

Marc Zyngier (2):
      arm64: dts: mediatek: Add EL2 virtual timer interrupt
      arm64: dts: Add EL2 virtual timer interrupt

Marco Mattiolo (2):
      arm64: dts: qcom: sdm845-google: Configure qup_i2c2 pins
      arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-=
switch pin

Marek Szyprowski (2):
      arm64: dts: qcom: qcs6490-rubikpi3: Keep WLAN firmware memory rese=
rved
      ARM: dts: samsung: exynos4412-trats2: exclude memory used by secur=
e firmware

Marek Vasut (9):
      dt-bindings: soc: xilinx: Document ifm ZynqMP VHIP6 EvalBoard
      arm64: zynqmp: Add ifm ZynqMP VHIP6 EvalBoard
      arm64: dts: st: Move Bluetooth to USART2 on STM32MP23xx DHCOS SoM
      arm64: dts: st: Update gpio-line-names on STM32MP23xx DHCOS SoM
      ARM: dts: stm32: Fix STM32MP15xx DHCOM SoM PicoITX overlay applica=
tion
      ARM: dts: stm32: Convert GPIO hog to USB connector Vbus supply on =
STM32MP15xx DHCOM PicoITX
      dt-bindings: arm: fsl: Document Data Module i.MX95 eDM SBC
      arm64: dts: imx95: Add support for Data Module i.MX95 eDM SBC
      arm64: dts: renesas: r8a78000: Add GPIO controller nodes

Marko Zidaric (1):
      arm64: dts: qcom: glymur-lenovo-yoga-slim7x: Enable SMB2370_2

Markus Niebel (3):
      arm64: dts: imx9(1|3)-tqma*-mba9(1|3)xxca: remove pullup from CAN =
pins
      ARM: dts: imx6ul-tqma6ulx-common: add vref-supply for ADC
      ARM: dts: imx6ul-tqma6ulxl-common: add vref-supply for ADC

Marouene Boubakri (7):
      dt-bindings: vendor-prefixes: add OpenHW Group
      dt-bindings: riscv: cpus: add OpenHW Group CVA6 compatibles
      dt-bindings: timer: sifive,clint: add OpenHW Group CVA6 APU
      dt-bindings: interrupt-controller: sifive,plic: add OpenHW Group C=
VA6 APU
      dt-bindings: riscv: add OpenHW Group CVA6 APU boards
      riscv: add ARCH_OPENHWGROUP Kconfig option
      riscv: dts: openhwgroup: add CVA6 APU on Digilent Genesys 2

Martin Blumenstingl (1):
      arm: dts: meson8m2: add dwmac 3.70a compatible

Mateusz Nowicki (3):
      arm64: dts: st: add thermal zones on stm32mp251
      arm64: dts: st: use sdmmc2 pins_a on stm32mp257f-dk
      arm64: dts: st: remove sdmmc2 pins_b from stm32mp25

Maxim Storetvedt (1):
      dt-bindings: arm: Add Samsung Galaxy Book4 Edge

Michael Auer (1):
      arm64: dts: qcom: sdm845: Route the SPMI interrupt through the PDC

Michael McAllister (2):
      dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      arm64: dts: qcom: sm6115: Add missing MDSS AHB clock

Michael Reeves (6):
      dt-bindings: iommu: apple,sart: Add Apple M3 compatibles
      arm64: dts: apple: t8122: Add NVMe device nodes
      dt-bindings: iommu: apple,dart: Add M3 compatibles
      arm64: dts: apple: t8122: Add SMC and its mailbox
      dt-bindings: cpufreq: apple,cluster-cpufreq: Add M3 family compati=
bles
      arm64: dts: apple: t6032: Add CPU frequency scaling and OPPs

Michael Trimarchi (2):
      ARM: dts: imx6ulz-bsh-smm-m2: Use minimum NAND ECC strength on BSH=
 boards
      arm64: dts: imx8mn-bsh-smm-s2: Use minimum NAND ECC strength on BS=
H boards

Michal Simek (4):
      arm64: zynqmp: dts: Fix file descriptions to match actual filename
      arm64: zynqmp: Disable DP for Kria SOM
      arm64: zynqmp: dts: Drop incorrect #phy-cells from eth phy on KD24=
0-revA
      ARM: zynq: zc706: Reset board on watchdog timeout

Midgy BALON (1):
      arm64: dts: rockchip: describe the Ethernet PHY LEDs on rk3568-roc=
k-3b

Miguel Jesus Seron Gonzalez (2):
      arm64: dts: rockchip: use rgmii-id for gmac0 on odroid-m1
      arm64: dts: rockchip: keep vcc3v3_pcie enabled from boot on odroid=
-m1

Mikko Perttunen (2):
      arm64: tegra: Add node for the GB10B GPU on Tegra264
      arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as =
ATS supported

Mina Hui-Min Chou (1):
      dt-bindings: riscv: add Andes A27L2 CPU compatible

Miquel Raynal (3):
      dt-bindings: nuvoton: Add NuMaker compatible
      arm64: dts: nuvoton: Add QSPI0 node
      arm64: dts: nuvoton: Add NuMaker board

Mizuno Miotsuki (1):
      arm64: dts: rockchip: Enable audio on DFRobot UNIHIKER M10 V1.2

Mohammad Rafi Shaik (5):
      arm64: dts: qcom: glymur-crd: Enable DMIC4 and DMIC5 on CRD
      arm64: dts: qcom: shikra: Add QAIF CPU node for audio
      arm64: dts: qcom: shikra: Add gpr node
      arm64: dts: qcom: nord: Add gpr node
      arm64: dts: qcom: nord-ride-embedded: Add sound support

Monish Chunara (1):
      arm64: dts: qcom: glymur-crd: Add pull-up for SD card detect

Mukesh Ojha (3):
      arm64: dts: qcom: qcm6490-idp/qcs6490-rb3gen2: Keep wlan_ce_mem an=
d drop redundant wifi memory-region
      arm64: dts: qcom: kodiak: Add EL2 overlay
      arm64: dts: qcom: sm8650: Add minidump SRAM config to SCM node

Nabige Aala (1):
      arm64: dts: qcom: mahua-crd: Enable DisplayPort

Navya Malempati (2):
      arm64: dts: qcom: eliza: Add RPMh sleep stats
      arm64: dts: qcom: nord: Add RPMh sleep stats

Nazim Amirul (1):
      dt-bindings: arm: altera: Add Agilex5 SoCDK TSN Config2 board

Neil Armstrong (14):
      arm64: dts: qcom: sm8650: Add watchdog node
      arm64: dts: qcom: sm8650-valve-deckard: enable the watchdog
      arm64: dts: qcom: sm8450-hdk: add DisplayPort audio playback suppo=
rt
      arm64: dts: qcom: sm8550-hdk: add DisplayPort audio playback suppo=
rt
      arm64: dts: qcom: sm8550-qrd: add DisplayPort audio playback suppo=
rt
      arm64: dts: qcom: sm8650-hdk: add DisplayPort audio playback suppo=
rt
      arm64: dts: qcom: sm8650-qrd: add DisplayPort audio playback suppo=
rt
      arm64: dts: qcom: sm8450-hdk: Enable I2S for HDMI
      arm64: dts: qcom: sm8550-hdk: Enable I2S for HDMI
      arm64: dts: qcom: sm8650-hdk: Enable I2S for HDMI
      arm64: dts: qcom: sm8650-valve-deckard: add more reboot modes
      arm64: dts: qcom: pm8550b: add USB VBUS regulator and Type-C nodes
      arm64: dts: qcom: sm8650-valve-deckard: set BOB2 as always-on
      arm64: dts: qcom: sm8650-valve-deckard: add Type-C connector

Nick Xie (2):
      dt-bindings: arm: amlogic: Add Khadas VIM 5
      arm64: dts: amlogic-a9-a311y3-khadas-vim-5: add initial device tree

Nicolas Frattaroli (4):
      dt-bindings: clock: rk3588: add PCLK_DDR_MON_CH clocks
      dt-bindings: clock: rk3576: add more DFI clocks
      arm64: dts: rockchip: add dfi clocks on RK3588
      arm64: dts: rockchip: add DFI node to RK3576

Niklas S=C3=B6derlund (1):
      arm64: dts: renesas: r8a779g0: Add gPTP node

Nikunj Kela (2):
      dt-bindings: arm: qcom: add SA8255p Ride board
      arm64: dts: qcom: lemans: Enable lemans-sa8255p-ride board support

Nizat Mikayilli (9):
      arm64: dts: qcom: sm8550: Add missing CPU7 3.36GHz OPP
      dt-bindings: arm: qcom: Add Samsung Galaxy Tab S9 Wi-Fi
      arm64: dts: qcom: sm8550: Add support for Samsung Galaxy Tab S9 Wi=
-Fi
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable CDSP
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add GPIO vibrator
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add rear flash LED
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add board thermistors
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable PM8550VS-C
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add battery fuel gauge

Nobuhiro Iwamatsu (1):
      MAINTAINERS: Change ARM Visconti5 architecture maintenance status =
to Orphan

N=C3=ADcolas F. R. A. Prado (1):
      arm64: dts: mediatek: Move watchdog disable external reset to chro=
mebooks

Oleg Keri (1):
      arm64: dts: qcom: glymur-lenovo-yoga-slim7x: add the embedded cont=
roller

Oleksii Onchul (2):
      dt-bindings: arm: qcom: Add Nothing Phone (4a) Pro
      arm64: dts: qcom: Add initial Nothing Phone (4a) Pro support

Pablo del Arco (1):
      arm64: dts: qcom: monaco: Add EL2 overlay for monaco-arduino-monza

Patrice Chotard (2):
      arm64: dts: st: add vrefint calibration on stm32mp23
      arm64: dts: st: add vrefint calibration on stm32mp25

Patrick Barsanti (3):
      dt-bindings: vendor-prefixes: Add Axelera AI
      dt-bindings: arm: rockchip: Add Axelera Embedded 111c
      arm64: dts: rockchip: Add Axelera Embedded 111c

Patrick Delaunay (3):
      arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains
      arm64: dts: st: add PSCI idle state to STM32MP23 CPU domains
      arm64: dts: st: mark STM32MP23 timer as stopping in suspend

Paul Sajna (4):
      arm64: dts: qcom: sdm845-lg: Enable NFC
      arm64: dts: qcom: sdm845-lg-judyln: Drop qcom,te-source property
      arm64: dts: qcom: sdm845-lg-judyln: Enable slpi
      arm64: dts: qcom: sdm845-lg-judyln: Set regulator-always-on for ibb

Peng Fan (16):
      arm64: dts: imx8qm-mek: Re-enable A72 cluster after ERR050104 work=
around
      Revert "arm64: dts: imx8qm-tqma8qm-mba8x: Disable Cortex-A72 clust=
er"
      arm64: dts: imx8ulp: fix gpio clocks
      arm64: dts: imx93: fix gpio clocks
      arm64: dts: imx95: fix gpio clocks
      arm64: dts: imx952: fix gpio clocks
      arm64: dts: imx94: add clocks for gpio controller
      arm64: dts: imx8mp-debix-model-a: Correct PMIC interrupt type
      arm64: dts: imx8mp-skov: Correct PMIC interrupt type
      arm64: dts: imx8mp-tx8p-ml81: Correct PMIC interrupt type
      arm64: dts: imx91-11x11-evk: Correct PMIC interrupt type
      arm64: dts: imx91-11x11-frdm: Correct PMIC interrupt type
      arm64: dts: imx93-9x9-qsb: Correct PMIC interrupt type
      arm64: dts: imx93-11x11-evk: Correct PMIC interrupt type
      arm64: dts: imx93-11x11-frdm: Correct PMIC interrupt type
      arm64: dts: imx93-14x14-evk: Correct PMIC interrupt type

Peter Chen (4):
      arm64: dts: qcom: glymur: Set snps,resume-hs-terminations for USB =
controllers
      arm64: dts: qcom: sm8750: Set snps,resume-hs-terminations for USB =
controller
      arm64: dts: qcom: kaanapali: Set snps,resume-hs-terminations for U=
SB controller
      arm64: dts: qcom: hawi: Set snps,resume-hs-terminations for USB co=
ntroller

Peter Robinson (2):
      arm: dts: bcm2711: Add wakeup and alias to cm4 rtc
      arm: dts: bcm2711: Add emc2301 to the CM4 IO board

Petko Manolov (5):
      dt-bindings: vendor-prefixes: add Draeger AG
      dt-bindings: arm: altera: add Draeger M48 dual-cpu board
      arm: dts: altera: add Draeger M48 CPU Module
      dt-bindings: arm: fsl: add Draeger M48 dual-cpu board
      ARM: dts: imx: Add devicetree files for M48

Pradeep P V K (2):
      arm64: dts: qcom: glymur: Add UFS nodes
      arm64: dts: qcom: glymur-qcb: Enable UFS

Primoz Fiser (3):
      ARM: dts: imx6qdl-phytec-mira: Add touchscreen-inverted properties
      ARM: dts: imx6qdl-phytec-mira: Fix uart3 CTS/RTS pinmuxing
      ARM: dts: imx6qdl-phytec-mira: Switch LVDS panel to 18-bit data ma=
pping

Pufan Jin (8):
      arm64: dts: rockchip: Enable the NPU on LubanCat 4
      dt-bindings: vendor-prefixes: Add ALINX vendor prefix
      dt-bindings: soc: xilinx: Add ALINX EdgeBoard FZ3A
      arm64: zynqmp: Add ALINX EdgeBoard FZ3A
      dt-bindings: soc: xilinx: Add ALINX AX7Z020B board
      ARM: dts: zynq: Add ALINX AX7Z020B development board
      arm64: dts: rockchip: add USB-C PD support to LubanCat 4
      arm64: dts: rockchip: add USB-C DP altmode support to LubanCat 4

Pushpendra Singh (1):
      arm64: dts: qcom: nord: Add bwmon node for Nord

Qiang Yu (1):
      arm64: dts: qcom: glymur-qcb: Add PCIe3a support

Qianhui Xu (3):
      arm64: dts: qcom: sm8750: mark the ADSP fastrpc node as non-secure=
 domain
      dt-bindings: arm: qcom: document the Lenovo Legion Y700 Gen4
      arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo Legion Y700 Gen4

Qiu Guochang (2):
      ARM: dts: imx6ulz: Factor out BSH SMM-M2 common device tree
      ARM: dts: imx6ulz: Add BSH SMM-M2B board support

Quentin Schulz (1):
      arm64: dts: turris-mox: replace denx.de links with official locati=
on

Radhey Shyam Pandey (1):
      arm64: dts: versal-net: disable GIC ITS by default

Rajan Yadav (1):
      arm64: dts: allwinner: a100: Add CPU thermal trips and cooling maps

Rakesh Kota (1):
      arm64: dts: qcom: shikra-iqs-som: Correct PM8150 L10 voltage range

Renze Nicolai (4):
      ARM: dts: aspeed: x570d4u: Remove w83773g temperature sensor
      ARM: dts: aspeed: x570d4u: Fix fan tach channel assignments
      ARM: dts: aspeed: x570d4u: Give unique names to MAC address nvmem =
cells
      ARM: dts: aspeed: x570d4u: Add some GPIO line names

Reza Kurniawan (1):
      arm64: dts: qcom: msm8917-xiaomi-riva: Enable USB support (periphe=
ral mode)

Ricardo Pardini (8):
      arm64: dts: rockchip: describe PCIe RTL8125 Ethernet on NanoPC-T6
      arm64: dts: rockchip: describe PCIe RTL8125 Ethernet on ROCK 5 fam=
ily
      arm64: dts: rockchip: describe PCIe RTL8125 Ethernet on CM3588
      arm64: dts: rockchip: describe PCIe RTL8125 Ethernet on NanoPi R5S
      arm64: dts: rockchip: describe PCIe RTL8125 Ethernet on NanoPi R6C
      arm64: dts: rockchip: describe PCIe RTL8125 Ethernet on ROCK 5 ITX
      dt-bindings: arm: rockchip: Add Seeed Studio reComputer RK3576 Dev=
 Kit
      arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit

Richard Acayan (5):
      arm64: dts: qcom: sdm670: add adsp
      arm64: dts: qcom: sdm670-google: enable adsp
      arm64: dts: qcom: pm660l: add analog audio codec
      arm64: dts: qcom: sdm670: add digital audio codec
      arm64: dts: qcom: sdm670-google: add sound card

Richard DeFrese (1):
      arm64: dts: rockchip: route ES8388 MCLK to the IO pin on Orange Pi=
 5/5B

Rob Herring (Arm) (21):
      arm64: dts: realtek: Add RTD syscon compatibles
      arm64: dts: qcom: ipq6018: Drop undocumented 'qcom,ipq6018-wcss-pi=
l'
      dt-bindings: arm: vexpress-sysreg: Add "mcc" child node
      ARM: dts: arm/vexpress: Move "arm,vexpress,config-bus" node into s=
ysreg node
      ARM: dts: arm/vexpress-v2m: Move regulator and led nodes out of bus
      ARM: dts: arm: Use standard node names
      ARM: dts: arm: Add missing "#dma-cells"
      ARM: dts: arm/vexpress: Fix Cortex-A15 GIC compatibles
      ARM: dts: arm-realview-eb-mp: Move "pmu" node to top-level
      ARM: dts: nxp/imx6: Drop unused kontron-samx6i .dtsi
      dt-bindings: mfd: Add Marvell AP806/CP110 system controller schema
      arm64: dts: marvell: Add AP806/CP110 syscon compatibles
      arm64: dts: marvell: Drop SPI max frequency
      arm64: dts: marvell: armada-8040: Fix node names
      arm64: dts: marvell: Fix w25q32 compatible strings
      arm64: dts: marvell: Drop unused USB 'phy-names'
      arm64: dts: marvell: cn9131-cf-solidwan: Drop st,m41t80 reset-gpios
      arm64: dts: marvell: armada-3720-gl-mv1000: Add switch fixed-link
      arm64: dts: marvell: ac5-98dx25xx: Rework 'behind-32bit-controller=
' bus
      arm64: dts: sprd: Add SC2731 FGU calibration resistance
      arm64: dts: qcom: Add MSM8996 SAW3 syscon compatible

Robert Ijtsma (2):
      arm64: dts: qcom: sc8180x: add SLIMbus controller and BAM DMA nodes
      arm64: dts: qcom: sc8180x: add ADSP APR audio services

Robert Marko (1):
      arm64: dts: qcom: ipq8074: Add CMN PLL

Robert Nelson (3):
      dt-bindings: omap: Add BeagleBone Black RevD
      arm: dts: omap: Add support for BeagleBone Black RevD
      arm: dts: ti: Enable overlays for BeagleBone Black RevD

Roland Hieber (1):
      arm64: dts: imx8mp-skov: fix input supply properties

Roman Linev (1):
      arm64: dts: qcom: sm6125: enlarge reserved_mem1

Roman Riabenko (1):
      arm64: dts: allwinner: a64: olinuxino: Fix phy-mode

Roman Smr=C5=BE (1):
      ARM: dts: imx6ulz: Pull down BSH SMM-M2 active-high WLAN IRQ

Ronald Claveau (11):
      arm64: dts: amlogic: t7: Add cooling cells to all CPUs
      arm64: dts: amlogic: t7: Add thermal sensor nodes
      arm64: dts: amlogic: t7: Add thermal zones
      arm64: dts: amlogic: t7: khadas-vim4: Add fan cooling to thermal z=
ones
      arm64: dts: amlogic: t7: Add ranges to periphs pinctrl node
      arm64: dts: amlogic: a1: Add ranges to periphs pinctrl node
      arm64: dts: amlogic: axg: Add ranges to periphs pinctrl node
      arm64: dts: amlogic: g12: Add ranges to periphs pinctrl node
      arm64: dts: amlogic: gxbb: Add ranges to periphs pinctrl node
      arm64: dts: amlogic: gxl: Add ranges to periphs pinctrl node
      arm64: dts: amlogic: s4: Add ranges to periphs pinctrl node

Rosen Penev (50):
      ARM: dts: BCM5301X: EA6300: fix USB3
      ARM: dts: BCM5301X: R8000 add NVRAM with MAC address for WAN port
      ARM: dts: BCM5301X: AC9: set WAN MAC from nvram
      ARM: dts: BCM5301X: DIR-890L: set WAN MAC from nvram
      ARM: dts: BCM5301X: SR400AC: set WAN MAC from nvram
      ARM: dts: BCM5301X: Add missing phy-mode and fixed-link to DSA swi=
tch ports
      ARM: dts: BCM5301X: EA9200: add Wi-Fi definitions
      ARM: dts: BCM5301X: panamera: add phy-mode to switch
      ARM: dts: BCM53573: add phy-mode and fixed-link
      ARM: dts: BCM53573: Rename mpcore node to mpcore-bus
      ARM: dts: BCM5301X: panamera: remove reset-names
      ARM: dts: BCM5301X: EA9200: add LAN WMAC
      ARM: dts: broadcom: rename pl330 DMA nodes to dma-controller
      ARM: dts: NSP: MX6X: use qca8337 internal PHYs
      ARM: dts: BCM5301X: AC87U: specify switch
      ARM: dts: BCM5301X: R7000: add nvram node
      ARM: dts: BCM5301X: N18U: add nvram node
      ARM: dts: BCM5301X: AC68U: add nvram node
      ARM: dts: BCM5301X: AC56U: add nvram node
      ARM: dts: helios4: fix board revision GPIO polarity
      ARM: dts: helios4: use a level interrupt for the GPIO expander
      ARM: dts: helios4: drop the unconnected EHCI controller
      ARM: dts: helios4: describe the fan tachometer inputs
      ARM: dts: helios4: use disable-wp for the microSD slot
      ARM: dts: helios4: describe LED color and function
      ARM: dts: BCM5301X: AC56U: specify switch
      ARM: dts: BCM5301X: AC68U: specify switch
      ARM: dts: BCM5301X: N18U: specify switch
      ARM: dts: BCM5301X: R7000: specify switch
      ARM: dts: BCM5301X: EA6300: set gmac2 MAC address from nvram
      ARM: dts: BCM5301X: EA6300: specify switch
      ARM: dts: BCM5301X: phicomm-k3: add nvram node
      ARM: dts: BCM5301X: phicomm-k3: specify switch
      ARM: dts: BCM5301X: R6300 v2: add nvram node
      ARM: dts: BCM5301X: R6300 v2: specify switch
      ARM: dts: BCM5301X: EA6500 v2: add nvram node
      ARM: dts: BCM5301X: EA6500 v2: specify switch
      ARM: dts: BCM5301X: R8500: add nvram node
      ARM: dts: BCM5301X: R8500: specify switch
      ARM: dts: BCM5301X: WZR-900DHP: specify switch
      ARM: dts: BCM5301X: WZR-1750DHP: specify switch
      ARM: dts: BCM5301X: WXR-1900DHP: specify switch
      ARM: dts: BCM5301X: Archer C5 v2: specify switch
      ARM: dts: BCM5301X: Archer C9 v1: specify switch
      ARM: dts: BCM5301X: DIR-885L: use gmac2
      ARM: dts: BCM5301X: use gmac2 as the CPU port
      ARM: dts: BCM5301X: enable GMACs in boards that use them
      ARM: dts: BCM5301X: drop label =3D "cpu" from CPU ports
      ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0
      ARM: dts: BCM5301X: enable gmac0 alongside gmac2

Ryan Brue (2):
      dt-bindings: arm: mediatek: Add MT8173 Amazon suez
      arm64: dts: mediatek: mt8173: Add the keypad controller

Ryan Leung (2):
      arm64: dts: rockchip: add maskrom ADC button to NanoPi R76S
      arm64: dts: rockchip: add maskrom and recovery ADC buttons to Nano=
Pi M5

Sai Sree Kartheek Adivi (1):
      arm64: dts: ti: k3-am625-sk-common: Add TPIC2810 LED expander supp=
ort

Sam Protsenko (1):
      arm64: dts: exynos: Drop deprecated regmap from reboot node

Sandeep Reddy Ghanapuram (1):
      arm64: versal: dts: Add PCIe reset IDs

Sandie Cao (7):
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add P1 PMIC regul=
ator tree
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add USB controlle=
r and USB phy support
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: Enable SD card su=
pport
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add 115200n8 to s=
tdout-path
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node f=
or WLAN
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node f=
or Bluetooth
      riscv: dts: spacemit: k3-deepcomputing-fml13v05: add WLAN power re=
gulator

Sasha Finkelstein (1):
      dt-bindings: spmi: apple,spmi: Add t8122-spmi compatible

Sean He (1):
      ARM: dts: aspeed: yosemite4: Remove Floating Falls board nodes

Sebastian Reichel (16):
      arm64: dts: rockchip: Add missing PCIe wake pinmux on RK3588 EVB1
      arm64: dts: rockchip: Enable NPU on RK3588 EVB1
      arm64: dts: rockchip: Enable HDMI sound on RK3588 EVB1
      arm64: dts: rockchip: Add DSI panel to RK3588 EVB1
      arm64: dts: rockchip: Add Bluetooth to RK3588 EVB1
      arm64: dts: rockchip: Fix USB-C DP AltMode vdo
      arm64: dts: rockchip: Fix USBDP ports for LubanCat 5IO board
      arm64: dts: rockchip: Fix USBDP ports for Indiedroid Nova
      arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 EVB1
      arm64: dts: rockchip: Add USB-C DP AltMode for ROCK 5B family
      arm64: dts: rockchip: Add USB-C DP AltMode for ArmSom Sige5
      arm64: dts: rockchip: Add USB-C DP AltMode for Gameforce Ace
      arm64: dts: rockchip: Add USB-C DP AltMode for RG-Vita-Pro
      arm64: dts: rockchip: Add USB-C DP AltMode for CM5-IO
      arm64: dts: rockchip: Add USB-C DP AltMode for Firefly ITX 3588J
      arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 Jaguar

Shawn Guo (16):
      arm64: dts: qcom: nord: Wire UFS PHY symbol clocks to NEGCC
      dt-bindings: rtc: qcom-pm8xxx: Document PMM8654AU RTC
      arm64: dts: qcom: nord: Add support for ADSP and CDSPs
      arm64: dts: qcom: nord-rrd: Enable ADSP and CDSPs
      arm64: dts: qcom: Introduce lemans-embedded.dtsi as a placeholder
      arm64: dts: qcom: lemans: Move pinctrl states into lemans-embedded=
.dtsi
      arm64: dts: qcom: lemans: Move platform resources into lemans-embe=
dded.dtsi
      arm64: dts: qcom: Add device tree for Lemans GearVM variant
      arm64: dts: qcom: nord: Sort adreno_smmu_0 node by unit address
      arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI engines
      arm64: dts: qcom: glymur: Add videocc sleep clock
      arm64: dts: qcom: sm8750: Fix videocc clock inputs
      arm64: dts: qcom: nord: Fix videocc clock inputs
      arm64: dts: qcom: nord-rrd: Add PMIC ADC thermistor channels
      arm64: dts: qcom: nord-embedded: Raise i2c18 pad drive strength
      arm64: dts: qcom: nord-rrd: Add sound support

Shawn Lin (2):
      ARM: dts: rockchip: Remove cap-mmc-highspeed from Omega4 sdmmc0
      arm64: dts: rockchip: enable PCIe3x2 on rk3568-evb1

Shengjiu Wang (12):
      arm64: dts: imx952-frdm: support AONMIX MQS
      arm64: dts: imx91-11x11-evk: Add DMIC codec to replace dummy codec=
 for micfil
      arm64: dts: imx93-11x11-evk: Add DMIC codec to replace dummy codec=
 for micfil
      arm64: dts: imx93-9x9-qsb: Add DMIC codec to replace dummy codec f=
or micfil
      arm64: dts: imx943-evk: Add num-channels to DMIC codec node
      arm64: dts: imx95-15x15-evk: Add DMIC codec to replace dummy codec=
 for micfil
      arm64: dts: imx95-19x19-evk: Add DMIC codec to replace dummy codec=
 for micfil
      arm64: dts: imx95-19x19-frdm-pro: Add DMIC codec to replace dummy =
codec for micfil
      arm64: dts: imx8mn: Update SPDIF compatible string to fsl,imx8mm-s=
pdif
      arm64: dts: imx8mn-evk: Add pll8k and pll11k clocks for SPDIF1
      arm64: dts: imx8ulp: add HiFi4 DSP node
      arm64: dts: imx8ulp-evk: Enable HiFi4 DSP

Sherry Sun (6):
      ARM: dts: imx6qdl: Move board Root Port children under &pcie_port0
      arm64: dts: imx8mm-venice: Move board Root Port children under &pc=
ie0_port0
      arm64: dts: imx8mp: Move board Root Port children under &pcie0_por=
t0
      arm64: dts: imx95-19x19-frdm-pro: Move PCIe PERST# and vpcie suppl=
y to Root Port nodes
      arm64: dts: imx94: Correct the lpuart9 clock
      arm64: dts: imx8dxl-evk: add missing dma interrupt for pcie0

ShiTou Hong (6):
      arm64: dts: qcom: sm8250-hdk: Enable the sdhc_2 port
      arm64: dts: qcom: sm8250-hdk: Add LT9611UXC HDMI bridge
      arm64: dts: qcom: sm8250-hdk: Add FSA4480 USB-C protocol chip
      arm64: dts: qcom: sm8250-hdk: Enable the PCIe ports
      arm64: dts: qcom: sm8250-hdk: Add support of QCA6390
      arm64: dts: qcom: sm8250-hdk: Add PM8150b LEDs

Shuai Zhang (2):
      arm64: dts: qcom: nord-ride-embedded: Add WCN7850 Bluetooth support
      arm64: dts: qcom: nord-rrd: Add WCN7850 Bluetooth support

Shujath Mohd (3):
      arm64: dts: qcom: sdm845-sony-tama: Add battery properties
      arm64: dts: qcom: sdm845-sony-tama: enable modem, SLPI and IPA
      arm64: dts: qcom: sdm845-sony-tama: Enable UFS host controller and=
 PHY

Siddharth Vadapalli (1):
      arm64: dts: ti: k3-am654-base-board: Add boot phase tag to gpio 38

Sivansh Gupta (2):
      arm64: dts: qcom: Commonize glymur-qcb.dts to glymur-qcb.dtsi
      arm64: dts: qcom: Add Mahua QCB

Srinivas Kandagatla (9):
      arm64: dts: qcom: arduino-imola: add support for sound
      arm64: dts: qcom: monaco-arduino-monza: Enable I2C0 and SPI3 for 4=
0-pin JHAT connector
      arm64: dts: qcom: monaco-arduino-monza: Add label to sound node
      arm64: dts: qcom: glymur: add LPASS macros and RX/TX SoundWire
      arm64: dts: qcom: glymur-crd: enable WCD9378 headset codec
      arm64: dts: qcom: mahua-t14s: enable WCD9378 headset codec
      arm64: dts: qcom: glymur-crd: add DisplayPort audio DAI links
      arm64: dts: qcom: glymur-asus-zenbook-a16: enable WCD9378 headset =
codec
      arm64: dts: qcom: glymur-asus-zenbook-a16: add DisplayPort audio D=
AI links

Stanislav Zaikin (1):
      arm64: dts: qcom: sm7325-xiaomi-taoyao: switch to device-specific =
pmic-glink compatible

StarField Xu (1):
      arm64: dts: mediatek: Fix malformed SRAM ranges property

Stefan D=C3=B6singer (1):
      ARM: dts: zte: Declare zx297520v3 CRM device nodes

Stefan Wahren (6):
      ARM: dts: imx6ull-tarragon-common: Fix Ethernet PHY issues
      ARM: dts: imx6ull-tarragon-common: Disable unused LDOs
      ARM: dts: imx6ull-tarragon-common: Fix i.MX6ULL DVFS
      ARM: dts: imx6ull-tarragon-common: Fix vmmc supply
      dt-bindings: arm: fsl: Add chargebyte Charge Control Y
      arm64: dts: Add chargebyte Charge Control Y

Stefano Radaelli (21):
      arm64: dts: imx8mm-var-som: Use the official product names in mode=
l strings
      arm64: dts: imx8mm-var-som: fix touchscreen IRQ trigger
      arm64: dts: imx8mm-var-dart: Enable WM8904 DMIC input
      arm64: dts: imx8mm-var-som: Enable WM8904 DMIC input
      arm64: dts: imx8mn-evk: Pass GPIO_OPEN_DRAIN flag on i2c3 GPIOs
      arm64: dts: imx91-var-som: Mark I2C recovery GPIOs as open drain
      arm64: dts: imx91-var-som-symphony: Mark I2C recovery GPIOs as ope=
n drain
      arm64: dts: imx93-var-som: Mark I2C recovery GPIOs as open drain
      arm64: dts: imx93-var-som-symphony: Mark I2C recovery GPIOs as ope=
n drain
      arm64: dts: imx8mm-var-dart-sonata: Fix TPM reset polarity
      arm64: dts: imx8mm-var-dart-sonata: Fix PCIe PHY init
      arm64: dts: Move Variscite Ethernet LEDs to carrier boards
      dt-bindings: arm: fsl: Add Variscite VAR-SMARC-MX8M Plus
      arm64: dts: Add support for Variscite VAR-SMARC-MX8M-PLUS
      arm64: dts: imx8mp-var-smarc: Add support for Variscite Echo board
      arm64: dts: imx93-var-som: Fix resource table address
      arm64: dts: imx93-var: Extract common Cortex-M33 configuration
      arm64: dts: imx93-var: Add Cortex-M33 configurations
      arm64: dts: freescale: imx95-var: Add Cortex-M7 support
      arm64: dts: freescale: imx8mp-var: Add Cortex-M7 support
      arm64: dts: imx8mm-var: Add Cortex-M4 support

Steffen Trumtrar (1):
      arm64: dts: xilinx: drop unused #phy-cells from the DP83867 nodes

Stephen Chen (3):
      arm64: dts: qcom: kodiak: Add I2C aliases for CCI
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Correct GPIO_27 label
      arm64: dts: qcom: kodiak: Mark secondary USB controller as wakeup =
source

Steven Yang (1):
      arm64: dts: imx93-11x11-frdm: fix ethernet PHY reset GPIOs

Sudeep Holla (2):
      dt-bindings: arm: vexpress-config: Drop ineffective label limits
      ARM: vexpress: fix iounmap missing after of_iomap in SMP prepare

Sven Peter (4):
      arm64: dts: apple: Add CIO reset controllers
      Merge patch series "Initial Apple Silicon M5 device trees and dt-b=
indings"
      arm64: dts: apple: Fix property-order dt-check-style warnings for =
PMGR
      arm64: dts: apple: Lowercase hwmon node names

Sylvain LE FLOCH (2):
      arm64: dts: rockchip: Enable PCIe for the M.2 slot on NanoPi Zero2
      arm64: dts: rockchip: Fix the microSD's default sample phase on Na=
noPi Zero2

S=C3=A9bastien Szymanski (1):
      ARM: dts: apf6: fix Ethernet support

S=C3=A9rgio Ferreira (1):
      arm64: dts: qcom: x1e80100-medion-sprchrgd-14-s1: Add PWM backlight

Tan Siewert (3):
      dt-bindings: arm: aspeed: Add ASRock X470D4U BMC
      ARM: dts: aspeed: Add ASRock X470D4U BMC
      MAINTAINERS: add Tan Siewert as reviewer for ARM/ASPEED

Tanmay Kathpalia (4):
      arm64: dts: agilex5: add SD/eMMC host controller
      arm64: dts: agilex5: enable SD card on SOCDK OOBE card
      dt-bindings: arm: altera: add Agilex5 SOCDK eMMC board variant
      arm64: dts: agilex5: add SOCDK eMMC daughter board

Thorsten Lannynd (4):
      arm64: dts: ti: k3-am67a-beagley-ai: Add orientation to IMX219 sen=
sors
      arm64: dts: ti: k3-j721e-sk: Add orientation to IMX219 sensors
      arm64: dts: ti: k3-j722s-evm: Add orientation to IMX219 sensors
      arm64: dts: ti: k3-am62x-sk: Add orientation to IMX219 sensor node

Tim Douglas (1):
      ARM: dts: sun8i: a33: Add the Cortex-A7 PMU

Tim Surber (1):
      arm64: dts: rockchip: Fix HDMI RX 5V detection pin on CM3588 NAS

Tobias Heider (1):
      arm64: dts: qcom: x1-denali: Rename firmware to adsp/cdsp_dtbs.elf

Troy Mitchell (7):
      riscv: dts: spacemit: k3-com260-ifx: Drop wrong SD card vmmc-supply
      riscv: dts: spacemit: k3-com260: Move SD card to the module
      riscv: dts: spacemit: k3-com260: Set Ethernet MAC from EEPROM
      dt-bindings: riscv: spacemit: Add K3 CoM260 TQ
      riscv: dts: spacemit: Add K3 CoM260 TQ support
      dt-bindings: riscv: spacemit: Add K3 BS01DCMA RV2768
      riscv: dts: spacemit: Add K3 BS01DCMA RV2768 support

Tr=E1=BA=A7n Trung Nh=C3=A2n (2):
      dt-bindings: arm: samsung: Document greatlte board binding
      arm64: dts: exynos: Add initial support for Samsung Galaxy Note8

Tudor Ambarus (1):
      arm64: dts: exynos: gs101: Add thermal management unit

Tyler Baker (1):
      arm64: dts: qcom: monaco: reserve firmware carve-outs

Udaya Kiran Challa (1):
      ARM: dts: kirkwood: Rename netxbig LED child nodes to led-*

Umer Uddin (2):
      dt-bindings: arm: samsung: samsung-boards: Add bindings for SM-T51=
5 board
      arm64: exynos: Add initial support for Samsung Galaxy Tab A 10.1 (=
2019, 4G)

Vaishnav Achath (13):
      arm64: dts: ti: k3-{j721e/j721s2}-main: Fix indentation in CSI2RX =
node
      arm64: dts: ti: k3-j721e-main: Add multiple channels for CSI2RX DMA
      arm64: dts: ti: k3-j721s2-main: Add multiple channels for CSI2RX D=
MA
      arm64: dts: ti: k3-j784s4-j742s2-main-common: Add multiple channel=
s for CSI2RX DMA
      arm64: dts: ti: k3-am62p-j722s: Add multiple channels for CSI2RX D=
MA
      arm64: dts: ti: k3-j722s-main: Add multiple channels for CSI2RX DMA
      arm64: dts: ti: k3-j721e: Add overlay for fusion application daugh=
ter board
      arm64: dts: ti: k3-j721s2: Add overlay for fusion application daug=
hter board
      arm64: dts: ti: k3-j721e-sk: Add overlay for fusion application da=
ughter board
      arm64: dts: ti: k3-j722s-evm: Add overlay for fusion application d=
aughter board
      arm64: dts: ti: k3-am68-sk: Add overlay for dual Arducam V3link fu=
sion
      arm64: dts: ti: k3-j722s-evm: Add overlay for dual Arducam V3link =
fusion
      arm64: dts: ti: k3-j784s4-evm: Add overlay for J7EXPA01EVM Fusion2

Val Packett (3):
      arm64: dts: qcom: motorola-dubai: Add sound card with aw88261 spea=
kers
      arm64: dts: qcom: hamoa: add operating points for pcie4/5/6a
      arm64: dts: qcom: sm7325: Remove duplicate motorola-dubai dts

Vikash Garodia (2):
      arm64: dts: qcom: shikra: Add Iris video codec node
      arm64: dts: qcom: shikra-evk: Enable Iris core

Vinayak Katoch (2):
      arm64: dts: qcom: sm8750: Fix iommu stream ID masks for CDSP compu=
te CBs
      arm64: dts: qcom: maili: Add memory-region for audio PD

Vincent Jardin (1):
      arm64: dts: lx2160a-nbxv3: fix the TCA9539 and 1588 line names

Vinicius Pedrosa (2):
      dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
      arm64: dts: allwinner: add Radxa Cubie A7Z board

Vishal Balasubramanian (1):
      dt-bindings: arm: qcom: Add Samsung Galaxy Tab S7 FE LTE

Vishnu Saini (1):
      arm64: dts: qcom: monaco-arduino-monza: Add Waveshare 8" DSI touch=
 overlay

Vishnu Santhosh (3):
      arm64: dts: qcom: shikra: Mark RPM message RAM as no-memory-wc
      arm64: dts: qcom: agatti: Mark RPM message RAM as no-memory-wc
      arm64: dts: qcom: sm6375: Mark RPM message RAM as no-memory-wc

Vitor Soares (1):
      arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO

Vlad Banea (1):
      riscv: dts: spacemit: k1: Assign PCIe port its own DMA window

Vladimir Bely (2):
      arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
      arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for=
 MICBIAS1

Vladimir Oltean (1):
      arm64: dts: ls1043a: describe the DCFG_DCSR space in the guts DT n=
ode

Vladimir Zapolskiy (2):
      arm64: dts: qcom: sm8650-valve-deckard: Add initial support of cam=
era sensors
      arm64: dts: qcom: sm8350-hdk: Add display card overlay

Vladlen Grachev (1):
      arm64: dts: qcom: msm8996-oneplus-common: Drop LVS2 voltage constr=
aints

Volodymyr Chapman (1):
      ARM: tegra: nyan: Enable the 32 kHz clock for the Wi-Fi module

Waqar Hameed (32):
      arm: dts: qcom: pm8226: Add newline between subnodes
      arm: dts: qcom: pm8841: Remove superfluous empty lines
      arm: dts: qcom: pm8921: Remove superfluous empty lines
      arm: dts: qcom: pm8941: Remove superfluous empty lines
      arm: dts: qcom: pm8084: Remove superfluous empty line
      arm: dts: qcom: apq8026: Add newline between subnodes
      arm: dts: qcom: apq8026: Add space between OR-operator
      arm: dts: qcom: apq8060: Add newline between subnodes
      arm: dts: qcom: apq8060: Align multiple property data
      arm: dts: qcom: apq8064: Add newline between subnodes
      arm: dts: qcom: apq8064: Remove empty line at end of node
      arm: dts: qcom: apq8064: Add space before line comments
      arm: dts: qcom: apq8064: Remove tab after property name
      arm: dts: qcom: ipq4018: Indent closing brace properly
      arm: dts: qcom: ipq4019: Add newline between subnodes
      arm: dts: qcom: ipq4019: Align multiple property data
      arm: dts: qcom: ipq8064: Add newline between subnodes
      arm: dts: qcom: ipq8064: Align multiple property data
      arm: dts: qcom: msm8226: Add space between OR-operator
      arm: dts: qcom: msm8226: Add newline between subnodes
      arm: dts: qcom: msm8660: Remove empty line at end of node
      arm: dts: qcom: msm8660: Remove space inside array property
      arm: dts: qcom: msm8660: Align closing array bracket
      arm: dts: qcom: msm8916: Add newline between subnodes
      arm: dts: qcom: msm8960: Properly indent subnodes
      arm: dts: qcom: msm8660: Align closing array bracket
      arm: dts: qcom: msm8974: Align multiple property data
      arm: dts: qcom: msm8974: Align closing brace properly
      arm: dts: qcom: msm8974: Add newline between subnodes
      arm: dts: qcom: sdx55: Properly indent subnode
      arm: dts: qcom: sdx65: Remove empty line at end of node
      arm: dts: qcom: sdx65: Align multiple property data

Wei Deng (1):
      arm64: dts: qcom: monaco-ac-evk: Describe the PCIe M.2 Key E conne=
ctor

Wei Fang (2):
      arm64: dts: imx94: add NETC switch node
      arm64: dts: imx943-evk: enable NETC switch

Weihong Guan (1):
      ARM: dts: rockchip: Add virtual and hypervisor timer irqs to rv110=
3b

Wenjia Zhang (1):
      arm64: dts: qcom: hamoa: Add ICE node for UFS inline encryption

Wenmeng Liu (2):
      arm64: dts: qcom: sm8750: Add interconnects to camcc
      arm64: dts: qcom: eliza: Add interconnects to camcc

William A. Kennington III (2):
      ARM: dts: nuvoton: npcm7xx: Fix PECI controller reg offset in APB
      ARM: dts: nuvoton: npcm7xx: Add nuvoton,sysgcr to watchdog nodes

Xianwei Zhao (2):
      arm64: dts: amlogic: a9: Add power domain controller node
      arm64: dts: amlogic: a4: fix pinctrl node

Xilin Wu (9):
      arm64: dts: qcom: sc8280xp: Fix GPU SMMU context fault interrupts
      arm64: dts: qcom: sc8280xp: add missing QUP pinctrl states
      arm64: dts: qcom: sc8280xp: fix GPU peak bandwidth votes
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable UFS controller
      arm64: dts: qcom: kodiak: Add sound DAI prefix for DP
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable USB 3.0 and HDM=
I ports
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Use board-specific CDS=
P firmware
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Drop QSPI node and res=
erve its pins
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory =
with latest firmware map

Xin Liu (1):
      arm64: dts: qcom: kaanapali: Split cluster power domains

Yang Siyuan (1):
      arm64: dts: allwinner: rg35xx: keep RTL8821CS powered during suspe=
nd

Yannic Moog (1):
      arm64: dts: imx8mp-phyboard-pollux: fix i2c3 gpios

Yemike Abhilash Chandra (3):
      arm64: dts: ti: k3-j722s-evm: Add overlay for J7EXPA01EVM Fusion2
      arm64: dts: ti: k3-j721s2: Add overlay for DS90UB954-Q1EVM
      arm64: dts: ti: k3-j721e: Add overlay for DS90UB954-Q1EVM

Yepuri Siddu (1):
      arm64: dts: qcom: shikra: Add WCN clock to wcn3988-pmu node

Yijie Yang (3):
      dt-bindings: arm: qcom: Document Maili SoC and its reference board
      arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN support
      arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth support

Yixun Lan (4):
      riscv: dts: spacemit: k3: Rename PMIC node
      riscv: dts: spacemit: k3: Use Pin Macro
      riscv: dts: spacemit: k3: Add alias for MicroSD Card
      riscv: dts: spacemit: k3: Set CD pin bias

Yong Zhang (1):
      arm64: dts: qcom: sm8550: fix the swr2 port configuration

Yongxing Mou (1):
      arm64: dts: qcom: kaanapali: Add INT2 GDSC to Kaanapali DPU

Yu Zhang(Yuriy) (2):
      arm64: dts: qcom: nord-ride-embedded: Add WCN7850 WLAN support
      arm64: dts: qcom: nord-rrd: Add WCN7850 WLAN support

YuChia-Kan (2):
      dt-bindings: arm: amlogic: add Xiaomi Mi Box 4
      arm64: dts: amlogic: add Xiaomi Mi Box 4 support

Yuanjie Yang (3):
      arm64: dts: qcom: hamoa: Add Advantech SOM-DB5830
      arm64: dts: qcom: hamoa: Add EL2 overlay for hamoa-advantech-som-d=
b5830
      arm64: dts: qcom: hamoa-advantech-som-db5830: Enable DisplayPort

Yuho Choi (1):
      ARM: vexpress: fix device_node reference leak in tc2_pm_init()

Yureka Lilian (29):
      dt-bindings: interrupt-controller: apple,aic2: Add t6041 compatible
      dt-bindings: arm: cpus: Add Apple M4 Pro/Max CPU core compatibles
      dt-bindings: arm: power: apple,pmgr-pwrstate: Add t6041 compatible
      dt-bindings: arm: apple: apple,pmgr: Add t6041 compatible
      dt-bindings: pwm: apple,s5l-fpwm: Add t6041 compatible
      dt-bindings: pinctrl: apple,pinctrl: Add t6041 compatible
      dt-bindings: i2c: apple,i2c: Add t6041 compatible
      dt-bindings: arm: apple: Add M4 Pro/Max based devices
      arm64: dts: apple: Add minimal t604x (M4 Pro/Max) device trees
      arm64: dts: apple: t8140-j700: Fix property ordering
      arm64: dts: apple: t8140: Group cache-related properties of cpus
      dt-bindings: i2c: apple,i2c: Add t8140-i2c compatible
      arm64: dts: apple: t8140: Add pinctrl nodes
      arm64: dts: apple: t8140: Add i2c nodes
      arm64: dts: apple: t8132: Fix indentation-related dt-check-style i=
ssues
      arm64: dts: apple: t8132: Fix blank-lines-related dt-check-style i=
ssues
      arm64: dts: apple: t8132: Fix line-length-related dt-check-style i=
ssues
      arm64: dts: apple: t8132: Fix ordering-related dt-check-style issu=
es
      dt-bindings: interrupt-controller: apple,aic2: Add t8142 compatible
      dt-bindings: arm: cpus: Add Apple M5 CPU core compatibles
      dt-bindings: arm: power: apple,pmgr-pwrstate: Add t8142 compatible
      dt-bindings: arm: apple: apple,pmgr: Add t8142 compatible
      dt-bindings: pwm: apple,s5l-fpwm: Add t8142 compatible
      dt-bindings: i2c: apple,i2c: Add t8142 compatible
      dt-bindings: arm: apple: Add M5 based devices
      arm64: dts: apple: Add minimal t8142 (M5) device trees
      arm64: dts: apple: t6031: Add CPU frequency scaling and OPPs
      arm64: dts: apple: t6031: Add PCIe nodes
      arm64: dts: apple: t603x-j514-j516: Add PCIe device nodes

Zhangfei Gao (2):
      dt-bindings: interconnect: qcom-bwmon: add nord cpu-bwmon compatib=
le
      arm64: dts: qcom: nord: widen SoC bus to 40 bits

Zhiyuan Sheng (1):
      arm64: dts: qcom: eliza-evk: Fix M.2 W_DISABLE2# GPIO polarity

Zhongyuan Zhang (2):
      dt-bindings: arm: qcom: Add Xiaomi 13 Ultra
      arm64: dts: qcom: Add Xiaomi 13 Ultra

Zi-Yu Chen (2):
      arm64: dts: nuvoton: ma35d1: add CAN nodes
      arm64: dts: nuvoton: Add WDT node for MA35D1 SoC

Zijun Hu (1):
      arm64: dts: qcom: glymur-crd: Switch WiFi/BT to pcie-m2-e-connector

Zixian Zeng (4):
      riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
      riscv: dts: spacemit: k1-bananapi-cm6: fix core board EEPROM page =
size
      riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
      riscv: dts: spacemit: k1-orangepi-rv2: fix EEPROM page size

Ziyue Zhang (1):
      arm64: dts: qcom: talos-evk-som: disable PCIe L1SS for QCA6698

 Documentation/devicetree/bindings/arm/altera.yaml  |    5 +
 Documentation/devicetree/bindings/arm/amlogic.yaml |    2 +
 Documentation/devicetree/bindings/arm/apple.yaml   |   42 +
 .../devicetree/bindings/arm/apple/apple,pmgr.yaml  |    2 +
 .../devicetree/bindings/arm/aspeed/aspeed.yaml     |    6 +
 .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml   |    1 +
 Documentation/devicetree/bindings/arm/cpus.yaml    |    4 +
 Documentation/devicetree/bindings/arm/fsl.yaml     |   39 +-
 .../bindings/arm/marvell/marvell,kirkwood.yaml     |    1 -
 .../devicetree/bindings/arm/mediatek.yaml          |    1 +
 .../bindings/arm/nuvoton/nuvoton,ma35d1.yaml       |    6 +-
 .../devicetree/bindings/arm/omap/l3-noc.txt        |   23 -
 .../bindings/arm/qcom,coresight-tnoc.yaml          |    5 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |   83 +-
 .../devicetree/bindings/arm/rockchip.yaml          |   50 +
 .../bindings/arm/samsung/samsung-boards.yaml       |    4 +
 Documentation/devicetree/bindings/arm/sunxi.yaml   |   13 +
 Documentation/devicetree/bindings/arm/ti/k3.yaml   |    7 +
 Documentation/devicetree/bindings/arm/ti/omap.yaml |    1 +
 .../devicetree/bindings/arm/vexpress-config.yaml   |   15 +-
 .../devicetree/bindings/arm/vexpress-sysreg.yaml   |    8 +
 .../devicetree/bindings/bus/ti,omap-l3-noc.yaml    |   71 +
 .../devicetree/bindings/bus/ti,omap3-l3-smx.yaml   |   68 +
 .../bindings/clock/allwinner,sun60i-a733-ccu.yaml  |  107 +
 .../bindings/clock/nxp,imx95-blk-ctl.yaml          |   24 +-
 .../bindings/clock/thead,th1520-clk-ap.yaml        |    5 +-
 .../bindings/cpufreq/apple,cluster-cpufreq.yaml    |    6 +-
 .../bindings/display/bridge/nwl-dsi.yaml           |    2 -
 .../bindings/display/msm/qcom,sm6115-mdss.yaml     |    5 +-
 .../bindings/display/panel/sgd,gktw70sdae4se.yaml  |    5 +-
 .../bindings/edac/altr,socfpga-ecc-manager.yaml    |   90 +-
 .../bindings/embedded-controller/gw,gsc.yaml       |    2 -
 .../bindings/firmware/intel,stratix10-svc.yaml     |   10 +
 .../bindings/firmware/nvidia,tegra186-bpmp.yaml    |    1 +
 .../devicetree/bindings/hwmon/national,lm77.yaml   |   66 +
 .../devicetree/bindings/i2c/apple,i2c.yaml         |    3 +
 .../bindings/interconnect/qcom,msm8998-bwmon.yaml  |    3 +
 .../bindings/interrupt-controller/apple,aic2.yaml  |    3 +
 .../bindings/interrupt-controller/riscv,aplic.yaml |    2 +
 .../interrupt-controller/riscv,imsics.yaml         |    1 +
 .../interrupt-controller/sifive,plic-1.0.0.yaml    |    1 +
 .../thead,c900-aclint-mswi.yaml                    |   11 +
 .../devicetree/bindings/iommu/apple,dart.yaml      |    6 +-
 .../devicetree/bindings/iommu/apple,sart.yaml      |    3 +
 .../devicetree/bindings/mailbox/apple,mailbox.yaml |    3 +
 .../mfd/marvell,ap806-cp110-system-controller.yaml |   59 +
 .../bindings/net/wireless/qcom,ath11k-pci.yaml     |    1 +
 .../devicetree/bindings/nvme/apple,nvme-ans.yaml   |    7 +-
 .../devicetree/bindings/pci/apple,pcie.yaml        |    6 +
 .../devicetree/bindings/pinctrl/apple,pinctrl.yaml |    1 +
 .../bindings/power/apple,pmgr-pwrstate.yaml        |    2 +
 .../devicetree/bindings/pwm/apple,s5l-fpwm.yaml    |    2 +
 Documentation/devicetree/bindings/riscv/cpus.yaml  |   10 +
 .../devicetree/bindings/riscv/extensions.yaml      |    6 +
 Documentation/devicetree/bindings/riscv/mips.yaml  |   33 +
 .../devicetree/bindings/riscv/openhwgroup.yaml     |   33 +
 .../devicetree/bindings/riscv/spacemit.yaml        |    6 +
 .../devicetree/bindings/riscv/tenstorrent.yaml     |    4 +
 .../devicetree/bindings/riscv/ultrarisc.yaml       |   27 +
 .../devicetree/bindings/rtc/qcom-pm8xxx-rtc.yaml   |    3 +
 .../bindings/serial/snps-dw-apb-uart.yaml          |    1 +
 .../devicetree/bindings/soc/rockchip/grf.yaml      |    6 +
 .../devicetree/bindings/soc/xilinx/xilinx.yaml     |   11 +
 .../devicetree/bindings/spi/brcm,bcm2835-spi.yaml  |   12 +
 .../devicetree/bindings/spmi/apple,spmi.yaml       |    1 +
 Documentation/devicetree/bindings/sram/sram.yaml   |    2 +
 .../devicetree/bindings/timer/sifive,clint.yaml    |    3 +
 .../bindings/timer/thead,c900-aclint-mtimer.yaml   |   39 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   12 +
 MAINTAINERS                                        |   75 +-
 arch/arm/boot/dts/allwinner/sun8i-a33.dtsi         |    9 +
 .../boot/dts/allwinner/sun8i-h3-nanopi-neo-air.dts |    2 +
 .../dts/allwinner/sun8i-h3-orangepi-zero-plus2.dts |  127 +-
 .../dts/allwinner/sun8i-r40-bananapi-m2-ultra.dts  |    2 +
 .../dts/allwinner/sunxi-orangepi-zero-plus2.dtsi   |  147 +
 arch/arm/boot/dts/amlogic/meson8m2.dtsi            |    2 +-
 arch/arm/boot/dts/arm/arm-realview-eb-mp.dtsi      |   20 +-
 arch/arm/boot/dts/arm/arm-realview-eb.dtsi         |    8 +-
 arch/arm/boot/dts/arm/arm-realview-pb1176.dts      |    8 +-
 arch/arm/boot/dts/arm/arm-realview-pb11mp.dts      |    6 +-
 arch/arm/boot/dts/arm/arm-realview-pbx.dtsi        |   10 +-
 arch/arm/boot/dts/arm/integrator.dtsi              |    2 +-
 arch/arm/boot/dts/arm/integratorap-im-pd1.dts      |    2 +-
 arch/arm/boot/dts/arm/integratorap.dts             |    2 +-
 arch/arm/boot/dts/arm/integratorcp.dts             |    4 +-
 arch/arm/boot/dts/arm/mps2-an385.dts               |    2 +-
 arch/arm/boot/dts/arm/mps2-an399.dts               |    2 +-
 arch/arm/boot/dts/arm/mps2.dtsi                    |    4 +-
 arch/arm/boot/dts/arm/versatile-ab.dts             |   11 +-
 arch/arm/boot/dts/arm/versatile-pb.dts             |    4 +-
 arch/arm/boot/dts/arm/vexpress-v2m-rs1.dtsi        |  146 +-
 arch/arm/boot/dts/arm/vexpress-v2m.dtsi            |  322 +-
 arch/arm/boot/dts/arm/vexpress-v2p-ca15-tc1.dts    |    9 +-
 arch/arm/boot/dts/arm/vexpress-v2p-ca15_a7.dts     |    9 +-
 arch/arm/boot/dts/arm/vexpress-v2p-ca5s.dts        |    4 +-
 arch/arm/boot/dts/arm/vexpress-v2p-ca9.dts         |    2 +-
 arch/arm/boot/dts/aspeed/Makefile                  |    6 +
 arch/arm/boot/dts/aspeed/aspeed-ast2600-evb.dts    |    4 +
 .../dts/aspeed/aspeed-bmc-ampere-mtjefferson.dts   |    9 +
 .../dts/aspeed/aspeed-bmc-ampere-mtmitchell.dts    |    9 +
 .../aspeed/aspeed-bmc-asrock-x470d4u-data64.dts    |   15 +
 .../boot/dts/aspeed/aspeed-bmc-asrock-x470d4u.dts  |  381 ++
 .../boot/dts/aspeed/aspeed-bmc-asrock-x570d4u.dts  |   25 +-
 .../aspeed/aspeed-bmc-asus-kommando-ipmi-card.dts  |    3 +
 arch/arm/boot/dts/aspeed/aspeed-bmc-asus-x4tf.dts  |    8 +-
 .../dts/aspeed/aspeed-bmc-facebook-anacapa.dts     |  107 +-
 .../dts/aspeed/aspeed-bmc-facebook-bletchley.dts   | 1324 ++--
 .../dts/aspeed/aspeed-bmc-facebook-catalina.dts    |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-clemente.dts    |   14 +-
 .../dts/aspeed/aspeed-bmc-facebook-greatlakes.dts  |    4 +
 .../boot/dts/aspeed/aspeed-bmc-facebook-harma.dts  |    8 +
 .../dts/aspeed/aspeed-bmc-facebook-minerva.dts     |    6 +
 .../dts/aspeed/aspeed-bmc-facebook-rainiera6.dts   |   10 +-
 .../dts/aspeed/aspeed-bmc-facebook-sanmiguel.dts   |    6 +
 .../aspeed/aspeed-bmc-facebook-santabarbara.dts    |    8 +
 .../dts/aspeed/aspeed-bmc-facebook-ventura2.dts    | 2928 +++++++++
 .../dts/aspeed/aspeed-bmc-facebook-yosemite4.dts   |  100 +-
 .../dts/aspeed/aspeed-bmc-facebook-yosemite5.dts   |   10 +-
 .../dts/aspeed/aspeed-bmc-facebook-yosemitev2.dts  |    2 +-
 arch/arm/boot/dts/aspeed/aspeed-bmc-ibm-sbp1.dts   |    6 +
 .../arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dts |  328 +
 .../arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts |  295 +
 .../dts/aspeed/aspeed-bmc-inventec-starscream.dts  |    6 +
 .../aspeed/aspeed-bmc-inventec-transformers.dts    |    6 +
 .../dts/aspeed/aspeed-bmc-nvidia-gb200nvl-bmc.dts  |    5 +
 .../boot/dts/aspeed/aspeed-bmc-nvidia-msx4-bmc.dts |    5 +
 .../dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc.dts     | 1266 ++++
 arch/arm/boot/dts/aspeed/aspeed-bmc-opp-tacoma.dts |    9 +
 .../boot/dts/aspeed/aspeed-bmc-qcom-dc-scm-v1.dts  |    9 +
 arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-s6q.dts |    6 +
 .../dts/aspeed/aspeed-bmc-ufispace-ncplite.dts     |    6 +
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi            |  112 +-
 .../dts/aspeed/ast2600-facebook-netbmc-common.dtsi |    8 +
 arch/arm/boot/dts/broadcom/bcm-cygnus.dtsi         |    2 +-
 arch/arm/boot/dts/broadcom/bcm-hr2.dtsi            |    2 +-
 arch/arm/boot/dts/broadcom/bcm-ns.dtsi             |   17 +
 arch/arm/boot/dts/broadcom/bcm-nsp.dtsi            |    9 +-
 arch/arm/boot/dts/broadcom/bcm2711-rpi-cm4-io.dts  |   21 +-
 arch/arm/boot/dts/broadcom/bcm2711.dtsi            |    9 +
 arch/arm/boot/dts/broadcom/bcm2835-rpi-b.dts       |   14 +-
 arch/arm/boot/dts/broadcom/bcm2835-rpi-cm1.dtsi    |    6 -
 arch/arm/boot/dts/broadcom/bcm2835-rpi-zero.dts    |   14 +-
 arch/arm/boot/dts/broadcom/bcm2835-rpi.dtsi        |    2 +
 .../boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts    |   52 +
 .../boot/dts/broadcom/bcm4708-asus-rt-ac68u.dts    |   52 +
 .../dts/broadcom/bcm4708-buffalo-wxr-1750dhp.dts   |    4 +
 .../bcm4708-buffalo-wzr-1166dhp-common.dtsi        |    3 -
 .../dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts   |   35 +
 .../dts/broadcom/bcm4708-linksys-ea6300-v1.dts     |   51 +
 .../dts/broadcom/bcm4708-linksys-ea6500-v2.dts     |   52 +
 .../boot/dts/broadcom/bcm4708-luxul-xap-1510.dts   |   10 +-
 .../boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts   |   10 +-
 .../boot/dts/broadcom/bcm4708-netgear-r6250.dts    |   27 +-
 .../boot/dts/broadcom/bcm4708-netgear-r6300-v2.dts |   52 +
 .../boot/dts/broadcom/bcm4708-smartrg-sr400ac.dts  |   29 +-
 .../boot/dts/broadcom/bcm47081-asus-rt-n18u.dts    |   52 +
 .../dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts  |    3 -
 .../dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts   |   35 +
 .../boot/dts/broadcom/bcm47081-luxul-xap-1410.dts  |   10 +-
 .../boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts  |   13 +-
 .../dts/broadcom/bcm47081-tplink-archer-c5-v2.dts  |   35 +
 .../boot/dts/broadcom/bcm4709-asus-rt-ac3200.dts   |    2 +
 .../boot/dts/broadcom/bcm4709-asus-rt-ac87u.dts    |   37 +
 .../dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts   |   35 +
 .../boot/dts/broadcom/bcm4709-linksys-ea9200.dts   |   75 +-
 .../boot/dts/broadcom/bcm4709-netgear-r7000.dts    |   52 +
 .../boot/dts/broadcom/bcm4709-netgear-r8000.dts    |   23 +-
 .../dts/broadcom/bcm4709-tplink-archer-c9-v1.dts   |   52 +
 .../boot/dts/broadcom/bcm47094-asus-rt-ac3100.dts  |    2 +
 .../boot/dts/broadcom/bcm47094-asus-rt-ac3100.dtsi |    9 -
 .../boot/dts/broadcom/bcm47094-asus-rt-ac5300.dts  |    2 +
 .../boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts   |    7 +-
 .../boot/dts/broadcom/bcm47094-dlink-dir-885l.dts  |   13 +-
 .../boot/dts/broadcom/bcm47094-dlink-dir-890l.dts  |   14 +-
 .../dts/broadcom/bcm47094-linksys-panamera.dts     |   16 +-
 .../boot/dts/broadcom/bcm47094-luxul-abr-4500.dts  |   14 +-
 .../boot/dts/broadcom/bcm47094-luxul-xap-1610.dts  |   10 +-
 .../boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts  |   14 +-
 .../boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts  |   10 +-
 .../boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts  |   13 +-
 .../dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts    |   13 +-
 .../boot/dts/broadcom/bcm47094-netgear-r8500.dts   |   52 +
 arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts |   52 +
 arch/arm/boot/dts/broadcom/bcm47189-tenda-ac9.dts  |   20 +
 .../arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts |   27 +-
 .../dts/broadcom/bcm53016-dlink-dwl-8610ap.dts     |    2 +
 .../arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts |   25 +-
 arch/arm/boot/dts/broadcom/bcm53573.dtsi           |    9 +-
 arch/arm/boot/dts/broadcom/bcm7445.dtsi            |    2 +-
 arch/arm/boot/dts/broadcom/bcm94708.dts            |    4 +
 arch/arm/boot/dts/broadcom/bcm94709.dts            |    4 +
 arch/arm/boot/dts/broadcom/bcm953012er.dts         |    1 -
 arch/arm/boot/dts/broadcom/bcm953012hr.dts         |    4 +
 arch/arm/boot/dts/broadcom/bcm953012k.dts          |    4 +
 .../boot/dts/broadcom/bcm958625-meraki-alamo.dtsi  |  100 +-
 arch/arm/boot/dts/broadcom/bcm958625hr.dts         |    5 +
 arch/arm/boot/dts/intel/socfpga/Makefile           |    1 +
 .../intel/socfpga/socfpga_cyclone5_draeger_m48.dts |  102 +
 .../boot/dts/marvell/armada-385-linksys-rango.dts  |    9 +
 arch/arm/boot/dts/marvell/armada-388-helios4.dts   |   49 +-
 arch/arm/boot/dts/marvell/kirkwood-ds212.dts       |    2 +-
 arch/arm/boot/dts/marvell/kirkwood-net5big.dts     |   14 +-
 arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi    |   14 +-
 arch/arm/boot/dts/mediatek/mt7623.dtsi             |    2 +-
 arch/arm/boot/dts/mediatek/mt7629-rfb.dts          |    6 +-
 .../boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi   |    7 +-
 arch/arm/boot/dts/nvidia/tegra124-nyan.dtsi        |    3 +
 arch/arm/boot/dts/nxp/imx/Makefile                 |  249 +-
 arch/arm/boot/dts/nxp/imx/imx-hdmi.dtso            |   14 +
 .../nxp/imx/imx27-eukrea-mbimxsd27-baseboard.dts   |    1 -
 arch/arm/boot/dts/nxp/imx/imx50-amazon-yoshi.dts   |    1 -
 arch/arm/boot/dts/nxp/imx/imx53-smd.dts            |    2 +-
 arch/arm/boot/dts/nxp/imx/imx6dl-b155v2.dts        |    2 +
 ...nel-cap-touch-7inch-parallel-touch-adapter.dtso |   57 +
 ...colibri-tdx-panel-cap-touch-7inch-parallel.dtso |   38 +
 ...olibri-tdx-panel-res-touch-7inch-parallel.dtso} |   11 +-
 arch/arm/boot/dts/nxp/imx/imx6dl-colibri-vga.dtso  |   67 +
 arch/arm/boot/dts/nxp/imx/imx6dl-draeger-m48.dts   |   16 +
 .../boot/dts/nxp/imx/imx6dl-kontron-samx6i.dtsi    |   12 -
 arch/arm/boot/dts/nxp/imx/imx6dl-prtmvt.dts        |    2 +-
 .../imx/imx6q-apalis-eval-v1.2-nau8822-btl.dtso    |   15 +
 arch/arm/boot/dts/nxp/imx/imx6q-apalis-eval.dtsi   |   10 +
 .../boot/dts/nxp/imx/imx6q-apalis-ixora-v1.2.dts   |   17 +
 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ixora.dts   |   17 +
 .../dts/nxp/imx/imx6q-apalis-ov5640-24mhz.dtso     |   17 +
 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640.dtsi |   68 +
 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640.dtso |   18 +
 ...-apalis-tdx-panel-cap-touch-10inch-lvds-v1.dtso |   53 +
 ...-apalis-tdx-panel-cap-touch-7inch-parallel.dtso |   34 +
 ...-apalis-tdx-panel-res-touch-7inch-parallel.dtso |   30 +
 arch/arm/boot/dts/nxp/imx/imx6q-b450v3.dts         |    4 +-
 arch/arm/boot/dts/nxp/imx/imx6q-b650v3.dts         |    4 +-
 arch/arm/boot/dts/nxp/imx/imx6q-b850v3.dts         |    4 +-
 arch/arm/boot/dts/nxp/imx/imx6q-bx50v3.dtsi        |   11 -
 arch/arm/boot/dts/nxp/imx/imx6q-dms-ba16.dts       |    1 -
 arch/arm/boot/dts/nxp/imx/imx6q-draeger-m48.dts    |   16 +
 arch/arm/boot/dts/nxp/imx/imx6q-gw5400-a.dts       |    2 +-
 arch/arm/boot/dts/nxp/imx/imx6q-h100.dts           |    4 +-
 .../arm/boot/dts/nxp/imx/imx6q-kontron-samx6i.dtsi |   12 -
 arch/arm/boot/dts/nxp/imx/imx6q-novena.dts         |    3 +-
 arch/arm/boot/dts/nxp/imx/imx6qdl-apalis.dtsi      |   88 +-
 arch/arm/boot/dts/nxp/imx/imx6qdl-apf6.dtsi        |    1 +
 arch/arm/boot/dts/nxp/imx/imx6qdl-colibri.dtsi     |    2 +
 arch/arm/boot/dts/nxp/imx/imx6qdl-draeger-m48.dtsi |  213 +
 arch/arm/boot/dts/nxp/imx/imx6qdl-phytec-mira.dtsi |    9 +-
 arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi   |    2 +-
 arch/arm/boot/dts/nxp/imx/imx6qdl-savageboard.dtsi |    2 +-
 arch/arm/boot/dts/nxp/imx/imx6qdl-tx6-mb7.dtsi     |    3 -
 arch/arm/boot/dts/nxp/imx/imx6qdl-zii-rdu2.dtsi    |   13 +-
 arch/arm/boot/dts/nxp/imx/imx6sx-sdb-mqs.dts       |    3 +-
 .../boot/dts/nxp/imx/imx6ul-tqma6ulx-common.dtsi   |    4 +
 .../boot/dts/nxp/imx/imx6ul-tqma6ulxl-common.dtsi  |    4 +
 arch/arm/boot/dts/nxp/imx/imx6ul-tx6ul.dtsi        |    3 +-
 ...nel-cap-touch-7inch-parallel-touch-adapter.dtso |   46 +
 ...ri-emmc-tdx-panel-cap-touch-7inch-parallel.dtso |   31 +
 ...ri-emmc-tdx-panel-res-touch-7inch-parallel.dtso |   16 +
 .../boot/dts/nxp/imx/imx6ull-colibri-emmc-vga.dtso |   24 +
 .../boot/dts/nxp/imx/imx6ull-colibri-eval-v3.dtsi  |    5 +
 .../arm/boot/dts/nxp/imx/imx6ull-colibri-iris.dtsi |   10 +
 arch/arm/boot/dts/nxp/imx/imx6ull-colibri.dtsi     |    7 +-
 .../boot/dts/nxp/imx/imx6ull-dhcor-maveo-box.dts   |   11 +-
 ...colibri-tdx-panel-cap-touch-7inch-parallel.dtsi |   29 +
 ...colibri-tdx-panel-res-touch-7inch-parallel.dtsi |   30 +
 .../boot/dts/nxp/imx/imx6ull-imx7-colibri-vga.dtsi |   61 +
 .../boot/dts/nxp/imx/imx6ull-tarragon-common.dtsi  |   36 +-
 .../dts/nxp/imx/imx6ulz-bsh-smm-m2-common.dtsi     |   89 +
 arch/arm/boot/dts/nxp/imx/imx6ulz-bsh-smm-m2.dts   |   93 +-
 arch/arm/boot/dts/nxp/imx/imx6ulz-bsh-smm-m2b.dts  |   13 +
 arch/arm/boot/dts/nxp/imx/imx7-colibri.dtsi        |    2 +
 ...el-cap-touch-7inch-parallel-touch-adapter.dtso} |   16 +-
 ...i-emmc-tdx-panel-cap-touch-7inch-parallel.dtso} |   16 +-
 ...ri-emmc-tdx-panel-res-touch-7inch-parallel.dtso |   16 +
 .../boot/dts/nxp/imx/imx7d-colibri-emmc-vga.dtso   |   49 +-
 arch/arm/boot/dts/nxp/imx/imx7ulp.dtsi             |   10 +
 arch/arm/boot/dts/nxp/ls/ls1021a-twr.dts           |    4 +
 arch/arm/boot/dts/qcom/Makefile                    |    1 +
 arch/arm/boot/dts/qcom/pm8226.dtsi                 |    5 +
 arch/arm/boot/dts/qcom/pm8841.dtsi                 |    2 -
 arch/arm/boot/dts/qcom/pm8921.dtsi                 |    2 -
 arch/arm/boot/dts/qcom/pm8941.dtsi                 |    3 -
 arch/arm/boot/dts/qcom/pma8084.dtsi                |    1 -
 .../boot/dts/qcom/qcom-apq8026-asus-sparrow.dts    |   32 +
 arch/arm/boot/dts/qcom/qcom-apq8026-lg-lenok.dts   |   27 +
 .../dts/qcom/qcom-apq8026-samsung-milletwifi.dts   |    4 +-
 .../arm/boot/dts/qcom/qcom-apq8060-dragonboard.dts |   26 +-
 .../boot/dts/qcom/qcom-apq8064-asus-nexus7-flo.dts |    7 +-
 .../qcom/qcom-apq8064-sony-xperia-lagan-yuga.dts   |    1 -
 arch/arm/boot/dts/qcom/qcom-apq8064.dtsi           |   16 +-
 arch/arm/boot/dts/qcom/qcom-ipq4018-ap120c-ac.dtsi |    3 +-
 arch/arm/boot/dts/qcom/qcom-ipq4019-ap.dk01.1.dtsi |    1 +
 arch/arm/boot/dts/qcom/qcom-ipq4019-ap.dk04.1.dtsi |   11 +-
 .../boot/dts/qcom/qcom-ipq4019-ap.dk07.1-c1.dts    |    3 +-
 arch/arm/boot/dts/qcom/qcom-ipq4019.dtsi           |   11 +-
 arch/arm/boot/dts/qcom/qcom-ipq8064-v1.0.dtsi      |    1 +
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi      |    1 +
 arch/arm/boot/dts/qcom/qcom-ipq8064.dtsi           |   24 +-
 arch/arm/boot/dts/qcom/qcom-kuno-idp.dts           |   25 +
 arch/arm/boot/dts/qcom/qcom-kuno.dtsi              |  444 ++
 .../qcom/qcom-msm8226-samsung-matisse-common.dtsi  |    4 +-
 arch/arm/boot/dts/qcom/qcom-msm8226.dtsi           |    5 +
 arch/arm/boot/dts/qcom/qcom-msm8660-surf.dts       |    2 +-
 arch/arm/boot/dts/qcom/qcom-msm8660.dtsi           |    6 +-
 arch/arm/boot/dts/qcom/qcom-msm8916-smp.dtsi       |    3 +
 arch/arm/boot/dts/qcom/qcom-msm8960-cdp.dts        |   18 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |   28 +-
 arch/arm/boot/dts/qcom/qcom-sdx55-t55.dts          |   10 +-
 arch/arm/boot/dts/qcom/qcom-sdx65.dtsi             |   14 +-
 arch/arm/boot/dts/renesas/r9a06g032.dtsi           |   34 +
 arch/arm/boot/dts/rockchip/Makefile                |    7 +-
 arch/arm/boot/dts/rockchip/rk3066a.dtsi            |    2 +-
 arch/arm/boot/dts/rockchip/rk3229-xms6.dts         |    4 +-
 arch/arm/boot/dts/rockchip/rk3288-miqi.dts         |    2 +-
 arch/arm/boot/dts/rockchip/rk3288-tinker.dtsi      |    2 +-
 .../boot/dts/rockchip/rk3506-luckfox-lyra-plus.dts |   31 +
 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra.dts |    9 +
 .../arm/boot/dts/rockchip/rk3506-luckfox-lyra.dtsi |  123 +
 arch/arm/boot/dts/rockchip/rk3506-pinctrl.dtsi     |  594 ++
 arch/arm/boot/dts/rockchip/rk3506.dtsi             |  614 ++
 .../dts/rockchip/rk3506b-luckfox-lyra-ultra.dts    |   31 +
 .../dts/rockchip/rk3506b-luckfox-lyra-zero-w.dts   |   23 +
 .../boot/dts/rockchip/rk3506b-luckfox-lyra.dtsi    |   99 +
 .../boot/dts/rockchip/rk3506j-armsom-forge1.dts    |  223 +
 arch/arm/boot/dts/rockchip/rv1103b-omega4.dtsi     |    1 -
 arch/arm/boot/dts/rockchip/rv1103b.dtsi            |    4 +-
 arch/arm/boot/dts/samsung/Makefile                 |    1 +
 arch/arm/boot/dts/samsung/exynos4-cpu-thermal.dtsi |   72 +-
 arch/arm/boot/dts/samsung/exynos4.dtsi             |  187 +-
 arch/arm/boot/dts/samsung/exynos4210-i9100.dts     |  125 +-
 arch/arm/boot/dts/samsung/exynos4210-origen.dts    |   30 +-
 arch/arm/boot/dts/samsung/exynos4210-pinctrl.dtsi  |   42 +-
 arch/arm/boot/dts/samsung/exynos4210-smdkv310.dts  |   61 +-
 arch/arm/boot/dts/samsung/exynos4210-trats.dts     |   60 +-
 .../boot/dts/samsung/exynos4210-universal_c210.dts |  114 +-
 arch/arm/boot/dts/samsung/exynos4210.dtsi          |  183 +-
 .../boot/dts/samsung/exynos4412-odroid-common.dtsi |    6 +-
 arch/arm/boot/dts/samsung/exynos4412-odroidu2.dts  |   41 +
 arch/arm/boot/dts/samsung/exynos4412-trats2.dts    |    2 +-
 arch/arm/boot/dts/st/Makefile                      |    4 +-
 arch/arm/boot/dts/st/ste-ab8500.dtsi               |    1 +
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi               |  277 +-
 arch/arm/boot/dts/st/ste-href-family-pinctrl.dtsi  |  369 +-
 arch/arm/boot/dts/st/ste-href-stuib.dtsi           |  151 +-
 arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi   |  136 +-
 arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi   |  110 +-
 arch/arm/boot/dts/st/ste-href.dtsi                 |   19 +-
 arch/arm/boot/dts/st/ste-href520-tvk.dts           |    2 +-
 arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts      |   10 +-
 arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts        |   10 +-
 arch/arm/boot/dts/st/ste-hrefprev60.dtsi           |  107 +-
 arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dts     |    2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dts       |    2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus.dtsi          |  363 +-
 arch/arm/boot/dts/st/ste-nomadik-nhk15.dts         |    4 +-
 arch/arm/boot/dts/st/ste-nomadik-s8815.dts         |    6 +-
 arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi      |  152 +-
 arch/arm/boot/dts/st/ste-snowball.dts              |  363 +-
 .../boot/dts/st/ste-ux500-samsung-codina-tmo.dts   |   13 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts  |   14 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts  |   16 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts  |   18 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts  |   19 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts    |   15 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts  |   15 +-
 arch/arm/boot/dts/st/stm32mp131.dtsi               |   46 +-
 arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts   |    2 +-
 arch/arm/boot/dts/st/stm32mp135f-dk.dts            |    3 +-
 arch/arm/boot/dts/st/stm32mp15-scmi.dtsi           |    4 +
 arch/arm/boot/dts/st/stm32mp151.dtsi               |   62 +-
 arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts      |    9 +
 arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts      |    9 +
 arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts      |    9 +
 arch/arm/boot/dts/st/stm32mp157c-ed1.dts           |    6 +
 arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts      |    9 +
 arch/arm/boot/dts/st/stm32mp157c-ev1.dts           |    2 +-
 arch/arm/boot/dts/st/stm32mp157c-ultra-fly-sbc.dts |    2 +-
 arch/arm/boot/dts/st/stm32mp157f-dk2-scmi.dtsi     |    7 -
 arch/arm/boot/dts/st/stm32mp157f-dk2.dts           |    1 +
 .../st/stm32mp15xx-dhcom-overlay-panel-dpi.dtsi    |    2 +-
 .../arm/boot/dts/st/stm32mp15xx-dhcom-picoitx.dtsi |   27 +-
 arch/arm/boot/dts/st/stm32mp15xx-dkx.dtsi          |    8 +-
 arch/arm/boot/dts/ti/omap/Makefile                 |    2 +
 .../dts/ti/omap/am335x-boneblack-ite-hdmi.dtsi     |  184 +
 .../arm/boot/dts/ti/omap/am335x-boneblack-revd.dts |  166 +
 arch/arm/boot/dts/ti/omap/dm8168-evm.dts           |   17 +-
 arch/arm/boot/dts/ti/omap/dm816x-pinctrl.h         |   20 +
 arch/arm/boot/dts/ti/omap/dm816x.dtsi              |   78 +-
 arch/arm/boot/dts/ti/omap/omap36xx.dtsi            |    2 +-
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts  |    6 +
 .../dts/ti/omap/omap4-samsung-espresso-common.dtsi |    3 +-
 arch/arm/boot/dts/ti/omap/omap4-var-som-om44.dtsi  |    6 +
 arch/arm/boot/dts/xilinx/Makefile                  |    1 +
 arch/arm/boot/dts/xilinx/zynq-alinx-ac7z020.dtsi   |   71 +
 arch/arm/boot/dts/xilinx/zynq-alinx-ax7z020b.dts   |  146 +
 arch/arm/boot/dts/xilinx/zynq-parallella.dts       |   33 +
 arch/arm/boot/dts/xilinx/zynq-zc706.dts            |    4 +
 arch/arm/boot/dts/zte/zx297520v3.dtsi              |  101 +-
 arch/arm/mach-omap2/omap_hwmod_81xx_data.c         |   46 -
 arch/arm/mach-versatile/platsmp-vexpress.c         |   10 +-
 arch/arm/mach-versatile/tc2_pm.c                   |    6 +-
 arch/arm64/Kconfig.platforms                       |    4 +-
 arch/arm64/boot/dts/allwinner/Makefile             |    4 +
 arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi     |   29 +
 .../boot/dts/allwinner/sun50i-a133-helperboard.dts |    1 +
 .../dts/allwinner/sun50i-a133-liontron-h-a133l.dts |    1 +
 .../boot/dts/allwinner/sun50i-a64-olinuxino.dts    |    3 +-
 .../allwinner/sun50i-h5-orangepi-zero-plus2.dts    |  130 +-
 .../dts/allwinner/sun50i-h6-orangepi-3-lts.dts     |  121 +
 .../boot/dts/allwinner/sun50i-h6-orangepi-3.dts    |  261 +-
 .../dts/allwinner/sun50i-h6-orangepi-lite2.dts     |   46 +-
 .../boot/dts/allwinner/sun50i-h6-orangepi.dtsi     |   72 +-
 .../boot/dts/allwinner/sun50i-h6-pine-h64.dts      |    1 +
 .../boot/dts/allwinner/sun50i-h6-taiqicat-a01.dts  |   40 +
 arch/arm64/boot/dts/allwinner/sun50i-h6-tanix.dtsi |   41 +
 arch/arm64/boot/dts/allwinner/sun50i-h6.dtsi       |   53 +
 .../boot/dts/allwinner/sun50i-h616-gpu-opp.dtsi    |   62 +
 .../dts/allwinner/sun50i-h616-orangepi-zero.dtsi   |    3 +-
 .../dts/allwinner/sun50i-h616-orangepi-zero2.dts   |    8 +-
 arch/arm64/boot/dts/allwinner/sun50i-h616.dtsi     |   27 +-
 .../dts/allwinner/sun50i-h618-orangepi-zero3.dts   |    4 +
 .../allwinner/sun50i-h618-yuzukihd-chameleon.dts   |    5 +
 .../allwinner/sun50i-h700-anbernic-rg35xx-plus.dts |    1 +
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi     |    1 -
 .../boot/dts/allwinner/sun55i-a527-cubie-a5e.dts   |    1 -
 .../boot/dts/allwinner/sun55i-h728-x96qpro+.dts    |    1 -
 .../boot/dts/allwinner/sun55i-t527-avaota-a1.dts   |    1 -
 .../boot/dts/allwinner/sun55i-t527-orangepi-4a.dts |    3 +-
 .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts   |  379 ++
 .../boot/dts/allwinner/sun60i-a733-cubie-a7s.dts   |  328 +
 .../boot/dts/allwinner/sun60i-a733-cubie-a7z.dts   |  340 +
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi     |  678 ++
 arch/arm64/boot/dts/altera/Makefile                |   16 +-
 .../boot/dts/{intel =3D> altera}/socfpga_agilex.dtsi |    2 +
 .../{intel =3D> altera}/socfpga_agilex3_socdk.dts    |    0
 .../dts/{intel =3D> altera}/socfpga_agilex5.dtsi     |  140 +
 .../boot/dts/altera/socfpga_agilex5_de25_nano.dts  |   95 +
 .../boot/dts/altera/socfpga_agilex5_socdk.dts      |  146 +
 .../socfpga_agilex5_socdk_013b.dts                 |    0
 .../dts/altera/socfpga_agilex5_socdk_debug.dts     |  121 +
 .../boot/dts/altera/socfpga_agilex5_socdk_emmc.dts |  123 +
 .../socfpga_agilex5_socdk_modular.dts              |    0
 .../socfpga_agilex5_socdk_nand.dts                 |   20 +
 .../socfpga_agilex5_socdk_tsn_cfg2.dts}            |   40 +-
 .../dts/{intel =3D> altera}/socfpga_agilex72.dtsi    |    0
 .../{intel =3D> altera}/socfpga_agilex72_socdk.dts   |    0
 .../{intel =3D> altera}/socfpga_agilex7m_socdk.dts   |    0
 .../dts/{intel =3D> altera}/socfpga_agilex_n6000.dts |    0
 .../dts/{intel =3D> altera}/socfpga_agilex_socdk.dts |    0
 .../socfpga_agilex_socdk_emmc.dts                  |    0
 .../dts/altera/socfpga_agilex_socdk_multiqspi.dts  |  213 +
 .../socfpga_agilex_socdk_nand.dts                  |    0
 .../dts/{intel =3D> altera}/socfpga_n5x_socdk.dts    |    0
 arch/arm64/boot/dts/altera/socfpga_stratix10.dtsi  |    4 +
 .../dts/altera/socfpga_stratix10_socdk_emmc.dts    |   22 +-
 .../dts/altera/socfpga_stratix10_socdk_nand.dts    |   22 +-
 arch/arm64/boot/dts/amlogic/Makefile               |    2 +
 arch/arm64/boot/dts/amlogic/amlogic-a4.dtsi        |    4 +-
 .../dts/amlogic/amlogic-a9-a311y3-khadas-vim-5.dts |   42 +
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi        |   10 +
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  |  102 +
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi        |  255 +-
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi          |    2 +-
 arch/arm64/boot/dts/amlogic/meson-axg.dtsi         |    5 +-
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |    6 +-
 .../arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dts |   11 +-
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |    5 +-
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |    5 +-
 .../dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts |  333 +
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi          |    2 +-
 .../boot/dts/amlogic/meson-sm1-odroid-hc4.dts      |   17 +
 arch/arm64/boot/dts/apple/Makefile                 |    9 +
 arch/arm64/boot/dts/apple/hwmon-common.dtsi        |   12 +-
 arch/arm64/boot/dts/apple/hwmon-fan-dual.dtsi      |    4 +-
 arch/arm64/boot/dts/apple/hwmon-fan.dtsi           |    2 +-
 arch/arm64/boot/dts/apple/hwmon-laptop.dtsi        |   12 +-
 arch/arm64/boot/dts/apple/hwmon-mini.dtsi          |    2 +-
 arch/arm64/boot/dts/apple/t6002-j375d.dts          |    4 -
 arch/arm64/boot/dts/apple/t600x-dieX.dtsi          |    8 +-
 arch/arm64/boot/dts/apple/t600x-j314-j316.dtsi     |    4 -
 arch/arm64/boot/dts/apple/t600x-j375.dtsi          |    4 -
 arch/arm64/boot/dts/apple/t600x-pmgr.dtsi          |   46 +-
 arch/arm64/boot/dts/apple/t6022-j180d.dts          |    8 -
 arch/arm64/boot/dts/apple/t6022-j475d.dts          |    4 -
 arch/arm64/boot/dts/apple/t6022.dtsi               |    8 +-
 arch/arm64/boot/dts/apple/t602x-dieX.dtsi          |    8 +-
 arch/arm64/boot/dts/apple/t602x-pmgr.dtsi          |   74 +-
 arch/arm64/boot/dts/apple/t6030-j514s.dts          |    8 +
 arch/arm64/boot/dts/apple/t6030-j516s.dts          |    8 +
 arch/arm64/boot/dts/apple/t6030-pmgr.dtsi          |   20 +-
 arch/arm64/boot/dts/apple/t6030.dtsi               |  435 ++
 arch/arm64/boot/dts/apple/t6031-base.dtsi          |  215 +
 arch/arm64/boot/dts/apple/t6031-die0.dtsi          |  157 +
 arch/arm64/boot/dts/apple/t6031-dieX.dtsi          |   21 +
 arch/arm64/boot/dts/apple/t6031-gpio-pins.dtsi     |    9 +
 arch/arm64/boot/dts/apple/t6031-j514c.dts          |    8 +
 arch/arm64/boot/dts/apple/t6031-j516c.dts          |    8 +
 arch/arm64/boot/dts/apple/t6031-nvme.dtsi          |   46 +
 arch/arm64/boot/dts/apple/t6031-pmgr.dtsi          |  156 +-
 arch/arm64/boot/dts/apple/t6031.dtsi               |    2 +
 arch/arm64/boot/dts/apple/t6032-j575d.dts          |   72 +
 arch/arm64/boot/dts/apple/t6032.dtsi               |   51 +-
 arch/arm64/boot/dts/apple/t6034-j514m.dts          |    8 +
 arch/arm64/boot/dts/apple/t6034-j516m.dts          |    8 +
 arch/arm64/boot/dts/apple/t603x-j514-j516.dtsi     |   41 +
 arch/arm64/boot/dts/apple/t6040-j614s.dts          |   24 +
 arch/arm64/boot/dts/apple/t6040-j616s.dts          |   24 +
 arch/arm64/boot/dts/apple/t6040-j773s.dts          |   28 +
 arch/arm64/boot/dts/apple/t6040.dtsi               |   65 +
 arch/arm64/boot/dts/apple/t6041-j575c.dts          |   22 +
 arch/arm64/boot/dts/apple/t6041-j614c.dts          |   18 +
 arch/arm64/boot/dts/apple/t6041-j616c.dts          |   18 +
 arch/arm64/boot/dts/apple/t6041-pmgr.dtsi          | 2297 +++++++
 arch/arm64/boot/dts/apple/t6041.dtsi               |  713 ++
 arch/arm64/boot/dts/apple/t604x-j575-j773.dtsi     |   47 +
 arch/arm64/boot/dts/apple/t604x-j614-j616.dtsi     |   65 +
 arch/arm64/boot/dts/apple/t8103-j293.dts           |    8 -
 arch/arm64/boot/dts/apple/t8103-jxxx.dtsi          |    2 -
 arch/arm64/boot/dts/apple/t8103-pmgr.dtsi          |    4 +-
 arch/arm64/boot/dts/apple/t8103.dtsi               |    6 +
 arch/arm64/boot/dts/apple/t8112-j493.dts           |    1 -
 arch/arm64/boot/dts/apple/t8112-jxxx.dtsi          |    2 -
 arch/arm64/boot/dts/apple/t8112-pmgr.dtsi          |    2 +-
 arch/arm64/boot/dts/apple/t8112.dtsi               |    6 +
 arch/arm64/boot/dts/apple/t8122-j433.dts           |   28 +
 arch/arm64/boot/dts/apple/t8122-j434.dts           |   38 +
 arch/arm64/boot/dts/apple/t8122-j504.dts           |   26 +
 arch/arm64/boot/dts/apple/t8122-j613.dts           |    8 +
 arch/arm64/boot/dts/apple/t8122-j615.dts           |    8 +
 arch/arm64/boot/dts/apple/t8122-jxxx.dtsi          |   29 +-
 arch/arm64/boot/dts/apple/t8122-pmgr.dtsi          |    2 +-
 arch/arm64/boot/dts/apple/t8122.dtsi               |  527 ++
 arch/arm64/boot/dts/apple/t8132-j604.dts           |    3 +-
 arch/arm64/boot/dts/apple/t8132-j623.dts           |    2 +-
 arch/arm64/boot/dts/apple/t8132-j624.dts           |    2 +-
 arch/arm64/boot/dts/apple/t8132-j713.dts           |    3 +-
 arch/arm64/boot/dts/apple/t8132-j715.dts           |    3 +-
 arch/arm64/boot/dts/apple/t8132-j773g.dts          |    2 +-
 arch/arm64/boot/dts/apple/t8132-jxxx.dtsi          |   19 +-
 arch/arm64/boot/dts/apple/t8132.dtsi               |  157 +-
 arch/arm64/boot/dts/apple/t8140-j700.dts           |    4 +-
 arch/arm64/boot/dts/apple/t8140.dtsi               |  182 +-
 arch/arm64/boot/dts/apple/t8142-j704.dts           |   36 +
 arch/arm64/boot/dts/apple/t8142-j813.dts           |   36 +
 arch/arm64/boot/dts/apple/t8142-j815.dts           |   36 +
 arch/arm64/boot/dts/apple/t8142-jxxx.dtsi          |   50 +
 arch/arm64/boot/dts/apple/t8142-pmgr.dtsi          | 1131 ++++
 arch/arm64/boot/dts/apple/t8142.dtsi               |  512 ++
 .../dts/aspeed/aspeed-evb-flash-layout-128.dtsi    |    6 +-
 arch/arm64/boot/dts/aspeed/aspeed-g7-soc1.dtsi     |    2 +
 arch/arm64/boot/dts/aspeed/ast2700-evb.dts         |   36 +
 .../boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi    |    2 +
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile       |    1 +
 .../bcmbca/bcm4908-tplink-archer-ax6000-v1.dts     |  113 +
 arch/arm64/boot/dts/exynos/Makefile                |    3 +
 arch/arm64/boot/dts/exynos/exynos7885-a20e.dts     |  123 +
 .../arm64/boot/dts/exynos/exynos7885-gta3xllte.dts |  129 +
 arch/arm64/boot/dts/exynos/exynos850-e850-96.dts   |   22 +
 arch/arm64/boot/dts/exynos/exynos850.dtsi          |   12 +-
 arch/arm64/boot/dts/exynos/exynos8895-greatlte.dts |  124 +
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi |   12 +-
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi   |  136 +
 arch/arm64/boot/dts/exynos/google/gs101.dtsi       |   28 +-
 arch/arm64/boot/dts/freescale/Makefile             |  186 +-
 arch/arm64/boot/dts/freescale/fsl-ls1012a.dtsi     |    4 -
 arch/arm64/boot/dts/freescale/fsl-ls1043a-qds.dts  |   16 -
 .../freescale/fsl-ls1043a-tqmls1043a-mbls10xxa.dts |    8 -
 arch/arm64/boot/dts/freescale/fsl-ls1043a.dtsi     |    4 +-
 arch/arm64/boot/dts/freescale/fsl-ls1046a-qds.dts  |    4 -
 .../freescale/fsl-ls1046a-tqmls1046a-mbls10xxa.dts |    8 -
 arch/arm64/boot/dts/freescale/fsl-ls1046a.dtsi     |    4 +-
 arch/arm64/boot/dts/freescale/fsl-ls1088a-rdb.dts  |   55 +
 .../arm64/boot/dts/freescale/fsl-ls1088a-ten64.dts |    4 -
 .../freescale/fsl-ls1088a-tqmls1088a-mbls10xxa.dts |   20 -
 arch/arm64/boot/dts/freescale/fsl-ls1088a.dtsi     |    4 +-
 .../dts/freescale/fsl-ls208xa-qds-sd1-2a-sfp+.dtso |   91 +
 arch/arm64/boot/dts/freescale/fsl-ls208xa-qds.dtsi |  111 +
 arch/arm64/boot/dts/freescale/fsl-ls208xa.dtsi     |    4 +-
 .../boot/dts/freescale/fsl-lx2160a-nbxv3.dtsi      |   20 +-
 .../boot/dts/freescale/fsl-lx2160a-tqmlx2160a.dtsi |    4 -
 arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi      |    2 -
 ...v-nau8822-btl.dtso =3D> imx-tdx-nau8822-btl.dtso} |    5 +-
 .../arm64/boot/dts/freescale/imx-tdx-uart-mcu.dtso |   14 +
 .../arm64/boot/dts/freescale/imx8-apalis-v1.1.dtsi |    3 +
 arch/arm64/boot/dts/freescale/imx8dxl-ss-hsio.dtsi |    5 +-
 arch/arm64/boot/dts/freescale/imx8mm-cbase.dts     |  593 ++
 .../boot/dts/freescale/imx8mm-kontron-bl-osm-s.dts |    2 +-
 .../boot/dts/freescale/imx8mm-kontron-osm-s.dtsi   |    6 +-
 ...8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtso |   38 +
 .../boot/dts/freescale/imx8mm-phycore-som.dtsi     |   14 +
 .../boot/dts/freescale/imx8mm-var-common-m4.dtsi   |   62 +
 .../dts/freescale/imx8mm-var-dart-sonata-m4.dtso   |   49 +
 .../boot/dts/freescale/imx8mm-var-dart-sonata.dts  |    3 +-
 arch/arm64/boot/dts/freescale/imx8mm-var-dart.dtsi |    2 +
 .../dts/freescale/imx8mm-var-som-symphony-m4.dtso  |   31 +
 .../boot/dts/freescale/imx8mm-var-som-symphony.dts |    4 +-
 arch/arm64/boot/dts/freescale/imx8mm-var-som.dtsi  |    4 +-
 .../boot/dts/freescale/imx8mm-venice-gw72xx.dtsi   |   22 +-
 .../boot/dts/freescale/imx8mm-venice-gw73xx.dtsi   |   22 +-
 .../boot/dts/freescale/imx8mm-venice-gw7901.dts    |    2 -
 .../boot/dts/freescale/imx8mm-venice-gw7902.dts    |   18 +-
 .../boot/dts/freescale/imx8mm-venice-gw7903.dts    |    2 -
 .../boot/dts/freescale/imx8mm-venice-gw7904.dts    |    2 -
 ...dsi-to-lvds-tdx-panel-cap-touch-10inch-v1.dtso} |    0
 ...-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2.dtso |  134 +
 ...8mm-verdin-tdx-panel-cap-touch-10inch-dsi.dtso} |    0
 ...x8mm-verdin-tdx-panel-cap-touch-7inch-dsi.dtso} |    0
 .../dts/freescale/imx8mm-verdin-uart4-mcu.dtso     |   14 -
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi   |    8 +-
 .../dts/freescale/imx8mn-bsh-smm-s2-common.dtsi    |   33 +-
 .../dts/freescale/imx8mn-bsh-smm-s2-display.dtsi   |    2 +-
 .../arm64/boot/dts/freescale/imx8mn-bsh-smm-s2.dts |    3 +
 .../boot/dts/freescale/imx8mn-bsh-smm-s2pro.dts    |    2 +
 arch/arm64/boot/dts/freescale/imx8mn-evk.dtsi      |   12 +-
 arch/arm64/boot/dts/freescale/imx8mn-pinfunc.h     |    2 +-
 .../boot/dts/freescale/imx8mn-venice-gw7902.dts    |    2 -
 arch/arm64/boot/dts/freescale/imx8mn.dtsi          |    2 +-
 .../boot/dts/freescale/imx8mp-debix-model-a.dts    |    2 +-
 .../boot/dts/freescale/imx8mp-frdm-eqos-ptp.dtso   |   26 +
 arch/arm64/boot/dts/freescale/imx8mp-frdm.dts      |    2 -
 .../dts/freescale/imx8mp-hummingboard-pulse.dts    |   17 +-
 ...x8mp-ctouch2-overlay-am-1280800w8tzqw-t00h.dtso |   53 +
 .../dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi  |  177 +
 .../freescale/imx8mp-icore-mx8mp-fe-ctouch2.dts    |   17 +
 .../boot/dts/freescale/imx8mp-icore-mx8mp-fe.dtsi  |   62 +
 .../boot/dts/freescale/imx8mp-icore-mx8mp.dtsi     |   23 +
 .../boot/dts/freescale/imx8mp-kontron-bl-osm-s.dts |   43 +-
 .../boot/dts/freescale/imx8mp-kontron-dl.dtso      |   25 +-
 .../boot/dts/freescale/imx8mp-kontron-osm-s.dtsi   |   84 +-
 .../boot/dts/freescale/imx8mp-kontron-smarc.dtsi   |   75 +-
 .../dts/freescale/imx8mp-phyboard-pollux-rdk.dts   |   13 +-
 .../arm64/boot/dts/freescale/imx8mp-skov-reva.dtsi |   14 +-
 ...arc-adapter-tdx-panel-cap-touch-10inch-dsi.dtso |  123 +
 ...marc-adapter-tdx-panel-cap-touch-7inch-dsi.dtso |  124 +
 .../dts/freescale/imx8mp-toradex-smarc-dev.dts     |    7 +
 .../imx8mp-toradex-smarc-dsi-to-hdmi.dtso          |  103 +
 ...x-smarc-tdx-panel-cap-touch-10inch-lvds-v1.dtso |   80 +
 ...x-smarc-tdx-panel-cap-touch-10inch-lvds-v2.dtso |   98 +
 .../boot/dts/freescale/imx8mp-toradex-smarc.dtsi   |    6 +
 .../arm64/boot/dts/freescale/imx8mp-tx8p-ml81.dtsi |    2 +-
 .../boot/dts/freescale/imx8mp-var-common-m7.dtsi   |   68 +
 .../dts/freescale/imx8mp-var-dart-sonata-m7.dtso   |   31 +
 .../dts/freescale/imx8mp-var-smarc-echo-m7.dtso    |   36 +
 .../boot/dts/freescale/imx8mp-var-smarc-echo.dts   |  648 ++
 .../arm64/boot/dts/freescale/imx8mp-var-smarc.dtsi |  640 ++
 .../dts/freescale/imx8mp-var-som-symphony-m7.dtso  |   36 +
 .../boot/dts/freescale/imx8mp-var-som-symphony.dts |   22 +
 arch/arm64/boot/dts/freescale/imx8mp-var-som.dtsi  |   20 -
 .../boot/dts/freescale/imx8mp-venice-gw72xx.dtsi   |   22 +-
 .../boot/dts/freescale/imx8mp-venice-gw73xx.dtsi   |   22 +-
 .../boot/dts/freescale/imx8mp-venice-gw82xx.dtsi   |   22 +-
 ...zzanine-tdx-panel-cap-touch-10inch-lvds-v1.dtso |   71 +
 ...zzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtso |  107 +
 ...-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1.dtso |   94 +
 ...-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2.dtso |  129 +
 ...-verdin-tdx-panel-cap-touch-10inch-lvds-v1.dtso |   95 +
 ...-verdin-tdx-panel-cap-touch-10inch-lvds-v2.dtso |  118 +
 arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi   |   36 +-
 arch/arm64/boot/dts/freescale/imx8mq-nitrogen.dts  |    2 -
 arch/arm64/boot/dts/freescale/imx8mq.dtsi          |    2 -
 arch/arm64/boot/dts/freescale/imx8qm-mek.dts       |   15 +-
 .../boot/dts/freescale/imx8qm-tqma8qm-mba8x.dts    |   39 +
 arch/arm64/boot/dts/freescale/imx8qm-tqma8qm.dtsi  |   13 +-
 arch/arm64/boot/dts/freescale/imx8qm-var-som.dtsi  |    2 +-
 arch/arm64/boot/dts/freescale/imx8ulp-evk.dts      |   34 +
 arch/arm64/boot/dts/freescale/imx8ulp.dtsi         |   38 +-
 .../boot/dts/freescale/imx8x-colibri-aster.dtsi    |    5 +
 arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi   |    5 +
 arch/arm64/boot/dts/freescale/imx91-11x11-evk.dts  |   12 +-
 .../boot/dts/freescale/imx91-11x11-frdm-s.dts      |    2 -
 arch/arm64/boot/dts/freescale/imx91-11x11-frdm.dts |    2 +-
 arch/arm64/boot/dts/freescale/imx91-9x9-qsb.dts    |   21 +
 .../boot/dts/freescale/imx91-toradex-osm.dtsi      |    4 +-
 .../dts/freescale/imx91-tqma9131-mba91xxca.dts     |    8 +-
 .../dts/freescale/imx91-tqma9131-mba93xxca.dts     |   16 +-
 .../boot/dts/freescale/imx91-var-dart-sonata.dts   |   22 +
 arch/arm64/boot/dts/freescale/imx91-var-dart.dtsi  |   20 -
 .../boot/dts/freescale/imx91-var-som-symphony.dts  |    4 +-
 arch/arm64/boot/dts/freescale/imx91-var-som.dtsi   |    4 +-
 arch/arm64/boot/dts/freescale/imx91_93_common.dtsi |   45 +-
 .../boot/dts/freescale/imx93-11x11-evk-common.dtsi |    2 +-
 arch/arm64/boot/dts/freescale/imx93-11x11-evk.dts  |   10 +
 .../dts/freescale/imx93-11x11-frdm-common.dtsi     |    6 +-
 arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts |   81 +
 arch/arm64/boot/dts/freescale/imx93-14x14-evk.dts  |    2 +-
 arch/arm64/boot/dts/freescale/imx93-9x9-qsb.dts    |   12 +-
 .../boot/dts/freescale/imx93-charge-control-y.dts  |  437 ++
 .../dts/freescale/imx93-imx91-lino-common.dtsi     |    2 +
 .../freescale/imx93-imx91-toradex-osm-common.dtsi  |    3 +
 .../imx93-imx91-toradex-osm-dev-common.dtsi        |   11 +-
 .../boot/dts/freescale/imx93-kontron-osm-s.dtsi    |   41 +-
 .../boot/dts/freescale/imx93-phycore-som.dtsi      |    4 +-
 .../boot/dts/freescale/imx93-toradex-osm.dtsi      |    4 +-
 .../dts/freescale/imx93-tqma9352-mba91xxca.dts     |    8 +-
 .../dts/freescale/imx93-tqma9352-mba93xxca.dts     |   16 +-
 .../freescale/imx93-tqma9352-mba93xxla-mini.dts    |   16 +-
 .../dts/freescale/imx93-tqma9352-mba93xxla.dts     |   16 +-
 .../boot/dts/freescale/imx93-var-common-m33.dtsi   |   65 +
 .../dts/freescale/imx93-var-dart-sonata-m33.dtso   |   55 +
 .../boot/dts/freescale/imx93-var-dart-sonata.dts   |   33 +-
 arch/arm64/boot/dts/freescale/imx93-var-dart.dtsi  |   14 -
 .../dts/freescale/imx93-var-som-symphony-m33.dtso  |   50 +
 .../boot/dts/freescale/imx93-var-som-symphony.dts  |   60 +-
 arch/arm64/boot/dts/freescale/imx93-var-som.dtsi   |   23 +-
 arch/arm64/boot/dts/freescale/imx93.dtsi           |   34 +
 arch/arm64/boot/dts/freescale/imx937-frdm.dts      |   87 +
 arch/arm64/boot/dts/freescale/imx937.dtsi          |   12 +
 arch/arm64/boot/dts/freescale/imx94.dtsi           |  140 +-
 arch/arm64/boot/dts/freescale/imx943-evk.dts       |  188 +-
 arch/arm64/boot/dts/freescale/imx95-15x15-evk.dts  |   10 +
 arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts  |   11 +
 .../boot/dts/freescale/imx95-19x19-frdm-pro.dts    |   37 +-
 .../boot/dts/freescale/imx95-aquila-clover.dts     |    2 +
 arch/arm64/boot/dts/freescale/imx95-aquila-dev.dts |    2 +
 .../boot/dts/freescale/imx95-aquila-lotus.dts      |  389 ++
 arch/arm64/boot/dts/freescale/imx95-aquila.dtsi    |   72 +-
 .../dts/freescale/imx95-data-modul-edm-sbc.dts     | 1079 +++
 .../boot/dts/freescale/imx95-lec-ipi-smarc.dts     |  118 +
 arch/arm64/boot/dts/freescale/imx95-lec.dtsi       |  609 ++
 .../boot/dts/freescale/imx95-libra-rdk-fpsc.dts    |  318 -
 arch/arm64/boot/dts/freescale/imx95-navq.dts       |  121 +
 .../imx95-phyflex-fpsc-g-som-temperature.dtso      |   23 +
 ...ore-fpsc.dtsi =3D> imx95-phyflex-fpsc-g-som.dtsi} |  214 +-
 .../imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso |   17 +
 .../boot/dts/freescale/imx95-phyflex-libra-rdk.dts |  576 ++
 .../boot/dts/freescale/imx95-toradex-osm-dev.dts   |   14 +-
 .../boot/dts/freescale/imx95-toradex-osm.dtsi      |    3 +
 .../boot/dts/freescale/imx95-toradex-smarc.dtsi    |    8 +-
 .../boot/dts/freescale/imx95-var-common-m7.dtsi    |   72 +
 .../dts/freescale/imx95-var-dart-sonata-m7.dtso    |   69 +
 .../boot/dts/freescale/imx95-var-dart-sonata.dts   |   22 +
 arch/arm64/boot/dts/freescale/imx95-var-dart.dtsi  |   24 -
 arch/arm64/boot/dts/freescale/imx95-verdin.dtsi    |    9 +-
 arch/arm64/boot/dts/freescale/imx95.dtsi           |   30 +-
 arch/arm64/boot/dts/freescale/imx952-evk.dts       |    4 +-
 arch/arm64/boot/dts/freescale/imx952-frdm.dtsi     |  102 +-
 arch/arm64/boot/dts/freescale/imx952-pinfunc.h     |    6 +
 arch/arm64/boot/dts/freescale/imx952.dtsi          |   38 +-
 arch/arm64/boot/dts/freescale/s32n79.dtsi          |    9 +-
 arch/arm64/boot/dts/intel/Makefile                 |   12 -
 arch/arm64/boot/dts/marvell/ac5-98dx25xx.dtsi      |  101 +-
 .../boot/dts/marvell/armada-3720-gl-mv1000.dts     |    6 +
 .../boot/dts/marvell/armada-3720-turris-mox.dts    |    8 +-
 .../dts/marvell/armada-8040-clearfog-gt-8k.dts     |    4 +-
 arch/arm64/boot/dts/marvell/armada-8040-mcbin.dtsi |    2 +-
 .../boot/dts/marvell/armada-8040-puzzle-m801.dts   |   10 +-
 arch/arm64/boot/dts/marvell/armada-ap80x.dtsi      |    6 +-
 arch/arm64/boot/dts/marvell/armada-cp11x.dtsi      |    6 +-
 arch/arm64/boot/dts/marvell/cn9130-crb-A.dts       |    2 -
 arch/arm64/boot/dts/marvell/cn9130-sr-som.dtsi     |    2 -
 arch/arm64/boot/dts/marvell/cn9131-cf-solidwan.dts |    1 -
 .../boot/dts/marvell/cn9131-db-comexpress.dtsi     |    4 +-
 arch/arm64/boot/dts/mediatek/mt6779.dtsi           |    3 +-
 arch/arm64/boot/dts/mediatek/mt6797.dtsi           |    2 +-
 .../boot/dts/mediatek/mt7622-bananapi-bpi-r64.dts  |    4 +-
 arch/arm64/boot/dts/mediatek/mt7622-rfb1.dts       |    4 +-
 arch/arm64/boot/dts/mediatek/mt7981b.dtsi          |    2 +-
 arch/arm64/boot/dts/mediatek/mt7986a.dtsi          |    2 +-
 arch/arm64/boot/dts/mediatek/mt7988a.dtsi          |    2 +-
 arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi       |   52 +-
 arch/arm64/boot/dts/mediatek/mt8173.dtsi           |   12 +-
 arch/arm64/boot/dts/mediatek/mt8183.dtsi           |    2 +-
 .../boot/dts/mediatek/mt8186-corsola-voltorb.dtsi  |    1 +
 arch/arm64/boot/dts/mediatek/mt8186.dtsi           |    3 +-
 arch/arm64/boot/dts/mediatek/mt8188-geralt.dtsi    |    4 +
 arch/arm64/boot/dts/mediatek/mt8188.dtsi           |    4 +-
 arch/arm64/boot/dts/mediatek/mt8192-asurada.dtsi   |    3 +
 arch/arm64/boot/dts/mediatek/mt8192.dtsi           |    3 +-
 arch/arm64/boot/dts/mediatek/mt8195-cherry.dtsi    |    6 +-
 arch/arm64/boot/dts/mediatek/mt8195.dtsi           |    4 +-
 arch/arm64/boot/dts/mediatek/mt8370.dtsi           |   12 +-
 .../boot/dts/mediatek/mt8390-genio-common.dtsi     |   77 +-
 .../boot/dts/mediatek/mt8395-genio-common.dtsi     |   21 +-
 arch/arm64/boot/dts/mediatek/mt8516.dtsi           |    2 +-
 arch/arm64/boot/dts/nuvoton/Makefile               |    1 +
 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts     |   42 +
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts    |   32 +-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi            |   74 +
 arch/arm64/boot/dts/nvidia/tegra264.dtsi           |    8 +-
 arch/arm64/boot/dts/qcom/Makefile                  |   82 +-
 arch/arm64/boot/dts/qcom/agatti-el2.dtso           |   25 +
 arch/arm64/boot/dts/qcom/agatti.dtsi               |  196 +-
 arch/arm64/boot/dts/qcom/apq8016-sbc.dts           |    9 +-
 .../boot/dts/qcom/apq8016-schneider-hmibsc.dts     |    9 +-
 arch/arm64/boot/dts/qcom/eliza-cqs-evk-emmc.dts    |   18 +
 arch/arm64/boot/dts/qcom/eliza-cqs-evk-ufs.dts     |   18 +
 arch/arm64/boot/dts/qcom/eliza-cqs-evk.dts         |  155 -
 arch/arm64/boot/dts/qcom/eliza-cqs-som-emmc.dtsi   |   27 +
 arch/arm64/boot/dts/qcom/eliza-cqs-som-ufs.dtsi    |   29 +
 arch/arm64/boot/dts/qcom/eliza-cqs-som.dtsi        |   18 -
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi            |  141 +-
 arch/arm64/boot/dts/qcom/eliza-mtp.dts             |   36 +
 .../boot/dts/qcom/eliza-nothing-froggerpro.dts     |  157 +
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  186 +-
 .../boot/dts/qcom/glymur-asus-ascent-qn10.dts      |  664 ++
 .../dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts  |  285 +-
 .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  |  540 +-
 arch/arm64/boot/dts/qcom/glymur-cob.dtsi           |  320 +
 arch/arm64/boot/dts/qcom/glymur-crd.dts            |   46 +-
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           |  615 +-
 .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    |  225 +-
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   |  787 +++
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    |  340 +-
 arch/arm64/boot/dts/qcom/glymur-qcb.dts            |  678 +-
 arch/arm64/boot/dts/qcom/glymur-qcb.dtsi           |  537 ++
 arch/arm64/boot/dts/qcom/glymur-sip-crd.dts        |   14 +
 arch/arm64/boot/dts/qcom/glymur-sip.dtsi           |  304 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  303 +-
 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   |  121 +
 arch/arm64/boot/dts/qcom/hamoa-iot-evk-edp.dtso    |  124 +
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts         |  139 +-
 arch/arm64/boot/dts/qcom/hamoa-som-6820.dtsi       |   54 +
 arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts      |  119 +
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  299 +-
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |   13 +
 arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts     |    6 +-
 .../boot/dts/qcom/ipq5018-ubnt-u6-enterprise.dts   |  235 +
 arch/arm64/boot/dts/qcom/ipq5018.dtsi              |   54 +-
 arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts        |   22 +-
 arch/arm64/boot/dts/qcom/ipq5210.dtsi              |   28 +-
 arch/arm64/boot/dts/qcom/ipq5332-rdp468.dts        |    6 +-
 arch/arm64/boot/dts/qcom/ipq5332.dtsi              |   72 +-
 arch/arm64/boot/dts/qcom/ipq5424.dtsi              |    1 +
 arch/arm64/boot/dts/qcom/ipq6018-cp01-c1.dts       |    2 +
 arch/arm64/boot/dts/qcom/ipq6018.dtsi              |  144 +-
 arch/arm64/boot/dts/qcom/ipq8074-hk01.dts          |    4 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi              |  137 +-
 arch/arm64/boot/dts/qcom/ipq9574-rdp-common.dtsi   |    6 +-
 arch/arm64/boot/dts/qcom/ipq9574.dtsi              |   60 +-
 arch/arm64/boot/dts/qcom/ipq9650.dtsi              |   76 +-
 .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso |   81 +
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         |    7 +
 .../boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dts    |   20 +
 .../dts/qcom/kaanapali-xiaomi-nezha-common.dtsi    |  880 +++
 .../boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dts   |   20 +
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            | 1021 ++-
 arch/arm64/boot/dts/qcom/kalambo-crd.dts           |   14 +
 arch/arm64/boot/dts/qcom/kalambo.dtsi              |  123 +
 arch/arm64/boot/dts/qcom/kodiak-el2.dtso           |   39 +
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  164 +-
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi      | 3685 +++++++++++
 arch/arm64/boot/dts/qcom/lemans-evk.dts            |    2 +-
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi        | 3258 +++++++++
 arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi   |    1 -
 arch/arm64/boot/dts/qcom/lemans-sa8255p-ride.dts   |  421 ++
 .../boot/dts/qcom/lemans-vicharak-axon-pro.dts     |  517 ++
 arch/arm64/boot/dts/qcom/lemans.dtsi               | 3691 +----------
 arch/arm64/boot/dts/qcom/mahua-crd.dts             |   41 +-
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  741 +--
 arch/arm64/boot/dts/qcom/mahua-qcb.dts             |   30 +
 arch/arm64/boot/dts/qcom/mahua.dtsi                |   37 +-
 arch/arm64/boot/dts/qcom/maili-ipcc.h              |   62 +
 arch/arm64/boot/dts/qcom/maili-mtp.dts             | 1079 +++
 arch/arm64/boot/dts/qcom/maili.dtsi                | 6942 +++++++++++++=
+++++++
 arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts   |   87 +-
 .../boot/dts/qcom/milos-nothing-asteroids.dts      |  309 +
 arch/arm64/boot/dts/qcom/milos.dtsi                |  253 +
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts         |   62 +-
 ...naco-arduino-monza-waveshare-8-dsi-touch-a.dtso |   94 +
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  |   20 +-
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi     |   40 +
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  156 +
 arch/arm64/boot/dts/qcom/msm8916-mtp.dts           |    1 -
 .../boot/dts/qcom/msm8916-samsung-a3u-eur.dts      |   10 +
 arch/arm64/boot/dts/qcom/msm8916-samsung-gt510.dts |    6 +
 arch/arm64/boot/dts/qcom/msm8916-samsung-gt58.dts  |    6 +
 arch/arm64/boot/dts/qcom/msm8916-samsung-j5.dts    |   52 +
 .../boot/dts/qcom/msm8916-samsung-serranove.dts    |    6 +
 arch/arm64/boot/dts/qcom/msm8916.dtsi              |    7 +
 arch/arm64/boot/dts/qcom/msm8917-xiaomi-riva.dts   |   17 +-
 arch/arm64/boot/dts/qcom/msm8917.dtsi              |    2 +-
 arch/arm64/boot/dts/qcom/msm8937.dtsi              |    6 +-
 .../arm64/boot/dts/qcom/msm8953-flipkart-rimob.dts |    3 +-
 arch/arm64/boot/dts/qcom/msm8953.dtsi              |    2 +-
 .../boot/dts/qcom/msm8994-msft-lumia-octagon.dtsi  |   13 -
 .../boot/dts/qcom/msm8996-oneplus-common.dtsi      |    4 -
 arch/arm64/boot/dts/qcom/msm8996.dtsi              |   12 +-
 .../boot/dts/qcom/msm8996pro-xiaomi-scorpio.dts    |    8 +
 arch/arm64/boot/dts/qcom/msm8996pro.dtsi           |    4 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        | 1064 ++-
 arch/arm64/boot/dts/qcom/nord-ipcc.h               |  144 +
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts    |  871 +++
 arch/arm64/boot/dts/qcom/nord-rrd.dts              |  454 ++
 arch/arm64/boot/dts/qcom/nord.dtsi                 | 1613 ++++-
 arch/arm64/boot/dts/qcom/pm4125.dtsi               |    7 +
 arch/arm64/boot/dts/qcom/pm660.dtsi                |   16 +-
 arch/arm64/boot/dts/qcom/pm660l.dtsi               |   37 +
 arch/arm64/boot/dts/qcom/pm8550b.dtsi              |   47 +
 arch/arm64/boot/dts/qcom/pmau0102-nord.dtsi        |  551 ++
 arch/arm64/boot/dts/qcom/pmg1110.dtsi              |   57 +
 arch/arm64/boot/dts/qcom/pmh0104-maili.dtsi        |   57 +
 arch/arm64/boot/dts/qcom/pmi8998.dtsi              |   13 +-
 arch/arm64/boot/dts/qcom/pmk8550.dtsi              |    2 +-
 arch/arm64/boot/dts/qcom/pmm8650au-nord.dtsi       |   54 +
 arch/arm64/boot/dts/qcom/purwa-iot-evk-edp.dtso    |  124 +
 arch/arm64/boot/dts/qcom/purwa-iot-evk.dts         |  139 +-
 arch/arm64/boot/dts/qcom/qcm6490-idp.dts           |    2 -
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     |  288 +-
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts       |  126 +-
 .../dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts  |    8 +
 .../boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts |  180 +-
 .../boot/dts/qcom/qcs6490-vicharak-axon-mini.dts   |    8 +
 .../arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi |    4 +-
 .../boot/dts/qcom/qcs8550-retroidpocket-nova.dts   |   49 +-
 .../boot/dts/qcom/qcs8550-retroidpocket-rp6.dts    |   51 +-
 arch/arm64/boot/dts/qcom/qcs9100-ride-r3.dts       |    2 +-
 arch/arm64/boot/dts/qcom/qcs9100-ride.dts          |    2 +-
 arch/arm64/boot/dts/qcom/qdu1000.dtsi              |    1 +
 arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts |  141 +-
 arch/arm64/boot/dts/qcom/qrb2210-rb1.dts           |    2 -
 arch/arm64/boot/dts/qcom/qrb5165-rb5.dts           |    1 -
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   |    1 -
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts |    2 +-
 arch/arm64/boot/dts/qcom/sc7180-idp.dts            |    1 -
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       |    1 -
 arch/arm64/boot/dts/qcom/sc7180.dtsi               |   24 +-
 .../boot/dts/qcom/sc7280-herobrine-lte-sku.dtsi    |   10 +
 .../boot/dts/qcom/sc7280-herobrine-wifi-sku.dtsi   |    9 +
 .../dts/qcom/sc7280-samsung-galaxy-book2-go.dts    |  644 ++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              |  111 +-
 arch/arm64/boot/dts/qcom/sc8280xp-crd.dts          |   30 +-
 .../boot/dts/qcom/sc8280xp-huawei-gaokun3.dts      |   30 +-
 .../dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts     |   30 +-
 .../boot/dts/qcom/sc8280xp-microsoft-arcata.dts    |   30 +-
 .../boot/dts/qcom/sc8280xp-microsoft-blackrock.dts |   30 +-
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi             | 1146 +++-
 .../arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts |   14 +-
 .../boot/dts/qcom/sdm630-sony-xperia-nile.dtsi     |   17 +-
 arch/arm64/boot/dts/qcom/sdm630.dtsi               |   21 +-
 arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi |  148 +
 arch/arm64/boot/dts/qcom/sdm670.dtsi               |  223 +-
 .../arm64/boot/dts/qcom/sdm845-google-blueline.dts |   20 +-
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi |  275 +-
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     |   62 +-
 .../boot/dts/qcom/sdm845-hdk-display-card.dtso     |  109 +
 arch/arm64/boot/dts/qcom/sdm845-hdk.dts            |  826 +++
 arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi     |   45 +-
 arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts      |   75 +-
 .../arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi |    9 +
 .../boot/dts/qcom/sdm845-samsung-starqltechn.dts   |    4 +-
 arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts  |  209 +-
 .../dts/qcom/sdm845-sony-xperia-tama-akari.dts     |    7 +
 .../dts/qcom/sdm845-sony-xperia-tama-akatsuki.dts  |    7 +
 .../dts/qcom/sdm845-sony-xperia-tama-apollo.dts    |    7 +
 .../boot/dts/qcom/sdm845-sony-xperia-tama.dtsi     |   81 +-
 .../dts/qcom/sdm845-xiaomi-beryllium-common.dtsi   |   11 +
 arch/arm64/boot/dts/qcom/sdm845.dtsi               |   28 +-
 arch/arm64/boot/dts/qcom/sdx75.dtsi                |    1 +
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi       |    2 +
 arch/arm64/boot/dts/qcom/shikra-evk.dtsi           |   38 +
 arch/arm64/boot/dts/qcom/shikra-iqs-som.dtsi       |    4 +-
 arch/arm64/boot/dts/qcom/shikra.dtsi               |  389 +-
 arch/arm64/boot/dts/qcom/sm6115.dtsi               |    3 +-
 arch/arm64/boot/dts/qcom/sm6125.dtsi               |    5 +-
 .../dts/qcom/sm6350-sony-xperia-lena-pdx213.dts    |    3 +-
 arch/arm64/boot/dts/qcom/sm6350.dtsi               |   19 +
 arch/arm64/boot/dts/qcom/sm6375.dtsi               |    3 +
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   |   20 +
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   |   20 +
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  705 ++
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  |  103 +-
 .../dts/qcom/sm7325-motorola-dubai-common.dtsi     |  119 +
 arch/arm64/boot/dts/qcom/sm7325-motorola-dubai.dts | 1453 ----
 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts  |    2 +-
 .../boot/dts/qcom/sm8150-microsoft-surface-duo.dts |    2 +-
 arch/arm64/boot/dts/qcom/sm8150.dtsi               |   53 +-
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts            |  460 +-
 .../boot/dts/qcom/sm8250-xiaomi-elish-boe.dts      |    2 +-
 .../boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi  |    1 +
 .../boot/dts/qcom/sm8250-xiaomi-elish-csot.dts     |    2 +-
 arch/arm64/boot/dts/qcom/sm8250.dtsi               |   27 +-
 .../boot/dts/qcom/sm8350-hdk-display-card.dtso     |  157 +
 arch/arm64/boot/dts/qcom/sm8350-hdk.dts            |   12 +-
 .../dts/qcom/sm8350-microsoft-surface-duo2.dts     |    6 +-
 arch/arm64/boot/dts/qcom/sm8350-mtp.dts            |    6 +-
 .../boot/dts/qcom/sm8350-sony-xperia-sagami.dtsi   |    6 +-
 arch/arm64/boot/dts/qcom/sm8350.dtsi               |  586 +-
 arch/arm64/boot/dts/qcom/sm8450-hdk.dts            |   52 +-
 arch/arm64/boot/dts/qcom/sm8450.dtsi               |   41 +
 .../boot/dts/qcom/sm8550-hdk-display-card.dtso     |    4 +
 arch/arm64/boot/dts/qcom/sm8550-hdk.dts            |   52 +-
 arch/arm64/boot/dts/qcom/sm8550-qrd.dts            |   16 +
 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 1020 +++
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts  |  816 +++
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |   99 +-
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts      |    2 +-
 .../boot/dts/qcom/sm8650-hdk-display-card.dtso     |    4 +
 arch/arm64/boot/dts/qcom/sm8650-hdk.dts            |   51 +-
 arch/arm64/boot/dts/qcom/sm8650-qrd.dts            |   16 +
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  |  280 +-
 arch/arm64/boot/dts/qcom/sm8650.dtsi               |   63 +-
 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts   |  129 +
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |    2 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |  222 +-
 arch/arm64/boot/dts/qcom/talos-evk-som.dtsi        |    3 +
 arch/arm64/boot/dts/qcom/talos.dtsi                |   23 +-
 arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi  |   48 +
 arch/arm64/boot/dts/qcom/x1-el2-pas.dtso           |   21 +
 arch/arm64/boot/dts/qcom/x1-el2.dtso               |    8 -
 arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi   |   44 +-
 arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi  |   18 +-
 .../arm64/boot/dts/qcom/x1e78100-acer-sfa14-11.dts | 1565 +++++
 .../dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    |  236 +-
 .../boot/dts/qcom/x1e80100-dell-xps13-9345.dts     |  271 +-
 .../dts/qcom/x1e80100-hp-elitebook-ultra-g1q.dts   |    7 +-
 .../boot/dts/qcom/x1e80100-hp-omnibook-x14.dts     |    2 -
 .../dts/qcom/x1e80100-medion-sprchrgd-14-s1.dts    |   29 +
 .../dts/qcom/x1e80100-microsoft-denali-oled.dts    |    4 +
 .../boot/dts/qcom/x1e80100-microsoft-romulus.dtsi  |   32 +
 .../dts/qcom/x1p42100-asus-vivobook-16-x1607qa.dts |  232 +
 .../boot/dts/qcom/x1p42100-hp-omnibook-x14.dts     |    3 +-
 .../qcom/x1p42100-lenovo-ideapad-slim5x-lcd.dts    |   30 +
 .../qcom/x1p42100-lenovo-ideapad-slim5x-oled.dts   |   19 +
 .../dts/qcom/x1p42100-lenovo-ideapad-slim5x.dtsi   | 1684 +++++
 .../boot/dts/qcom/x1p64100-microsoft-denali.dts    |   47 +
 arch/arm64/boot/dts/realtek/rtd129x.dtsi           |   11 +-
 arch/arm64/boot/dts/realtek/rtd139x.dtsi           |   11 +-
 arch/arm64/boot/dts/realtek/rtd16xx.dtsi           |   11 +-
 arch/arm64/boot/dts/renesas/Makefile               |    9 +
 .../boot/dts/renesas/r8a779f0-spider-pcie0-ep.dtso |   21 +
 arch/arm64/boot/dts/renesas/r8a779g0.dtsi          |    9 +
 arch/arm64/boot/dts/renesas/r8a78000.dtsi          |  155 +
 arch/arm64/boot/dts/renesas/r9a08g045.dtsi         |   39 +
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  313 +-
 .../renesas/r9a08g046l48-smarc-dsi-adv7535.dtso    |  138 +
 .../renesas/r9a08g046l48-smarc-lvds-ite6263.dtso   |   86 +
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts |  187 +-
 arch/arm64/boot/dts/renesas/r9a09g047.dtsi         |    4 -
 arch/arm64/boot/dts/renesas/r9a09g056.dtsi         |  160 +-
 .../boot/dts/renesas/r9a09g056n48-rzv2n-evk.dts    |   12 +
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi         |  113 +-
 .../boot/dts/renesas/r9a09g057h44-rzv2h-evk.dts    |   12 +
 arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dts |    8 +
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi         |    6 -
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi         |    6 -
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   |  231 +
 arch/arm64/boot/dts/renesas/rzg3s-smarc-switches.h |   12 +
 arch/arm64/boot/dts/renesas/rzg3s-smarc.dtsi       |   45 +
 arch/arm64/boot/dts/rockchip/Makefile              |   14 +
 arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts  |    4 +
 .../boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts  |   12 +
 .../boot/dts/rockchip/rk3308-unihiker-m10-v1.2.dts |   30 +
 arch/arm64/boot/dts/rockchip/rk3308.dtsi           |   70 +
 .../boot/dts/rockchip/rk3328-nanopi-r2s-plus.dts   |   60 +
 arch/arm64/boot/dts/rockchip/rk3399-base.dtsi      |    1 +
 arch/arm64/boot/dts/rockchip/rk3399-hugsun-x99.dts |    2 +-
 .../boot/dts/rockchip/rk3399-kobol-helios64.dts    |  361 +-
 arch/arm64/boot/dts/rockchip/rk3399-leez-p710.dts  |    2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4.dtsi |   18 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts |    2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts |    2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts |    2 +-
 .../boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts  |   96 +
 .../boot/dts/rockchip/rk3528-nanopi-zero2.dts      |   16 +
 .../boot/dts/rockchip/rk3568-9tripod-x3568-v4.dts  |    4 +-
 arch/arm64/boot/dts/rockchip/rk3568-bpi-r2-pro.dts |    4 +-
 arch/arm64/boot/dts/rockchip/rk3568-evb1-v10.dts   |   34 +
 arch/arm64/boot/dts/rockchip/rk3568-fet3568-c.dtsi |  332 +
 .../dts/rockchip/rk3568-graperain-g3568-v2.dts     |    4 +-
 arch/arm64/boot/dts/rockchip/rk3568-nanopi-r5s.dts |   30 +
 arch/arm64/boot/dts/rockchip/rk3568-odroid-m1.dts  |    7 +-
 .../rockchip/rk3568-ok3568-c-fit-pcie-sata.dtso    |   16 +
 arch/arm64/boot/dts/rockchip/rk3568-ok3568-c.dts   |  566 ++
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts |   79 +-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    |   34 +
 arch/arm64/boot/dts/rockchip/rk3568.dtsi           |    9 +
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      |   61 +
 .../boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dts |   94 +-
 .../dts/rockchip/rk3576-anbernic-rg-vita-pro.dts   |  114 +-
 .../boot/dts/rockchip/rk3576-armsom-cm5-io.dts     |   89 +-
 .../arm64/boot/dts/rockchip/rk3576-armsom-cm5.dtsi |   30 +
 .../boot/dts/rockchip/rk3576-armsom-sige5.dts      |   78 +-
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts   |  150 +-
 arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts  |   77 +-
 .../arm64/boot/dts/rockchip/rk3576-nanopi-r76s.dts |   14 +
 arch/arm64/boot/dts/rockchip/rk3576-pinctrl.dtsi   |    2 +-
 .../boot/dts/rockchip/rk3576-recomputer-devkit.dts | 1169 ++++
 .../dts/rockchip/rk3576-vicharak-axon-lite.dts     |  714 ++
 arch/arm64/boot/dts/rockchip/rk3576.dtsi           |   87 +-
 .../dts/rockchip/rk3588-axelera-embedded-111c.dts  |  810 +++
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi      |   19 +-
 arch/arm64/boot/dts/rockchip/rk3588-evb1-v10.dts   |  272 +-
 .../boot/dts/rockchip/rk3588-firefly-itx-3588j.dts |   93 +-
 .../rockchip/rk3588-friendlyelec-cm3588-nas.dts    |    4 +-
 .../dts/rockchip/rk3588-friendlyelec-cm3588.dtsi   |   15 +
 .../arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts |    5 +-
 arch/arm64/boot/dts/rockchip/rk3588-jaguar.dts     |  182 +-
 .../boot/dts/rockchip/rk3588-lubancat-5io.dts      |   32 +-
 .../boot/dts/rockchip/rk3588-nanopc-t6-lts.dts     |   39 +
 .../boot/dts/rockchip/rk3588-nanopc-t6-plus.dts    |   91 +
 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dts  |   39 +
 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dtsi |   66 +-
 .../boot/dts/rockchip/rk3588-orangepi-5-plus.dts   |    4 +-
 .../boot/dts/rockchip/rk3588-orangepi-5-ultra.dts  |   17 +
 arch/arm64/boot/dts/rockchip/rk3588-rock-5-itx.dts |   30 +
 .../boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi   |   99 +-
 arch/arm64/boot/dts/rockchip/rk3588-rock-5t.dts    |   18 +
 .../boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts  |   13 +-
 .../boot/dts/rockchip/rk3588s-armsom-sige7s.dts    |   16 +
 .../boot/dts/rockchip/rk3588s-gameforce-ace.dts    |   94 +-
 .../boot/dts/rockchip/rk3588s-indiedroid-nova.dts  |   48 +-
 .../arm64/boot/dts/rockchip/rk3588s-lubancat-4.dts |  207 +-
 .../arm64/boot/dts/rockchip/rk3588s-nanopi-m6.dtsi |   14 +-
 .../boot/dts/rockchip/rk3588s-nanopi-m6v2.dts      |   92 +
 .../arm64/boot/dts/rockchip/rk3588s-nanopi-r6.dtsi |   14 +
 .../arm64/boot/dts/rockchip/rk3588s-nanopi-r6c.dts |   20 +
 arch/arm64/boot/dts/rockchip/rk3588s-nanopi.dtsi   |   55 +-
 .../boot/dts/rockchip/rk3588s-orangepi-5-5b.dtsi   |  123 +-
 .../boot/dts/rockchip/rk3588s-orangepi-5-pro.dts   |   21 +-
 .../boot/dts/rockchip/rk3588s-orangepi-5.dtsi      |   33 +-
 .../boot/dts/rockchip/rk3588s-orangepi-5b.dts      |   88 +
 .../boot/dts/rockchip/rk3588s-quarkpi-ca2.dts      | 1230 ++++
 arch/arm64/boot/dts/sprd/sc2731.dtsi               |    1 +
 arch/arm64/boot/dts/st/stm32mp211.dtsi             |   97 +-
 arch/arm64/boot/dts/st/stm32mp231.dtsi             |  152 +-
 arch/arm64/boot/dts/st/stm32mp233.dtsi             |    1 +
 arch/arm64/boot/dts/st/stm32mp235f-dk.dts          |   15 +-
 arch/arm64/boot/dts/st/stm32mp23xx-dhcos-som.dtsi  |   70 +-
 arch/arm64/boot/dts/st/stm32mp25-pinctrl.dtsi      |   58 -
 arch/arm64/boot/dts/st/stm32mp251.dtsi             |  240 +-
 arch/arm64/boot/dts/st/stm32mp253.dtsi             |    1 +
 .../boot/dts/st/stm32mp257-engicam-microgea.dtsi   |   12 +
 .../dts/st/stm32mp257d-engicam-microgea-rmm.dts    |   17 +
 arch/arm64/boot/dts/st/stm32mp257f-dk.dts          |   21 +-
 arch/arm64/boot/dts/st/stm32mp257f-ev1.dts         |   58 +-
 arch/arm64/boot/dts/st/stm32mp25xx-dhcos-som.dtsi  |   47 +
 arch/arm64/boot/dts/st/stm32mp2xxx-dhcos-som.dtsi  |   47 +-
 arch/arm64/boot/dts/ti/Makefile                    |   89 +
 arch/arm64/boot/dts/ti/k3-am62-verdin.dtsi         |    1 +
 arch/arm64/boot/dts/ti/k3-am625-beagleplay.dts     |    1 +
 arch/arm64/boot/dts/ti/k3-am625-sk-common.dtsi     |   94 +
 .../dts/ti/k3-am625-verdin-rpi-display-2-5in.dtso  |   17 +
 .../dts/ti/k3-am625-verdin-rpi-display-2-7in.dtso  |   90 +-
 .../boot/dts/ti/k3-am625-verdin-rpi-display-2.dtsi |   97 +
 arch/arm64/boot/dts/ti/k3-am62l-main.dtsi          |   65 +
 arch/arm64/boot/dts/ti/k3-am62l3-evm.dts           |   98 +
 .../boot/dts/ti/k3-am62p-j722s-common-main.dtsi    |    6 +-
 arch/arm64/boot/dts/ti/k3-am62p-phycore-som.dtsi   |  378 ++
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi        |    1 +
 arch/arm64/boot/dts/ti/k3-am62p-wakeup.dtsi        |   25 +
 arch/arm64/boot/dts/ti/k3-am62p.dtsi               |    1 +
 arch/arm64/boot/dts/ti/k3-am62p5-phyboard-lynx.dts |  533 ++
 .../arm64/boot/dts/ti/k3-am62x-sk-csi2-imx219.dtso |    2 +
 .../boot/dts/ti/k3-am642-phyboard-electra-rdk.dts  |   14 +
 arch/arm64/boot/dts/ti/k3-am654-base-board.dts     |    1 +
 .../dts/ti/k3-am67a-beagley-ai-csi0-imx219.dtso    |    2 +
 .../dts/ti/k3-am67a-beagley-ai-csi1-imx219.dtso    |    2 +
 .../boot/dts/ti/k3-am68-sk-v3link-fusion.dtso      |  184 +
 arch/arm64/boot/dts/ti/k3-am69-aquila.dtsi         |    2 +
 arch/arm64/boot/dts/ti/k3-j721e-evm-fusion.dtso    |  172 +
 arch/arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso     |   83 +
 arch/arm64/boot/dts/ti/k3-j721e-main.dtsi          |   24 +-
 .../boot/dts/ti/k3-j721e-sk-csi2-dual-imx219.dtso  |    3 +
 .../boot/dts/ti/k3-j721e-sk-fpdlink-fusion.dtso    |  172 +
 arch/arm64/boot/dts/ti/k3-j721s2-evm-fusion.dtso   |  172 +
 arch/arm64/boot/dts/ti/k3-j721s2-evm-ub954.dtso    |   83 +
 arch/arm64/boot/dts/ti/k3-j721s2-main.dtsi         |   22 +-
 .../ti/k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtso  |    5 +
 .../boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso   |  178 +
 .../dts/ti/k3-j722s-evm-fpdlink-iv-fusion.dtso     |  275 +
 .../boot/dts/ti/k3-j722s-evm-v3link-fusion.dtso    |  197 +
 arch/arm64/boot/dts/ti/k3-j722s-main.dtsi          |   15 +-
 .../dts/ti/k3-j784s4-evm-fpdlink-iv-fusion.dtso    |  257 +
 .../boot/dts/ti/k3-j784s4-j742s2-main-common.dtsi  |   21 +-
 arch/arm64/boot/dts/ti/k3-v3link-imx219-0-0.dtso   |  128 +
 arch/arm64/boot/dts/xilinx/Makefile                |    2 +
 arch/arm64/boot/dts/xilinx/versal-net.dtsi         |   61 +-
 arch/arm64/boot/dts/xilinx/xlnx-versal-resets.h    |    2 +
 .../dts/xilinx/zynqmp-alinx-edgeboard-fz3a.dts     |  360 +
 arch/arm64/boot/dts/xilinx/zynqmp-clk-ccf.dtsi     |   13 +
 .../boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso      |    1 -
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso      |    2 -
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso      |    2 -
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso      |    1 -
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso      |    3 +-
 arch/arm64/boot/dts/xilinx/zynqmp-sm-k26-revA.dts  |    4 -
 .../boot/dts/xilinx/zynqmp-vhip6-evalboard.dts     |  300 +
 arch/arm64/boot/dts/xilinx/zynqmp-zcu102-revA.dts  |    1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu102-revB.dts  |    1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu104-revA.dts  |    1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu104-revC.dts  |    1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu106-revA.dts  |    1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu111-revA.dts  |    1 -
 arch/arm64/boot/dts/xilinx/zynqmp.dtsi             |    1 -
 arch/arm64/configs/defconfig                       |    2 +
 arch/riscv/Kconfig.socs                            |   12 +
 arch/riscv/boot/dts/Makefile                       |    3 +
 arch/riscv/boot/dts/anlogic/dr1v90-mlkpai-fs01.dts |    4 +
 arch/riscv/boot/dts/anlogic/dr1v90.dtsi            |   28 +-
 .../riscv/boot/dts/microchip/mpfs-beaglev-fire.dts |    7 +-
 arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi    |   20 +
 arch/riscv/boot/dts/microchip/mpfs-sev-kit.dts     |   31 +-
 .../boot/dts/microchip/pic64gx-curiosity-kit.dts   |    6 +-
 arch/riscv/boot/dts/mips/Makefile                  |    2 +
 arch/riscv/boot/dts/mips/p8700-boston.dts          |  141 +
 arch/riscv/boot/dts/mips/p8700.dtsi                |   82 +
 arch/riscv/boot/dts/openhwgroup/Makefile           |    2 +
 .../riscv/boot/dts/openhwgroup/cv32a6-genesys2.dts |   30 +
 .../riscv/boot/dts/openhwgroup/cv64a6-genesys2.dts |   32 +
 arch/riscv/boot/dts/openhwgroup/cva6-genesys2.dtsi |  134 +
 arch/riscv/boot/dts/sifive/fu740-c000.dtsi         |   11 +
 arch/riscv/boot/dts/sophgo/Makefile                |    6 +-
 ...2002-milkv-duo256m-eth.dtso =3D> cv18xx-eth.dtso} |    3 +-
 arch/riscv/boot/dts/sophgo/sg2042-evb-v1.dts       |   21 +
 arch/riscv/boot/dts/sophgo/sg2042-evb-v2.dts       |   21 +
 .../boot/dts/sophgo/sg2044-sophgo-srd3-10.dts      |    2 +-
 arch/riscv/boot/dts/spacemit/Makefile              |    2 +
 arch/riscv/boot/dts/spacemit/k1-bananapi-cm6.dtsi  |    7 +-
 arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts    |  123 +-
 arch/riscv/boot/dts/spacemit/k1-milkv-jupiter.dts  |    6 +
 arch/riscv/boot/dts/spacemit/k1-musepi-pro.dts     |    6 +
 arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts   |    7 +-
 arch/riscv/boot/dts/spacemit/k1-orangepi-rv2.dts   |    8 +-
 arch/riscv/boot/dts/spacemit/k1.dtsi               |   41 +-
 .../riscv/boot/dts/spacemit/k3-bs01dcma-rv2768.dts |   19 +
 arch/riscv/boot/dts/spacemit/k3-bs01dcma.dtsi      |  264 +
 arch/riscv/boot/dts/spacemit/k3-com260-ifx.dts     |   19 +-
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts      |   44 +
 arch/riscv/boot/dts/spacemit/k3-com260.dtsi        |   25 +-
 .../dts/spacemit/k3-deepcomputing-fml13v05.dts     |  242 +-
 arch/riscv/boot/dts/spacemit/k3-pico-itx.dts       |   10 +-
 arch/riscv/boot/dts/tenstorrent/Makefile           |    1 +
 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts   |   29 +
 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi  |  467 ++
 arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts |  119 +-
 .../boot/dts/thead/th1520-lichee-module-4a.dtsi    |   56 +-
 arch/riscv/boot/dts/thead/th1520-lichee-pi-4a.dts  |   90 +-
 arch/riscv/boot/dts/thead/th1520.dtsi              |  127 +-
 arch/riscv/boot/dts/ultrarisc/Makefile             |    3 +
 .../dts/ultrarisc/dp1000-milkv-titan-pinctrl.dtsi  |  108 +
 .../boot/dts/ultrarisc/dp1000-milkv-titan.dts      |  201 +
 arch/riscv/boot/dts/ultrarisc/dp1000-pinctrl.h     |   63 +
 .../ultrarisc/dp1000-shenrongda-m0-pinctrl.dtsi    |   79 +
 .../boot/dts/ultrarisc/dp1000-shenrongda-m0.dts    |  113 +
 arch/riscv/boot/dts/ultrarisc/dp1000.dtsi          |  865 +++
 arch/riscv/configs/defconfig                       |    1 +
 .../dt-bindings/clock/allwinner,sun60i-a733-ccu.h  |  291 +
 .../clock/allwinner,sun60i-a733-r-ccu.h            |   38 +
 include/dt-bindings/clock/nvidia,tegra238.h        |  279 +
 include/dt-bindings/clock/renesas,r8a78000-cpg.h   |  322 +
 include/dt-bindings/clock/rockchip,rk3576-cru.h    |    6 +
 include/dt-bindings/clock/rockchip,rk3588-cru.h    |    4 +
 include/dt-bindings/clock/thead,th1520-clk-ap.h    |   10 +
 include/dt-bindings/firmware/qcom,scm.h            |    2 +-
 .../dt-bindings/reset/allwinner,sun60i-a733-ccu.h  |  129 +
 .../reset/allwinner,sun60i-a733-r-ccu.h            |   23 +
 1244 files changed, 101908 insertions(+), 15804 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/arm/omap/l3-noc.txt
 create mode 100644 Documentation/devicetree/bindings/bus/ti,omap-l3-noc=
.yaml
 create mode 100644 Documentation/devicetree/bindings/bus/ti,omap3-l3-sm=
x.yaml
 create mode 100644 Documentation/devicetree/bindings/clock/allwinner,su=
n60i-a733-ccu.yaml
 create mode 100644 Documentation/devicetree/bindings/hwmon/national,lm7=
7.yaml
 create mode 100644 Documentation/devicetree/bindings/mfd/marvell,ap806-=
cp110-system-controller.yaml
 create mode 100644 Documentation/devicetree/bindings/riscv/mips.yaml
 create mode 100644 Documentation/devicetree/bindings/riscv/openhwgroup.=
yaml
 create mode 100644 Documentation/devicetree/bindings/riscv/ultrarisc.ya=
ml
 create mode 100644 arch/arm/boot/dts/allwinner/sunxi-orangepi-zero-plus=
2.dtsi
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-x470d4u-d=
ata64.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-x470d4u.d=
ts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura=
2.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-nvidia-vr-c2-bmc=
.dts
 create mode 100644 arch/arm/boot/dts/intel/socfpga/socfpga_cyclone5_dra=
eger_m48.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx-hdmi.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-colibri-tdx-panel-c=
ap-touch-7inch-parallel-touch-adapter.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-colibri-tdx-panel-c=
ap-touch-7inch-parallel.dtso
 rename arch/arm/boot/dts/nxp/imx/{imx7d-colibri-emmc-panel-res-touch-7i=
nch-parallel.dtso =3D> imx6dl-colibri-tdx-panel-res-touch-7inch-parallel=
.dtso} (85%)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-colibri-vga.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-draeger-m48.dts
 delete mode 100644 arch/arm/boot/dts/nxp/imx/imx6dl-kontron-samx6i.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-eval-v1.2-nau=
8822-btl.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640-24mhz.=
dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-ov5640.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-tdx-panel-cap=
-touch-10inch-lvds-v1.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-tdx-panel-cap=
-touch-7inch-parallel.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-apalis-tdx-panel-res=
-touch-7inch-parallel.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-draeger-m48.dts
 delete mode 100644 arch/arm/boot/dts/nxp/imx/imx6q-kontron-samx6i.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6qdl-draeger-m48.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-tdx-p=
anel-cap-touch-7inch-parallel-touch-adapter.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-tdx-p=
anel-cap-touch-7inch-parallel.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-tdx-p=
anel-res-touch-7inch-parallel.dtso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-colibri-emmc-vga.d=
tso
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-tdx-p=
anel-cap-touch-7inch-parallel.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-tdx-p=
anel-res-touch-7inch-parallel.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-vga.d=
tsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-bsh-smm-m2-common.=
dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-bsh-smm-m2b.dts
 rename arch/arm/boot/dts/nxp/imx/{imx7d-colibri-emmc-panel-cap-touch-7i=
nch-parallel-touch-adapter.dtso =3D> imx7d-colibri-emmc-tdx-panel-cap-to=
uch-7inch-parallel-touch-adapter.dtso} (90%)
 rename arch/arm/boot/dts/nxp/imx/{imx7d-colibri-emmc-panel-cap-touch-7i=
nch-parallel.dtso =3D> imx7d-colibri-emmc-tdx-panel-cap-touch-7inch-para=
llel.dtso} (86%)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-tdx-pan=
el-res-touch-7inch-parallel.dtso
 create mode 100644 arch/arm/boot/dts/qcom/qcom-kuno-idp.dts
 create mode 100644 arch/arm/boot/dts/qcom/qcom-kuno.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra-plus.=
dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-pinctrl.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506b-luckfox-lyra-ultr=
a.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506b-luckfox-lyra-zero=
-w.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506b-luckfox-lyra.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506j-armsom-forge1.dts
 create mode 100644 arch/arm/boot/dts/samsung/exynos4412-odroidu2.dts
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-boneblack-ite-hdmi.=
dtsi
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-boneblack-revd.dts
 create mode 100644 arch/arm/boot/dts/ti/omap/dm816x-pinctrl.h
 create mode 100644 arch/arm/boot/dts/xilinx/zynq-alinx-ac7z020.dtsi
 create mode 100644 arch/arm/boot/dts/xilinx/zynq-alinx-ax7z020b.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-l=
ts.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun50i-h616-gpu-opp.dt=
si
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.=
dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.=
dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.=
dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex.dtsi (99%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex3_socdk.dt=
s (100%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex5.dtsi (86=
%)
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex5_de25_nano=
.dts
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex5_socdk.dts
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex5_socdk_01=
3b.dts (100%)
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_deb=
ug.dts
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex5_socdk_emm=
c.dts
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex5_socdk_mo=
dular.dts (100%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex5_socdk_na=
nd.dts (77%)
 rename arch/arm64/boot/dts/{intel/socfpga_agilex5_socdk.dts =3D> altera=
/socfpga_agilex5_socdk_tsn_cfg2.dts} (73%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex72.dtsi (1=
00%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex72_socdk.d=
ts (100%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex7m_socdk.d=
ts (100%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex_n6000.dts=
 (100%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex_socdk.dts=
 (100%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex_socdk_emm=
c.dts (100%)
 create mode 100644 arch/arm64/boot/dts/altera/socfpga_agilex_socdk_mult=
iqspi.dts
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_agilex_socdk_nan=
d.dts (100%)
 rename arch/arm64/boot/dts/{intel =3D> altera}/socfpga_n5x_socdk.dts (1=
00%)
 create mode 100644 arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-khadas=
-vim-5.dts
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-=
mibox4.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6031-nvme.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t6040-j614s.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6040-j616s.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6040-j773s.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6040.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t6041-j575c.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6041-j614c.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6041-j616c.dts
 create mode 100644 arch/arm64/boot/dts/apple/t6041-pmgr.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t6041.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t604x-j575-j773.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t604x-j614-j616.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t8142-j704.dts
 create mode 100644 arch/arm64/boot/dts/apple/t8142-j813.dts
 create mode 100644 arch/arm64/boot/dts/apple/t8142-j815.dts
 create mode 100644 arch/arm64/boot/dts/apple/t8142-jxxx.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t8142-pmgr.dtsi
 create mode 100644 arch/arm64/boot/dts/apple/t8142.dtsi
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-a=
rcher-ax6000-v1.dts
 create mode 100644 arch/arm64/boot/dts/exynos/exynos7885-a20e.dts
 create mode 100644 arch/arm64/boot/dts/exynos/exynos7885-gta3xllte.dts
 create mode 100644 arch/arm64/boot/dts/exynos/exynos8895-greatlte.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/fsl-ls208xa-qds-sd1-2a=
-sfp+.dtso
 rename arch/arm64/boot/dts/freescale/{imx8mm-verdin-dev-nau8822-btl.dts=
o =3D> imx-tdx-nau8822-btl.dtso} (63%)
 create mode 100644 arch/arm64/boot/dts/freescale/imx-tdx-uart-mcu.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mm-cbase.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mm-var-common-m4.d=
tsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mm-var-dart-sonata=
-m4.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mm-var-som-symphon=
y-m4.dtso
 rename arch/arm64/boot/dts/freescale/{imx8mm-verdin-dsi-to-lvds-panel-c=
ap-touch-10inch.dtso =3D> imx8mm-verdin-dsi-to-lvds-tdx-panel-cap-touch-=
10inch-v1.dtso} (100%)
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mm-verdin-dsi-to-l=
vds-tdx-panel-cap-touch-10inch-v2.dtso
 rename arch/arm64/boot/dts/freescale/{imx8mm-verdin-panel-cap-touch-10i=
nch-dsi.dtso =3D> imx8mm-verdin-tdx-panel-cap-touch-10inch-dsi.dtso} (10=
0%)
 rename arch/arm64/boot/dts/freescale/{imx8mm-verdin-panel-cap-touch-7in=
ch-dsi.dtso =3D> imx8mm-verdin-tdx-panel-cap-touch-7inch-dsi.dtso} (100%)
 delete mode 100644 arch/arm64/boot/dts/freescale/imx8mm-verdin-uart4-mc=
u.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-frdm-eqos-ptp.d=
tso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-cto=
uch2-overlay-am-1280800w8tzqw-t00h.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-cto=
uch2.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-fe-=
ctouch2.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-fe.=
dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc-a=
dapter-tdx-panel-cap-touch-10inch-dsi.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc-a=
dapter-tdx-panel-cap-touch-7inch-dsi.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc-d=
si-to-hdmi.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc-t=
dx-panel-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc-t=
dx-panel-cap-touch-10inch-lvds-v2.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-common-m7.d=
tsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-dart-sonata=
-m7.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-smarc-echo-=
m7.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-smarc-echo.=
dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-smarc.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-som-symphon=
y-m7.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezz=
anine-tdx-panel-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezz=
anine-tdx-panel-cap-touch-10inch-lvds-v2.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-dsi-to-l=
vds-tdx-panel-cap-touch-10inch-v1.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-dsi-to-l=
vds-tdx-panel-cap-touch-10inch-v2.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-pane=
l-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-pane=
l-cap-touch-10inch-lvds-v2.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-charge-control-y=
.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-var-common-m33.d=
tsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-=
m33.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-var-som-symphony=
-m33.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx937-frdm.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx937.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-aquila-lotus.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-data-modul-edm-s=
bc.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec.dtsi
 delete mode 100644 arch/arm64/boot/dts/freescale/imx95-libra-rdk-fpsc.d=
ts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-s=
om-temperature.dtso
 rename arch/arm64/boot/dts/freescale/{imx95-phycore-fpsc.dtsi =3D> imx9=
5-phyflex-fpsc-g-som.dtsi} (73%)
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rd=
k-bluetooth-88w8987.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rd=
k.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-var-common-m7.dt=
si
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-var-dart-sonata-=
m7.dtso
 create mode 100644 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts
 create mode 100644 arch/arm64/boot/dts/qcom/agatti-el2.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/eliza-cqs-evk-emmc.dts
 create mode 100644 arch/arm64/boot/dts/qcom/eliza-cqs-evk-ufs.dts
 delete mode 100644 arch/arm64/boot/dts/qcom/eliza-cqs-evk.dts
 create mode 100644 arch/arm64/boot/dts/qcom/eliza-cqs-som-emmc.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/eliza-cqs-som-ufs.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/eliza-nothing-froggerpro.dts
 create mode 100644 arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
 create mode 100644 arch/arm64/boot/dts/qcom/glymur-cob.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg=
0xxx.dts
 create mode 100644 arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/glymur-sip-crd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/glymur-sip.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/hamoa-iot-evk-edp.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/hamoa-som-6820.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts
 create mode 100644 arch/arm64/boot/dts/qcom/ipq5018-ubnt-u6-enterprise.=
dts
 create mode 100644 arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5=
.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.d=
ts
 create mode 100644 arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-comm=
on.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.=
dts
 create mode 100644 arch/arm64/boot/dts/qcom/kalambo-crd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/kalambo.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/kodiak-el2.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-sa8255p-ride.dts
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-qcb.dts
 create mode 100644 arch/arm64/boot/dts/qcom/maili-ipcc.h
 create mode 100644 arch/arm64/boot/dts/qcom/maili-mtp.dts
 create mode 100644 arch/arm64/boot/dts/qcom/maili.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/monaco-arduino-monza-wavesh=
are-8-dsi-touch-a.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/nord-ipcc.h
 create mode 100644 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
 create mode 100644 arch/arm64/boot/dts/qcom/pmau0102-nord.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/pmg1110.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/pmh0104-maili.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/pmm8650au-nord.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/purwa-iot-evk-edp.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/sc7280-samsung-galaxy-book2=
-go.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sdm845-hdk-display-card.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/sdm845-hdk.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
 delete mode 100644 arch/arm64/boot/dts/qcom/sm7325-motorola-dubai.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm8350-hdk-display-card.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1-el2-pas.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/x1e78100-acer-sfa14-11.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-asus-vivobook-16-x=
1607qa.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-lenovo-ideapad-sli=
m5x-lcd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-lenovo-ideapad-sli=
m5x-oled.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-lenovo-ideapad-sli=
m5x.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/r8a779f0-spider-pcie0-ep=
.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-a=
dv7535.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-lvds-=
ite6263.dtso
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus=
.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3568-fet3568-c.dtsi
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3568-ok3568-c-fit-pci=
e-sata.dtso
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3568-ok3568-c.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3576-recomputer-devki=
t.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3576-vicharak-axon-li=
te.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-axelera-embedded=
-111c.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-plus.d=
ts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588s-armsom-sige7s.d=
ts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588s-nanopi-m6v2.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588s-quarkpi-ca2.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-verdin-rpi-display-2=
-5in.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-verdin-rpi-display-2=
.dtsi
 create mode 100644 arch/arm64/boot/dts/ti/k3-am62p-phycore-som.dtsi
 create mode 100644 arch/arm64/boot/dts/ti/k3-am62p-wakeup.dtsi
 create mode 100644 arch/arm64/boot/dts/ti/k3-am62p5-phyboard-lynx.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am68-sk-v3link-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-evm-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-evm-ub954.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721e-sk-fpdlink-fusion.dt=
so
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721s2-evm-fusion.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j721s2-evm-ub954.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.d=
tso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-iv-fusio=
n.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-j722s-evm-v3link-fusion.dt=
so
 create mode 100644 arch/arm64/boot/dts/ti/k3-j784s4-evm-fpdlink-iv-fusi=
on.dtso
 create mode 100644 arch/arm64/boot/dts/ti/k3-v3link-imx219-0-0.dtso
 create mode 100644 arch/arm64/boot/dts/xilinx/zynqmp-alinx-edgeboard-fz=
3a.dts
 create mode 100644 arch/arm64/boot/dts/xilinx/zynqmp-vhip6-evalboard.dts
 create mode 100644 arch/riscv/boot/dts/mips/Makefile
 create mode 100644 arch/riscv/boot/dts/mips/p8700-boston.dts
 create mode 100644 arch/riscv/boot/dts/mips/p8700.dtsi
 create mode 100644 arch/riscv/boot/dts/openhwgroup/Makefile
 create mode 100644 arch/riscv/boot/dts/openhwgroup/cv32a6-genesys2.dts
 create mode 100644 arch/riscv/boot/dts/openhwgroup/cv64a6-genesys2.dts
 create mode 100644 arch/riscv/boot/dts/openhwgroup/cva6-genesys2.dtsi
 rename arch/riscv/boot/dts/sophgo/{sg2002-milkv-duo256m-eth.dtso =3D> c=
v18xx-eth.dtso} (66%)
 create mode 100644 arch/riscv/boot/dts/spacemit/k3-bs01dcma-rv2768.dts
 create mode 100644 arch/riscv/boot/dts/spacemit/k3-bs01dcma.dtsi
 create mode 100644 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
 create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts
 create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi
 create mode 100644 arch/riscv/boot/dts/ultrarisc/Makefile
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-milkv-titan-pin=
ctrl.dtsi
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-milkv-titan.dts
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-pinctrl.h
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-shenrongda-m0-p=
inctrl.dtsi
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000-shenrongda-m0.d=
ts
 create mode 100644 arch/riscv/boot/dts/ultrarisc/dp1000.dtsi
 create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h
 create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-r-cc=
u.h
 create mode 100644 include/dt-bindings/clock/nvidia,tegra238.h
 create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-ccu.h
 create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-r-cc=
u.h
