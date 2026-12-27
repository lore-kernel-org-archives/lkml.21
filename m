Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352195;
	b=nsBqCWwjMRPWbNJWDIIH5CoGJV4o1lwRHiDmr4cfmgqKeHHOBa5W3Lcric5Rm+FpwPdU
	 pL8d+3F6/cqNcDCZjxpHPzapwufHhkTdeiFfe9m2GU+KwNxmi4lzq3/2Jh27/Ny3XuJm5
	 wBGKm7SGGqoN/PhbWeKrspaLpEdL1rB04geRCl98GGigslwx1FR2sirZ1Fy09tAY+vFWt
	 yTE6UufFYJoWumv0d4d70UL05l4diRABZEyUHQCzUaqtg5uXKZj5WhdLvrvph9mwfhCTd
	 Wt4fkG2pytT47HctrPQvngX4KDJisf/ftTPMGMcQT7MBC9aHUL2MG3sLEICehbDjcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=YmLpYsYuJMEMgvEhbpugzEusKtTz4VgAMVtNlDSWqjU=;
	b=fxVHYmMZ6bFvZrGs6CriuyyLm0kTMB5qE3+aLc5m/aj2KS20Ei03ZU9ks+PwyLML2nlo
	 PQzFRUjfBwQu9vaQUqtPq6WzSMRJANGtmW+Roz5P0n/C+jHqUHGuIC1tsLlhKxBjaiiRQ
	 fCghAqyhB9rEQ47h/DbLJNbcLCeMJE027oCSEO/GXmP4uMNABbtTe8kr9bm+GIbx3Unbi
	 jl8VlgmnCyBmvY1mZKrWSoVCMnKPjxlbD7hhSpVfjAdf49qXXnOmfO69ShQrgr5hjb2WS
	 BvtbShxoEq7wbtUgqwysKLeOVnRS/hjGOwmmGxOR6ivnGAAs0+UP1ihS1D8bYf2IAqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxgmUzBF;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE5B606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxgmUzBF
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6259409c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352194; x=1798956994; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YmLpYsYuJMEMgvEhbpugzEusKtTz4VgAMVtNlDSWqjU=;
        b=LxgmUzBFWMhuYj76TSNuVIFfnFqs5E+EgvHI/kAqgJRvHYZjqhxVAwjTMYM9XxElSH
         1MVFKi1gCgs3GQI0LOFpka0o5r0QGzeaO5tm5uwbClgCxiRrRNd2oFZrYUkYJEofk78A
         08WTUreeMALSgpj/gdsr6H+/AtaxdIrz+oiRlH9zb4ZWmIhyQlqnUGmhz8kVegfyZLy2
         mZFJrGCMnxwr5Hx2jvINssfEz0ck9/QTF7YXBiXmMoWqRGiAycE5YtpPBVqJCSZdLPM8
         ClGJaWe8tpllB98vg6SBtGEjXLUGpxpvxaK86jvxMOm6rwKsPuZ5Z9ZtQQMdisHPxiau
         mv0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352194; x=1798956994;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YmLpYsYuJMEMgvEhbpugzEusKtTz4VgAMVtNlDSWqjU=;
        b=Lxx0TCW96/s4y/t5a5RU4FpFXsGnQno/XMwGBrwJldkOOWFzdE9qTyDwZ6pQ0O7R6w
         k4nIyPCVAbyxkgKCP6/rwgMz/lmq2f8vc5t+22arOTiprF9i5nP2eLRmyiauW82YES1V
         y4mIPvpLzVnUcWhFNlbsKhkTUyGdXiSyZowGd9aeyMGy2Yesx+hUfkPZaWmN7UuaOIcy
         UpH6Rvd88RxDFga9oajlR9FzEjKMmRqh0v+CQAfQUUpaxUbYn8TxkOng6VBPjFUXS+ZW
         VAXf4kHOx/GnjVC1S3qkxqPVwLagqiW6UOTS9sqz/YReV4JfZez/bLcDAuCoyFkSNIKP
         mVRQ==
X-Forwarded-Encrypted: i=1; AL+hErFOiT0pz82ioX4i9wU+ntzA8ty3GfVZvPsFp2uv78zDfEPq9dlON4xwjE2gPJGzYOD7tN1aXb+GHP25Xt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF64qx/NHf1yjIgLSfPaLmugsMht8lRB42VeF3X9kAYkO6EGxBh
	jnXCPbQBVXrPDIQk8WdyXO+KfW18wNSGSGcF52JrY7nvEsBsfhzwegHF
