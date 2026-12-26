Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254661;
	b=ir2IgPgZWLngna0nwI/YnUdUKBPMM9sZItLFjS9813pRYeab0gxxQNVn2UbfovD72DO5
	 V6GZ6nja8W3KOVuoXUI0zZrCLikY3gfv2LYBurkofSnXtjlILxZBAlpm6yIJs6Yc5LVpY
	 3LABY6zzKjm4Foe6zrVv8m0btC3Ft4R9xONbgpWEva4qCDUEfVgj5n+XT3Ms+sb6f4Do8
	 6nHYr5K29oI8/kWG0xBiqr6vjUarIo+x1KyjJjzGPsnFJIKPN45wGXS0uiBssB7CW++op
	 BnVFVhnboDf8tm7zvdgiz3JvFYZEs2JMZTQBfo5D+SWhhW8wIQItLK8gstqrh9eh3HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=a1dKfd6dipR3OtisxV4ZWrovfdQlKfFzsEDwqzRDZik=;
	b=hOjOA6P9oVJb4D36g2rwcK961147RK8KnxDT/FbbwNJxpyzOSz//RjNhwMMbsL+kKa6B
	 jP9JJLmdmb1txfi8ovWdkcX5nGELUYFg/2xYENyWglRCh0qn08Y1fvDgCdb9ZG9JM5CwR
	 OB81q3ZTrJdmYzU9/ukA/u7tYyCLLcqyBlqAgd1FR2hOu201suZuyjpeLkGpL51tiZvgg
	 5DBShZab+GnLDPRRVSh4GztoQBLKNE17xYdDFKPui1Z+R5epkLAzHR1xio/hYb/VG6RpL
	 Z5ckKzxCQupmjRCxQuj0gf8xR4YoGuTEvGGbJ2nOVDRd+Msgzw1wZJUGGp9SWGUTZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wFz9v/x3";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6F7606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6F7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFz9v/x3
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so4623763eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798254660; x=1798859460; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1dKfd6dipR3OtisxV4ZWrovfdQlKfFzsEDwqzRDZik=;
        b=wFz9v/x35OvB0W8/rJV7ev9IYKWlG5ng3dbtNZloIldcSk2Eb9U2us1P3fJigaqFjK
         5aClc7sWe9s8qkEAw4a2R9/fciX4SxqZfpJl4eGOre0M7A/WJBLVOL3lNVVPoFSILR/w
         S3+KN4lyP5fgzz8UxVJQ3ByaZHJ7lJOlKfIfD7/KnrQOjDHJ0+POnKCPq19EdPpKloZC
         XTb5g7uUT2nIzsy9NVpxqCepLOvUZMJCgnNFE890aPCdiUTVsXf536/pl39kktVBYi2a
         PXpJ/wq6DsRVorh5J/HhNlrN8lzP2wpjzs429WTFw6Te6Pvnn4Nl/OOBL2qwZh5AXqLc
         /iaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254660; x=1798859460;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a1dKfd6dipR3OtisxV4ZWrovfdQlKfFzsEDwqzRDZik=;
        b=2DMi7/XS18qtYhBaW43xsQqFkh4MXTlNE1Q2frwz+U/sxDcuXRJHh7PQvnnCcIoE6J
         Xuh2dhd4c5zNti33M6f4eFoc0wbdS4nOMNEO13AOPzcK8RR9zyK9QSu0ByrY/wIRtwBx
         53QSlyQr8c3+DMbUVfUOkThdjHV3lSU9940SAjCafpRBMKlxKHFrqYJb49ICIAvukZ4G
         bxXM4ha42sojflQZEo0/+bWtdt2egOKYMvNfBBiEo609BwEzNNADhq4/fJ+491y2Pw4f
         bZEstEjz4ogBrBES1QjHoi3MYZSuWIJib6pxpoN2Z3kufY5U5InwcYE4MMU2VtSJemOC
         /D+A==
X-Forwarded-Encrypted: i=1; AL+hErEIicEn2mHY/lmzeX9j+Hgxgn/zhWcnCD5Kdba6vozXuu8BXsA0Iy2MkxUnAO6xUNCMXWRV7v2HewqlSIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOZsjRBNx9H3O1/cwhRuz0CY9HDueYYNOOzdIcYa907of57BB5
	ChV6grWa2luREmwKyEjoMuG1zyPHmD+j13UaYLxR2H48wevD1FnW4v+3
