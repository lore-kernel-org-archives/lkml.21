Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621266;
	b=dICpReN/Lqh7KMf6V6tOvHH+90UHAuRbuB0IzvdHUAybTwWC8btCxNu5SDzzOxRrQZSi
	 4cYSWGnevU6Op7rQzPcllNww9BZtnRb7ODJ6iD02o5mAYAsOngqjzRXY7fYFgO//ElKPZ
	 3TLJTNjSc5ICFPHjgPLJU4kIGiwgrbDm4U0uw7EvXtM32ASn6JHbdLa6GO4jkaS/IC48r
	 oez+RcqKyhmvKRGTxa+cdz4FFWsFkAlm1tOKFTbVqyOjxI1XYxnMUlTCD/oOlyHTZOBmh
	 LDf2pZYBphVNeyXTetlD06HpMVgMeIw6CyxrHIciiJFF5HoK5sf/gp71Lo+Mk3534Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621266;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=KkfQ8VxBUyIfZqq3ZwcGK9uPff+PW+EhlOAhCH+2RKk=;
	b=fTk/YVr6xKb2siaUnh1wVPLVpCsE5mi6TMxfRmxFdbRUA10Vvqtyz4PTsIbSZnEfI6CL
	 0QjPfbt6a1e0UmFm/LUnbEAXl/Mn5yB2ZraXt4b4gNAAHGmzMibKirMcfDJfZTpUAgQUm
	 2kpB951FK+uFai/LbsbIsSxAbUNGIeBsIGng8WkRUQxTfKJhTqNEWf01gU/ukttlEhY0O
	 JQFxxiS48TxkQyumiK3WyqRhR1+XwfTLq9pz1d6ipNGsbKk5GvtDjlw5+7wIBV3jQSUdU
	 mghuoRkOa+ZCa459S1l6mukCzwRwuMkRqHjhNHILFVU5qT4UAdTaRu9GTylPX0nJZCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jMfJywFE;
	arc=none smtp.remote-ip=210.79.60.203
Received: from mail-m60203.netease.com (mail-m60203.netease.com [210.79.60.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B315606A683;
	Wed, 30 Dec 2026 09:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B315606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jMfJywFE
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b9fd9e1;
	Wed, 30 Dec 2026 17:00:52 +0800 (GMT+08:00)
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
Subject: [PATCH v1 0/2] Support lane polarity inversion for Rockchip USBDP PHY
Date: Wed, 30 Dec 2026 17:00:10 +0800
Message-Id: <20261230090012.347079-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2c62e4d3303a8kunmc015dac67e76c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGR8ZH1ZITkkYHkIYSE
	0eHR9WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=jMfJywFECu8P5B+lcH0JdTWnFVBcn7dSejsU0OxUAzUAyiqTDbNzlm+w1XUnESVrgkXHg+BQ0IYInKG3ksnxB8++oGXFvRFjODC8qd9bFtVqEQtD1g3h1esR+8fAJJm/yeZhE8PTv84ctM06/6TQ2LoiSXnIRJk2e4bk3rsfAyM=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=KkfQ8VxBUyIfZqq3ZwcGK9uPff+PW+EhlOAhCH+2RKk=;
	h=date:mime-version:subject:message-id:from;

Rebase after:
https://lore.kernel.org/linux-phy/20261114-b4-rockchip-usbdp-cleanup-part3-v17-0-1af5f566408e@collabora.com/

Boards may route the USBDP PHY DisplayPort lanes with inverted polarity.
Add support for the rockchip,dp-lane-polarity-inverse property.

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
  rockchip,dp-lane-polarity-inverse;
  status = "okay";
};

Damon Ding (2):
  dt-bindings: phy: rockchip: usbdp: Add
    rockchip,dp-lane-polarity-inverse
  phy: rockchip: usbdp: Support DP lane polarity inversion

 .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml       | 5 +++++
 drivers/phy/rockchip/phy-rockchip-usbdp.c                 | 8 ++++++++
 2 files changed, 13 insertions(+)

-- 
2.34.1

