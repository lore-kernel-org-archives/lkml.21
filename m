Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883145;
	b=xHvDILq3SR80Ckgv6p+8sns13kUeTCTfa0+PG3mNqf//bIuIq3UwufNeCXLmNm28yhz+
	 HoYM4PWwrJbtCPLdew+JeChMHCBrXtLW4DTpPGXHHy11VpcTk0SfitA6Ui3QfWLvy5eLx
	 UA5x+mX6fJZGx9IRLYE0xHuDEr82tvS+AIrr6EhUUejIeH/pzsig0TSj21RkgeyMXYsgf
	 dzWDRNx8w3XVqg/M/rJTe/2AeWUXI6A+oxgKj8WJmYu10X0J628RtSUKNeu205JkyehAw
	 OmtZ6o18CRCrd2JW80jJ+BR0r3yM2ZNcB5yO4XI+hR7WzQ8JVnZmRI+LCzDSUBxN1uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tAHF+TITZ35IGaejvm50PMqt3Yg/bRRKhoqQPSvCUwA=;
	b=NeNXFG4s60uIQIu/b2/CiCtvQA9Ms9xKMLAhdMuOvwnmjvhwF2OE5pwK8U3edtMQkQvy
	 bY6Tr5kT1bk6PKhk6BJ8zylXzg1xX6omwKSmCPSLIdLWxz+AzL/pFJGLNiDML6j+MFvH/
	 1jmxgWrTK7jfTGgwdUTxC30hJevZA1mQX2KDfamD9LezjFUMBDSRaD7q9isLVbriQvsvx
	 jDP7LXBm7AxTl5rYenhrIKEC32J39QU1gwxWRijCNRlRNcFSeRR3VPAxACO5HvyKIg9m1
	 XihU3AapcZflkJ1dIYDtg3KGTrmgL68ob916Vsi2669uibvXVmUrxFUhWUg6A5BCH0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ee8XwZeh;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA44606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA44606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ee8XwZeh
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso3585a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797883144; x=1798487944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAHF+TITZ35IGaejvm50PMqt3Yg/bRRKhoqQPSvCUwA=;
        b=Ee8XwZehDcbKDP3MrD8Jc9GhaOcCo8cmA5846mmFfdwqLPACh2XHCFCcF9REANhYtJ
         9qotHyyoKmDquhcFQbpENq9zF7uOAnZ91zsKrdY6HNamm+0aOGc2ApIqDRUXoGBP8MAJ
         5kxqEQ06y2KLbL54VWHM0gZiMy1ISyN+5C0eYzrjigkldqna6Vhm2LelbLMpxIE9Rx5I
         MIusIXa9D432XgoSBw/vzcnPMwDrxPFWZIzP6Axj6ypsPCEQTdJ/ZqlKELw7YyhO9i6z
         Phi9EBt35/U+ZkGAXEedEIAoNfo7k+/t7Krbwptny7bMdY/NaWH6eatOikDQ2j0B93FL
         cW1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883144; x=1798487944;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAHF+TITZ35IGaejvm50PMqt3Yg/bRRKhoqQPSvCUwA=;
        b=H3XhkTcbhiPxz60zOu0hM0mQ7rzPjj2U915BnnDVKVy6ZCGPyc3qjT0WyZRdsJPAQC
         QOCh8bJZT/1EFgM2r8lLNz/fc+sraUv9XeZ629QLuNwbdShLyO27H5xROJ8vDH2Ngnf2
         LGFvPxxEcvrbeSEQBY5+aIfT7D9H48VqR5Ny2sHr2wMc9mIi20IXRs/2/o6iHDM/Q7NP
         mDnEjPAxKP9ZZYbE27dL7N9xwl7VSKvcNLc7VIOOq1LTCeQPyboMVy8uJxKLLC4ZdHEF
         3vS0tEjWNvxdqmQFmUa+TQQwl8rijt/WZS5vPBwcSWPSLstSdxisDEEwh6VMdMyVFTpN
         XwLg==
