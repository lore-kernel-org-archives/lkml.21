Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218982;
	b=bVOknsI5KmAXCpQIKXu0XfwDFSxgoN26FU0B85dRlPkXm0R/GKit+/AkhBTuMpjOtc1H
	 PLhHlMXIU4mSOf6+boFVdDK61Uy+J1TTJw+YI0gmxEVPDjm9PAd9sKbWjCmNaCVFA1Rjs
	 uN7fLa8oyR0XryCboAOHmOTmdDG1BKoEkhoR0u24J4L4T7CdTfmEJCFox6gsUkXrpQLqC
	 u8+Brjra+6W5wZVuXlLiZzDAlD0uhfT+FX3eVUKm9u77chupIC62EASefhLjnNSnZOv6D
	 EL76KgIClkrZU1UEOWYSzi3JBBcLbkQ9esiZPcZQ9yKXW+oruxxaS1oe9b42tkRxCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
	b=gGQNs6kRJ+97sk44pQXPPsHUQhhq496QvwHjMGleuuFO0uA/a2Ir8D3POZGAkKmKNSkU
	 l3MR8fsy56AU1UrxUjwlBaeP4NNGA6zfTlFBWIXp0WpVg+39BkMh5M26hxvkFyk9SkGjP
	 UgWfhux5sVXgTcfsHxIogoy2vQVluzlZEvC5R+unPEATgmLoWq7rqaWp//3M3sjLYa6im
	 dtPS/UB40ZwBvUf4fVQeTWSNYr5ybr2UALHauPWnBvhhAndLOiQRmBjjNoNyAe8oibwKu
	 sYZ2nsih3PJay496NgHMU6AKF7bU1yCOKe8ouEzrUK+z9KSaU7YG0yi+z6Zlx1OqxFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="adUpz4r/";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B71F606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B71F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adUpz4r/
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso5294399eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218981; x=1797823781; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=adUpz4r/FgaGFdzPu+8CYpJXN+tkuUHJUZ9dBKxkcomceJ7P9lvPT0OICABuXnzepJ
         W0BjerABskYt7HHTEhLbF1FWibAsSxwwtJEHWRpw9uJXKrjjcth1CYgLeL40wUwbUXvs
         Zl7mA/HGq9MjTlbGCP7ysMXXSrsE2hdH+FACVpUg+y4QM+qvjSplBwvwvhJK93ZCISxK
         nlpttc6Cm2TrADyYT4qZ9kC9mGlrIkyQYXXK/flhjaaFbXNL8/zBT11uSL+hXXh7lSNI
         wjsG+JiL29mCM5CV6Zn1UkEeHWAdI8Dt379ghXzviDxIaehTr9+dtu6u/RfEJ1sC09yk
         85/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218981; x=1797823781;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eVxNWHBZWEGTEbgJKM9kNR4juYd/bx1G7/axFZuUyaQ=;
        b=WttHj1PWOgKUosyx2QJl5uWf17k+3wX5sb+ar3ck/xEY1Cw96/sHBd0EEeIm0uhRyY
         CAKDEshpf3fVaC5qxd5TJF/9TOIZGL1rAKJ3zniDt2HvNgh/KGiD6RZ6O8FM6l3q4tlM
         AmaKD2QSua7Y+lbkuj2jzT0lHbLI/h6VWeaG5zZVVbgU5jlrYwLoRoRskizQnRSB/MUQ
         AwE5gfgmfZcTa+C7ypp/L7D2mhuoJibs+MdZwrY3C3ixXWaQ7LYgFOcJi8tzjAblpLqX
         sdnv9okbjTOgo2+CqsMT1C39/vJmn7YQqzhptulneABS2asaPurHbrbUv0GkjnDBLBvx
         Otfg==
