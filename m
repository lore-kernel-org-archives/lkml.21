Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014724;
	b=3PX8Lq78Q/nRJ1yYm3km2uk1Mq1EKC+DrR0YpTUG641rHrim6OynLhkJ4fMaZfTG6lvk
	 hiC4ul6jVH5VkSxKg9Cci0606hLlUxVqeKShrKoLHy6IqldkwOAU6alYfsmgvt4Vwv1qK
	 KGbdikEJ3Ar+eYma0qpOzZM46GKRCeBdjmlbMn7HOCOawHiFDmFRMk+jNFKVLpd8ZhVB4
	 IIB/nN9VyzkEjtoXuCB0oUPnXGtqcJsM8StZXV0QbUwNbSBQt5/O3qSpvK3pcody9RCU0
	 199L23xruR+e3QCicUFbiNJGV1a6YWFvmz7xLErBeV1rTWYeZWT+wMZkbdZHxGWGfLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014724;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=HchdxDzeU/JkO62/yZWbf2qvNYP/db4y3SSEpmInqS0=;
	b=HfiD2fp4UH5QOfjccQvXWoImMImSyt0mLqsCUk2OvpBr0a9+leh6zV2HBkeik/h68mwL
	 Ev9RSGETooz84/TrqtJDt0WGgv7loaiRcdhYmQLPypPyyH5tpyjJ/Nbl539+XoBkjAkYz
	 4a9uLzHqGVz5tRUKPUZvE7yQiY3xXyj/7veDJq6wHEqk/00K2WhWFvXIurg2XmtizH6Rv
	 0zYuh6kQNW38TkeBrHg7yoRXPZT9Y91nAq7ePxHZMUTSgDUKLjo8Ss7o78m0X/BUTxvDm
	 oaTqb8zrVbcufRDyfr60y7kexevarbwyqk3nK0fvfCS5f0Y7SeLJeDEurvhiTy8b3Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=YdMyXOrM;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA63606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=YdMyXOrM
DKIM2-Signature:  i=1; m=1; t=1797014721;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:N5O9PVhciUVr0VQdjIadJXxDSK3q
   VlCWAHOEtUf0AtPiSvgHUsf2MEpyG7KBZvkV/ZxiHkbYCXCxMO3nzrFVz8jG10lFneQ8XYv9XtL
   btCM6/GFG9HTaemQcSUlDUA9kXTp+LXdiBD190v3VZ7NiTB8ATdLmDixlab5kWkuGriLTRjoPmk
   OGJbMjNGAzg+QnCyNcvkobi1IaHb7p4X2diTe8czaL9dF+uCKeQ1kwmPj2TIOSZISkTOj8g4QVD
   L2M8bng87NUXwsveSKrkWI827trM1hSCWJzoJZcy+g2pUdy/HB849AIQox6OTRz3cW1YsqllQOS
   JfQ5Zj9Im1TZQw==;
Message-Instance:  m=1;
 h=sha256:
   FYLf2RnsBqC2Qp/o+R1xrbM/+WZA+fRMJYzjZikY95Y=:
   mPyT15JDwvLyk+PhDCDKFnOXi0svH6bmoxRgRsWU9SE=,
  sha512:
   f8e1ZF5K64z5Ll7UYFBisA/xFgGOEVQfN4WRV3fIID66SBPRY+/1k6M+t5r2Z5DKGZT7GfHBf+9gSf2P0SGiyg==:
   gRINneKiYgRxxbEBNM/ZPP7uSadzYWHEQFP0dZO08gsHfIg7EaxE656OcM8kZjN5CalWy2xRD8+jwJ2qO1Hy1w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797014716; x=1797619516; i=wahrenst@gmx.net;
	bh=HchdxDzeU/JkO62/yZWbf2qvNYP/db4y3SSEpmInqS0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=YdMyXOrMQFhvDe8ueLTQInQymFWZl106OU0dO8tFR7J73xI7555RGV5QXR+qohWl
	 ENSDxg+wfroCBdRPCL5qB16Uhzts0iH+QKkEyqMnhlEzgfbtoTcylUgDXVAAHJX5Q
	 DWP7M+Pkw0XT8dXic5HKm/0hw2UTRSoRj2QZsO2FQzZGFh6W+RgdtjsOm/l6cMx3E
	 IiVPgF9ggQPjJ8dUs4r2+mZIf8bODlA24gg2EwIywSrNsQHulj12vEiWl+25mwuQ2
	 nKQVS+EadK2r/u7Ye/kFsNi3avsijYsrcG+Hs7o3Rc7xUYBS5EC+HpX5FPPG+ycr+
	 GIos1T071GDUOA+s/g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MuDc7-1yPw2r0p01-00ubZt; Fri, 11
 Dec 2026 19:45:16 +0100
