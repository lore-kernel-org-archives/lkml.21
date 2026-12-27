Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375937;
	b=n8d3pPo/D9gGt76B67pmDjf60cGQMPZlhYDn+6BPtmlZSrCFw69uy5Tx5DjkfXqHtjey
	 /NZYttUC4HUJHAMlCSoyEPWSp2F5LjhHXaRsniclGoMhoAqurY5zI6aVWqFWg59a6nECt
	 1E/gk0jZIaoip+3+Ie/+NyZsR8H470qddBEYTL0VQ/qwp4fQt69+vEbagAUnPi38SthLm
	 AYBghuq99Pwg60hAGb7Aec3htmzE16EDjlSnqnOZXC6jMsI5/drSyQiJ4wU84R9ZByPe3
	 VJdP0fAqb+c9Aj11PTuXdJ5JAZa/kGQBvuQ5KRG9vkx19Gd1D0aLHkPHy1jnKJGolVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375937;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nJkdBTozN0OtBmpmdcBeR6tsbym4I+bL0JpH6nRht3U=;
	b=EHTXnj1snlHN8jiHAtgZ5hkLdS0tASLV9jFoCRtfeQ+TCSBp+Y3vOSqEXRQTRRMSOtPh
	 wSGidUBnee7yUN8xhbf3V3a2Zf2T71wOvwstAgABF22pQ+gIkzvXoxJhjd9sH4b93tXNO
	 NFk4ECfrb9wido88+iGKLODSt+xzQPcGXXBLaqcHlQEKjLKhBIslezvgysYcE5svk9usj
	 qIueJRK0e1B5Tag12t4t7c8LHfblNozNykSIOOdL8EEoiQQm0YTZwBYafNK0McugW7LND
	 +l6+v8qJQwW1Q3uN5Ob54OVJBVypyCYS9HTP1PiiGRyIEpX1UQieXMxaDmV2ui1NS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alistair23.me;
	spf=pass smtp.mailfrom=alistair23.me;
	dkim=pass header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b="R9cgV/JD";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="GS0lu/gW";
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BC3606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BC3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alistair23.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alistair23.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=R9cgV/JD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GS0lu/gW
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 42F6614002AC
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:52:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sun, 27 Dec 2026 07:52:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm1;
	 t=1798375936; x=1798462336; bh=nJkdBTozN0OtBmpmdcBeR6tsbym4I+bL
	0JpH6nRht3U=; b=R9cgV/JDaxZ/0k5efWWhznBtQkZ+mwWDLTBOWAEyXThkfKbM
	AxEjb8UVush3zVy3FaWdyGCfdR+swJlwk/mRRiEXg7SVKdmw1zFZZ8mVjAmPihN0
	aPKKkqk/k1iuo0U3Ide+h6lJsTp5Na05f94lIxnCiG5+tMmMjnZnAa0Pz4wmwqhD
	6fVUZLQcT4GPgMV/lX64gEqFXdfgymndB4SLc77ewl8O0Djd95ItcUUcNWGuyoiS
	aKLg7ATGw0OLcnf2tGPn4/nvxdkobnxGnxWU3JuAO/tSDCt54cXPhxWTi9wsiuAj
	57YAqhE6jNzHoQrEhITuFaGSk92PK7d2yWOYMA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798375936; x=
	1798462336; bh=nJkdBTozN0OtBmpmdcBeR6tsbym4I+bL0JpH6nRht3U=; b=G
	S0lu/gWgAJnZRcyq4cS+8Ol6Wxm4lYhu85RTrVSHcBrd1y5YUVi3vgG+IA+uxhx+
	JcG0AxnxVa/qZvulGEvTOkLhnPFU8UE01GikcxBa94RO5DBLRQ65vUqaMi/+bslc
	jwueJPWdh4Xw9ZOYPKkWvnAdXyJhgD6tZtB2UbSdJ6z2BwBQRv3A2QUItgktcIVe
	da2jQ1vCQ0bPpPMYkWL963h9O2qAQgxmIn+B20PJ4mX/HezfGClQehXQhpnwjJWu
	8bU9ujnUcYr0W4QD6tn3HqQyl8myL5UbQl3OMUG9XCnUrsouRXb+DHm4C0xTcITJ
	HIaYG7Soj8h90Xa5dtaYw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798375936; d=alistair23.me;
	mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WqdMTRruo4xzbGiPSsJ7GQh0L2Hbv1rxsbwCFbgb4HV8b9M
	HbNmHJ4DrmsvGtyeHtnvM1meXSvofUe4tuld06L2aDDVQvnpf51RBIa9HVZ8Rgmu
	g2K6kwOqCRfn1Xy+L9Kj7sioqrLUDpVYbp8JzGYSZRwCbXIfEaTWcOcoaz2mjxgv
	uJukPcGPyAYDdYaTfrsz0r1uwkv4WLgvNFog9xpIrnf6+HUgScBV+xPVS2ICHFZl
	ERiq91i8PzKN94OKKcWgK54jjuG06XeubcLcKaH2eDjTh+AYkA0e0EeQjKNYFnnF
	0moemFFgnCkTRx1z6I7ppCTaTg0dj2FgTA+hWtA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:wm3Tr/UBDNIpYHR94x9EvNCK7nPnOKpUdqKoUokIpYg=:fVH09yrW7Ne+T0D33RG5+pz0ldS0OumPiRoi6J6xP7M=;
