Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744080;
	b=S50L5wWRz4N2AeEOXCMBWrRA7gsK4tnYqdm3INvb6QDkfErv94Dkjy1KD4hKfztis6K/
	 ewESMlLEa0GxPnGcB5FGMxkuUMKgQMWSPx6nqSNWj4QamkWiSp9dhV1/vJhz1/h1nSIOt
	 d27f0EEMncQp39BvPljod6eBzupsIcaAd74DYhzdpuA8Ir8vnl+OGc/aCqQ80JfwBIwaY
	 a1boi0JtLz0T7nw7KgjPisOx4e4gPJMSCUIPDMCMikUbbtdfTGsRQBMzZ8dB5lJ7/XjDQ
	 zSZ4nFtOT4pbGHdk1yG8NmPo0wS6++oGfWa0Dttdm0DORvAZWB7lxWKu2cOiG1jFx+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RWAg1rumZxCiLOWA9liqnprdHtsMZnqU8oGhxP9grfE=;
	b=hZwWTtVowsq0Nvm8kWf/5MAWI/eAxWxvIt1J/vEDJ9z2Llcdef7NU8mXbGrOnA74KmYo
	 J5h1z+K25Dw4GrjvUpG+xsrWuP3/yUSJ5ohxz3h1VSu9LQDX9RrXILZf9NaXZsQG0InjF
	 RAgu46UgL3Jm073EyM3t2Ve0Q7kbkGeDjM/Dc5wI76+OyWLI0zLWCzK38gexzh2qWI4VJ
	 0qlIr4PuPMTo7AfyUhT/ULrYYC4GD1LCslzCOFdPp7HKUhibgOSHcYGK51wApMMMrjP8d
	 LbS0tqZLr3Mt4LRzg7xICpt1jRtB3wpehmFjEcGOsOJxzhGnnuudvMq3VVNmlLhXrFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbX7aRxB;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9453A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9453A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbX7aRxB
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5807574eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797744079; x=1798348879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RWAg1rumZxCiLOWA9liqnprdHtsMZnqU8oGhxP9grfE=;
        b=MbX7aRxBUQGTk+IyxXL2+z694pulMY0e83iw+AwDVBE+8Lfx4c6H3LaQaDo0d3YU+X
         uJXWCHepiz8l5FuxGmok5PE/lbJHFe69HFG9gs5vZRDvCfg77czD5vyIrOK8OrLCZMQT
         fhqOpNs50wy8f0x1MXP6UzK4Cs+frcqEIN64PdtgtZRniEzHEHZ015YBM1ecaeVRQU12
         WDdMM0UT4WKMoYkY76zv7LlYmrVt85HvsOWIxmI8APYxO//ratwVCcOcSmC6UkbzYVNN
         JHSBuWNlzc2z7EAcowom+7kt/aQ2iwkyvZgIjYT9dsaVSHYvcEAMVQT6uGK0uTUq7U5R
         VQ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797744079; x=1798348879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWAg1rumZxCiLOWA9liqnprdHtsMZnqU8oGhxP9grfE=;
        b=G2RuRKxTVJ71eC4ISpNf6c0AsSdzi5uZpxbWdVo6Sgu/ymRBkIkCXtyKVU5vl+fPOU
         Gm4D8mJJfuHXsbDcbqH9uOJU5xKFDv6B2FDQ6cz2wdOE429LGVyGN/JXXIJvu9cAILGx
         r1C3X+Uug9ZLPHpR26JYgTQNLHxUqg+yIO+klyiYBcea5lnHMpSR5l883oTUkBKNUd8V
         7LAfU59mMarH+f/fm8ogfc4ohI1EKpjlXsVywv2onUho9ANJbCe62/U8HK9Dp7BD+Ntc
         zTKdpunTaUsXRW/KinxJClvaCUe7iHT937fzpca7JNgoHxxGVLC67uyTTLDW9RekcHgF
         ZC1Q==
