Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650444;
	b=QkyxutRMLqX0O7w18lY7PsrfR/IpfJ+kSgcBfjTtuHpsBuRJQxwuJA2FM/c0DAMZWwKq
	 y1ltLjrXiiKl4jPuT6xbfFrZObr+BFicRKmIRgqb4FdXDQh07n+6mrASR2h7/gSr6YWQj
	 yu25yAejScnxBQnEDatbKnuBAvcfEz1y/ZQexdCk+jX3FRFUxMwj6LjPuUV/93HK+eWNE
	 96wyZ5n84TV6Ok5LI8uqerWxu7yt2bZxV8Lbjt4ExxHOj46vBmZbOMwz0nsWuAR7IHUMc
	 inH3ZVbIjOcoalTRyUz2Fj9VRkF+nTr55Iyvetarqle3LNLEORYGqKjqo09bN5oagqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ANdyjumWrVVogMLt1w5uT4UhrrgZfnT1UpUxSoLgJEY=;
	b=mzIhy2mivIipFVKVa64piCLcfzKCfIJMMxoUp5i+A+xW/3BsPfeTdl3zt8uiBEB7HMdv
	 3EYw8xSVZAglXu/atAte1G8LNiQXE0W5uKTBH5SlZMUtrWzgU1d0hLzIDLUJjz7Ksxm2Q
	 CVl2vS0t+PkBnRFvSQhjametcjV7pbaD8J0GGHaDI0MLQiO49SQfkJrYcJciSVI9t4cwI
	 25nFB2Yg22qJf6bZZZ7NIdaALPbzqWD2CzNinZRrIMzUEkjEXDQ5jwOWeV57qfIKrCXsJ
	 /+IwoO/sS2Q7jgmm2lp/xFRBv/h8lpRatMDXv+e07G2rcy7Gvka9s5ifjrsYAcoRTRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb7t5Ijh;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E848606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E848606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lb7t5Ijh
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ae5389c00so2032033eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650443; x=1797255243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANdyjumWrVVogMLt1w5uT4UhrrgZfnT1UpUxSoLgJEY=;
        b=Lb7t5IjhBl6+rxCts3/6G9Qx+tBXV7oJQIYO6gpVLfQGJeO36MPfuKWwwn6g2Or7A6
         245MgRThFqvvWZyTCeDl3AgfSIW71elPzRZfDgSmyp7hL4AnJm2O02l/hzkSVsWVLw9Z
         fRXYG/Hx8tuvWhQdxGfEPmpsqwboIax00KliWMYhiF3ONNsG1pCMhxW9Rei4V030oc7y
         HB0opGklO3KW9mzpEPa2fmOvpX+ThYkTecmqZcD993CExVT7zH+cEsdxRJHB+zjC84yN
         opp9cQwRFd3KniRwb7ls0hM604wqipf8FG0b/tDhPEXUUTXN+t9V1r8cmIoPeFNuQ+MP
         fcag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650443; x=1797255243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANdyjumWrVVogMLt1w5uT4UhrrgZfnT1UpUxSoLgJEY=;
        b=tlI1OoHlMHNAW26nhupyTz3eHd5tMt9k0Pd3PzyMA5AEIMwSaKuRdndREA+s9LX3VB
         96HEDnNFNFIKXB7NampMFb9+Pb+Df/kJ5xWn8r7ZCskaUdIWv4Jjo2JTh/QZa4LMjYG8
         HHCSv/fSPSiBIeLnsZVjuExVFyYF9wc0epKQmYbSXiESSdW1cDtz2u8nUZn1+Kv8uxl1
         9o6Yp06Y+ju9J8DCWYYR1OshBFIcJBzb1L0P5qZyCa3+k6Hy8tHHspXP5B6qgNewRrPW
         syMBPrm+7Ma/2X2Ky/1Y/CNgYgRmcg1PmbCKFjKqQO+nai8LjvXCphxOOALxoGzchmjU
         9d0w==
