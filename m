Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496474;
	b=BL95Tmyg7gre4l+LRDufMlfQqhITHISnn1/40H+bxtM+5qt+pMS/mOkcJZgK+Qsgy52/
	 P4L7NeAlVZaa5pr9OI27OfcsqTZWo22cSDarnast8laCvADb6Hfi5/Xy98h5Dr4ppEmH1
	 85MTGRa2mwqpam/e9KWuFZ05IW9tClY+tKfa4EpzGOtagnHvdd4DF+olQTFSXBCSPZTNH
	 IRGycsjmjyRZvxFV1SAgYiEv7Cx9PpJjHS6qPPw/NLjUZidzZdZQnOoU3C1SvmlaXwUAN
	 DwsAvQlEOKfRiiad4WG5BsO5fYILj64eXcrhIqTdjBQBuTJKW/zbMdrKYuoSeq5HFsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496474;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rSYmGvJaVrUWdMT24SlPiaoHWAWe05Ypln4idILnjmY=;
	b=vvCsc0dc79xb2e2ZC9RGcJqyV234hN0TWpTOh95G+r1Suya27wTyWo9DqnzfzCyzOhSz
	 1BkXk0fPJxfnEUHg171OiBw5z4VQkp5StaUqG6mBLWVf/7bK/H6BYWQSyvmtI3AwQCYPZ
	 MgX8Wki6iDTOc3Ipg3NO3iGchh9FZHoBwco0od2zsDrhV7+21P26ob1qy7rSIxmxjsbVq
	 hePZd1h0lkD5kSdJUfngD3pcVmsrq2r3mKJ4UqC9cTWxT0AdzpK7PdkAKAzNaRRytvHw5
	 JSmsxVM7qVGBUB1EPSIvjK4aapWqOo1fPj9+y87XzhbJtMNuA4Dp3Nnjb3Sm49IXg4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMk3uUja;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C94606A682;
	Sat,  5 Dec 2026 18:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMk3uUja
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796496474;
	b=ITyoGyX16puEgQ+xlqmrxiExCnMASrnUzPqyvKINJ5vYbavgbA87C7KTE6CahUlX3k3y
	 xUel7lPNLzMfq+46gyuQiElZE7gecO6JTw/9ulftEPo41L8PlNk5cXVPvx6qi/Wf6E8+q
	 31Z43Hfarrw0MyKMWhX6jZPfMTu93gImRWMqiPDSF2ty8EyFjiiZSE0yRodfi2CvsnsTt
	 rg2eE7xpLrg8h1ITkLdmKmduciPMMXaehYJHv9pHAqLsa12YwSlHFzKjfN9Ldp7/1yml0
	 FsmiiACTLwWbMT84u1dl0WM3xnt/jo+1qyV7At3F9uRPlrevMJZTfMYE4/YXCqLaa7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796496474;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rSYmGvJaVrUWdMT24SlPiaoHWAWe05Ypln4idILnjmY=;
	b=TjC7DGccTavMOVtW1kfwueVu6V5RUOLfU4MgnPDsVOo5FWqza/GEzqWWg/0M/q2ZU3LG
	 cjsgMMcIX430suQiL3ZfPrTnDaxIrPlCD/divFZvxT8kVbPfiWWtx73htUxM2HcuP0Dcd
	 H4OiKYBxw2nV8PGz5AY3C6uNmGTMV7fEWG6Q3U+TTTxUfdKzZ7ekz8YPvsiJ59VMRFdCK
	 t1v+dBe6JOEodQhWkme9D+kkPTwZRjzvdPqxTUCLiGUfacL5j8SAAAWdr+hoVuNki0QRn
	 2twJ0nzcsTyT560oGJdU8MefIsPoLJJTVACR9DGzGXzuY1v9LoD2CtaWggOITVGVhdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 94C531F00936;
	Sat,  5 Dec 2026 18:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496474;
	bh=rSYmGvJaVrUWdMT24SlPiaoHWAWe05Ypln4idILnjmY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kMk3uUja/JX7Amv+uTcPS8iqVvttDkio+xLxfmYCGuxXMOIjIq+bnScjRqHiLZ9Zv
	 ozWcTg1VLa3EALKJCNBw5S1YJSGKUMNLuViDLMHeueZ8mhEDYIqdSHV5J9+39Rc7qS
	 P7ADAR+12vOLhypQCLSQ4rs3eXXXte/UBZE4w2u0+9XaDMaY+JILuGrfDw7xro+Gc/
	 Lj1TfwEa/cqTsUM0MmfPC0jMjzUDAxqlfDQvVIsqkdCTtrk4gALUo0f+bttqgcvCrK
	 hfEY2qXVdp8VG+YCk64fsMeyFfKBaLm9xCtDaAhL4JQrYRFTdvyQheGgxjnc9RT3uB
	 eH684If89DRjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13A7450445;
	Sat,  5 Dec 2026 18:47:53 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Subject: [PATCH v3 0/3] arm64: dts: rockchip: Add Mekotronics R58X-Pro
Date: Sat, 05 Dec 2026 19:47:43 +0100
Message-Id: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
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
X-B4-Tracking: v=1; b=H4sIAE9cFGsC/33NSw6CMBSF4a2Yjq3pC2kcuQ/joJSLXIktuUWCI
 exdQAc6YXiSk+8fWQJCSOy0GxlBjwljmIfe75ivXbgBx3LeTAl1lFJaTo3OrOUPaGJHMaBPnDI
 78JYiz4yvSmeK0jrDZqElqHBY9cv1s9OzuIPvFnJ51Ji6SK8138vl9y0psVnqJRfcQC68yHOfF
 +bcOiox4CFAx5ZWr341va2pWVNOGy18lVXW/mvTNL0BS/dIWCgBAAA=
