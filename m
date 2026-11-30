Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071196;
	b=jMQMCTjI+/suByyfO8lzNJk3LpacI60AZxwNxKWJO32C1AIKAPBTbU+mAJa0wyofwBh1
	 y4RFmGRMvWihXVV/6nwRcSO4PiaxMZLsAuERFP6rGAo7tcAsB7qHYyRVHk92X2rKo24tt
	 22VoZZIpvKBz0dK6XpUolocU9tSc0NKS4c5WhQS4P8Z0Pmjh0TxaAi8akckdiL4a3iLDn
	 yN4PSNnHaRTMYAvZ7+saTpW8SsVO/aOMswi+Vsu9pYCb/yFUKznHjjQln3O9bOBzHJfZN
	 HRCFDcMLqhpie/pTia6s8RPSgASyedxv6hvP6l3lnIgvCJNPZhWQGxFpNE1duxXjtqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=NN8sq79ue36UOD6eqi8/DzWoPJ/LckUJkoPwpdWWGyw=;
	b=YmXmUni08rEdfE0OHdHP/zmGELjpPkEpyHkYU54FeCucsrDDgL8p4t3KFlcK4oJF1LKb
	 fnSvYumycJ4K7PzI1xmbKXiKoTt/RWGVKw5CldhV1R6zFojLLuDvAO8LWqXZPStIgxm/A
	 xqoqvgw7fLHxCbnGVZpVK8qAX6dIde7vbEtMKpc9DByOuat1wdEGYeD5KgXA4RwI89wKS
	 Rf80zZItYd6adT9V0+Fs43czbPNaMO72On8W47QMhrPB5QhD1wRMFJ0OwoCyNZJUapLAz
	 KR6Jz03sy2Espa1d0bYWgmUbMw199ra3aSkLoPmc2uk61CchZ+jvEPc7Vei8ucw/rTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YH06g2SY;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40885606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40885606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YH06g2SY
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5786e099cso10804833c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796071195; x=1796675995; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NN8sq79ue36UOD6eqi8/DzWoPJ/LckUJkoPwpdWWGyw=;
        b=YH06g2SYnRLno5MDpMb31DeAcupMyw4WSBNt2gzf+aqWHNYv5w4uyclrPnib9AhH6s
         tppMo/TTfgx4Qi7wFORA041ciKDYO8eV3xwdKvesILQcyJQ1tplGGSsbWpnIXaiapkuP
         CGlYpuN7E+WW+5JP9RLBnhxEVj3bPMsWwXvLzsvqq9FtqbETBBmT4lX23QYEGsYoTM/m
         mvgb2PaKH9LM4/2EqrTxMizlErLkuesiGthIw0R1GjJTCekQ0ECcHcmVoLhhdQspRBeA
         Laby88Y+8WFbpmfgYzsa0J+lZxD37HTwcz/YKkjqZHoij8ArhFA7yEclUPhe7vE0udvG
         3tiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071195; x=1796675995;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NN8sq79ue36UOD6eqi8/DzWoPJ/LckUJkoPwpdWWGyw=;
        b=IDeF4IzzJ6aSoTbKf4o67YJhQ0IHDYtTCSv2GUPnSGnZea4tTKRiprMXAUgFGvyPiX
         dm1bWAxaz6Et3Jrdf9HUvCVVvHUH7WPkFQ85SQjrIm1GPH/7lFBGeLmJa1zJK+Z0RNMp
         z2De/EUpjg36WB/3bdnDxlj4q5xySKmXkO48nr49G7cqoVoz1yCcR4OlYXc3R+lBMZ/U
         6VZWfxZskiFvHW2Qp8CVCGn301ZO7m7aACEP8o5zXSbT7l5+1tRZnnCkdIklV3wSZaeP
         +LCaFlh4ITYvy4lZaWJVOXyaZkf1Q32tLNZgt9b5hivN88Jc7uHI/PG0xH17qu3iHzRO
         TYag==
X-Forwarded-Encrypted: i=1; AL+hErHakmVqY7aymJuro7sNeZcr+5YKrse3FYunkJyqcjpc1GDIxwPOLNHG4vcw7R3lGUcGgg0krOyGCVLd/A0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EiBI3bxtr23R2i3y8M2rtYvxaQcWxhwoBTAOo4y4LjPdqcUI5
	YygVI9/WP3d7o/lol6izoe5uyYCAOVtevBZbLFIIX6oi2fmGuIeTygcZ
