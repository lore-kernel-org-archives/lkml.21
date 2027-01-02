Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856817;
	b=13MePtNPnG8SrMGShyUfBtURbmBYlIcduhftLZq3O4u8NE1d5f0Mq0H6fyViXwnz4Xct
	 CAEEpRTbznbG9xMkXExusk17Sqn3Q6dmxdI8/OPsNOoEiezHZSKUxFsNlq9t6U+wtb83A
	 nrFYBmwemKv3brWU7kqbzc1aYQDt/z/qyS+fUnwkr9sfYBRG9eByoyRgwOknhDHZfTUwP
	 toQmK7vE4UZNmnBm2FIxcqiKnySRYDnuDvGb9wFvPrjfA6Xrcs8T7bsZkp/IOhPSeNwzz
	 GeD+pND0ysV0bTEgs+4uEuR9uiIvEWjeHn08uy4d4miNWStUEjd5r8ySo28tlTdGrEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856817;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=egm+e+nXppcy49M0qG4fUM9IrRpHpwEQc+sCRuy3xLM=;
	b=qvx9/FRASh6oRxPaK1cjzQqe5YGnW47B2eyF0dgEuMDBEtrVaYANah2imprmvTSWcl2Z
	 ROvKcdgaszsZr61q29E2hDzpnLfNBXcgOjlBHu25ydxNthlDYp31KugC+HsX7qaONlT17
	 bDErUdIpDn8CO1DQ4GGgpucNwCL87/SJLqSZrJeljA4mSC7alqlyvlPUHbzM7j/I4ExAr
	 r6UdNsU9t4TYmlDgZwKEhiIq53GWdakFXWrxy/JjSoc0j4NKVC9ctU2nBmukDXWB5oxoo
	 1DyZor1c007DaOtDwltBomfYnVXK/zw8wKjYwn+fcQWr+Y/wd6y2BvnQx3ZpMMaeS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=IZeHV5nw;
	arc=none smtp.remote-ip=103.126.93.104
Received: from mail-m93104.xmail.ntesmail.com (mail-m93104.xmail.ntesmail.com [103.126.93.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962AF606A31F;
	Sat,  2 Jan 2027 02:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=IZeHV5nw
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72fbd8d76;
	Sat, 2 Jan 2027 10:26:43 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Zhang Yubing <yubing.zhang@rock-chips.com>,
	Frank Wang <frank.wang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v2 0/2] Support lane polarity inversion for Rockchip USBDP PHY
Date: Sat,  2 Jan 2027 10:26:26 +0800
Message-Id: <20270102022628.832120-1-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2d43885bc03a8kunm9ac838281da4b3
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGh5CHlYfH0pLTUgaGU
	oeSh5WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=IZeHV5nwfK9FD+HUb49b1V1rEZvtxAUk9s4x0HT9J42otH3QvjBOA4U1Rd1fEJWRapDL7FnKvm8Ea6OyfYLWfZ/4NN5fOhOXO/79+1g79eWUCE0MdYSF9xU27dI9NbMBS+UtE7k/3yiAOsItA0JPh2C45J4o/W18q88IUfqeGZk=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=egm+e+nXppcy49M0qG4fUM9IrRpHpwEQc+sCRuy3xLM=;
	h=date:mime-version:subject:message-id:from;

Rebase after:
https://lore.kernel.org/linux-phy/20261114-b4-rockchip-usbdp-cleanup-part3-v17-0-1af5f566408e@collabora.com/

Boards may route the USBDP PHY DisplayPort lanes with inverted polarity.
Use the generic tx-polarity and tx-polarity-names properties from
phy-common-props.yaml to describe this, and program the corresponding
polarity inversion bit when configuring the DP PHY.

Verified on the RK3576 IOTEST board with full-size DP connector, 1080p
works fine. This board intentionally modifies the DP lane mux and polarity
to test both features. Relevant DTS configuration:

dp-con {
  compatible = "dp-connector";
  label = "DP OUT";
  type = "full-size";

  port {
    dp_con_in: endpoint {
      remote-endpoint = <&dp_out_con>;
    };
  };
};

&dp {
  pinctrl-0 = <&dpm0_pins>;
  pinctrl-names = "default";
  status = "okay";
};

&usbdp_phy {
  rockchip,dp-lane-mux = <1 0>;
  tx-polarity = <PHY_POL_INVERT>;
  tx-polarity-names = "dp";
  status = "okay";
};

Changes in v2:
- Address the Sashiko AI review comment that the custom
  rockchip,dp-lane-polarity-inverse property duplicates the generic
  tx-polarity/tx-polarity-names properties from phy-common-props.yaml:
  drop the vendor property and use the generic ones instead. (Sashiko)
- Reference phy-common-props.yaml from the USBDP PHY binding and use
  unevaluatedProperties to keep rejecting unknown properties.
- Parse the polarity with phy_get_manual_tx_polarity() and select
  PHY_COMMON_PROPS in Kconfig.

Damon Ding (2):
  dt-bindings: phy: rockchip: usbdp: Reference common PHY polarity
    properties
  phy: rockchip: usbdp: Support DP lane polarity inversion

 .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml      | 8 +++++++-
 drivers/phy/rockchip/Kconfig                             | 1 +
 drivers/phy/rockchip/phy-rockchip-usbdp.c                | 9 +++++++++
 3 files changed, 17 insertions(+), 1 deletion(-)

-- 
2.34.1

