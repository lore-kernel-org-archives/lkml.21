Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943689;
	b=GMR6ACGHeaFTs437IjMQuws91mliEF6tFvQbWdBOSDaNmFz8AUxWmUGHZ5rPt6kQNvPe
	 IlbGXEXUW7ZbAIci9wQgwbS8W838Vqj+GpLKXJBgCyPQs8d7p0lbT41qXwPmoL5USCopD
	 IMuiXT29fzYMi1N9oGRsVhQl3f1k2ZZBOXkytT5KhdKw0vFyVfPZszCYj03IhvWgX2wem
	 /E1dvw+bpN/SFfuBqiLAAJSddpfbd285SkXaNskNeiFEztNh4m6ByohEGBBESiEeBvE57
	 jbuKPCiEFyP+ljI5+MEqci/+LZXRoWgaLqaTnriHe5VWcys9igkvmb17ZQByk6840aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943689;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=t70d/sMMpTy+PU+1wuwu9Ojjk6yRCQECQP7+2cbTg0Y=;
	b=cCYdm17qJCGIj2X4i+pDl741Fi2Se3qkmdt3hmZeJX2rQ6H2vIM19c6m/YuUWGYG818z
	 UA4oSMZAzEqgyLqHXHruVf5Cw4jCiBLdto5DqgwwksKHrj6x1yb70j6hk+HNSsa5qcsQ7
	 gTv+YEpWx3AgGNci3jgXwXCWCRtRve5HFiaU78Dy/YwM74+qaCGjHF6cWUikpQa+uyU/H
	 DlcfiJ4KrsiACn9iPf5NaSbuLo9DTL5gV1/CjjHJ3IQWR0MndsuhqYx+dQb2wMcwSiApw
	 qObgNYLk219sX9ZtWe6fB3rg7kjVTiv2klwCXMX+gZR5X2PMErxv1Io/5OhsgVoanNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZPEUIC7Z;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2CF606A32F;
	Sun, 29 Nov 2026 09:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZPEUIC7Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795943682; bh=t70d/sMMpTy+PU+1wuwu9Ojjk6yRCQECQP7+2cbTg0Y=;
	h=From:To:Cc:Subject:Date;
	b=ZPEUIC7ZDFCBEVf+4IKfS1aaXStSPZezA15P2ebWwrnYh9Q0TrS9+qWR57g+Jl3p8
	 UpNYb81ahbQAB6pyIr5XYm2Vuz4l6gpgowyWNQxnB3EEQLPsFqwx0kTZYOLP8RJK5q
	 rPLCy7Gs95HlrMDIUvOx5qt87QBkHkONL5fEjpcM=
Received: from localhost.localdomain ([39.144.200.205])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 3A698087; Sun, 29 Nov 2026 17:14:38 +0800
X-QQ-mid: xmsmtpt1795943678tfcbufs2j
Message-ID: <tencent_8CBF26AEE0A30976D669C6FF243C03645907@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4AgXIv+l/4jrtZr4LmRAxrdfSZVlqJgQNcudRzJTEY0IGvNevUnpT
	 TUugiUZN+xZ2p0VaTVPkC0MHbXNJrXbGj1VmuQIolPqqE6a3uE+btwY98sF5wPgR7Mc4YnA1rp/j
	 TKCs6nQHaWRSW8Xp1Mysq9n2QRU6hSgQCANgxa9Lcjw7OM/OBL7tMfFXJqpDcCjxJNtB9V2F/YA+
	 YDX9BiqKNnOVViJ0X1aoyUm4XuHwwnGa2GdRRCIPApj5tzMRNZ7OIHbHmcmmwelU4VbKAizq7hMn
	 v44OaumF40kBqqDDJ6AOcJX4popBPBZDzrTavFi4brzQ4n+HDAUyAOnf9aa1Q7AN1sMKTAzNxH4t
	 uXNDjHGW845Plj9BxfTsxUX4mmrq1oOiOyC1h+bmntblCmEdGMnsXP8A5Bd6S7ZY0dwNxKVvQJTj
	 f35mHZHdui1DcKXDlLaoQET4MnrXdbVQDMGTiHE+YFnbuugEl5R/NIboli3YzGRjTNWuqr1TVV0+
	 rUT/3pZdDQ98IR7SKmBjw+ocBYVdx0MqADSsIGP5hbXhTgojD8VPniO45CMXmGfKg5n/RjjR5uEu
	 eevvXfAEVB0AGGdJBHqdUBp/1YVWSu/Prgw/0Wm/x+kPoCveyvCfllNhK4kQ6t8WX6+OKZtgO8Tx
	 r1s4MBSvSduRBjy+02SHYwG56zglWrCI+znL5DEu44xkjbADhavN7YhaPfGN6H67je9gdCzCcYzR
	 UlXQaiUhzyZY5P1TKd0leahAi5f1gnMIdUnQmFY/5GM2tTLPt7c2valAOqgJl3b5JjGJ0c05/lsn
	 xOx5Yq/D7OmCqFltCKSFWByfFlQcbKz696K4ewjLEXnpK7cYOYJ+CTBCTeVy+YoVgeykqg13CTsu
	 KbkSclQ39VEFKpBs43Xf0NoxObmlzY0xCpFJs8wYZ3JcgedHgSDz1tDy6ZO/NloBBgQftv8cT+ZZ
	 CVCYZozXs4vgSCLBTP3zjurcvZDP6XJ4O0jlk3VgSfZPzjcpRhlTAEpb+GlTIZ5eedfIHq9+2Cnh
	 FSLLyvT0d+dZswpqNZ8eMo9084QS7jqFbQsbZIAA==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Abduwaris Nurmemet <daabu@qq.com>