X-Forwarded-Encrypted: i=1; AL+hErG9C6HZFVPLVe3srwKLfNZVZdzPalUrSPMiNGNmHZKhfSxIB+SIRhSEYaw2OLupkDzrx1AwHXqaWT2rLuY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uyhR+2+J1uW7lyl0Exb55Kj539UUGTZPtQXwtUIoqEyuEozD7
	nyr0Ar7lECVU/vXRgnWBf9NHUv0nVAf1drX3rTL8tII5fYPTM5Y1Ri64
X-Gm-Gg: AZFdTZdEIDDOT/F7ay2dbwofQYB+SzSBFtRW3JJXmVqzh7sC6MJGCI2IaPRF9sV0w4F
	8ls9p/F4mdvvX/Pc8oeHZbQMvntGhvY2mYV9hCLHiUN8jiAIeSkwxY5vbrWWqxcC2RMcdsI2ND/
	9+up7tFJSzmxUeUHYhsRxiiRyYcEYQduonmQndw+zMUNlkeQg1NQZqtcazQ07XuvyFw6BHw3DjL
	Wi9WhQv+8LANnLq1rJghKDr6Ayuzo5kjR283DaXIFyEuHNV5PGlCpPs6f/4u9iWr8w6fbEUe5vb
	CUiNFNGtQMCYIPP9P8WqPsME6mDczs4J/Q8TmfU2PiAWycJMI3ZZtmmh1kj/e6/h1udQeUGd7OS
	VBgOzGg+tylTkBKOMuTqYrf9dGur8CmN/NO0QoRmKkQyBPjYHiojkduw2tMOLlNzlkwGS7qNdk7
	GOQIu7npMMyiutppK/FjYv6uU1nvOFiX6/HkpAJ56NPOgQGsHNHGyMgOgN1KFYaE3/5WayBZQcY
	YQs73CgHh2EX0fQw1Sss2s5gzi9KqpaCmq3KrkOZh8lpB8NMhs0BKYIJ1M6RQrcZfA0zqM37JTc
	VnjDyK6EuAoYEeguFOIqwwyF457eMUkGDZh5nV1N1HyqkY4E
X-Received: by 2002:a05:6820:c7d0:b0:71b:e476:fcef with SMTP id 006d021491bc7-71bf208b252mr6090403eaf.47.1796650443206;
        Mon, 07 Dec 2026 05:34:03 -0800 (PST)