X-Forwarded-Encrypted: i=1; AL+hErGQFhmNmkP8BufmcIDFurO3NLNg5tOQ+NpYonP60gxv3fyvFlun5MuXu8tH1whPvP6ZIq6l4zxnnyuquOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6fC30tOY+GM8Ffebj5kMUpxip9YvZdw5i/N9Yzr8Iwx7njdiU
	HJL49w7YsvFLR6uXnYZI1F/H8lpZVBLJUiMXBPCri/HSzLyKHvAF5YrJ
X-Gm-Gg: AZFdTZf+GhK8EJJTlx9523WAdOrx3leHyy7TAiu3uVGKMQB522kWo3yF4XBrZTcoX1E
	F5HYX96SsPRCYYBUBZ2LAks03MpLXBqZecnO7asGMwjjdbkPjQgFe6M5Zh7cLIBxzZ3I/a2z3f4
	RwmSMZxurd2tb2DY1iQBupI1QaY89AQLva8/GDgJFoimVpZrkqLckcn5MxRZ/3/nj2XhuarIxtw
	lDasb3JON/tVbsM91MZGL6itQ/PFlFy5zaArwK3Yux3e9Rd2XlBTcUILgrAFoNOCgmuIltAqWVS
	oHQajz6acJgXzqcKk6SozxnYx3P50nyOjuKpPJ0f6Q5xHu2pGn4fn0QOgRm4CXMLx+OP5JElEET
	GrCd+uVeuIv5SicauvyTFPAxNv4eS7QBMClYvqC52pymMxA4kPQBChVJi9i8aIAHOLrm6wwShp7
	NT5MjM0g5GZQV4/st/QbvCxlVlxnPKQCtr2EFdyHWGzHSiVf18FDaiTFfTvyb602AwLwzkOmbNa
	1OTq36IEyewP47ejak19J5QHuJ6v2NJt/fBumi4zYDTlyUTZAk4XMHvcQC+M/dT9xxrgzz9Rghg
	rIiLeVWIwem92rui1EXNe96bm7cItDcbdLjjN1cLGYhIEWaCVPGEdDKmlH2LYLJuFg==
X-Received: by 2002:a17:90b:57c7:b0:3bb:7a8b:5374 with SMTP id 98e67ed59e1d1-3bb7a8b5544mr3821519a91.54.1797883144121;
        Mon, 21 Dec 2026 11:59:04 -0800 (PST)
