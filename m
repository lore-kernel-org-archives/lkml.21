Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765896;
	b=lV79KJoT7+v6LJiqg0Y/senalj3rlKVS+YV4cS2i9tnakiO+C0cs0wdT/zKZi1+YG0yc
	 Ecja7AdIMAXeU2/fcy7qG2IitiyF2s1C6jn7qjyo8afhwGwfri38DRCxL2DZc/751bV3P
	 NxQP0fp6Ip0VfL2XD2Fj8RE+2TpL8ukZEvC7ut44j1ibx/mmSSORoDVlyaIwY7Ootod0z
	 QKvjuVLqfWFPNd4QNQsU9S3azNAZtHMUaFPM8+sfKhpcwujoq1r46epb+RBMyelRo5w0e
	 I+8mHHWskfK8YDerRvPrYn7QJRXuqX2BDGNQIE1w0LVZYPIRbHjIw0jwH+9nSjDcOnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765896;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cg2z+HcuDFJd0HeaobR80wcmsvwOeInwt4tc4rWcSt8=;
	b=vWq6R008Ljsus6xI2G1OtAHjEdnM6cWld4SfWXULBMTVhx7d5Q8NSe7J3HDbH1sKfSfb
	 j3fS7nnSIIV2jDlAx3glx7SL7C8PpydmewA8Oh8SZH8Co2bKZbVwqZyKxEf9ydsAWRfFg
	 VRF1CJ4tA0iuuoKEzU/cJ0M/G4NHZLZ8MZEXOLKtsHQ/575CmSqvt5NeyJQDlwGMwqssf
	 YzH7Rkr4cYQy1//CmjGUX6e0karCfjCYFLfC534PFGGORXrTgL6aPx/avalnIdev0+KbD
	 dLDAQclScSbKPwWOXpa3uahGghBQh84Rlpc1vyjhMuXFHuQhft7dINMnRHooLO17APg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=N8CVhkxe;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC65A606A32F;
	Tue,  8 Dec 2026 21:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC65A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=N8CVhkxe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=cg2z+HcuDFJd0HeaobR80wcmsvwOeInwt4tc4rWcSt8=; b=N8CVhkxe5q75oCYlu7tK9c0LmN
	3PRuGyRRYsVECpjnpr1d3iQn2ka/274rduSmj+qM2nOU0cguahPtjr0gLjcsW73o5rWRlQC3eAQZm
	oPOQCDqBFrBuXMhfXw446Y7kNOO4SZ75unGBt934MIS47guX953Bh6lF8z5cwd22zKjv+EtLSkrJ1
	6bOJdL8614tuMhqXo+hMgJBho4gXaV1AhVCaspi3keKf6bGoZKIgj5joFQRDt30aI0sju75pw8mTE
	1Ae1+tHHPcwqKBZRGTgHaqbJQNCBkiCOuszFJp/T4QzphjM0/kyZ4pIE9oJ2xtwjP/SttF61Tu76f
	t4tyZKxg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] arm64: dts: rockchip: Orange Pi 5/5B ethernet, SPI NOR supply and USB-C DP
Date: Tue,  8 Dec 2026 22:37:57 +0100
Message-ID: <179676587327.2470885.4121775995722439201.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261111-opi5-dts-v2-0-821f666418a6@gmail.com>
References: <20261111-opi5-dts-v2-0-821f666418a6@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Wed, 11 Nov 2026 07:19:48 +0000, Arun Iyengar wrote:
> Three device tree changes for the Orange Pi 5 and 5B:
> 
> 1. The YT8531C PHY on gmac1 is described as "rgmii-rxid" with a MAC TX
>    delay copied from the vendor kernel; the PCB adds no delay, so the
>    correct description is "rgmii-id" (as the Orange Pi CM5 already
>    uses), with both delays in the PHY.
> 2. The SPI NOR flash gets its real 1.8 V supply instead of a dummy
>    regulator.
> 3. The USB-C port gets DP Alt Mode: the FUSB302 connector advertises
>    the DisplayPort alternate mode and the graph links the connector,
>    the USBDP PHY and the DP0 controller. It uses only bindings already
>    in mainline.
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: rockchip: use rgmii-id for the Orange Pi 5/5B ethernet PHY
      commit: 1d7fd33c469f5ac4d428e0caf996c596b5da2c05
[2/3] arm64: dts: rockchip: add the SPI NOR flash supply on Orange Pi 5
      commit: 31b24143c5fece7097117be7f91cff6deaa47495
[3/3] arm64: dts: rockchip: Add USB-C DP AltMode for Orange Pi 5/5B
      commit: a261983746bf90b8be01a18605862b2ecb23ea4f

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
