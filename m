Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212362;
	b=BEydaB+2A6TpDGFjBXiGe/lETr0gfBrRRZ6brhurPqWeRb9pMsP7tnQcahR2Iyc9wBTB
	 aXx55JsiGEQwjcmXH9Otn4PGU1U5L2U5IvtYfQ7QFPKYYwohry/4OWvutZn8RVcQ931i+
	 IZ8KNnBiV15zULVILSQkqMB9H5++qGhXVsZkRDhZXR6FdPjPqMwmP+pGrjbw62PE6y0TU
	 h5zJLIqzyTgxtWRoqrZPtnDDKYLMuQfPILlIQn6ioHkYGx+QtH8o/s33yFsRrrYKiORnz
	 NYapPYWNztxM2+ANKczdCNkDBq+2vlpiwkkYofohWdXRiJXeyPi37BhcY20e3QbbH4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=WZWK3JQD+cpgorlXEPDxgG7uNjRV4hpXDPG2pKAKgkg=;
	b=nv91knwLvKPrGAwyKzJzZv3Uk8fObL5Fs0JsQrKSSjBuovwSG4qm1wM1ZeYvhJcjcN+X
	 NBsgnQsPOK8ARgiiMKvwk1lwG583TW/LMFESpoYECdsxjgDZERhsXuWUdGOT1zqGCXSqG
	 VtmOuGuZfWp2YaeXBVIYufokPYLe5wM+JAqx5m86xHR21GSSlFqsSuotQ6mu1jt29M3gT
	 LUIGqTPZ+DCS8ZWi4VOMdNXcGyXSmXIYy6Yk5PlN2jilT2Q5LLNbz1A3ZGBObG0KTWmyT
	 66MA1ehEAMi3QN30WZBmAe5v4Y3pgny/+n4vnyLMz/KtFv/H+hPNXzI4722rE+az4eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJKGyIQ7;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645FD606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645FD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJKGyIQ7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso5174752eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797212361; x=1797817161; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WZWK3JQD+cpgorlXEPDxgG7uNjRV4hpXDPG2pKAKgkg=;
        b=QJKGyIQ7wYgqKU56y6YUV+VWu1c5M+eFxO6I02Kw+D1fG5Xd8ZvxgSh4E3voMZFyvX
         z6mz6Wwvl6BG0WzmL/gtNWHJYEL9o2v+N3sTq2AFdudIcx15+C02RyBRmhUCBCahGmBY
         MWRy9TUoTJWCSi30OTQVP9d4WpMCk+XK+czRX/v6u2AXzjtTSyyng9YDdjzh8GKC34uM
         JBHq+3jXXoIF9sOz9MoPNMqV8ke7qRQ9rdPET8nVFoxULIjOGB2+EHm76ZvdH0xXCWGr
         /Fd3H+URZCvCPTY81nRaRu3ZySWJEf/gdPkbgf01wVjd2bkWH1Aj9FiyGaUr91zTh7RV
         64eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212361; x=1797817161;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WZWK3JQD+cpgorlXEPDxgG7uNjRV4hpXDPG2pKAKgkg=;
        b=PPsZh/+0VdKwpN6fqITMFTjn6WFgE9bZ2pyXfKO1LY6NLKJM7o0LQ6fJhiFbpgx7iZ
         sp6Njhfr+6Cn5Er3krR4+0gV7KFKGKK4UnluMEkJQhDKUApnftlhl23SvFIEcQOt0ghk
         XQLDcQKhSFmC9IrBkw9Sfrowk2NZANqpp03h09719xYTCuIAJ28EZDpaKLRTWpqNtu1T
         QG88JxGIAi8Pop1RwZszPR7wHsoLE/kU6VOZ8fS9GEYwUJbOKj5l9KAS0kAOFA59loW1
         wa0XEaxBPmTE8/cZj2+hAChGFstMNIUUHqCftmrPAPc75uRT1DlBP6515cmF65fwNsmf
         u7Ew==
X-Forwarded-Encrypted: i=1; AL+hErEjaiG8x8p4sO5cTWstph021vYug14ff9xp+peqNQGbiVvlullr3C0VyAI8hEG+GnLjQXfR6n2TG3HMCs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ3ig//q1dRhJwcp9m3/uwfcp4r/3K9O14dKQ1NzXCKUZHI/6Q
	PjpMf8rDEQ87lAUjDQs2YctAlrh8X+lz41VTjnjSJM1TxZnV54YQuWgh
