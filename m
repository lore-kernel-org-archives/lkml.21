Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326034;
	b=1/AaJx7i6SvTUCeQTB175qahwv4Gv9tFcLouf5UdW8ZJbilPixe2LZ++4VLeAokmeHbq
	 SRnEH+ddUHwdw5NYVs5qjgQjpkX6BMchjUS7SNVDq1elR8PY+HBBPKIyGJR9I9T66gzAH
	 2siCJAq56149ONcAQI2SfoERvuHd/S5FhzE6POcn0dNtoHt13Gdr4lYSeg7Hz1Z4KCtxL
	 zii8W+ShFLH9JWWftsDGRETgVtqZD0LgZwP/aI/gP43+JmvHS0FcVnqSr+Sz5vhD/l5jB
	 aAgYNltB4fw3c0LfVvtBpjaypZGzybGNuAS4I1YOzPlU2wOhks4KUCS9C6eOtb/aSwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hCZwgpYw/93P91/9q7vR12AOOIVW/BdIqiEuZ2t4msQ=;
	b=5HJQYkStlBRxJWOxheB9e+8LW6kaDj5iIH4105uGdeRFBhwAhE2Rz0BHYefYbMn2dH4e
	 o7qqIw2LQXiXprvrLJYtHczFjki9twctHpZhlGh9azEfXJYIDOiwXMFncxu93RSh5kbx8
	 dshlZSGi0Y8rj+Qa/Ff81igGucqNaIgB7S52oyJm+vgrJUayVUa+39PcXTPCVR31Zcii6
	 YvHd3Ew14TkCIsf+Uza58yINkrtoOpoetOaUXDf4muJR9xwJBcekXV4ahATP4+zUccPjN
	 5PiS0rAxavOP2EUAJz1hB3JPnKQgLVPZxzIdI8KqpryM9jrSVOhZteN9hzmP9cef5Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BydVpnaR;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BCE606A693
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BCE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BydVpnaR
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-57728d87699so90698b6e.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326031; x=1796930831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hCZwgpYw/93P91/9q7vR12AOOIVW/BdIqiEuZ2t4msQ=;
        b=BydVpnaRoJSL8x4UhvnLCTU7wfqbuXzioPbMOR1xxl2wbJoBekWHLuCkv2zULM3N2s
         lLIEIa5Bg8ItPERzu5zdgdW6csBmPzSDD7aLCsBM3RJb4auDT9EHatyn6kEYj4laW/oa
         tLuyppi5yE76eve3Yr2yQrprSnhlmr5XF/EfiNvgla6OCco+ViI3A8+f2agwIe6R1m5y
         +gfFHi8lceXK1FzwHHHZaErCHpUxKzfWwmk1CHsiarrGFYLxI4BtWiZvgLcoA8vN1UCO
         YGD8JPgOce+miCpkRfAw3jRLahJJlrDzLfHkwpv3/K9GZIZk2UCsTCqtA4MkoSQYDSCl
         KYJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326031; x=1796930831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCZwgpYw/93P91/9q7vR12AOOIVW/BdIqiEuZ2t4msQ=;
        b=gQogQo5qlopPZM9t+igSxf06bthXGhd97R6H6zDapg3zOBdW4KG2UUAQ2/UD0cLGX8
         LiJ8PJL9x8CGB0gi3iSpHRmZ2N2/WnpUXbhpvq/ywoGIANZ9zAI1yz6yLOEMhpAUnZ09
         uRz6dFuPixghEgx8i4vSz+Wl7BEXPo30Z1TMuMw07en/SWsrC9D7jA++EncuEQPVuj8P
         j4RL8wHlLr7xARflJC/zp3b4SidhAP7yFikWaVhvwC9pWs1laJ2YFeyq5UBxQg7QDR/8
         H9JPbm9M50QkAzMNAbf6Bf7g6ryn+QhGMSwVCsPhwa1NYFXIejkHrhyR1hjMLB33nDlm
         hyhQ==
X-Forwarded-Encrypted: i=1; AL+hErGVXktV1sEt9xVwjWINSCXtIQLFWQNBTEQ4MRNbcUBQYk1gr1FjaMQFMyVMg4GoIKaYzTw3vNkT/xwOkO8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yiIcCTKcyTXPg3XxEoNjjEmYuExcsx8mhtcGudPvNNY1UiQ1+
	jcTQLHvkW95bGmR9iZZ+n1hwe2pQXTIwHawMKHkRAtiujRnmNMybOOXC
X-Gm-Gg: AZFdTZdBxDLeDaEuC5d54FElxTzkffDuuJJZcd1z6AXboZUgtivU6wrd1+ip08RGUEm
	JIlcCpk5uiv0y0BxL4IF1YPHDDd2HwF7MGblvPPMwwFeQRXqrxfI8fhyLvpe1/OhB+Ll59+XZcf
	D8q1I6LAwWCXlmbZ+FUbhoOCudxknHtKlXOQ6ePShre08qxJL418Nvj9t4Dwk4BVfDlEvsJCz0/
	32arHqqiB8KhRYrrhPQAKF+zQiegRc6nI8ma47q/wPes1LkRxjq37ordEuTsmfH0sJOAY7KUz+u
	cR4T/wnQJbzg2jnlk9jTjHUvgqpEu4Ve593F2pego5oVvn24F4+kTkJio/3pFBzJkmsV4Rkhl2h
	t7cS85roCkuWJPhKb3w8SV9mL4ntF8MHkoxm0oYT2KgCJPstGcAFYISykAjit70xBhYywndIDrG
	W9g44tu8KvHx1szq801DJbU+2N+6UV1JKMjdhL4qKqQkl/mU5HtmtfWLEWJbV/ABTuRC0vC9KYY
	YCBsZENOqpIgH3RcX3YBvn9bxak7kNHuPKFpFf+ZJdo9UYz1U8kWzlqwmTewUNXIm0THnD8OkiV
	BKEEhwpLosBrhDx15xIDNhiVPTJeCVQArVIZUInYOkayn9X2
X-Received: by 2002:a05:6808:e90:b0:4f3:e98f:fa19 with SMTP id 5614622812f47-57a0c4b90eamr42278283b6e.61.1796326030790;
        Thu, 03 Dec 2026 11:27:10 -0800 (PST)
Received: from jeffmr ([173.31.177.155])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31928e6dsm33062828b6e.2.2026.12.03.11.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:27:10 -0800 (PST)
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
Subject: [PATCH v6 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
Date: Thu,  3 Dec 2026 13:25:48 -0600
Message-ID: <20261203192550.1426401-1-jeff.roach0@gmail.com>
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
 .../boot/dts/qcom/mahua-hp-omnibook-x16.dts   | 629 ++++++++++++++++++
 3 files changed, 631 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-hp-omnibook-x16.dts


base-commit: 1efdc78dced92081a648d823589ae975558deadd
-- 
2.55.0

