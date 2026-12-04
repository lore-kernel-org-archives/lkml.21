Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384971;
	b=ZxT+CDenHzskl284dK7Klz+IVOUEDsalqjkcsBz/1dR2cNZ1Q6PcrfCyEKXUa+ayi75O
	 zxvdU/k9kE3SLRrhkypFxSCOZWSLDkpF+HxMeLvHlWfMsfw60SCZtb/ygZ9yI4914lBDZ
	 LdGigV0rZgAIbxnz8wOgiVNDyk8BOJNWr79mAseVf9HBHckAS4DMPhOvWUutMK+PgoKZn
	 WABbbf3deo723PiUQoaUmU6ISA1sOUk6ys4L8Vhc6jTJ57j+l0pjRB03gbkALqjW0LoBU
	 7EAvtjjhnL9ctLpuCuPVx8RemPxTmLDK1Iboy5QfjQFQOOBoAz6jIsKGzSdiNIZ47GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384971;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lEiPyz7/nzPDc72FoHe+qzMMwISbw8P+Qxk7bdQGMGo=;
	b=jzBIE6c3MMU+3DhXUueAlALZi28isqSFAWA0oRrz6O16nWvvTeMj6LdClMf9+361nJOl
	 ravNy9O0zsu3tZWHvV7EBz+IvJ7zCoVHLaHwz015DpeJVEcLCjNKN6wG+KCp6rKao22cv
	 U8PU2gp7iTT73v8HGVSxmW79vA0hyOoXqzpk2461HH6JfykiKiRUJokJBTmVvWWfRmCua
	 95sDRCIKM7JK6P9W5cfjfl/NB8ndVK2hBUWaE/ReQxuQdgDMHt1Q1Nqf/F0E2nNpe/cNf
	 GHmWPSoWeuon3G0D2ENn0X9wwacWTH3X5lT3gccDWnVJQpuICwFrb1miNkn/8j37W2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ud++Kq4A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6635606A330;
	Fri,  4 Dec 2026 11:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ud++Kq4A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796384971;
	b=dTnRB/vjrQWhNjpd1VjG38vfVmarOQm/S3D9cCqQF8Yu2Pmvy1c9hc/tmU4/wD36tlfQ
	 LXDaLlmCF+WxomBeicdAZq/SyDgG7B8+78T71MVds+plD2Me9Xy19Z+Bqi7Fqr5yTYY3r
	 dyaFMsGBw0LQlkYptDf1xn4Z/sKT6U0rDVMZG8yKk7MdrsBoAJcswFroQ7NxFq/QJ1qEV
	 KuAvz93emBa9jedo47K2PJJ5WejuJk9Yf4GdkTPWiEMH9rckIfRoeZkQvyrZcNWrpHa/z
	 fXWoku25Yb/geQmup6nzXzBC4sCB0ZT8tv5a574Dpqf9f5qxPFWOQXLxiiNm9cD120w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796384971;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lEiPyz7/nzPDc72FoHe+qzMMwISbw8P+Qxk7bdQGMGo=;
	b=UeKe0hhAAIBZVQM/XFcZuzi+BmhxG6+0RGQ/fSWEL+/c0WzjKyg/SquKsApXe3y1Ocph
	 /PlBPRrz8gLanZj605H10pfkgyRSBITucQmaxiYxATnuiEhnA48jJYF7jXV29/6mAA0uZ
	 HeP5zCqvtETJ1EdGSp9vzKHULSIDjzsEKfA7K/kD/L/DB+uQNS03AP7Ni5gwE7P85DLNO
	 ur/a3Nhs07pBNoHl6sdpT5FaKtRZRBkz3YCQis1VXLZV1/wJFrP8NeYiajDUNHh9mixpZ
	 +aYkGpj175Q37LrJfu+aBvCYnR8GUeaU3UV+sSPOrlw38eEGNw8//bcdmrqRBdh9k3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8976F1F00A0B;
	Fri,  4 Dec 2026 11:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796384971;
	bh=lEiPyz7/nzPDc72FoHe+qzMMwISbw8P+Qxk7bdQGMGo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Ud++Kq4Ab6scNMEp3JhZgRnzXPHy4xsxzhCG0eyucfyY9kj2F2znsHbX9xaw37Su0
	 Ho9UNR/rrk5gshsm4tsZc35TYsAhja6tnY9cSz/PJmBq8hPGGRyFSI1BeO/W9JZi6M
	 +RtgtCXmldMt4+Pva1tLOrWdtiUqtIPQSdWBfYa8OQoQ/bmvHbOu6n/HCkiIRBapDh
	 h6jpasL+bRBBIII5zP/ArdpxkAOGsVCtRkEQXjxxoAmT8dXPNfYJP02nC4NrtL0E9+
	 trsobiUUx/caVVXLDmS6dJZHfbodmeGGvRcEf0Hb9J10jdT8gkJmVPU8HQRt+JXe6D
	 +P/5HBIYywJpA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD1804DA9B;
	Fri,  4 Dec 2026 11:49:10 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Subject: [PATCH v2 0/2] arm64: dts: rockchip: Add Seeed Studio reComputer
 RK3576 Dev Kit