X-Change-ID: 20261118-rk3588-mekotronics-r58x-pro-54cfda4bd8a4
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3815;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=uSCOhHBZ0fK9JQ1wcpH4oNUkQZwL3AA/yHJWRFyq5mA=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFFxW+AqDAJt5h4lQdqcR/KbtoVdigAsIpCQq8
 IUSAbMSlxCJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxRcVgAKCRA7Xj/jnsft
 6a5lB/9JsN0/LGLzBKlFzexXHsJB4PQy9S0rZzuz8kiWVv5EIZQZMvpi8HDCpjUdRGCz4me8LlV
 7lGPFFXXoKrwS8YHYTWciFQB+/feR1pVRi1M74XY4iRBFYGTL0ZGQgwyk2leGqkAo+ekjU8zBfY
 QjgWB88f+/9eABF33dvGsGEbUBFPHhwsEkCdINubQp2D6CMD7EShUjVZ/rUP9RY4HrFJC527xqV
 uDBdAu2CDbroy4KQEKavavs3WHiGCijAvbxkSfxwZR6RQ7ZifJrhVniD0bKxxGAIt+nTInpYnIo
 bkoKHlqVK7Do5ZxE1RzMr7hOjBf2a24akrEWeuPuItt7EUX6
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Reply-To: ricardo@pardini.net

This series adds support for the Mekotronics R58X-Pro, an industrial
mini PC based on the Rockchip RK3588.

There is no public schematic; the DT is based on Armbian's and on the
vendor BSP DT.

dt-check-style --mode=strict is clean except where the existing
rockchip DTs differ (pinctrl-names first, no blank line before status)
and for names fixed by bindings.

GMAC0 gets RX CRC errors with rgmii-id under iperf3 load, so it uses
rgmii-rxid with tx_delay = <0x44>; GMAC1 uses rgmii-id.

The Type-C port is source only (the board is powered from a 12V barrel
jack). usbdp_phy0 has both orientation-switch and mode-switch, as
asked for in the cover letter of [2]. On its own, v7.4-rc4 brings up
USB 3.0 in either orientation at boot, but when the cable is re-plugged
the other way round, the SuperSpeed link does not come up until the
USBDP PHY is re-initialized. With Sebastian Reichel's pending DWC3 glue
[1] and USBDP [2] series applied, it works in both orientations on
hotplug. DP alt mode goes to dp0 (VP1) through usbdp_phy0. With [1],
[2] and the dw-dp series [3], an Apple USB-C to HDMI adapter gives
1080p60 in both orientations, with USB 3.0 on the adapter working too.

Tested on the board with v7.4-rc4: it boots from eMMC and NVMe, and
both GbE ports, USB 3.0 over Type-C, the HDMI and DP outputs, DP alt
mode, headphone audio, the RTC, WiFi/BT, the LEDs, the keys, the GPU
(Panfrost) and the NPU (Mesa Teflon) work.

I used Claude for cleanups, ordering and naming, according to recent
series lore.

[1] https://lore.kernel.org/all/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/
[2] https://lore.kernel.org/all/20261119-b4-rockchip-usbdp-cleanup-part3-v18-0-fb325e336494@collabora.com/
[3] https://lore.kernel.org/all/20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com/
[4] https://lore.kernel.org/all/20261126-rockchip-usb-c-dp-altmode-v1-0-7991eb5bb426@collabora.com/

---
Changes in v3:
- Set the DP alt mode VDO to 0x1c46 instead of the vendor 0xffffffff,
  as done for the other Rockchip boards in [4]
- Rename the usbdp_phy0 DP output endpoint to usbdp_phy0_dp_out, to
  match the naming in [4]
- Set PDO_FIXED_DATA_SWAP in the USB-C source PDO: the port is
  source-only with a dual data role, so device mode needs a DR_Swap,
  which partners only accept with the Dual-Role Data bit set
- Route the headphone jack from LOUT2/ROUT2 instead of LOUT1/ROUT1:
  the board's only audio jack is wired to the codec's second output
- Re-tested DP alt mode and USB 3.0 on the adapter with the new VDO
- Link to v2: https://patch.msgid.link/20261123-rk3588-mekotronics-r58x-pro-v2-0-2a3430cf5f88@pardini.net

Changes in v2:
- Describe DP alt mode on the Type-C port (dp0 via usbdp_phy0)
- Keep the default USB3 PHY on usb_host1_xhci, so the USBDP PHY disables
  the unused U3 port (Sashiko)
- Pull down the BT host-wake pin, it is active high (Sashiko)
- Add pinctrl for the HDMI0 FRL enable GPIO (Sashiko)
- Link to v1: https://patch.msgid.link/20261120-rk3588-mekotronics-r58x-pro-v1-0-4e70c077c7b4@pardini.net

---
Ricardo Pardini (3):
      dt-bindings: vendor-prefixes: Add Mekotronics
      dt-bindings: arm: rockchip: Add Mekotronics R58X-Pro
      arm64: dts: rockchip: Add Mekotronics R58X-Pro

 .../devicetree/bindings/arm/rockchip.yaml          |    5 +
 .../devicetree/bindings/vendor-prefixes.yaml       |    2 +
 arch/arm64/boot/dts/rockchip/Makefile              |    1 +
 .../dts/rockchip/rk3588-mekotronics-r58x-pro.dts   | 1286 ++++++++++++++++++++
 4 files changed, 1294 insertions(+)
---
base-commit: 23c62304dde29abe92013d85910d03a77dada35d
change-id: 20261118-rk3588-mekotronics-r58x-pro-54cfda4bd8a4

Best regards,
--  
Ricardo Pardini <ricardo@pardini.net>


