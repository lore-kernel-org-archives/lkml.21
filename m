Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967115;
	b=DyfaihtFcu1z7nQMgh8+Fyk483yoFkEjdNXpMlDMTEFzEWH4YSmJOOGLTEzyYAApos89
	 gluG+ZOVjdneezZCh3GWmRaUTGYKOQB9h/kJ6YdhRobYfEBWr+Pw9e+kQST0t4+LUMw9c
	 Kk3goDIwQS9Vjjql+viBIOYLtfO9aTZCzQ7v8kakqtXKp0mT745DXG1ry6X8heTsxMIJ0
	 KfSk1XwcvKTorU1G1JE6Xcjo6E26dJDCCoT+qn/P3q9NCe+CE9W+cORKHOqHHMUYQ2zMm
	 PXjezJJ/AuIpA/vzfc1qf8UahMAQWuoQpDoOegPTNnxwn1WuYmtChWWqwS0wBNrLCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
	b=2z2IuwbfjHo5/l0kC6Pg4K1ouqphV+H5TpZTCng8nDLH+IfmaKqnTnpUMxeJsPA1FvnP
	 R0YMOWcb8aOO8I7puaV+qxzWTXCzZwQx1vZpgZHPOOh9i2JiJDXmF0QfJ5NcN/ZUmnzRV
	 H5n71CSRAtel6w91O7FREtGDp4oONVjEqBWIdp3cks2c0r/JF2wy30wQetOf67njKqn0A
	 uhQ+kMMX8q0ZEHg4O0V5uljbqsE+nWMCI77JweXKRsnuIUzl5CXQ7bspKl/vAXTfZj+dn
	 E5aJwSPZyn3SnNJHxng76RE/Oyj+xWhshVgBu9TTIMTcv3XW0aTKTCqTDPWcZDRkCjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI8thsZA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E859A606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E859A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI8thsZA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so679633f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967113; x=1798571913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
        b=ZI8thsZAl0KTIFxunDU6Ol2eDPjjtYb7qFG6tcqkRb4GgW+6Rr/i+21L5vVtQqWz3C
         ZGp+jHywU6IuWSnG6+apZI4ycl4tqISUXKQS2NxME0nNH4SSPk2q9LerPdVuAvMmcGEb
         mdMX/c2OrxMBCn4EADvg5NE47gT3IFqq6o8GJ9bpmbkBwFeXedz5e9h9scmFWYLxUrIM
         vHB3NvYNIgYAVvA9uFY5tAlNdz3EASqX9gsxMNubmdtx93TczQQB2Enp+R6t22dYsgP3
         55DNCMN+cPIYTkRBxDaZDIST8G+DaaDdurI8722r2iZGuwscsXgZm4RAB9xVdFzfJ2Kt
         h6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967113; x=1798571913;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lF4xsz509r21LNaqrmlyHVC5GIST+SlnBmYRE8GHlTE=;
        b=oMKRoNNEPx4Y67obtvNNbBiO2+PrxTn7QI0x6+4sro9YMuycNhZPaBXwiLPXujAn6t
         7EHbbY2335f3IxAjoUvZtxuPE0gT0jNAihi6xVPfirWtjP3ggWNQrSlJ5l/AJhWto9nM
         EmIcDAps/6luKQ/iRdzI41S0GewfLQA3SI9B01LdY34rKNB1O9zIR6Avhq6Q57rIEu5u
         fBxSw/sB58f26Ttm6l9pXQhVt6zM+rnRWc8hVXeYZmsuFs4yRjuBOu0DpcKpntdd9Tdj
         n9s2q2fWxMVGAAFDnrJymPGsrJCzzH4mwdn+ahh+zqYusANol6tFEuCFblMoR14AQg4U
         zUfw==
X-Forwarded-Encrypted: i=1; AL+hErFmhLFUGsPOvHi7renOtOngFcsaagASyrgxK6CGbHQIKQ4VVOwUMSseOPkT0q3tG99aRAN1PfosX/c9G0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMA/g8VZ3/1OYpaeZ1rB14phjtsEEZUsHdb3rO5C9IflWkpT2p
	iuHtf4vvU718gLWmdaGXuxLT2Q+OFpB0tkH1EuVUBbBo8VqM2e/pvCAZ
