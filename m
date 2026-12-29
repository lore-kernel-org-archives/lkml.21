Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587485;
	b=rKJXGns6XxrxP8ak9kmKOs0ejqLn6dibSyNiUYHQcxd0TbZou511VWXCKaU/uk7TJyBx
	 cL9I2EbTVn3wZ88xM/mt58v1btJqpg9on29yb8GdQolOXWWf9MjpxrdajFC4x+mc5tjEr
	 AEDZeAZ5brzGzO2bBEFymXl8+BRvyx8zFlYQzm7W4lCrauvHRE4tTD0QqYukKwtThsEjK
	 zbcbUgf53+QgFhyouKOYuGCg7TDutpXsJmRY3E9bb5bXoJocpWdwE3h8nDXGwIa3cC+tP
	 gLxBT0EC3iqTcWXOtZK6M/KezQQeri5YauKfNq3HcWI0gKOyW4HNmMNJZAHw+PuMSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=t83O9gRtHTTrX5d4+oDfbc4nD7IT57/OhSl3Ngh8ack=;
	b=nw7DQpJIdKLYZoQrRK1knZNktp0lcQ062JjXZ06VDnb9yHprC4idRKfAVyhRa6WdrM8D
	 S1PLcN5Z/GqUQ+FECZHQjOHE3SW3pc7JxPLt0WbWNy/7rHG78bSAf6VWsKFsCFN06HRS1
	 G2zbSvz4geH2+mvlJauUzYfylVU8w+dvjRjh/xsSmc+XA5kyJ/y2a2FiHM+uNwujuha/T
	 y0dpBywhJjRVWZNE0KRvFZYK/jxBLpV9J5uxYowEokATWl94EvCWLj9WQddrlMCF1Gp1T
	 58mEhzgHkbPMC5VyAff2t1YUiQTCc3MpbqSqVd0KqwUiwySnVOx5uHuJiI9cqiQ0tUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZApibuGb;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C383606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C383606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZApibuGb
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3be058bbc73so45663891fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587483; x=1799192283; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t83O9gRtHTTrX5d4+oDfbc4nD7IT57/OhSl3Ngh8ack=;
        b=ZApibuGbYVwhkbJ1C6ldISjJlNKq/nhqX1pF83Apr1Fbud85UlbH8UadQDyyQhRqK3
         8OAUjPhTDHQUok7MeyNW9L1kCrAm7xixbuzHhu86jswaPiDWyGbwUvf04CF7eOfVXtPL
         esT/m6t/Vk2t9FHMZz8SiCzmABPbq+jUcpMlRBXcRk9ZF2E2v18JY5SUOmf9pSTd9UvD
         EwQ7n6eRbg2QLplNS73RTfBtIrlEDKFs6raRLYzJReoN1TiPPWiTGKHO33oHuCETv7u7
         MxN2Mpz1n1KZMCBOTCnUeBXHMaCKeXWhWBfLhg6A1tmmY6+OHoZwAfDSMiAaj1qZY3c1
         TQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587483; x=1799192283;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t83O9gRtHTTrX5d4+oDfbc4nD7IT57/OhSl3Ngh8ack=;
        b=n6GJ4n5RCWn9Jx6BkwiEaZl+YVeSSCqGfyhVqrwudcw05c8RFqep1pzeQclvS8OUDc
         g4kn1MDtOM8+1yY0L9CpzoVKNEBx4Blw96H1p1sBMyd4v6ESiBFDSA9YLIAmfurNDWr6
         Vv+sUkJ0w7kL62fump8RQju2THko4DuJBjE1on75ggaFQSUXTLcV5gotR6E9wmj8H/f1
         sMlhLDTRJGPaarne8AFIdNj5U0fabM7sHhod4154FhXI1eBIB0IbQdJbvN9esliUrIWq
         oGV2hZB/UiISvX2Cq1atfwxTWdC+/6p11VfK1Hj/OxQhlj5ghgjDNsGOxeKO/Ac/TGrQ
         ZJEQ==
