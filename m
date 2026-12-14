Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212273;
	b=ZDt5gB5MdzlSN/RX9rn2nCYs2BDhGCqPQVQQUxud1ib6m67RgEolHWAb3VwvbDu/SymN
	 OTfFZXApge6jahCZv0hY769aLMe0rWsxewTEJsSv6ABbHzie/1OHdLbGL5ACPktLhOFEn
	 h3eM433QmX9Evdb5kXv+HPqRNtp7sEZ9IQSHQWf2UViC0udbMwJwp53yzCZw1HWFqsbgQ
	 3iNrARCOUfz0BdDI3e8hlF2f4Ej/oTxLcebdEkav8YU3p4ckTgueEp+r8q1L52xMZL6lc
	 w3xux1gxnDCCnmCL4PwnxfzVNHpcV6lob/Ipj/P/LiiuT59A6fvxUFAghYsCTKfGwug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Xo+LiqqxB23tFvOt8Y1ruCND5AW+Rr2fVlsQNO2YNYk=;
	b=WpK1OqwVjmfbkRNOebawdUPTa2b5Y9llIKyXUM+9G+NTlROtuksokgOBPMrNCyvYEV7i
	 3w7Idvxz4kxRXK4mmPbJmLEAvNyYgPdakUr3H8MTWyMxbS+18yh8ngKlNKMP29zcVkJC8
	 aCw9M8mwmhE0KhcfIbCQkVU3GxY/QwvRO9E3uCdibnadPMRScVUXBVQxeFWShNPRezw1Q
	 a8LcnyZgscja8227YifafONoHH3wa74KOoL9AtZLA1IKjHQ0AnajSfHw6QJlR9GpTr1X1
	 4f13/nzl2XwDVWEFuk+Vi5Oj8IzeUMYHfJU7GUAZmO8N9z9xfuzEFyyWkQduIkVSL5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjSHDok;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A8B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjSHDok
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1825883c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797212272; x=1797817072; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xo+LiqqxB23tFvOt8Y1ruCND5AW+Rr2fVlsQNO2YNYk=;
        b=CSjSHDokmzb1mxat2OGfgaFTIq5HaIGImUxJ5QhIugNF8+tAsYgymhznB3quh+V0tB
         XRIGk7r25M5b7KmwjiSU9ZY+i4E1+JzdX0t6XsAa+/N8vOZbF/JCbiskB1BKwPsRFIy7
         i9ZyFdShJ7klUCscOmXKcKoZENMYHflkZ8I7GfCD9+uLF2Gujjp4mm6vAzlIOsPv+HgV
         YB8YwpUeVL12kj4AzfK+UK6B+D4HAUUneEXEay34iQGDh+he7v6M0fS0DIT3fwjPb2mR
         nkUq+lYqAlPIvtT1bZQ/hpIuqUT/CCgmMHpxZMNcO0OaExaKx3byL+eVNlrRg23dafe+
         UkNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212272; x=1797817072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xo+LiqqxB23tFvOt8Y1ruCND5AW+Rr2fVlsQNO2YNYk=;
        b=tCGlR4R+f3gZ3KxArv0yyU+Bq0lfRjwFaf0UPcMhEH/QFUlf+UDSRgAiHA9OEqTKin
         GY+WGEjW9sIJX/isC/925gatZmrtmqHnRqZ7/qIvwEoHufLv0Lb2if4o2LO4vwQpRTnu
         tiefSV6f7fiWoqAC6bmcgmYkpSn7+IyXsR8L2CBRtU78cSAlc7Uc2V9LS6SR9Z1P2G0j
         ofe/JrlKUpjEo8TvhFYPmfRuVKfFd0L9PI/D3nvLjEGJlcB+0hoaY9Nc7sj+52lbUN5N
         K7qYGPp6U3UmKpb60qv7rBqjfvFlRT1TWf4HxO17B5XdvPjZqUsacdTyUuWfzjtD+CNa
         kO0w==
