Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229528;
	b=1wEHNZDdkBknylu60hF12HzK0Ilnoo6aBOo+hLYz9XuAddkRySPEMVt21me+nSy0/0XZ
	 ea9sB1W13kSjJRvXTyLgujoE6Kaup4oUsAhw8XvUUgT644fr8DW86OKa5AF+UdQziv8rv
	 3m/DuMjq8PcfM0VrCFn8ib5srjvEbJqF6m6xExnjDgglarz83AZPJwKEkBuUcI5LPa+c2
	 /s5omKq2du+P6N9Bic5//Nihfk8e7ev2icuU49aV5VsLFYET1671v0w2Ey0nLXx2K88Rn
	 506jy8TTx9hCLET/FTKfB7UFt+UUocp7vwW/yyeZjMMA+vqyYAwp87tEToUEQMNmemA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229528;
	h=DMARC-Filter:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=VXFMKz8zn7pZy3xRDv8QWjQwWW+6Sqv12Rya9/ukbMI=;
	b=13wnGFmiev4WjB5keo+V149jWFzx1sux2TnOyVECI/Q4JqYvtZ2OmuMGpNhtCCisj6U/
	 h+HjkDy0iVk6ws5SJKBK6CS8P9Lh8j7/7cjywue8ElNhzqZsAOxWrU1Yq9E5tRARGxYPn
	 7rUdAb6CKnLyU4LZEKJ038ESLEVT86PFwRbKkbP9Vz95TAQmTbGfMhJgJ2NuSDqyB6Ev9
	 2nH/zJa3zOY6MYQOWLThmgIZ6h+4bNYZ8noaq6lH6pmrmoZ6qhvPtZ3bxi/JsaNDJnc6i
	 7w+7t94oB29xxR+rr2rkWhY1gB269a8TuD47Xjuh6+5xVuGYVdTt+Z3S6p+0LLJyJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878A6606A325;
	Wed,  2 Dec 2026 16:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878A6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [120.85.98.99])
	by APP-05 (Coremail) with SMTP id zQCowABH4rd1SRBr2nZwAg--.8009S2;
	Thu, 03 Dec 2026 00:38:15 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: [PATCH v6 0/2] phy: add support for TH1520 USB PHY
Date: Thu, 03 Dec 2026 00:38:09 +0800
Message-Id: <20261203-b4-th1520-usb-phy-v6-0-2f78f81d6d78@iscas.ac.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBREf8V07SW3LxRX/odx0ZYLrYtiKBKQ8
 O8CutDE5UlmzszEErWBEjvtJtZSH1Jo4gL5fsecN7EmCOXCTKDIORc5WAWd51ogPJKFux9BOtI
 yLzR32rCld2+pCsPmvFzfnB72Rq5bRWvCh9Q17biN9mrNffwo8ciVUhkvjhIPHDg8PcV6CLEuz
 TkkZ1JmXOYiW829/upK/POt14AgJBrU9kDaVr+OeZ5fzc07ZwIBAAA=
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
X-CM-TRANSID:zQCowABH4rd1SRBr2nZwAg--.8009S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uryDuw1rArWfAryxCryUZFb_yoW8Kryfpa
	yfGr4Fyr4DtF9Ika1fGr1xCa4Sk3Z3Xry3JryxGw1rZa15uF18Z3s0kF45Zr4DGrs7Z3yU
	Ka45WF1fuF1IyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9014x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIda
	VFxhVjvjDU0xZFpf9x0pRHUDLUUUUU=
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

This patchset is split from the "Add TH1520 USB support" patchset,
with only the PHY binding/driver part.

---
Changes in v6:
- Removed `binding for` in the binding commit's subject per Sashiko
  suggestion.
- Removed Kconfig dependency on RESET_CONTROLLER as suggested by
  Philipp.
- Link to v5: https://patch.msgid.link/20261130-b4-th1520-usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn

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
      dt-bindings: phy: add T-Head TH1520 USB PHY
      phy: add a driver for T-Head TH1520 USB PHY

 .../bindings/phy/thead,th1520-usb-phy.yaml         |  75 +++++++++
 drivers/phy/Kconfig                                |   1 +
 drivers/phy/Makefile                               |   1 +
 drivers/phy/thead/Kconfig                          |  11 ++
 drivers/phy/thead/Makefile                         |   2 +
 drivers/phy/thead/phy-th1520-usb.c                 | 176 +++++++++++++++++++++
 6 files changed, 266 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261126-b4-th1520-usb-phy-3ce536951c5a

Best regards,
--  
Icenowy Zheng <zhengxingda@iscas.ac.cn>