To: linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Subject: [PATCH v2] arm64: dts: rockchip: fix SDIO Wi-Fi on the Sakura Pi RK3308B
Date: Sun, 29 Nov 2026 17:14:38 +0800
X-OQ-MSGID: <20261129091438.4421-1-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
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

The AP6255 (BCM43455) SDIO Wi-Fi module is wired to VCCIO4, which this
board supplies with 1.8 V.  VCCIO3 (eMMC and SPI flash I/O) is also
1.8 V, while VCCIO0, VCCIO1, VCCIO2 and VCCIO5 run at 3.3 V.

Describe those rails on the io-domains node so that the rockchip-iodomain
driver programs GRF_SOC_CON0 for the voltages the board actually uses,
and add the matching vqmmc-supply to the SDIO controller.  Without this
the SoC configures its SDIO pads for a 3.3 V I/O domain although the
module runs at 1.8 V; the resulting drive and slew mismatch makes the bus
unreliable, and the card either fails to enumerate (mmc2: error -84) or
only links up at a very low clock rate.

The BCM43455 SDIO interface is limited to 50 MHz, so cap the bus at that
rate instead of the 150 MHz default inherited from the SoC dtsi.

Fixes: 79f2a1702441 ("arm64: dts: rockchip: add DTs for Sakura Pi RK3308B")
Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>
---
Changes in v2:
- Drop the custom io-1v8-domains property, DT binding and pinctrl driver
  from v1.  Describe the I/O rails on the standard io-domains node and add
  vqmmc-supply to the SDIO controller instead.
- Cap the SDIO bus at 50 MHz, the maximum supported by the BCM43455.
- Tested on a Sakura Pi RK3308B: rockchip-iodomain probes, mmc2
  enumerates at 50 MHz and Wi-Fi associates, with no dmesg errors.

 .../boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts b/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
index 3473db0..9344f9b 100644
--- a/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
@@ -183,16 +183,28 @@
 	status = "okay";
 };
 
+&io_domains {
+	vccio0-supply = <&vcc_io>;
+	vccio1-supply = <&vcc_io>;
+	vccio2-supply = <&vcc_io>;
+	vccio3-supply = <&vcc_1v8>;
+	vccio4-supply = <&vcc_1v8>;
+	vccio5-supply = <&vcc_io>;
+	status = "okay";
+};
+
 &sdio {
 	#address-cells = <1>;
 	#size-cells = <0>;
 	cap-sd-highspeed;
 	cap-sdio-irq;
 	keep-power-in-suspend;
+	max-frequency = <50000000>;
 	mmc-pwrseq = <&sdio_pwrseq>;
 	non-removable;
 	no-mmc;
 	no-sd;
+	vqmmc-supply = <&vcc_1v8>;
 	status = "okay";
 
 	brcmf: wifi@1 {
-- 
2.47.3