X-Gm-Gg: AZFdTZfs+UVf4s5RS7NgfcgTqgy8A6mOPUaufiTP2zcOnkqGEqA+v/4wSrANvGuUZFr
	3QU55sQaTtYz1vQjtBY1WZC12f/95STsy7vZLAC2//0A18Z1RJ+969x+ICwEDlg/AHByEiEqI9W
	F5+cL05F5s969HxyuiAVeR0AHcMiZ2W02kudzAM5Gy60TLR5FBek3o/epNATVbQsypbqchGadIA
	tDfIm3oVXcJXBukHn7wwEYV+BuR8Fq847+Iw0ZnwD/S+56uaOjGd4nu5cYBZBJI4OXdC+Dny8Ix
	zmEeQisv1JexcdBOHWKwhc627k4vAY6arUvUZ5qUwAjH1lH2+4SZOnPY9o5vUA3Xzo7xqbldbEI
	AcbCWxwRzCbgaPGgwjx8sMNM8Do00eHJ6ANx2aj0Hnzp3atFwhKkeXDd5N3/2ZP8CyVzgbXsraT
	C2le3iZQJTBYJja9mqu0cu2Yz/qoLXHcCf7v0qEoX8/GLrfgUT2AW2W4EElzvY8j0cmkuVMwnh8
	nZJwBsSLlnjURM0HCIwrjcM9fIPt1vQSuKlzmoLRZbVF7Jbt8tMZ2KHs+KR5qEunnLxMy/nxSaL
	P292KeAt3Afhhsd1f3MeO0DZegnZnKYQRz/JLFhVX9VcxpoI4ZxVReeqyxUlmMeLMNxDH1uR296
	ENXBW/i8zQ766nw==
X-Received: by 2002:a05:7300:6d06:b0:38d:a31:3aac with SMTP id 5a478bee46e88-38d0a313ec9mr16624217eec.11.1798254660000;
        Fri, 25 Dec 2026 19:11:00 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm986504eec.17.2026.12.25.19.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:10:59 -0800 (PST)
Date: Fri, 25 Dec 2026 19:10:58 -0800
Message-ID: <66682413626cd834d69617b488533fc8@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Kendall Willis <k-willis@ti.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	francesco@dolcini.it,
	msp@baylibre.com,
	s-kochidanadu@ti.com,
	a-kaur@ti.com,
	s-tripathi1@ti.com,
	vishalm@ti.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v5 0/2] Input: gpio-keys - support wakeup pinctrl state
In-Reply-To: <20261117-upstream-gpio-wakeup-v5-0-0e10aa2f7c1e@ti.com>
References: <20261117-upstream-gpio-wakeup-v5-0-0e10aa2f7c1e@ti.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Kendall,

On Tue, Nov 17, 2026 at 02:37:25PM -0600, Kendall Willis wrote:
> Add 'wakeup' pinctrl state to support separate pin wakeup
> configurations for GPIO. Upon suspend the 'wakeup' pinctrl state is
> chosen if it exists. On resume the 'default' pinctrl state is selected.
> The 'wakeup' pinctrl state allows wakeup from low-power states if a
> specific pin configuration is needed.
>
> On TI K3 AM62 family of devices, the GPIO controller is turned off in
> suspend to RAM states, so no interrupt can be received by the
> controller. This prevents system wakeup from low-power states.
> Alternatively, the pins can wakeup the system if a wakeup flag is set on
> the pin by using pinctrl.
>
> A corresponding device tree patch using the 'wakeup' pinctrl state can
> be found under "arm64: dts: ti: k3-am62l3-evm: add wakeup-source for GPIO
> button" [1].
>
> Tested GPIO wakeup from suspend on AM62L EVM and AM62P EVM.
>
> [1] https://lore.kernel.org/all/20260912-upstream-gpio-wakeup-dts-v1-1-2057d76c63aa@ti.com/
>
> Signed-off-by: Kendall Willis <k-willis@ti.com>

In patch 2 I moved pinctrl_pm_select_default_state() after the button
loops in gpio_keys_enable_wakeup() and gpio_keys_disable_wakeup(), so
that teardown mirrors suspend.

Applied the series, thank you.

-- 
Dmitry
