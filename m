Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029724;
	b=4LFARIy8y5bvhRIvmbGIblfeS8hL7eI4ArQMurs0MlYYDOonBCraZAcaOUZIXczzQ4f4
	 g+pejfveCmP7h+KsAOhxCQmpBHrSv8uJrK2MoEJvlEaWLtq0aqKKnPNXx1UWrkCb7i7VB
	 jQ39KdPJbOjKNcLFDseOXCv3tAr/unc6zO9V261+FcaTFXOPj8KCY9Dkr5R5J5eCfKRb3
	 9gOlDCw5JUhJkS3/9Tj/yvkQzNP2NgdlUlEKENSvHPIpf8BSrYqRRFi4lVtxyrSYaXKNY
	 NJFNI1vVuqSimJJYlK5b0XFxN9eURfAOZmDVh1qsNqMWttCPWznPk6eZDCQ6lrBy2Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029724;
	h=DMARC-Filter:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=75RMN/HrizH6Po0OKmsxU5anZRINsAZUX/yXtEaE+/s=;
	b=d4mkEOlqVBhUSt+FvQ6moOCFQ8TYJ1hLwCYR+IWEbDVszTEXJTWibsyHgAAysrBbhIf2
	 ufe+PSl7KFLepOnr0xGfMs/a7AvKrsMhn32Qn6McS2lSEXBQRkpIVtpmBT0HemJkiFEk/
	 G4UzCxTE6ALMoOY1skhT78DEmMSwq+fSjKlKNnJEatpKzTxNpEhJvoKDzDncbTfjf9qOm
	 I3l+w4x4O54JlJ1Zlq/AJGBtBMkNBDNvFGYCbI/85646p4mDO7CvBN/PBed+3OEWV1CLI
	 2DWNkjPyJDAdfsQ8Dr4465T0XUhmSg5tSoDmKgTRiKa+fuibBW4I2r2peIS1JPX+1hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14AC606A32D;
	Mon, 30 Nov 2026 09:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F14AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.102.207])
	by APP-03 (Coremail) with SMTP id rQCowAAnMZL+PA1r5QcaAg--.2969S2;
	Mon, 30 Nov 2026 17:08:16 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: [PATCH v5 0/2] phy: add support for TH1520 USB PHY
Date: Mon, 30 Nov 2026 17:07:46 +0800
Message-Id: <20261130-b4-th1520-usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf8V0bUmnDwRX/odhUcpIx0UhLRCQ8
 O8CujzJueeuLGEkTOx+WVnEiRJ1YQdzvTDnbWiRU7Mzk0LmADLnteaDByMFH1PNe79w5dCovDT
 gjGX7ro/4ovlsPqsfp7F+oxuO0GF4SkMXl/N00of37wslCtBaZ1AWStyAA/94DO1MoW3sg5KzK
 bMuc4FV27Z9AREM+sy+AAAA
X-Change-ID: 20261126-b4-th1520-usb-phy-3ce536951c5a
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Wei Fu <wefu@redhat.com>, 
 Drew Fustini <dfustini@tenstorrent.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Han Gao <rabenda.cn@gmail.com>, 
 Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Drew Fustini <fustini@kernel.org>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-CM-TRANSID:rQCowAAnMZL+PA1r5QcaAg--.2969S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uryDuw1rAFy8Ar1DZFyDGFg_yoW8ur15pa
	yfGr4Fyr1DtF9Ika1fGr18Ca4Sk3Z3Zry3JryxGw15Za1UCFy8Z3s0kFn8Zr1DGrW8Z3yU
	Ka98WFy3uF1IyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9F14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E
	8cxan2IY04v7MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7sRidbbtUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

This patchset is split from the "Add TH1520 USB support" patchset,
with only the PHY binding/driver part.

---
Changes in v5:
- Removed the platform device pointer in the PHY data struct as it's
  never used.
- Added Drew's and Manivannan's R-b to the driver.
- Link to v4: https://patch.msgid.link/20261103081444.1983071-1-zhengxingda@iscas.ac.cn

Changes in v4:
- Added Conor's R-b to the binding.
- Make exit callback always success to prevent PHY state machine desync
  with clk/rst state as suggested by Sashiko.
- Re-wrap some comments targetting full 80 columns.
- Use dev_err_probe for PHY creation error handling, to prevent spamming
  the kernel log with -EPROBE_DEFER.

Changes in v3:
- Re-add avdd33-usb3-supply to the required DT properties list.
- Add reg to the required DT properties list, as this is a MMIO
  peripheral.
- Use fsleep() to replace udelay(), and add proper inclusion of
  linux/delay.h for this function. (fsleep() suggested by Drew and
  inclusion suggested by Sashiko)
- Adapt Drew's suggestion on the wording of the commit message's 2nd
  paragraph.

Changes in v2:
- Lifted avdd33-usb3-supply from required DT properties list.
- Removed unreferenced register names.
- Changed the behavior to leaving bus clock on instead of binding it to
  the regmap.
- Removed early return for reset deassert failure in phy exit callback.
- Tweaked the Kconfig item (removed default value and added "select
  REGMAP_MMIO).

---
Icenowy Zheng (2):
      dt-bindings: phy: add binding for T-Head TH1520 USB PHY
      phy: add a driver for T-Head TH1520 USB PHY

 .../bindings/phy/thead,th1520-usb-phy.yaml         |  75 +++++++++
 drivers/phy/Kconfig                                |   1 +
 drivers/phy/Makefile                               |   1 +
 drivers/phy/thead/Kconfig                          |  12 ++
 drivers/phy/thead/Makefile                         |   2 +
 drivers/phy/thead/phy-th1520-usb.c                 | 176 +++++++++++++++++++++
 6 files changed, 267 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261126-b4-th1520-usb-phy-3ce536951c5a

Best regards,
--  
Icenowy Zheng <zhengxingda@iscas.ac.cn>