X-Gm-Gg: AZFdTZfWX+G5aR/EqIzz+C5jHA7BJURgrIx/rUVbhypXbslXMyTIXRTvzsP4COBrzGv
	u3Ea5FGEiJsnKw9yGBnhVoh3gaY006Jrw5TjsKyMx6PkgJ2hFsTLqgQt18Dyjh8JDvI7G3pbyIq
	wDiCPsz9ltkzE70LFtyOjCcJh0lLOlMliJk31iF/XziZXRWGQHCDv8vkx9YN2g/E1CJZRBEVQ0i
	k1aFPcBcKGwUectqhQavHEDUcoW980b+DAgLdWtLP1j0y3s61CHYJ+/lQKQepTcYcnh2xC5UZ+c
	Gf4ye57UQoBkboiBgnHjCtqJc9YEhRIorPZWtD5SmaedxuJQg5CEGHfpopkJRa0FKAlfozNwbY2
	tZAll2MuYztJDLSMfXOk4t5aSX8xvAeBQTz2/bdgvH57U/3L1ZJZ489A+wc0lgnGPrp/JsDlnUV
	T3xZmTGAQNtkNTQ4fa2IisCf4rwtGl1fyWsnTCKjkGju+cLljx7UkF2O3Nt9SIB9yaxs66X8aAn
	LlCS6uyMTjsRgTGtSz92GFrEr4XqOamjpcFg/B7AMqmE1ZYoRupkufZ49Ch0je3poI+7ZlaNy1S
	L1KvLBnMjwz6g7c/ANP8/+V6e4W6LO10YF5psthoLdEpc25f4C9X+Nf0okUyzmHgCvfei8fZe6R
	KPuNKTQs5KLS6HSQ=
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1ed4:a15 with SMTP id a92af1059eb24-1c9b731b864mr15596778c88.15.1798352194053;
        Sat, 26 Dec 2026 22:16:34 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm70090711c88.15.2026.12.26.22.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:16:32 -0800 (PST)
Date: Sat, 26 Dec 2026 22:16:31 -0800
Message-ID: <9ae1761486e8e9d01203591edd5896d1@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Guangshuo Li <lgs201920130244@gmail.com>
Cc: Sanjay Govind <sanjay.govind9@gmail.com>,
	Vicki Pfau <vi@endrift.com>,
	Kees Cook <kees@kernel.org>,
	Antheas Kapenekakis <lkml@antheas.dev>,
	Dmitriy Zharov <contact@zharov.dev>,
	Qbeliw Tanaka <q.tanaka@gmx.com>,
	Elliot Tester <elliotctester@gmail.com>,
	Ted Mielczarek <ted@mielczarek.org>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - ignore short Xbox One packets
In-Reply-To: <20260708135939.774433-1-lgs201920130244@gmail.com>
References: <20260708135939.774433-1-lgs201920130244@gmail.com>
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

Hi Guangshuo,

On Wed, Jul 08, 2026 at 09:59:39PM +0800, Guangshuo Li wrote:
> xpadone_process_packet() parses Xbox One reports from fixed offsets in
> the interrupt transfer buffer.
>
> A malformed device can complete an interrupt transfer with a short
> actual_length. The transfer buffer is reused across URBs, so bytes beyond
> actual_length can still contain data left by a previous, longer transfer.
> Without checking the received length, the parser can report stale button,
> axis or paddle state as if it belonged to the new packet.
>
> A previous fix added bounds checking for the len-relative Share button
> access. Add length checks for the fixed-offset Xbox One packet fields as
> well, and skip optional extended fields when the corresponding bytes are
> not present.
>
> Fixes: 1a48ff81b391 ("Input: xpad - add support for Xbox One controllers")
> Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
...
> @@ -1035,8 +1035,14 @@ static void xpadone_process_packet(struct usb_xpad *xpad, u16 cmd, unsigned char
>  	struct input_dev *dev = xpad->dev;
>  	bool do_sync = false;
>  
> +	if (!len)
> +		return;
> +
>  	/* the xbox button has its own special report */
>  	if (data[0] == GIP_CMD_VIRTUAL_KEY) {
> +		if (len < 3)
> +			return;
> +
>  		/*
>  		 * The Xbox One S controller requires these reports to be
>  		 * acked otherwise it continues sending them forever and
> @@ -1044,6 +1050,8 @@ static void xpadone_process_packet(struct usb_xpad *xpad, u16 cmd, unsigned char
>  		 */
>  		if (data[1] == (GIP_OPT_ACK | GIP_OPT_INTERNAL))
>  			xpadone_ack_mode_report(xpad, data[2]);
> +		if (len < 5)
> +			return;

Every GIP packet has a 4-byte header, so we can check "if (len < 4)"
once at the top instead of "!len". For GIP_CMD_VIRTUAL_KEY, check
"if (len < 5)" once before calling xpadone_ack_mode_report(); there is
no reason to ack a malformed 3- or 4-byte packet.

...
>  		/* paddle handling */
>  		/* based on SDL's SDL_hidapi_xboxone.c */
>  		if (xpad->mapping & MAP_PADDLES) {
>  			if (xpad->packet_type == PKT_XBE1) {
> +				if (len < 33)
> +					goto no_paddles;
...
> -
> +no_paddles:
>  		do_sync = true;
>  	}

Instead of adding a "goto no_paddles" inside this long if/else chain,
could we convert xpadone_process_packet() to a switch on data[0] and
split the per-command and paddle handling into small helpers? Each
helper can validate its own length at entry and call input_sync()
directly, which drops "do_sync" (and fixes the double input_sync() on
GIP_CMD_VIRTUAL_KEY) and avoids the goto.

Thanks.

-- 
Dmitry
