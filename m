Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668232;
	b=VdykTM+dL8p+dKr7ZXkRHl/6/UNXErkQisV03pxZSlMw0AC8YzXa38kpSeQS1ewQfpLw
	 UeTy0u7rFQvWnbKDydokSlRsPHwQgHxjhQNwRWDrzP4lHV2CAzRBau8b3GqBEY9FMX5wI
	 K0tLtRyJF0tJEsw9qpxYFVr/99vpZwbZxtu9AveYDvUv4dlKXot5tKx5gebzyylyAqtqV
	 8FS0Qcv7GPMy4anQZKacyD584RlDuAGtr7s5+LvFy2sYAi7brmRCl9oledeCPamxuSGNz
	 cqj2VRg7RePvK4ESbKGDuA8qihfVfJbTRl032T62VjWHoLaenbVLx7pUCkNzz49EBKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9J0x+4fzNqbA0L4VGc5WGhjzrJpSQtAM29QA+bU86xI=;
	b=Oeb1N2Oued3ATPhyEUhTi2V5xdnfcMF575ZGh6YdguBXo3g1FiPu+rSbmTFFYpaLEVMe
	 zMVjTHPCM9VcpKubCuNjUZoz/ZvkxWHaYiWW4V2Fk6itFo2HGBua/zjIWFj9ppjxZPfTd
	 dIw8Ns5tGPuFfAUNYeZ7ixLE7HDTs6LuIEhb7xAXRMXAp0HVducyZKIgIOK2bTRF6db7N
	 LFBej1eTVqswhsivRRDhJb3wppMVWFDW6VXVe6Cr4/X2LQBe2pWB8f2qVL6MxQfsxWl8g
	 WJyvx0VxkytSJEkD4CxCmtMeqNeDZp3RxN7vMeWDkFsnbcbmPmAG0ioVmEzEX2i1Jdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtDpVpN3;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A025606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A025606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtDpVpN3
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso42296645e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668230; x=1797273030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9J0x+4fzNqbA0L4VGc5WGhjzrJpSQtAM29QA+bU86xI=;
        b=GtDpVpN3S5i0ePH5xKY7v6Nvu+fJcnIkhRtpyVZlasi1/sucDnmZpc0yho/Ma90Iap
         gYCtbcMbS6L1m/nFUDk5oCVmelz3D7CpXDymZXS28tvKyyAvdzA+brxHj/sfP6zZi8oR
         B7hBUA/FFiDHazY10CCwQA5mjafoZapuwKjpLuwgMD6TH8fr23wbrkg+Ae9EeSp4PUeF
         o9Hvx5zUlnBsu1fasTmYngL8zjLU6aiZYHlat72bMcBcWaOm2/nYIsO4fAkTUiypLvIW
         cl8z9/lBq120aKsZT/cKtJBwxigK9XmoGZRGj+pxPPGJGhChDYGzqg7wjCiss5uG6SVk
         WaqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668230; x=1797273030;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9J0x+4fzNqbA0L4VGc5WGhjzrJpSQtAM29QA+bU86xI=;
        b=N7D91FX7e98vRxczsxBZLQdqRBD3o7xPv2Uoo9jSRo0wz8+wPAjpVb6PuSUvJVE5Rw
         xwAIGFDNjh8ory4LhVCzKyOUuQ/Auj+qKvZD5paAbg5PfxAUAcQdlYfoyUZKGZnrxpp1
         khYmx7APcySOa/kgdcwgsq2l9VoaaUJGJKAyTBgH0mowc8W7gm2gzPhLQFGV8uIxlfU7
         dKX/Fq0nq2Vvg2cYDlbkMFYXDhy8phovJ5sDdGe5dvjw7NkhdYfeEsP+Et3uFG0yCXem
         syyVo0PvJ06N2Jt7gCHhlwKjLlvquaQ94ksbs6JXBymHMXCtfGLYF+p76R5IeSSOAKsj
         Waww==
X-Forwarded-Encrypted: i=1; AL+hErHa5kpJ48I45oB4S6KgSrSb5ARbHpKFaaEgci44/JHexstcHX8AH2drAiA15XkVbOOpimVJH7sBtdw38N0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RpB80WMKvyfCL5kj2S54DuouV8KyWaw2JTTucnMlL5FgFDg5I
	959+48+NSP1o6x7+4A1VpJG6zLiEjSs4spsdL76p+put0OIINwKr+lzj