X-Forwarded-Encrypted: i=1; AL+hErFE3fM4rbOrlSqdkc7h+v3TQGzQSChqwdGaTaD9GNqGX1uwsScMcHtf3ua4NI1ZNN6JPDQETviuvD6Z/jU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFenwMXFZ8hWzTmKB1B4IhqPzB5+wrcF4mJVS9S5LbBz5Q2Rwuh
	43h2hBy+iQ9CriwrJOOrN6uPGPef2MIrqOc9sCT0Pe4Ds1GnpXEoyHNY
X-Gm-Gg: AZFdTZdPfHKNLzR2SZuuFaBcZ4vXpN8tYhL55TL1aPb+w9p6MCz9jNFlU4bdrFQ4aKu
	Zj23wn+Yp3NC4Dp0TgBi5RZHZY7ZsAnlGpX3JqVvCrO8E+PUEHVnQPA5WjIpchuc91g/1xGU8dX
	ZFSPEVhWPMogT0IkOMLE6BSdrELhjxmvxi2zmkZGY5T75y3Ztu1NKqo/XmANWTaKBWH2gy0DmZ1
	5ovNmLMQPwAfQBlvH5McfvUqaEOfPLEa9xaTPbmkM+qdOoSBCyjtveothUcUv8pAxyLqB93/QfF
	qnbp3UTe6UxMSGZDZhBdwpkNHvisELiKx/QfmRsSJl/qDq8VWudDLWdxnIYjVmK+TEzu1eEkvwI
	cP1DgYc85rY5j9QK69K90i6157P721ZCU/gl9sLmf7XIFiRo6ay5U5D1zGHsw41btlwvlrj1JO2
	yV6wGIHhQMAAZYQL4ijMd0nXYBMl2WfXl8js2s7uXP/XabUIj+vwVSEFWE8lEsOFtLB8r3zh4O8
	yi6AySQnWNzjVsCV03Bo3M4bRc32tpihofPzq+zhI74+hbENuQJwZRwmZATIKtfkTW97NclhHoq
	En8rQk7LjzC0oaIsamaQWen0Ad63Vx5vqYYk6MIaSXX8ioIDkRilzFYYDpSbKKQLGjkKojJS9rc
	D61cfpZ6hcJDyxXOT
X-Received: by 2002:a05:701a:cb8b:20b0:144:fdf0:9d91 with SMTP id a92af1059eb24-1c1c351c41dmr3093352c88.24.1797744078561;
        Sat, 19 Dec 2026 21:21:18 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm12278861c88.7.2026.12.19.21.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:21:18 -0800 (PST)
Date: Sat, 19 Dec 2026 21:21:15 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Gabor Juhos <j4g8y7@gmail.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Linus Walleij <linusw@kernel.org>, Imre Kaloz <kaloz@kernel.org>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: rb532_button: don't configure GPIO direction
 during probe
Message-ID: <aydluwGF0qCIqJ4S@google.com>
References: <20261219-rb532-button-use-gpio-as-is-v1-1-3fa0c11daa84@gmail.com>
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
In-Reply-To: <20261219-rb532-button-use-gpio-as-is-v1-1-3fa0c11daa84@gmail.com>

On Sat, Dec 19, 2026 at 11:12:42AM +0100, Gabor Juhos wrote:
> Since commit 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO
> descriptors"), console input does not work on the RB532 board. The
> GPIO line used by the button is shared with the UART RX signal,
> however the devm_gpiod_get() call added by the commit uses the
> GPIOD_IN flag which in turn reconfigures the function of the pin
> from UART0_SIN to GPIO and this disconnects the RX signal from the
> UART.
> 
> Use the GPIOD_ASIS flag instead of GPIOD_IN to avoid changing the
> direction of the GPIO line during probe. This restores the previous
> behaviour such as input is working on the serial console, and the
> button still can generate input events.
> 
> Fixes: 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO descriptors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>

Applied, thank you.

-- 
Dmitry