X-Forwarded-Encrypted: i=1; AL+hErGc7Zl5Wl4MHFFu0Zh7TzU777zy1t4dKh/jdHnBPsTMqYvRX5/zWYa3674q+mFXxxLYhNsqdsGGyngvxCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZLVl4KfNN7/DqwMDJdq6PX6EfxnzS1AYeiqy592PsUiUSymO2
	9GsqE+LzFAhva8miUEPqwPjGoVDl5/+EsVcxlGiGl/m/EY16i03vygY=
X-Gm-Gg: AZFdTZcHD/eH16dTB6870PyP20/ZRAZJ1/mXdWUgz5lm5wPO8+RLQnJ6UBmij22v5AA
	jSEJtE3WMU9b8huJdwdnmCvCysg8WYdbnvxIRX7Z/MzLDJMszsuIRCkKBQv0B6mwRoEzhO9ekim
	CaH7ss30VLQF6bgz6vsTNv0d/HYxYBvLtvfo8cKOGyOTfvh1w5v0ct1jDdLm3UZLmIuxRMCMXmA
	BwbqLV6ZRNKLhVKG8NyPo4J3ahTVxZsevcjmfRk2VolhlGBbOZujMEpH5/SJgNMbU0K9BfAJ0Q1
	EZJoemTvA4Q4RVc4iI/GpytBIgaziRefG+lCBWUk2wesaL+/XjrrXn1IeDZjOwi8EHB948vmdnv
	kYEfDeUPvPqVibdeIMRyoc6bnsvgjXHzSuJuQqk5owXHbf4j2PI8TSwjhpENnLN2GU2Nq3tQRUx
	08Wzbpj5FLqFCFaX0Yuo2bHnSGqelcmAmstfWEoE5iTRjS93kRIUqy4AJo6T42jSsgI0f2pJp2k
	onNYxUoTnxEth9OOpaK2VNi3bnT9xaS1+JT2YZdZjmjLI+I0oE6Msr4TNL/fsVQOPAs/Wk066DQ
	uKaV+K8gP+ZRctG7VC3kR5l/6FTXhHtUMC5GpTLG9nqTGtz+zRIm2Q==
X-Received: by 2002:a05:651c:a187:b0:3b0:29f7:f93a with SMTP id 38308e7fff4ca-3c253589916mr68871091fa.5.1798587482444;
        Tue, 29 Dec 2026 15:38:02 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c1e531bf5dsm54758591fa.4.2026.12.29.15.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:38:00 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Subject: [PATCH v4 0/2] arm64: dts: qcom: Add Samsung Galaxy M52 5G
Date: Wed, 30 Dec 2026 01:36:59 +0200
Message-Id: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23MTQ6DIBCG4asY1qWBAQx01Xs0XSg/SlK1BUNsj
 Hcvuilpuvwm87wrijZ4G9GlWlGwyUc/jXnwU4V034ydxd7kjYBATSnheBCwvLCZIwbJtCVOt5o
 rlP+fwTq/HK3bPe/ex3kK7yOd6H79V0kUE9xSJR0BRcG5azc0/nHW04D2SoJCUlpKyJLUDKTiR
 EgJv5J9JYAoJctSNMZYpVXNJC/ltm0fr/SyRxYBAAA=
X-Change-ID: 20261104-m52xq-dts-283ce0fcbc49
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: Asdlerto Korry <korryasdlerto@gmail.com>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

This series adds initial support for the Samsung Galaxy M52 5G
(SM-M526B, codename m52xq), a smartphone based on the Qualcomm SM7325
SoC.

v1 was tested on next-20261030 with only this series applied: the
device boots to a postmarketOS userspace from UFS. ADSP, MPSS and WPSS
come up, WiFi connects, Venus probes, the microSD card is detected and
readable, and USB peripheral mode works in both plug orientations. The
kernel log shows no errors from the nodes described here. NFC,
IPA mobile data and the GPU were tested with the same nodes on a 7.1
kernel.