X-Forwarded-Encrypted: i=1; AL+hErGbbR3J8qCzOrHmkEZfBqX2ifdV1LJfjPt6+7kacdKTHgbY0Jv1eFtswQTA5erW9fEntoxB91n8ZUWJezI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR22OfKFG0fjQ/M1nPYb/lM0Q9baOSix1rt1HmXQdj3Kkk56Cp
	03ARevg/L9Y/7KIvo8+vV2dE3nYHgXrRHkuYL07uyJoyFPRGoQqE8yZE
X-Gm-Gg: AZFdTZdDF5nC157yRSP2ue0spV/XP40OYalRRXZHBD3DKWqi3AISkzGnYyo/NpkQ5dv
	c8XpL3jAiB1g3VncKqw8FyP5+gFfeObT347V5lxICgIpHi/3Jq+OBn5ZZf3uhNP+DnjKfHvtlnx
	aOlGfYZBicdiYN8Zss9Y0N6ZRtUMymF/murzH7ahvP43gCFWaPp9LuZiLGVcOrncfB0y0e7CvDE
	CxvufYizertLaF1PPIh18wEGsebzgDU7kdZD7Vfe7CY+8ugVEGMApQzIGwsr5BkzsWTVoLmGD+y
	82KXvQjZ7Sn8fACJKVViwbxeNZcrLAkg7p37SoLDYQHhxtFrezgyVZjz0iiyuEJqBrAi7/tyzvc
	a1/cJypKIsq24PPI8mAxxAHmsHej9DC69hk0PwQvRtp4ySYpuwf/I9XOrauBjMKCqHZPFl3YvU5
	TooqIweLX2tUOy4EjCy5z9u6XLhcNiVB4TnO7TlamgEzzrNobZGdKfYukeZoOzvmAhp/Rfo+bnt
	YC7nY4fhTLc++kyc/ABc9e+i7kdGlbdxadK1EsIvLiiFOiwPTpd73sndY8g7N1WoPH5P74hpyRI
	/rw9nlHjrU848pSh3kDUYpDIy1cmvWwQKliCwWH91jh8rsQHrpxZk+S/4Gz5DqH7ZMZj
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id 5a478bee46e88-389f6479526mr7600831eec.38.1797218981314;
        Sun, 13 Dec 2026 19:29:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm26598971eec.7.2026.12.13.19.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:29:39 -0800 (PST)
Date: Sun, 13 Dec 2026 19:29:39 -0800
Message-ID: <5e37b9c6194e0ad82890e401e72f5e85@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Job Noorman <job@noorman.info>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: himax_hx83112b - Add HX83112A support
In-Reply-To: <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
References: <20260821-fp4-hx83112a-v1-0-474941bd8860@fairphone.com> <20260821-fp4-hx83112a-v1-2-474941bd8860@fairphone.com>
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

Hi Luca,

On Fri, Aug 21, 2026 at 09:12:19AM +0200, Luca Weiss wrote:
> The HX83112A touch controller works nearly identical to other supported
> chips, we just need a small dance before we can start using the
> touchscreen.
>
> For that a new 'init' callback is introduced to facilitate that.
>
> Assisted-by: Gemini:gemini-3.1-pro
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
...
> +static int hx83112a_init(struct himax_ts_data *ts)
> +{
> +	int error;
> +	u32 buf[2];
> +
> +	/*
> +	 * By default, the chip boots into safe mode. We clear the FW ISR
> +	 * register and perform a second hardware reset to boot normally.
> +	 */
> +	buf[0] = 0x9000005c;
> +	buf[1] = 0x00000000;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	himax_reset(ts);
> +
> +	/* Give the MCU time to reload firmware */
> +	msleep(100);
> +
> +	/* Enable the touch algorithm */
> +	buf[0] = 0x1000748c;
> +	buf[1] = 0xa55aa55a;
> +	error = regmap_bulk_write(ts->regmap, HIMAX_AHB_ADDR_BYTE_0, buf, 2);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}

Could you please add a small himax_bus_write() helper alongside
himax_bus_read() and define symbolic names for these register addresses
and the magic value?

Also, does the controller stay powered across system suspend, or does it
need this init sequence again on resume?

Thanks.

-- 
Dmitry