X-Forwarded-Encrypted: i=1; AL+hErHBtPmORu1Aje/mUTAXwGv2VQOLPdDObZzjeQlaHBqe10Hs/KzwmXLVv8EMKFtLfHFiWRWLAO3wfCw8L/g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jIXmZStKG5pGHT5oiAm2LMT6M8xnG8OY105a0b2elrQh/wUop
	n8Xd4VdjTv3JYNFRBKYEaVJ9Str7g3afCjG/Oi2mTXAt2Ft7HfraT5Dr
X-Gm-Gg: AZFdTZenr0vVAj9ZXB5G2KIHa2FtutiopNixF+qZSXbmWP45xTkpp/4/C1XBPGux3S6
	QDIHNgeviDNV6bBNk3fVaWVpojwJXDfNjOgP6gCfd7o09uyuXv9jxSlNf11fPA82ok+7LFh4ypk
	M7B3dEkWgd2hSjXdXv7iBqI2X6gHa4XgKd5BQvWK6uO3myvSCBf3In95htL6X408JZ0oP5AT11T
	4noEqEyuzLzlIqxpF/LoMX0XL4iW44a3hg8+yuiVNs2NVXDZbCU/jNyq3tEAof0COvObnr2Gbr1
	VrqM4L8tQ3RoYk5vzbLZfe/I0JsDl19B7DEJrN9gff47J17bsrB0oT6dCZMOtQVFHI3huSRe+Mw
	9mxqh3+wzPKtiKHTTrHxAWsSrslcHg6aAWZz2XiAJZ170XrVwr+H4s4oAv3PxesipA09QFtRwLe
	B0/3htirC8EWxY11xKhISiXfY8FjVX4eCdffwRqeoHOKjRYReHMq5NHqH199wo0ZOv+2Rp7xmjW
	EdjaUA51dEa6QTCiYjK8ItmBxEp4B+XHAGdJ9z9fxd6BcS0y3kJqzlVaTpjqKj56i7ha1SzQAZ7
	UxPaKwMEwwnv1m4o11GO2rRhZwfi27kBRsq4qPGHYsXXCqIaSW5nyWJq854/QV3uWv0oj9at09I
	YRriX0UjVxhKL0lA=
X-Received: by 2002:a05:701a:cc41:10b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b6210e8464mr4465045c88.3.1797212271998;
        Sun, 13 Dec 2026 17:37:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1877229c88.12.2026.12.13.17.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:37:50 -0800 (PST)
Date: Sun, 13 Dec 2026 17:37:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Ian Rogers <irogers@google.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH] Input: ff-memless - fix 180-degree force inversion from
 s16 negation overflow
Message-ID: <ax9ISnDluovJ_0Vv@google.com>
References: <20261119170443.1513294-1-irogers@google.com>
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
In-Reply-To: <20261119170443.1513294-1-irogers@google.com>

On Thu, Nov 19, 2026 at 09:04:43AM -0800, Ian Rogers wrote:
> In ml_combine_effects(), constant-force Y component calculation negates
> fixp_cos16(i) and passes it to fixp_mult(s16 a, s16 b):
> 
>   y = fixp_mult(-fixp_cos16(i), level) * gain / 0xffff;
> 
> At i = 180 degrees (direction ~ 0x8000), fixp_cos32(180) is -0x7fffffff,
> and arithmetic right shift by 16 in fixp_cos16(180) produces -0x8000
> (-32768). Negating -32768 in 32-bit int yields +32768, which overflows
> fixp_mult()'s s16 parameter a back to -32768, inverting the Y force from
> full positive (+127) to full negative (-127) right at 180 degrees.
> 
> Widen fixp_mult()'s parameters and return type from s16 to int so
> +32768 scales cleanly to +0x100 without truncation overflow.
> 
> Found by enabling Clang's -Wimplicit-int-conversion-on-negation on an
> x86_64 allyesconfig build, with AI coding assistant help to audit the
> warning and prepare the fix. Verified with a standalone C test sweeping
> 0..360 degrees and Clang build; not runtime-tested on force-feedback
> hardware.
> 
> Fixes: 559addc25b00 ("[media] fixp-arith: replace sin/cos table by a better precision one")
> Signed-off-by: Ian Rogers <irogers@google.com>

Applied, thank you.

-- 
Dmitry