v4 was tested on a 7.1 kernel with the DTB from this series: the device
boots to an Ubuntu userspace from the microSD card, the WCN6750 PMU
probes, Bluetooth loads its firmware and finds nearby devices, also
after it is switched off and on again, and WiFi connects on 5 GHz.
v4 was not booted on linux-next.

Not included yet: the display panel, touchscreen, cameras, audio, the
fuel gauge/charger and the USB Type-C controller (SM5714). The
bootloader framebuffer is described with simple-framebuffer. It probes,
but the picture has heavy artifacts, this was already the case with v1.

Notes:
* The stock ABL picks the DTB by qcom,msm-id/qcom,board-id. These
  properties are left out as required for new SM7325 boards, so users
  add them when packaging the boot image.
* The reserved memory map follows the stock device tree. The removed
  region is larger than on other SM7325 devices (0x5f00000). With the
  common size, the kernel livelocks when it touches the memory the
  hypervisor keeps.
* Several regulators need a fixed voltage or must stay always-on (UFS
  VCC on L7b, the ADSP-managed sensors on L12c). With the stock ranges
  Linux sets the minimum and UFS or the ADSP fail.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
Changes in v4:
- build the DTB with symbols (-@), ABL needs the arch_timer label to apply
  the Gunyah overlay (Sashiko)
- rename the vph-pwr-regulator node to regulator-vph-pwr (Sashiko)
- describe the WCN6750 PMU and feed Bluetooth from it instead of using the
  deprecated properties (Sashiko)
- Link to v3: https://lore.kernel.org/r/20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com

Changes in v3:
- drop the comments that only restate the properties (Konrad)
- reword the comment about the S1b/S7b/S8b voltages (Konrad)
- rename the ipa_gsi_mem label to ipa_fw_mem and drop the memory-region
  override in &ipa; 0x8b700000 stays reserved, as in the stock DT
  (Konrad)
- keep remoteproc_cdsp disabled instead of deleting it, the thermal zones
  in kodiak.dtsi reference it now
- drop the s3fwrn5 binding and driver patches, they went in through the
  NFC tree and are in linux-next
- collect the Acked-by from Krzysztof on patch 1
- rebase on next-20261221
- Link to v2: https://lore.kernel.org/r/20261111-m52xq-dts-v2-0-063289405882@gmail.com

Changes in v2:
- framebuffer: drop reg and unit address, memory-region is enough (Konrad)
- dt-bindings: nfc: samsung,s3fwrn5: add pvdd-supply; the s3fwrn5 driver
  enables it, so the NFC regulator is no longer always-on (Konrad)
- enable qupv3_id_0, it holds uart7 for Bluetooth (Sashiko)
- reserved memory: drop cdsp_mem/remoteproc_cdsp, the ADSP region covers
  them; replace the overlapping video region with camera_mem (Sashiko)
- Bluetooth: fix the vddrfa1p2/vddrfa2p2 supplies (Sashiko)
- NFC: edge-triggered interrupt (Sashiko)
- raise the minimum voltage of S1b/S7b/S8b to the stock levels, lower
  values starve the LDOs and the touchscreen loses touches
- Link to v1: https://lore.kernel.org/r/20261104-m52xq-dts-v1-0-b198f02912ff@gmail.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Kees Cook <kees@kernel.org>
To: Tony Luck <tony.luck@intel.com>
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: phone-devel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Asdlerto Korry (2):
      dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
      arm64: dts: qcom: sm7325: Add Samsung Galaxy M52 5G

 Documentation/devicetree/bindings/arm/qcom.yaml   |   1 +
 arch/arm64/boot/dts/qcom/Makefile                 |   3 +
 arch/arm64/boot/dts/qcom/sm7325-samsung-m52xq.dts | 889 ++++++++++++++++++++++
 3 files changed, 893 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261104-m52xq-dts-283ce0fcbc49

Best regards,
--  
Asdlerto Korry <korryasdlerto@gmail.com>