Date: Fri, 04 Dec 2026 12:49:08 +0100
Message-Id: <20261204-rk3576-recomputer-devkit-v2-0-d44d449c100e@pardini.net>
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
X-B4-Tracking: v=1; b=H4sIALSoEmsC/3WNyw6CMBBFf4V0bU1bpCgr/8OwgHYqI7GQaWk0h
 H+Xx9rlSe49Z2YBCCGwKpsZQcKAg19BnTJmusY/gaNdmSmhtJQq59TnRak5gRne4xSBuIXUY+S
 60M4400pRSLbeRwKHn139qA8OU/sCEzfftugwxIG+ezvJbXdklJD/M0lywRtnr6692dJe7H1sy
 KLHs4fI6mVZfsUXLWbUAAAA
X-Change-ID: 20261123-rk3576-recomputer-devkit-656fcfcb1051
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2611;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=kq/ICAlmXSgOOyMAR8D2CWEExDtm1sSezAUmxv/Jup8=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrEqi1ND7fhMCu06iLC1rdOsW9A1Nxt2FdArn/4
 vQ4YU2wkPGJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxKotQAKCRA7Xj/jnsft
 6eS3B/9Bgh5W3SL/b07YojUuow8UrluXE7tLT6XGbYBzIxyCdInC4WLwgfu/4LiPhOFURcjU2ZV
 QMEfh5jyOChN4lKf3Fpo5jCyg1Bxjcn5ichdlOYz0AnnxiJD+tLb7wb708+fkRzv8toDSTK+XhM
 +RBi1Iop1FHCdrZ7q8e1VVTeQKUZa4InUj25X42foFrwT6WtV6ornIwHf6DE058PMlNMJXZHQc2
 6zUqR0itL7DyCznl0+uIg9+rVFDcuL3Z9pxyqToKsnxPNqUjzYQPpv11F8Xy6znYdSuSgEVTuri
 8r+TZmJU1njJLPU8ixUP6HN/W0LtNgh4W7MKWMR7a7wA4ag/
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Reply-To: ricardo@pardini.net

The Seeed Studio reComputer RK3576 Dev Kit is a single board computer
built around the Rockchip RK3576.

The DT follows Seeed's public schematic [1].

The USB-C CC controller is an Awinic AW35615, a FUSB302-compatible part,
described as fcs,fusb302 (as in the vendor DT). The port is source only.
The USB-C port uses the same graph as the RK3576 EVB1: usbdp_phy with
mode-switch/orientation-switch, DP0 on VP1. DP alt mode was tested with
an Apple USB-C to HDMI adapter in both orientations, including hot
flips, with USB 3.0 on the adapter at the same time, and together with
HDMI. That needs Sebastian's pending dwc3 glue [2], usbdp part3 [3] and
dw-dp [4] series.

scripts/dtc/dt-check-style --mode=strict reports only the usual Rockchip
exceptions.

Tested on the board: boot from NVMe through U-Boot in SPI NOR, both
Gigabit Ethernet ports, HDMI with audio, USB 3.0 and USB 2.0 Type-A,
USB 3.0 on the Type-C port in both orientations, DP alt mode as above,
microSD, headphone audio with jack detection, RTC, EEPROM, keys, LEDs,
GPU (Panfrost) and the 40-pin header I2C.

The series is based on linux-next (next-20261130) for pd_gpu.

Cleanups, ordering and naming were done with Claude's help, based on
review feedback on recent series.

[1] https://files.seeedstudio.com/wiki/reComputer_RK/Documents/recomputer_rk3576/RECOMPUTER%20RK3576_V1.0_SCH_2026.pdf
[2] https://lore.kernel.org/all/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/
[3] https://lore.kernel.org/all/20261119-b4-rockchip-usbdp-cleanup-part3-v18-0-fb325e336494@collabora.com/
[4] https://lore.kernel.org/all/20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com/

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
Changes in v2:
- sdmmc: add cd-gpios for card detect, so hot-plug works while the
  controller is runtime suspended (Shawn Lin)
- Link to v1: https://patch.msgid.link/20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net

---
Ricardo Pardini (2):
      dt-bindings: arm: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
      arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit

 .../devicetree/bindings/arm/rockchip.yaml          |    5 +
 arch/arm64/boot/dts/rockchip/Makefile              |    1 +
 .../boot/dts/rockchip/rk3576-recomputer-devkit.dts | 1181 ++++++++++++++++++++
 3 files changed, 1187 insertions(+)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261123-rk3576-recomputer-devkit-656fcfcb1051

Best regards,
--  
Ricardo Pardini <ricardo@pardini.net>


