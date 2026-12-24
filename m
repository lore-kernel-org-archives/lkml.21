Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124557;
	b=baXvBSHpmTKa5n9tdrM++OAjBRBdUOaT58gitknI74E0vtuSFStiJf89cBNg0967oidp
	 b5IPWDDuqGXOqjjk+aWF5hYoYD9+DM8YgpU7/Jz042yRXqtt+Npbf3hzKsCQnVChq8fin
	 JnndsxJS8MLA4kg5MaSD2u5Tjhgy4HtNVT8Kz1x542ip8544y74xtx0DTxETB83ijjyyo
	 45fXmmZEyUxoW8ogc3RMg+UwFv92UwBubtQdl2tQtdbPP08Fo67oEDiA2xC+TdaByWIAm
	 vMy7WVJtwNlD/Qw4hDwB2yX4c7EZAPHQqwwlXdztSxo4qyTrkIcyLdeURHTQ5YAdl1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2/lytaX8WgwX/txEZbTskbUZp87PY2JedXYPrVDW/Bs=;
	b=s5QOoFK31RSQZ815vBRip/2SdkjYU5U8AAovpdNe1WMyS6YZhm79YYsY8oJ9RGLaFtjp
	 TcnVgmag8yTvKefmmAhjAsbfI54FO+1GY/pU3I6MpZ8cbLBCKdgKdsQUm44v71viYfc1P
	 VfVaPGjCUjB7LnpfJZibltPIuT9OH9uyBGwHoWgj4X/DYxQHBUwIQ2aGdidFK9w3ax+83
	 AAl74vTtx8IO8Iry+1Wp7Cx5e3sPdae0NGSl3ZMvMGJ5hJRAutooZCKyX5gxEPvjrsYLz
	 EZ/6aJA4oBBun/OptyRxQCdg5fjTJdBw5yeC1nO9o72rzRvfob7mp9LMhPPxeS1f8hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKoZB6j4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299DB606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKoZB6j4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1706490f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124555; x=1798729355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/lytaX8WgwX/txEZbTskbUZp87PY2JedXYPrVDW/Bs=;
        b=bKoZB6j4wVvkzsqE4/MGSjVa+b72n71kghQIqsf9evyRDcaNsoiJ0kcGiQOCrBlF34
         ykp1aUO0sHuK6dMA1t1lKu5uha3CsHjdKr+Uqwin/7D9MNW8gDsFGZlb05g7zZEt+6H0
         IV5/ggs/FICtvs9KOf+OwpaGmHoAyOS4Nc+SrISoJt+EsniZcU0EI6sV+2tFu+ZQnZj4
         6+IrCfLAF9A6p5yDf+L4bWnHNdGk6zzjWIvbc3GsdIbq28tN7EEdMI+wQEZBa/422DT6
         fdl8sShKMjUKYvv5L1DsF8md0qqmtCkGHFtz5Gj0KmketoRyiBJIwrvoScQwYFwgMRrZ
         OE7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124555; x=1798729355;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/lytaX8WgwX/txEZbTskbUZp87PY2JedXYPrVDW/Bs=;
        b=eIsgzNZro/fL6U6HApbDcZizGyCsESpo3/pmgFi7upm/gJJy5L0qHIb0/3ngl/vx4Z
         p2gLkLJzhAytDuH6gnR9UZtG/87vlrEFVv+0G3vKyBOFbseFslqTzEQ8oDqQYYi/jfRA
         vHKM/5uQiTlXHNJ8eh0oPwfbxfGzRmoNI1VqyAW4cVhcyUuQE7GIGWTAqmlm0HyLHq6u
         7lkQvm2juSz/rJWvbQalOelSO8aSNfsdrvszFSOYUPYe+ktm8sMkEN/gkAu39PJhavL2
         nl5dgm4blnGYcgQ0zWEYYF5MbMf3bkA5Yw5Yb1+Teyqt86xiA8ZlNbcZfij6y8Y7XPSf
         ypAg==