Received: from [192.168.0.107] ([103.127.20.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm7612788a91.14.2026.12.21.11.59.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:59:03 -0800 (PST)
Message-ID: <5ebc32a7-88bf-41a1-8b62-f83b2971c33e@gmail.com>
Date: Tue, 22 Dec 2026 01:29:00 +0530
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
Subject: Re: [PATCH] HID: add ALWAYS_POLL quirk for YJX-CHIP EWEADN wireless
 receivers
To: Liang Haowen <nbg2974@gmail.com>, linux-input@vger.kernel.org
Cc: jikos@kernel.org, bentiss@kernel.org, linux-kernel@vger.kernel.org
References: <20261012154240.33221-1-nbg2974@gmail.com>
Content-Language: en-US
From: sudu <delicious.rice1234@gmail.com>
In-Reply-To: <20261012154240.33221-1-nbg2974@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello, Liang,

I came across your patch while investigating another issue with the same 
chip--YJX a8a5:2255 receiver. For me, it exposes three HID interfaces 
and one of them declares the vendor-defined HID usage page as 0xff01. On 
detecting this in drivers/hid/hid-input.c, the kernel seems to be 
mapping this device input which is meant for HP keyboards incorrectly to 
KEY_MICMUTE, KEY_BRIGHTNESSDOWN, KEY_BRIGHTNESSUP. When the device is 
initialized on my fedora KDE machine, the brightness goes up and stays 
locked. The microphone is also muted. This bug report by Vn Vx describes 
the exact same behavior: 
https://lore.kernel.org/all/CA+WLfv-aeXTO_AUot5jF+YOTv7ZxKowhmcWTrx=e+3CUFXFDzw@mail.gmail.com.

Now, I see that you have added a quirk for this chip separately in 
drivers/hid/hid-quirks.c related to a polling issue. I was wondering 
whether you encountered anything similar while investigating this 
receiver further. I'm trying to investigate whether an additional 
device-specific quirk could prevent these inappropiate mappings, 
potentially alongside your existing HID_QUIRK_ALWAYS_POLL quirk.

Regards,

sudu


P.S. I'm new in Kernel programming and mailing lists overall. This is my 
first post in the mailing list. Please excuse any errors that I may have 
made and guide me for the same. Thanks again.

On 10/12/26 9:12 PM, Liang Haowen wrote:
> The 2.4 GHz receiver in EWEADN G5 wireless mice (YJX-CHIP A8A5:2255)
> presents its mouse data on a standard interrupt IN endpoint. usbhid
> only submits read URBs for an input device while a userspace consumer
> holds it open, so on boot or replug the mouse pointer stays dead until
> something opens the node.
>
> The same receiver ships with a number of other EWEADN models (A6, A7,
> E7, E9, E11, G2SE A, GS02 Pro, S7, S9SE, X23), so the quirk covers
> the whole family.
>
> Cc: Jiri Kosina <jikos@kernel.org>
> Cc: Benjamin Tissoires <bentiss@kernel.org>
> Cc: linux-input@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
>
> Signed-off-by: Liang Haowen <nbg2974@gmail.com>
> ---
>   drivers/hid/hid-ids.h    | 3 +++
>   drivers/hid/hid-quirks.c | 2 ++
>   2 files changed, 5 insertions(+)
>
> diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
> index cb7f16d..1ccdfa5 100644
> --- a/drivers/hid/hid-ids.h
> +++ b/drivers/hid/hid-ids.h
> @@ -1633,6 +1633,9 @@
>   #define USB_VENDOR_ID_YEALINK		0x6993
>   #define USB_DEVICE_ID_YEALINK_P1K_P4K_B2K	0xb001
>   
> +#define USB_VENDOR_ID_YJXCHIP		0xa8a5
> +#define USB_DEVICE_ID_YJXCHIP_MOUSE	0x2255
> +
>   #define USB_VENDOR_ID_ZEROPLUS		0x0c12
>   
>   #define USB_VENDOR_ID_ZYDACRON	0x13EC
> diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
> index 96a36c5..92bd84e 100644
> --- a/drivers/hid/hid-quirks.c
> +++ b/drivers/hid/hid-quirks.c
> @@ -222,6 +222,8 @@ static const struct hid_device_id hid_quirks[] = {
>   	{ HID_USB_DEVICE(USB_VENDOR_ID_WISEGROUP_LTD2, USB_DEVICE_ID_SMARTJOY_DUAL_PLUS), HID_QUIRK_NOGET | HID_QUIRK_MULTI_INPUT },
>   	{ HID_USB_DEVICE(USB_VENDOR_ID_WISEGROUP, USB_DEVICE_ID_QUAD_USB_JOYPAD), HID_QUIRK_NOGET | HID_QUIRK_MULTI_INPUT },
>   	{ HID_USB_DEVICE(USB_VENDOR_ID_XIN_MO, USB_DEVICE_ID_XIN_MO_DUAL_ARCADE), HID_QUIRK_MULTI_INPUT },
> +	{ HID_USB_DEVICE(USB_VENDOR_ID_YJXCHIP, USB_DEVICE_ID_YJXCHIP_MOUSE),
> +		HID_QUIRK_ALWAYS_POLL },
>   	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_LOGITECH_GROUP_AUDIO), HID_QUIRK_NOGET },
>   
>   	{ 0 }
