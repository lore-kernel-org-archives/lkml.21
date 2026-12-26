Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326243;
	b=nmFjuhmLsPw0pqFBSgxwlFLpyKEWRwqRgs3WpdmtKzliYL9TW2kw9Xf60WLpjsSq6QNe
	 uLxSvk9Njb8GGgPc1kwK9SFaO5TzjOQFtSs+j9RoqKZKr2t5hEf7BNjU1gLCKuLtFy/Ms
	 cpo/GhhYv4uaM/aQQG3uPW3uMkalUVrLNp7LNHmyIT2wd6DrqIZfrHDbztDCyikdU/LpD
	 5dAkrSsdP15AJnb+yl5LMh+ltNHEc5WkBQS/S69eKkJ0Xoryd0opykSWoPKmwHYnw4lyX
	 EEVTZ+svEF5YE7j0IOLKSX1ksTnUwYyh3R9fm76sGHL+kVZUpRs/qdBGJ5KiTipkVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
	b=fYswiG0cYE+UQp00EIavrfaSb+qevBQZeAKmYd4hoa9cCsEKIydE9N7RYOqoqm6Dd4RY
	 CbNwUE8bFXpr3cVB5SlIIBStuJIE+aNIN14B4b14nJzeHWYEpu4y+HPvzUE8D+kFeCm4/
	 tKDz/TS3rVGVYwrNFHz5UMm3siZcvKvWcomGWi+FnjbW7v2jj9H1rVvhllUBoHux32/OG
	 FJ/+ld5tbSBH7avHz2dlKKYre/pM1Q6L+ezh014U3HmLFpLvfl/RdA6yUiptXioWEm8t8
	 ZQEA8Bljm2SQ5XBQliiPA09vOHeV0tbbB6PX0KJ9+H725x/LA9r4x/JrgbRGRYcg3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoAXw9xF;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ED3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04ED3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoAXw9xF
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so6712039eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326242; x=1798931042; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
        b=eoAXw9xFkXvEYWej9i0iqiGfNf7vcgvZF+D9vwizHGgp0TDKbAC+/NE/kVrnhZtUoT
         FbGUarS4uIHTg+0aOj+lGoGW5eM04dqbIgZakDr2Ba7A68OnfYPXM4Z2bSRlsRfxkTny
         r2W3q5kK0cN1TYOxH+mGyA3Nqz9TdYJL2bNhVX0YuyvQpmo3rjFGwWvpxGFw5rsgtjYX
         Udc8u6NRvCYb57XwnspNT2Nbsc6sZ5plOZ7j0q6V6fATSlKRY0tYo5dDG4aV/tCshOxJ
         IDEZoYbwIaPhO7sprYzHUG0T2Cdxw9Yi9j8zAPN/107Xusrn7Ma+jL3F+uGecLqam79d
         iwYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326242; x=1798931042;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
        b=i+VUkR3kB85E6NYRRv03Z565pQUrmetA3NXFqeuel/fws6B5c1cD1RyUK4OxL6RzlD
         WRHGxrzxd0dsaXthhQw4Ae9ZVx4Ddb4fL3lUpqtX3Wabj1zpH4US1292p437V64ixjHm
         5B1+KgZcLejo6QaBHUViRXK2mGBbxWdlZAE5vucS55aQYSTlAPiAIbQJiXMY8VuIdglp
         mJrEaaOibdwXS8ziuqmgRmUGoZqERzD9gHg9WlerIUlcugUDUX96LVnw1FIAEOCR1uYT
         uqHD9BYcsUxITeKXMwsDpclffkRLDVFdf6OQ0mjF4OUqjyorLu08CCZdrBsGevqK9bbZ
         XhQg==
X-Forwarded-Encrypted: i=1; AL+hErEIzOdhFwNVbpdWY6XDhkJo9IZ4XVWjl5izaWtlK0xwgdka6r5zmhJh0RCcsMdZW+X0/QuxnmDBSK45+Ps=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7P7KnnN0txwaLiuFZhd0QBzOGYJHD3qOTi2858+5rWsQXPCRA
	J2w89/2N8DTnfn3uVCjajr53Lmq7ie4HcBfRl30LezGDNk8buLfEm9t1