X-Gm-Gg: AZFdTZdOK1F9e/q2m1Wg7F2j0DKouHN+OrfrPnZisFUq+4CxJRQSu4eN3Ez9dvVTWXd
	T623lJAUyH/tJLN9IlCg64feCzJHR2lwTf/ybpJIN29ZJDdosuizBi+4HmM7UB/Pa5E6TlInqzH
	8OTGbNrmRSfsvnxOBcl2eDhZe4hxkhGSNhe07jOKJ98G1ANNcLJW7MjjLxtOWSQHAAvOY+/V9DS
	8GH6zisBalugUpFlg8NjoQ2qLpefa5Y9bQzHoo2Pts+8btjelff4+NBwg8E5tDBqYG32GptZi1M
	gkR5Ca0MvtbbQZvNY7YiOvxzkJr0YfW7RIEKPdL0EkFD8eZTRH5imy3oZkTBLwsN2fU1rvbvkZY
	7G5Rb0cUgVs9gyTFRHNt/LN03VlCxDlwlvuVjoev8NJepwjlOZ2WdFMbX1GYEaM57tKRjLYQkLb
	SFh7m6iwxG/xJRyhIffmEV9x6fKDwn987YbTFbZjc2vUHY8GJhmZ2CuTuE/1uANwYkFUP/Nngvp
	h0QBViDVEZEMXMS73kaSBGJf8vb6uyBP9UgLsjf8adm5CsI6Pl6S3SlhYdl1WhVu0DdvmH18Urt
	OMRymsBReja5qgfIAsd3NF0fAgoYwJiz6nZj0e1aLYOjEuFpBA0tnczz5kDY1ff1
X-Received: by 2002:a05:600c:4f84:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bbeb84cd78mr230163175e9.7.1796668230329;
        Mon, 07 Dec 2026 10:30:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf5256sm7886855e9.12.2026.12.07.10.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:30:30 -0800 (PST)
Date: Mon, 7 Dec 2026 18:30:29 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: "Graeme Harker" <graeme.harker@gmail.com>, "Finn Thain"
 <fthain@linux-m68k.org>, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and
 ndelay()
Message-ID: <20261207183029.02ba4658@pumpkin>
In-Reply-To: <9327edda-202e-4c89-8231-8cc29d577c9c@app.fastmail.com>
References: <31cf41a9-a2c2-6ae6-b12e-50e54875d0d1@linux-m68k.org>
	<20261205082807.1348564-1-graeme.harker@gmail.com>
	<9327edda-202e-4c89-8231-8cc29d577c9c@app.fastmail.com>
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

On Sun, 06 Dec 2026 20:25:55 +0100
"Geert Uytterhoeven" <geert@linux-m68k.org> wrote:

> Hi Graeme,
> 
> On Sat, Dec 5, 2026, at 09:28, Graeme Harker wrote:
> > Finn has measured the patch on his LC 630 (thanks again, Finn) and has
> > left the remaining choice to you, so here is what I would like to send
> > as v2, if you are happy with it.
> >
> > His numbers bear out the udelay() half: every udelay() is longer than
> > before and close to what was asked, the remaining 2% shortfall with
> > interrupts off being calibrate_delay(), which this patch does not touch.
> >
> > For ndelay(), the patch is faster than the old code from 100 ns to 4 us
> > (1.17 against 2.49 us at 100 ns, 5.63 against 6.07 us at 4 us), and
> > never short, but it has one real flaw: the constant 5 that I copied from
> > x86 is 16.4% more than 2^32 / 10^9, so long ndelay()s run about 16% long
> > (46.9 against 39.2 us at 40 us). With his loops_per_jiffy of 107776 the
> > patch's formula predicts 46.6 us there.  
> 
> Taking longer than requested is fine; returning too early is much worse.
> Simplicity (and similarity to other architectures) is IMO more important.
> 
> > For v2 I would keep udelay() as it is and change only the ndelay()
> > constant, using shifts so that it adds no multiply:
> >
> > 	static inline void ndelay(unsigned long nsec)
> > 	{
> > 		/* 4 + 1/4 + 1/32 + 1/64 = 4.296875, close to 2^32 / 10^9 */
> > 		__xdelay(nsec * 4 + (nsec >> 2) + (nsec >> 5) + (nsec >> 6));
> > 	}
> >
> > That is 0.044% over 2^32 / 10^9 rather than 16.4%. The shifts truncate,
> > so a very short ndelay() can ask for a fraction of a loop less than the
> > exact figure, under a nanosecond; __delay()'s extra loop covers that.
> > I have checked the loop counts on the host against the exact figure for
> > loops_per_jiffy of 17792 (my 68030), 107776 (Finn's LC040) and
> > 170000000. As before, ndelay() is good up to about 250 ms, where
> > xloops * 4 overflows.
> >
> > Short ndelay()s still pay for the 64-bit multiply in __xdelay(): on the
> > LC040 ndelay(20) went from 0.40 to 0.61 us. If you would rather avoid
> > that, the other choice is to drop the ndelay() change altogether and
> > send v2 as a udelay() fix only.  
> 
> Avoiding 64-bit multiplication in short loops is definitely a good
> thing on m68k.

I'm guessing again :-)
Can you replace the:
	for (d = delay * scale; d > 0; d--);
with:
	for (d = delay << const_1; d > 0; d -= const_2);
which replaces the multiply by a shift?

David

> 
> Gr{oetje,eeting}s,
> 
>                                                 Geert
> 
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
> 
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
>                                                             -- Linus Torvalds
> 