Received: from jeffmr (63-152-9-78.cdrr.qwest.net. [63.152.9.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0644asm9534828eaf.1.2026.12.07.05.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:34:01 -0800 (PST)
From: Jeff Roach <jeff.roach0@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
Date: Mon,  7 Dec 2026 07:33:39 -0600
Message-ID: <20261207133341.6866-1-jeff.roach0@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This adds a device tree for the HP OmniBook X 16-cp1 (board 8F46), a 16"
laptop with the 12-core Snapdragon X2 Elite (Mahua).

Tested with Ubuntu's 7.3-based linux-qcom-x1e
kernel. Everything listed in patch 2 works there, including suspend
(s2idle).

Notes:
- DisplayPort at HBR2 needs "phy: qualcomm: qmp-combo: update DP PHY PLL
  programming on Glymur" v6 [1] (tested with v5). Without it the stream
  runs at half rate and the monitor shows no picture. With it, about 1 in
  4 plug-ins still gives no picture; replugging fixes it.
- The GPU is enabled as in mahua.dtsi. Tested with the msm driver
  patch from "drm/msm: Mahua GPU support" [2].
- Audio needs a topology and UCM config for the "HP-OmniBook-X16" model,
  which are not upstream yet. The headphone jack (SDCA) is not described.

This series was written with the help of an AI coding assistant
(Claude): the device tree started from glymur-hp-elitebook-x-g2q.dts and
the laptop's ACPI tables. I went through the regulators against the
ACPI power votes for v3. I reviewed it and tested it on the laptop.

Earlier bring-up report: [3]

Changes in v7:
- Add the edp0_hot pinctrl state for the eDP HPD pin (gpio119) to
  &mdss_dp3, as on the other Glymur/Mahua laptops. The firmware already
  muxes the pin this way, so this only stops relying on it (reported by
  Sashiko)
- Keep dr_mode = "host" on &usb_2. Tested without it: the role switch
  comes up in device mode and nothing plugged into the USB-A port is
  enumerated (Konrad)
- Link to v6: https://lore.kernel.org/r/20261203192550.1426401-1-jeff.roach0@gmail.com

Changes in v6:
- Drop the data-lanes override and the mode-switch/orientation-switch
  deletes from usb_2_qmpphy, plain status = "okay" is enough. Tested:
  USB-A still runs at 5 Gbps, also after replug and suspend (Konrad)
- Keep dr_mode = "host" on &usb_2, nothing sets a USB role on the USB-A
  port (not tested without it)
- Rebase on current qcom for-next
- Link to v5: https://lore.kernel.org/r/20261114020509.632311-1-jeff.roach0@gmail.com

Changes in v5:
- Drop the &gpu and &gmu "disabled" overrides, mahua.dtsi now describes
  the Mahua GPU (reported by Sashiko)
- Drop refgen-supply from usb_2_qmpphy and use the common l4f1. The ACPI
  tables vote both l1c1 and l4f1 for this port, so they don't decide it
  (reported by Sashiko)
- Drop the stale regulator sentence from the commit message
- Link to v4: https://lore.kernel.org/r/20261110202445.14100-1-jeff.roach0@gmail.com

Changes in v4:
- Rebase on qcom for-next: drop the PMIC includes, &apps_rsc, &tcsr,
  the SMB2370 repeaters and the phy supplies that mahua.dtsi and
  glymur-cob.dtsi now provide, and use the new regulator labels
- vreg_l2f0 is now 944 mV from the common file (was 936 mV); tested
- Keep refgen-supply = <&vreg_l1c1> on usb_2_qmpphy, which matches the
  ACPI power votes on this laptop
- Move the pcie4 endpoint under &pcie4_port0, since glymur.dtsi no
  longer has pcie4_port0_ep
- Link to v3: https://lore.kernel.org/r/20261028191800.27829-1-jeff.roach0@gmail.com

Changes in v3:
- Set vreg_l1f_e1 to 904 mV (was 880 mV, copied from the EliteBook) to
  match the ACPI power votes on this laptop, rename it to
  vreg_l1f_e1_0p9 (Konrad)
- Add Acked-by to patch 1 (Krzysztof)
- Link to v2: https://lore.kernel.org/r/20261026154001.9323-1-jeff.roach0@gmail.com

Changes in v2:
- Add static data-lanes to usb_2_qmpphy so the PHY uses USB3-only mode
  (reported by Sashiko)
- Drop the Assisted-by tag, describe the tool use in the changelog
  instead (Krzysztof)
- Link to v1: https://lore.kernel.org/r/20261024044650.9936-1-jeff.roach0@gmail.com

[1] https://lore.kernel.org/all/20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20260925-mahua-gpu-v1-0-0fa0bfd8d315@oss.qualcomm.com/
[3] https://lore.kernel.org/all/CAAnD8Rb4ZZrHFWMJayabioB_8bOHh1mqZ5LCXZz0jTNGMA7UZQ@mail.gmail.com/

Jeff Roach (2):
  dt-bindings: arm: qcom: Add HP OmniBook X 16-cp1
  arm64: dts: qcom: Add HP OmniBook X 16-cp1

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/mahua-hp-omnibook-x16.dts   | 638 ++++++++++++++++++
 3 files changed, 640 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-hp-omnibook-x16.dts


base-commit: 1efdc78dced92081a648d823589ae975558deadd
-- 
2.55.0