X-Gm-Gg: AZFdTZfk8ZmJQCZ04OxGVQOFSZNQuyh/tyvtBa9VGM9FRvGzjEKM2YJBC5OiT5jOQkz
	X/vqRv0SvviCXYYwSWCwwbSkkp0JScrlr/0YG98H0UrVGsRm3v6Vm9jwJa8+qpTH0xz/bAsM+g8
	ooWG9PQjVa5876liHQOeJMWMZJ+8HgjroHu3jsqu9nTNzcff/zjbUG0LTj6E3nW0qvBn+9y1jAZ
	Hiwf1/AVWwiSEZp6xzyW9DCiAg8uVIod+AK/vJ/IaL8Xngl9mW/VfPTnzAbHQICUqTYLSDTt8uo
	gicpDnyZzANgJutSHXHNkbcGY59X8umcBmrS/mZDy+i+XjmN3o2vXD6i1zEzgnAu2aaoXVEWPMW
	2lip8gQBKKOMNMlo8vI6DsiLwvlvoX3FgItL1RXZX97m+HXosfO/moD7i7jpIrm9zpIv+gCxaO0
	+01jnZcMAO+VFjuYdUZUMzmQp6am2qDKOX2FMs2TeZJ+2q8DvU+oc2lf5xGX3y4xDTCno6eJiN0
	YMFnPMsALLrlj1HLM/A4nOdxBOABObMJoS0qWCZtZcproPr/lns29/esjNsP1XYLHKi//J26eyK
	cbLw9nKNj9aVu1h6EZqiyjHsFEXytp/FwmZrmdD45VcjLJ7QGckE9b9lBPYahpTyGKTwzNiIseP
	MpqMW3K/4UiR/gl0=
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr21436057eec.12.1798326242042;
        Sat, 26 Dec 2026 15:04:02 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm37656473eec.28.2026.12.26.15.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:04:01 -0800 (PST)
Date: Sat, 26 Dec 2026 15:03:58 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: iasnezhkov@gmail.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-input@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Input: mtk-pmic-keys - fix TOP_RST_MISC layout on
 MT6357/MT6358
Message-ID: <azBHx9rgWDGZQsYu@google.com>
References: <20261126000706.15649-1-iasnezhkov@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126000706.15649-1-iasnezhkov@gmail.com>

On Thu, Nov 26, 2026 at 12:07:06AM +0000, Ilia Snezhkov via B4 Relay wrote:
> The long-press reset setup of mtk-pmic-keys programs TOP_RST_MISC of
> MT6357 and MT6358/MT6366 with the MT6397 bit layout. On these PMICs the
> reset enable is bit 9, the home key mode bit 8 and the time bits 13:12,
> while bits 0, 1 and 5 hold the PMIC watchdog reset setup done by the
> boot firmware. MT6357 additionally passes the array index
> MTK_PMIC_HOMEKEY_INDEX as its home key mask.
> 
> Patch 1 fixes MT6358 (also used by MT6366), with a register read from an
> MT6366 board as evidence. Patch 2 fixes MT6357 from public sources only.
> 
> Sources (all public):
>  - coreboot: src/soc/mediatek/mt8183/mt6358.c, src/soc/mediatek/mt8186/mt6366.c
>    and src/soc/mediatek/common/mt6359p.c, pmic_wdt_set()
>  - MediaTek LK2 as published by Gigaset (github.com/Gigaset-dev/lk2):
>    platform/mediatek/common/pmic/mt6358/mt6358_psc.c
>  - MediaTek's downstream drivers/input/keyboard/mtk-pmic-keys.c as
>    published in vendor GPL releases (e.g. OnePlusOSS
>    android_kernel_oneplus_mt6789, MotorolaMobilityLLC
>    kernel-kernel_device_modules-6.6)
> 
> Not addressed here: MT6359. MediaTek's downstream driver uses the same
> layout for it, but MediaTek's MT6359P header and coreboot place
> TOP_RST_MISC at 0x14a with 0x14c being its _SET alias, while
> include/linux/mfd/mt6359/registers.h has 0x14c. Someone with MT6359
> hardware should check mt6359_regs separately.
> 
> Found and drafted with an AI coding assistant by comparing the driver
> against the sources above. Not compile-tested in this form
> (both patches only change constants); not run on MT6357 or MT6358
> hardware with the mainline driver.
> 
> Ilia Snezhkov (2):
>   Input: mtk-pmic-keys - fix MT6358 long-press reset bits
>   Input: mtk-pmic-keys - fix MT6357 long-press reset bits

Applied the lot, thank you.

-- 
Dmitry