X-ME-Sender: <xms:AAoxa6P-Elax_6yOqleYMW5uZ4y6-pAlJn1fDuTYULnSisdzqgCeAQ>
    <xme:AAoxaxGvH_rBFgIDTbQFrH0qRHErFVLChhkXPJfSElkMx6BhZvxLPxmjuiuwfzbpn
    pAg_7hEzzvfmlsXBqqKFYmpb9J8LIjl8XA7MRdc_c1SLxTsQ027VyEe>
X-ME-Received: <xmr:AAoxawzeC-IVuo6L7gwg47kFPbTLWsUkxiN-FUq4pwY0SbbdknuBSY8BFq_m_mGZCQ>
X-ME-Proxy-Cause: dmFkZTEFhEMGb4+Kr6qKSk1qvv+qaLlInKRom3qu03qSLx5taevzSxuEQjOlLtVkJqt1x1
    L4cjbrf6U71hV4eincsURTssBe+wgZ8599r6yxUBU1bEmg6sq++4y8EAYk4hr2klc9Ws2g
    66u1o/HjtAbp1gPH4Dk9D4EbDgwqp25ELubMI+/kEMO5pN9PGI+byLUhbmG+w91KHPJ+pu
    qx0zTRhNRj6WGO03qFBsY/8XrvCPYDjHoOC9nTIK0hu9y0hSG4dy1KSJH/uNGtYeIoMFep
    YfAOS0Ip0fT8mWiAdIaUQt8pxQxxmNPFt9IInXZEQYoT5kB2Sq2rj6XNJ5WDAWUxOuGweX
    y0HzT9i5jLwGFWeVcSYiVusncKAWDYKc1I2/HlbtTJFcezUWJAoi6BVRrFZD50o3kMaJcV
    NcEmapJTnjbaf7IMxB7mV8z0pXsIMZPHNVFiwm8OQvCirtjuBNVofpW09zQG7NxfzOVm4Q
    Kw/pzp7dLfYqOjsdd4MalWZTqFfyizzBbkT1wKcwXA8MsjtMJ4DkzSyuNkwj6syYjSYXOp
    klgj2iHt8NuEmWEQxOehhyUs950qbVzF3tjxIWEfnOZCTOtQKlblAeMiuIToHEeJ5yWwmR
    yQueCZ/eRy+t3gCKLf1fSjSI1Y9jVsfbjsi2NBtbp5scOVLf7tAp5LdbRv0w
X-ME-Proxy: <xmx:AAoxa6rRBlbgu-uo1Ux0FBXZyj1TDpa0TTYVJM0UD0ocArCrlesdBQ>
    <xmx:AAoxa-ki7vJvo2GqESeXUlFZlyTQ8A1fO263y4a0BXHShyFdrxjQ2Q>
    <xmx:AAoxa8XS-wTVj5aadCASOOgyW4NQso2rWQIxmi-tetrH8cQwKozrHw>
    <xmx:AAoxa6rGGxvTFcjqB7ZRDCLVNDhDRJTdKoQp2ydGzdTYWMyAu3VPyA>
    <xmx:AAoxa0WLYJryWn4aaOf9JTs4AZv1EC-QtPTBNQZvW8Dpr_qHvClEdnZf>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 07:52:11 -0500 (EST)
Message-ID: <e6f05a20-2be3-49f0-9345-686098d35da9@alistair23.me>
Date: Sun, 27 Dec 2026 22:52:10 +1000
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
Subject: Re: [PATCH 2/2] Bluetooth: btrtl: Add support for RTL8822E with UART
 interface
To: msingh2127@gmail.com, Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Vasily Khoruzhick <anarsoul@gmail.com>, Max Chou <max.chou@realtek.com>,
 Hilda Wu <hildawu@realtek.com>, linux-bluetooth@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-rtl8822es-bt-v1-0-106cae069e73@gmail.com>
 <20261222-rtl8822es-bt-v1-2-106cae069e73@gmail.com>