X-Forwarded-Encrypted: i=1; AL+hErEBFQtLcwuEMeA6GEywDCG8q+KZ7VNIFmUZskRLvSzx4o36havKoatUADBBBTqEwdgRDwm0LQjI8MXlIks=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUPvxRRp0C8OKFA56lMjWkop/bpyptfUGaKjhWeGLyJpMP0A4i
	8YWv3ctZ3AYKkxWjpXFxx42EsBTm06eMKuPhAbPutO1h9qRbdFEWviKg
X-Gm-Gg: AZFdTZcnrHG+Lspi17Fon1G5hqBpTv74L0FKe0YKcuddLK9L0rpxnLvTXh0RiBuPn0t
	FbPe/0aUjqXLvroQU8gbUYtFI8igtIQwCWFBOsku1POhyWmbbeQUn2lUYg7zTp4sBv/KMyZi3sN
	mfFoez3d7txC8U6WFaMSNbu1V8ArjMCw6s92MHMXduhwmNjZ7yktWGYdA/5L8/lfzMklJklHlTB
	bcUY9d2aRdIweDk45/aa2LFJ8mrnF6jGkaOJICMDTm7AZUXW/4+JGmtazSZ87DBXmKpCqZS6tau
	PiFJPKTinNYcfb0jXdzK5f7Lv8Ipuzg+ofv61EG28gXfW7vkeR8OeoeOquAL7NUyyuhUERU58++
	W5PCISjhQkI0eRRT/RwWr7qEvvLGjL3Ge/30l6s86xBkK3UxdhxZ9Ng5b7rhsy8/K/bsYhf3wCc
	YlqVBwR+crwcrIdiLrwmDv3GB7fs8C2scaf5f/+aXTk8RgiVDJBD0GWioxIzANzZDqid1Rio51x
	9xkX51sNll+K5njZJ0B5v1KqPzFpSIgHYRmebzzPlDdadZojoPYI8GDXfjkFjR2O80udYG71HH3
	/rXfyaPdARLbRXEDrMVuPt18Ih0jy2bmgZiI2JdQroQAfSw8DegZG8uOQm5DFnwfq4snMRCPrCD
	9+rrE
X-Received: by 2002:adf:e00d:0:10b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4effb7a611dmr12110795f8f.5.1798124555422;
        Thu, 24 Dec 2026 07:02:35 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm34463511f8f.12.2026.12.24.07.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:02:35 -0800 (PST)
Date: Thu, 24 Dec 2026 15:02:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tools/nolibc: fix strtol() endptr when there are no
 digits
Message-ID: <20261224150233.07b3d84d@pumpkin>
In-Reply-To: <20261224121351.2748-1-danishkhateeb03@gmail.com>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
	<20261224110815.3d13a9fa@pumpkin>
	<20261224121351.2748-1-danishkhateeb03@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 17:43:51 +0530
Danish Khateeb <danishkhateeb03@gmail.com> wrote:

> On Thu, 24 Dec 2026 11:08:15 +0000, David Laight wrote:
> > Not this patch, but do all these strncmp() get inlined and reduced to
> > simple comparisons?
> > Otherwise the code might be better something like:
> > 	if (nptr[0] == '0') {  
> 
> With gcc -Os, which nolibc-test uses, they don't get inlined and three
> strncmp() calls stay. gcc -O2 and clang do inline them. So your version
> would be a bit smaller.
> 
> Danish
> 

I just fed it into godbolt with:

static int strncmp(const char *a, const char *b, int len)
{
    if (*a != *b) return 1;
    if (len == 1) return 0;
    return (a[1] != b[1]);
}

Somewhat smaller with -Os.
A few instructions bigger with -O2 (and rather larger overall).

Moving the nptr[0] == '0' check first should sill give no code
when the base is a constant 10 (common) and minimal code for a
constant 16 when the whole thing is inlined into the caller.

I do think that some of these inline wrappers are getting a bit big.
It might be worth compiling a nolibc.o with -ffunction-sections
(possibly for each separate program) and getting the linker to discard
the unused ones.
Compiling them all isn't going to take a noticeable time on any modern
system.
That will also solve the problem of printf("...\n") being converted to puts().

David