X-Gm-Gg: AZFdTZelIlWZH/2IJuELpNsexNZuXZc7JZ92+j+Upn23aLEvNbWMJ7u6pGWRIYd7Nee
	hnzGQGNb3C6Mqx1+JmPNRD4FtBXQ/P98/qhP2tBcTrgUP+A+hr5vQR45dGKqdTh3Qrrffeqqd90
	ynxIwNBTN4xKjzEd45oWQZHgOYGDt9LdUwmg8vhc8KZRbKu5KV7DDKZNwhp8TYl8gpOi20wdtLx
	7eEII+0aS+lSxLRZ6vBcLft7MdlzisGJ3Z613XaLxxOL7MyCCuuNnJ8Hj6E+D0CjhCUSqiimymg
	OtPc/MVp6bgqq0+C0nDt03MBvqJsBTzWbxkMmxgBiQKH8ymVVTn1RLfbEtBpQ306GjqJJIwb+Qa
	qlBf0/AyfhHAufMYaJKBl4e0zzRFQda/6eVuo9yT4vj8t6vE0v5cNaYakDqTOxry3ERDXf3Tg/G
	uSA6F/gQAbgVLgCmyIRR5peyQo8qEMuNuox7Ee3kQ8WpyQ89UnKDZcUazM/wzelTWOsAOYu/M8p
	GJnvQY4oE1tAg2VudC3luLYdLTQdUOjuYwBEuiEZrZezLlQngM3otG3yit7MzHB01zUMSFiVjPn
	yRGr7o6Jscw7RNvTDpHDsVe/lAnevSrN+/N4qvhKVsOLBbeWcLktntsuRAtnT1tQF9S+4w==
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr6765146eec.17.1797212361285;
        Sun, 13 Dec 2026 17:39:21 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm18336308c88.15.2026.12.13.17.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:39:20 -0800 (PST)
Date: Sun, 13 Dec 2026 17:39:19 -0800
Message-ID: <1f216dd5f65171e22d76c3659a548885@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: liruijian <li.richking@gmail.com>
Cc: akpm@linux-foundation.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ian Rogers <irogers@google.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fixp-arith: Keep the 16-bit negative peak in range
In-Reply-To: <20261210144727.1265192-1-li.richking@gmail.com>
References: <20261210144727.1265192-1-li.richking@gmail.com>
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

Hi,

On Thu, Dec 10, 2026 at 10:47:27PM +0800, liruijian wrote:
> Limit the shifted sine to -32767 and use the same conversion for
> cosine. This preserves the existing rounding at all other integer
> angles. Cover both negative peaks, positive peaks, zeros and angles
> beside the negative sine peak with KUnit.

Please drop the KUnit test; adding a new Kconfig option and test module
for a one-line inline helper is overkill.

> Signed-off-by: liruijian <li.richking@gmail.com>

Could you please update your git config user.name to use standard
spacing and capitalization (such as "Li Ruijian") for From and
Signed-off-by? A single lowercase word is easy to mistake for a handle.

> diff --git a/include/linux/fixp-arith.h b/include/linux/fixp-arith.h
> index 4d4f4a7d4749..c42087698192 100644
> --- a/include/linux/fixp-arith.h
> +++ b/include/linux/fixp-arith.h
> @@ -86,8 +87,12 @@ static inline s32 fixp_sin32(int degrees)
>   * The returned value ranges from -0x7fff to 0x7fff
>   */
>  
> -#define fixp_sin16(v) (fixp_sin32(v) >> 16)
> -#define fixp_cos16(v) (fixp_cos32(v) >> 16)
> +static inline s32 fixp_sin16(int degrees)
> +{
> +	return max(fixp_sin32(degrees) >> 16, -0x7fff);
> +}
> +
> +#define fixp_cos16(v) fixp_sin16((v) + 90)

Arithmetic right shift rounds negative numbers toward negative infinity,
so it biases every negative angle by -1, not just the -90 degree peak.
Using signed division fixp_sin32(degrees) / 0x10000 instead keeps
fixp_sin16() symmetric within [-0x7fff, 0x7fff] and avoids pulling
<linux/minmax.h> into fixp-arith.h. Since the divisor is a constant
power of two, the compiler turns it into a shift-with-bias, so it is
just as cheap as clamping with max().

Thanks.

-- 
Dmitry