Message-ID: <60b263ff-b0f0-420a-8420-20b95b7faeaf@gmx.net>
Date: Fri, 11 Dec 2026 19:45:14 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Add wifi0 alias
 and local-mac-address
To: wmartindale@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, "Ivan T. Ivanov" <iivanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>,
 Stanimir Varbanov <svarbanov@suse.de>, Peter Robinson
 <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>, linux-kernel@vger.kernel.org
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
 <20261211-rpi5-wifi-bt-address-v1-1-63c92e781bb8@gmail.com>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261211-rpi5-wifi-bt-address-v1-1-63c92e781bb8@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:yh+DUeJ2/FPZPeeEnl7TwwSkCCpqx16tHvY4iMjoSQaP1PolVch
 e15SX77b2th9Yv0TwdsejwbEi0lOanfts47kKJBcB8z6oKiozo9++7R9sKn7LSMNmcuVRfX
 +vZpGt/w+DJFTKfS1JAci5AP+YD6i4HLITM+gwUYl7Ht6BwqgyPDS+5Y2QZdkQQDYEWsSjj
 1sgySdX/YeQ+eTNPeNLAg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:jpALEvfq/xw=;vNjtygJVEcG9XrwDOGIf/zr8RLW
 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
 BhVqWj20/54lZha

Hi Will,

subject suggestion:

arm64: dts: broadcom: bcm2712: rpi-5: Make Wifi MAC address unique

Am 11.12.26 um 19:14 schrieb Will Martindale via B4 Relay:
> From: Will Martindale <wmartindale@gmail.com>
>
> The Raspberry Pi bootloader passes the board's Wi-Fi address to the
> kernel in the local-mac-address property of the node that the wifi0
> alias points to, as it does for ethernet0. It fills in a property that
> is already there and does not create one. The Raspberry Pi 5 device
> tree has neither the alias nor the property, so no address is passed.
>
> brcmfmac then falls back to the macaddr=3D line of the NVRAM file that
> linux-firmware provides for this board
> (brcmfmac43455-sdio.raspberrypi,4-model-b.txt), and every Raspberry
> Pi 5 comes up with the same Wi-Fi address, b8:27:eb:74:f2:6c.
>
> Add the alias, and an all-zero local-mac-address for the bootloader to
> fill in, as rp1-common.dtsi already has for the Ethernet controller.
> The interface then comes up with the board's own address. An all-zero
> address is ignored, so nothing changes when the property is left as it
> is.
>
> The all-zero property was part of the first posting of this node [1]
> and was dropped when a review comment asked to. It turns out to be
> needed: with the alias alone, the bootloader (2025-05-08) adds no
> address and the interface keeps b8:27:eb:74:f2:6c. The Raspberry Pi
> kernel tree (rpi-6.12.y) has both the alias and the property.
please try to make this commit message shorter. Three sentences should=20
be enough for such a patch (drop the explanation what the patch and just=
=20
focus on the why, also no need to explain the downstream situation).
>
> Link: https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.d=
e/ [1]
> Fixes: 55ec7b1b9726 ("arm64: dts: broadcom: bcm2712: Add second SDHCI co=
ntroller node")
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---
>   arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/ar=
ch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> index d81498fd5..14cbdaa89 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> @@ -12,6 +12,7 @@ / {
>  =20
>   	aliases {
>   		serial10 =3D &uart10;
> +		wifi0 =3D &wifi;
>   	};
>  =20
>   	chosen: chosen {
> @@ -225,6 +226,7 @@ &sdio2 {
>   	wifi: wifi@1 {
>   		reg =3D <1>;
>   		compatible =3D "brcm,bcm4329-fmac";
> +		local-mac-address =3D [00 00 00 00 00 00];
Could you please add a comment like:

/* mac address will be overwritten by the bootloader */

Same applies for the other patch.

Best regards
>   	};
>   };
>  =20
>