X-Gm-Gg: AZFdTZcTT6ZSzls/Dgu5u2dUxq/FWAhVpKId9FsrnkppNTefoBjChIt1FI1kc7OMzBR
	D8RFH/TIzUbg5wKWjVrDc1RyEc8MxBxagxhw53584z6cIPduD9l3dv4F6LK4NIodrXqwyaAAwTK
	wljv1QbIlwEI1xpChtS5sRsdEG09+jtjwlsW8vDftx9vAdknu03k5nz8Lpbc1kprxxFO5t3VjS7
	+iAmLAgL0qHMXiwnkLt6yW2rNMSddgyJGavx4+2WXpS/baxyctfqDCgDtZkAU8QuxD9OR6hrUSc
	7YpkjMxbjV4AfjeIg80zqR1PvKCC6sprVoiM0qRvqNbV/yzRaJHJmVaZPLLknkls2wRA6IDb1O0
	ZabcQteIwAF/GeCEgLGDKj1ws+yS64Mve5DXN9Y/FkEcUzlUcxt923rouRQLXxoaLXyxBy0wEBd
	usShiVL2UhxvgwCSMM2awEseChwIDj6uKCyB84jRihX99P5EUCjYR/yJ/NPbBTW/+Y8SkS8X5P9
	FrI/Fu3b4g4in85eeuxw7jnJTD3QFVRTxh/hAn3hHTS/LqLQtbPDFi0/eOohzHnJLZ/wut9AAxY
	CZ3twMI9qZpaUohXlPl8URnQG/AbKnUIGvAqHdPRI6Li7cJcSCOpCRPU/b5MbfXZqIyS
X-Received: by 2002:a05:7022:3f07:b0:1a9:cad6:5b58 with SMTP id a92af1059eb24-1b55693c483mr33693941c88.39.1796071194979;
        Mon, 30 Nov 2026 12:39:54 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm98237353c88.5.2026.11.30.12.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:39:54 -0800 (PST)
Date: Mon, 30 Nov 2026 12:39:53 -0800
Message-ID: <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: Re: [PATCH v2 2/2] Input: keyboard: Add Nuvoton MA35D1 keypad driver
In-Reply-To: <20261113090229.32838-1-fyhsueh4linux@gmail.com>
References: <20261113084852.32727-1-fyhsueh4linux@gmail.com> <20261113090229.32838-1-fyhsueh4linux@gmail.com>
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

Hi Feng-Yi,

On Fri, Nov 13, 2026 at 05:02:29PM +0800, Feng-Yi Hsueh wrote:
> Add support for the Nuvoton MA35D1 hardware matrix keypad
> controller.
>
> The driver handles key press and release interrupts, reports
> key events through the Linux input subsystem, and manages
> the peripheral clock during device open, close, and system
> suspend and resume.
>
> Signed-off-by: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>

Thank you for the driver, a few comments below.

...
>  obj-$(CONFIG_KEYBOARD_LPC32XX)		+= lpc32xx-keys.o
> +obj-$(CONFIG_KEYBOARD_MA35D1) 		+= ma35d1_keypad.o

Stray space before the tabs.

...
> +	int irq;
> +	bool running;	/* protected by input->mutex */
> +};

Why do we need "running"? Input core pairs open() and close() under
input->mutex on input_device_enabled() transitions, and suspend() and
resume() both check input_device_enabled() while userspace is frozen.
The only case where it makes a difference is if clk_prepare_enable()
fails on resume and a later close() or suspend() calls
ma35d1_keypad_disable() again. If that is what you are guarding against,
please add a brief comment; otherwise please drop it.

...
> +/* Release software key states when hardware scanning is stopped. */
> +static void ma35d1_keypad_release_keys(struct ma35d1_keypad *keypad)
> +{
> +	struct input_dev *input = keypad->input;
> +	unsigned int row, col, scan, code;
> +	bool reported = false;
> +
> +	for (row = 0; row < keypad->rows; row++) {
> +		for (col = 0; col < keypad->cols; col++) {
> +			scan = MATRIX_SCAN_CODE(row, col, keypad->row_shift);
> +			code = keypad->keycodes[scan];
> +			if (code == KEY_RESERVED || !test_bit(code, input->key))
> +				continue;
> +
> +			input_event(input, EV_MSC, MSC_SCAN, scan);
> +			input_report_key(input, code, 0);
> +			reported = true;
> +		}
> +	}
> +
> +	if (reported)
> +		input_sync(input);
> +}

Input core already releases pressed keys on suspend, freeze, inhibit,
and disconnect. Only plain close() does not, and scanning keycodes[]
against input->key here will emit a bogus MSC_SCAN if two matrix
positions map to the same keycode (it also checks input->key and
keycodes[] outside input->event_lock). If you want to release keys on
close, dropping the synthetic MSC_SCAN would be cleaner, or you can
just drop this helper and let input core handle it.

...
> +		while (events) {
> +			bit = __ffs(events);
> +			events &= ~BIT(bit);

Making "events" an unsigned long and using
for_each_set_bit(bit, &events, 32) would be cleaner than iterating with
__ffs() manually.

...
> +	keypad = devm_kzalloc(dev, sizeof(*keypad), GFP_KERNEL);

Please use devm_kzalloc_obj(dev, *keypad).

...
> +	keypad->clk = devm_clk_get(dev, NULL);
> +	if (IS_ERR(keypad->clk))
> +		return dev_err_probe(dev, PTR_ERR(keypad->clk),
> +				     "failed to get KPI clock\n");

Patch 1/2 adds an optional "resets" property to the binding, but the
driver does not handle it at all. Should probe acquire and deassert it
with devm_reset_control_get_optional_exclusive_deasserted(), or is there
a reason to leave reset handling out?

Thanks.

-- 
Dmitry