X-Gm-Gg: AZFdTZedqujYqjkipQFiszYzdDOirLAykAJjXoKOwJtT6yEkiBZsdH0AcXVsra9+83O
	WYqtwn7cZeq+t2Bt2bHSAN8jwDnkxl8V/Nb9XsGMufgIPmnGOcdJFl5skdhZfnI9Ymnn14Oe/sN
	O771oBRtgo80vMV1N5D57EJV80sx5flcvCI0w0Ofm7Y1A768+fhJOmlq70uFhRc/isdXa8ERObg
	PpD9WYO+PUJWEQ6XIO+OpzqAgn/QWA9PaDMlrO4u0iTbYUzmKJgE3ioEED9O7KROUPBSvEg1bPP
	fvcFPoLXT35GVb3ZUyvFxAIWAAliQ4q0UL9sBQiRRSGi8c5ND9LcrfDzxR0eAd151RzT8nEM/E9
	rmPp35EMzRp02EW/rkFMhbzI8yOqizyudiavXya4+CWvoTa/z3YuuwEf8Gv+LtPXuo5WSsxBEKY
	ls7X13C8Fo4eLmZRfLD+YTnJses9gZiEN561EhsZmP7pV5gNh1W3+JIoBIflQQZghWjdgd2JQpQ
	l7/yZlA3Pq434KfJIEozOOQunbS09oCz71CBFvmR8zgSxwiYTm8xi06ulpaJXH4/Rs8qe8/Uazp
	oct4tWJAOy6PBRowyHO9d9IbXninCeYLfhkfdYMlEkPhotN3rINRaidUVgyDwEaqZsTiK7LbVlz
	B8ghBYclF9UxVvQ/MdknJawVxggyWfpB/hHVfL7E6mYQ9EmImUfOmqhdOcbOasn1zQM1ntzFsd4
	9Jo4ZGXpR2GMIj065qNSpMyquvQ8INkAR6HF95g6rMv9CvV+nyQSVC
X-Received: by 2002:a5d:5d86:0:b0:4f1:3785:492a with SMTP id ffacd0b85a97d-4f13785497amr3847667f8f.51.1797967113066;
        Tue, 22 Dec 2026 11:18:33 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:32 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v2 0/6] Add APSS CPRv4 support for IPQ8074
Date: Tue, 22 Dec 2026 20:17:03 +0100
Message-ID: <20261222191825.1086039-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add APSS Core Power Reduction v4 (CPRv4) support for IPQ8074. Connect
cpufreq to the CPR power domain so each CPU OPP requests the appropriate
voltage corner. Use the SoC ID for AC and HK OPP selection, and use the
calibration fuses to set up the software closed loop.

Dmitry Baryshkov's parallel CPR series, provides also CPRv3, CPRh as well
as GPU support as well, those are not provided by this series.
https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com/

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models.

Changes in v2

- Fold IPQ8074 support into the initial CPRv4 driver patch.
- Use the vendor fuse adjustments, corner interpolation and TCSR CPR
  mode. Preserve the last closed-loop voltage for each corner.
- Move the fixed performance-level to fuse-corner mapping into the
  driver and use a standard CPR OPP table.
- Accept a dropped genpd vote at level 0. Release the CPU clock
  reference after reading the rate, and release the corner table on
  attach failure and last detach.
- Register a shared IRQ after controller setup, check ownership before
  waking the thread, and acknowledge on the originating thread. Fix
  probe unwind and guard debugfs reads before a corner is initialized.
- Match the new genpd attach callback and include the HK10 PMIC before
  introducing the CPR controller's supply reference.

v1
https://lore.kernel.org/all/20261201213534.343361-1-robimarko@gmail.com/

Used Codex to assist with the genpd, attachment and IRQ review fixes,
the fuse-corner mapping, and patch preparation.

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (5):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 ++
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |    2 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2268 +++++++++++++++++
 7 files changed, 2662 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