Content-Language: en-AU
From: Alistair Francis <alistair@alistair23.me>
In-Reply-To: <20261222-rtl8822es-bt-v1-2-106cae069e73@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 22/12/26 19:29, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> The Bluetooth function of the RTL8822ES (SDIO Wi-Fi with UART
> Bluetooth) reports lmp_subver 0x8822 and hci_rev 0x000e. Its firmware
> patch has project ID 33.
> 
> btrtl already detects the 8822E through the vendor register read, but
> the IC table has no UART entry for it. It then sends the drop firmware
> command (0xfc66), which resets the controller and the H5 link. The
> next register read times out and setup starts over, in a loop.
> 
> Add a UART 8822E entry with ROM version, configuration file and the
> MSFT extension, as for the 8822C, recognise project ID 33 in the
> firmware, and enable wideband speech for it.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Reviewed-by: Alistair Francis <alistair@alistair23.me>

Alistair

> ---
>   drivers/bluetooth/btrtl.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/bluetooth/btrtl.c b/drivers/bluetooth/btrtl.c
> index 35a2c9d3380c..c3f1e8b1fc78 100644
> --- a/drivers/bluetooth/btrtl.c
> +++ b/drivers/bluetooth/btrtl.c
> @@ -69,6 +69,7 @@ enum btrtl_chip_id {
>   	CHIP_ID_8852A = 18,
>   	CHIP_ID_8852B = 20,
>   	CHIP_ID_8852C = 25,
> +	CHIP_ID_8822E = 33,
>   	CHIP_ID_8851B = 36,
>   	CHIP_ID_8922A = 44,
>   	CHIP_ID_8852BT = 47,
> @@ -257,6 +258,15 @@ static const struct id_table ic_id_table[] = {
>   	  .cfg_name = "rtl_bt/rtl8822cs_config",
>   	  .hw_info  = "rtl8822cs" },
>   
> +	/* 8822E with UART interface */
> +	{ IC_INFO(RTL_ROM_LMP_8822B, 0xe, 0xc, HCI_UART),
> +	  .config_needed = true,
> +	  .has_rom_version = true,
> +	  .has_msft_ext = true,
> +	  .fw_name  = "rtl_bt/rtl8822es_fw",
> +	  .cfg_name = "rtl_bt/rtl8822es_config",
> +	  .hw_info  = "rtl8822es" },
> +
>   	/* 8822C with USB interface */
>   	{ IC_INFO(RTL_ROM_LMP_8822B, 0xc, 0xa, HCI_USB),
>   	  .config_needed = false,
> @@ -668,6 +678,7 @@ static int rtlbt_parse_firmware(struct hci_dev *hdev,
>   		{ RTL_ROM_LMP_8852A, 18 },	/* 8852A */
>   		{ RTL_ROM_LMP_8852A, 20 },	/* 8852B */
>   		{ RTL_ROM_LMP_8852A, 25 },	/* 8852C */
> +		{ RTL_ROM_LMP_8822B, 33 },	/* 8822E */
>   		{ RTL_ROM_LMP_8851B, 36 },	/* 8851B */
>   		{ RTL_ROM_LMP_8922A, 44 },	/* 8922A */
>   		{ RTL_ROM_LMP_8852A, 47 },	/* 8852BT */
> @@ -1311,6 +1322,7 @@ void btrtl_set_quirks(struct hci_dev *hdev, struct btrtl_device_info *btrtl_dev)
>   	/* Enable WBS supported for the specific Realtek devices. */
>   	switch (btrtl_dev->project_id) {
>   	case CHIP_ID_8822C:
> +	case CHIP_ID_8822E:
>   	case CHIP_ID_8852A:
>   	case CHIP_ID_8852B:
>   	case CHIP_ID_8852C:
> @@ -1549,6 +1561,8 @@ MODULE_FIRMWARE("rtl_bt/rtl8822b_fw.bin");
>   MODULE_FIRMWARE("rtl_bt/rtl8822b_config.bin");
>   MODULE_FIRMWARE("rtl_bt/rtl8822cs_fw.bin");
>   MODULE_FIRMWARE("rtl_bt/rtl8822cs_config.bin");
> +MODULE_FIRMWARE("rtl_bt/rtl8822es_fw.bin");
> +MODULE_FIRMWARE("rtl_bt/rtl8822es_config.bin");
>   MODULE_FIRMWARE("rtl_bt/rtl8822cu_fw.bin");
>   MODULE_FIRMWARE("rtl_bt/rtl8822cu_config.bin");
>   MODULE_FIRMWARE("rtl_bt/rtl8851bu_fw.bin");
> 

