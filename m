Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797154295;
	b=dyJRI89IlDMfAtoSmAGQsA+JHoOGQ2+CoAXdA+C+eMZwO9dIU3m1iGRJSukYZzFPfx1m
	 Fstw/j4cZg4geC2jsYRBzNo7Ox6Im9MAxNQ6GayjXyZPmA3eIOujgHJKDIwbifHqgy+U6
	 DjPhNrUk1x48UFwLo9QiJAHzquunUeVRyHKRPcv1ILJyi1OsSCvsB7d4qhCPqV4FLIeDi
	 NECfVpJJ6ouCG4VtDCIB+BBtcAetlaHkm9K2aMdexJbJ/WL/YVIkDerAENwORPD0O0gpn
	 xFy7QGqibAzZuSd5EwVpTKpzDoUDg1D7xbVAVksiXm3ZRNW63ZXYVRbgASucM0tCwqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
	b=okG5amZEyCYptu26vocdG7e68fcn1rtNFcWNUHEf8NSg2dIVns0Ys3k1lf3uDVmkCWvu
	 hcwD6I/vZOAxyYajvnlW7EGQGymPhhKTS3na7GKo5q8wY8VQy3Ols+Mp4HWWJYBhw862e
	 jGEdQm18GJ2O06oFGV9JFkJ/lcSSK9YiyQZVlpVymkHu1pDGv+/Uoj/2DSjUoMzyp+8BB
	 JbdAUY4DdAj8AshOHmVGfkBJMIjrKThUGOKj4TBEJKJ8U58Q/vHbwS7lidh4s3ggOB704
	 ib5NxFY0BZYMfwuYpxSKlb0KQCmBsEtgQH9KDlJbGqW/bsPRmhqoSN0DfO4/wzm/OOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="StKQ6/QI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0A1606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B0A1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StKQ6/QI
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-930c0f9c1b1so225087085a.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797154294; cv=none;
        d=google.com; s=arc-20260327;
        b=niTcHJuzSDhyQWVvGe6z3Fi/FR8etY+XIUJdqGWRGiJHirGCtPqtHJmjB6DqaS4k3M
         b9VMfZE7UXqxNKH3v9QdU6s9sjAy22z3AevOmaJqaQFnonxJP/2L9HUdZ9LuOVa4KNDn
         wlv19y2PYjHsWOc+hR9hTIZ0d4xdg5fbz977DKuL3aA4qRsch4x6wDVXTxhcJCleq7Yr
         hLEqAsptiB4W05D9rerWzNLzszGs/CdLslDhlpRZeXs+nMLDYAnmdHrBaoaLss/5Pd9p
         fBmdIMXLmDT+8kZmROGnyybXY/wenmb5wY6DS0zUaB/7UEWZYJ4qt3O3Eby9V1+O5idz
         buLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
        fh=X9vjdr4kieh4wK7Xw/Q+LrulQetOT3d7nFehOX0ELdE=;
        b=nRF3qcdyssAdslh2C/sLuDNPtB6d9GPMJvfpAXkqGilQVKSN2/H60MKYFksILAkuAK
         2M2pMqiAjpEZsiwqCnjBfba05lHb9KumCGWV9wn4fVV+ym7njjFMSUPAj1sz4j8giGPO
         2O0Ha66Cd6hcXr6iAeSynZE/S0TjV5DXWDzlXM1InTlq0b5xwzRMICkz1dtLlNqwkp3a
         uNPOApIPM6WwFMk+mKeUq3QBH2TUBR41NqryZifzTI+Y5uAEs3JnaGnpVvnVy3djAW9V
         iji2gjC0MXhWO0j/V8VV8xe+6GrNCGzGH8vXzGDfFg+t8iWnuoJ58soPZuUml6GGvdSO
         E/rA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154294; x=1797759094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
        b=StKQ6/QIFykmm/5JXC5xbvxFwcOnEdo//E7KrB6VzH05A7f1rf4X3edg9pyLpFw1Tk
         3DbnfnpudVXlGjlVJucBAE7uCFLoDFezYoll0I5LTe42xKRpf80/Wgxa/zMJrI80bDZe
         NmHQEDZfeyr8wLr9WY7NmZwMHotamRI5bkcL+dcWyQh65bpnhBLthzCO2S+eAjLQ9Pv1
         /uIylgUG9XM3Rz7U7DRuXecGQuiyFRpNkPBvMNySZdXqdh+aT/9ppWwgpCdAIMVsLIqH
         jaG53fCL2VfSx8xf8bK0sXHNANHtf7lz4funERa+9Uk/ByPnS6dfLdr4tOiYjRCelQYd
         monw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154294; x=1797759094;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
        b=0RjPRErDwZAbjMJ9yBgxr1qOJ5I+G0W0G655v88TbcGmZYb3ijXEWzB6psrT0mTv3/
         qjguurooCOd7A6CZFk520Uzste7IBf22dfTXTGejRWa+XZolEgkSLh/IqFf9yEmiZtRE
         AkxgrP6tPRDCmtNuKnkTV567tY6dKH03DewD6HvvVlx2vnRydD2c49rmVciQDzBPfAJT
         gvMV6bAbb0Pk2JM0DoGk8iAFZIQxyfGaqLXIv5IZOSVQaguPM38pnbKJJlJiikVD+SsS
         kH/oaN3yXj3yEduH+FZF7fas3GpNG+77hTkZ1QQP+CYDwwkRYNn7TU0VJCl8zfJUdSHK
         a4fA==
X-Forwarded-Encrypted: i=1; AL+hErGk9bKi4P+drmsrzuCJ0irH8QZjbRs8Gv3VZIs0V4fIr9jkq/xGv8R+F2mvnmEIqZppngSvREVm59t3f6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AiRTQY3Bs6xWKyhVtfAKQ4bNbnd6KFrLdvJ2yiuBAeTRxYZhv
	J4Ao7E6SwPYHrlo2OVpbA0ib5oyJLT+3hEQyQLccrNbOa6duf7V5f8HkwLauxwjqDBlHg9ls2xC
	58vA8ADdl6zU2y52hviHeE2rvdxVy0LL2iQ5u
X-Gm-Gg: AZFdTZftDLDlxg+Mmwid6+ozyMRa/4U4UyzHkcBupLiud+Pn9ELKwb3GmcsHwgUbS84
	7nMvcXy0KqZick+952WyU7//PPADYYtb22PGuJdynewcZ3+rR+xk+ufUv6/sFfwTlb/uBPpSxuj
	tvwJ5lP0RinlkZLKaguLKv6oaDUeO5VhrtYLQM7JbKiiAIfPqEMnayd71zbiblysNyad0sCd5d/
	OYvkxW+xE6cyOJkyu4RsD+wlzO8mOj6ZTRf8OwetoGnAhon4PiiDn/j+MFiLtbSVTgnFODozgXD
	An/CbvJ1On+2xSa2yTNUBT/QkyoCHQK0hZedCo+xch9JH3c5eQMYfSrVXyvYbJc0JU3VG5M2LZk
	HUYGQJfRyWGBcNtWTr3Q7VuEJN/olGvASiOZQGgKjjbsggkt1RW1xsWeiGrOFccAOCCBTUHKuCN
	85a0O3kpbWCGBTi0oX++NBUEx8JXJDhc6vEotKlCgjO4v0xJeSM7aWHi6dBzZqemeVi4ZftYgM2
	5qnVeqVamgUhkA0Ot5up4vy+TRyWQ5KQzFe
X-Received: by 2002:a05:620a:288e:b0:949:8119:6702 with SMTP id
 af79cd13be357-94afdcfd58bmr668722885a.10.1797154294022; Sun, 13 Dec 2026
 01:31:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAFOosa2WLf--T17cujJu5CUsN12NNjgTitOvno2LY7jAr1gfw@mail.gmail.com>
In-Reply-To: <CAAFOosa2WLf--T17cujJu5CUsN12NNjgTitOvno2LY7jAr1gfw@mail.gmail.com>
From: Barry Song <21cnbao@gmail.com>
Date: Sun, 13 Dec 2026 17:31:23 +0800
X-Gm-Features: Aa3M54qy6jKXMKoxodK5LZqqKEc9p9s0CNhEKcZrd6thc51s0YBnNUhTGAku9vw
Message-ID: <CAGsJ_4zMbunpn8XbqvNSr5zfM2i23eAZMQX-e9aO6xNhu3Ps8Q@mail.gmail.com>
Subject: Re: [RFC] seqlz: a compressor for zram, between lz4 and zstd
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 9, 2026 at 10:33=E2=80=AFPM Martin Leitner-Ankerl
<martin.ankerl@gmail.com> wrote:
>
> Hi Sergey, Minchan,
>
> I wrote a compressor only for zram's pages, as a personal project of
> mine. Before I send patches I'd like to know if you would consider a new
> algorithm for zram at all. Much of the code was written with an AI
> coding assistant, with me deciding the design and checking the results.
>
> seqlz stores pages almost as small as zstd and swaps them in close to
> lz4. On a Xiaomi Mi 9T with its own Linux 4.14, seqlz as a module,
> 20 000 pages from the phone's zram, the whole page fault per page:
>
>           bytes/page   swap-in warm, A76 / A55   swap-out, A76 / A55
>   lz4        1300          5.3 / 16.2 us        10.3 /  31.2 us
>   lzo        1216          6.4 / 17.4           11.2 /  33.9
>   zstd 3      898         16.9 / 47.5           34.7 / 133
>   seqlz       935          6.0 / 17.9           12.4 /  38.8
>
> So 28% fewer bytes than lz4 and 4% more than zstd. Swap-in is 11% to
> 13% slower than lz4 warm and 17% to 25% cold, swap-out 20% to 24%
> slower. With 25 apps launched in turn, 1.5 GiB locked away and the same
> disksize for all, seqlz had 3 cold launches in 3 runs, lz4 24 and zstd
> 6. With the disksize scaled so that each algorithm gets the same RAM,
> lz4 had 54 cold launches in 3 runs and seqlz none.
>

Hi Martin,

Nice results! Has this algorithm been evaluated or deployed in any
commercial products yet?

I'm also curious about how extensively the correctness and robustness
of the algorithm have been tested. Have you done any fuzz testing
or long-term stress testing with data integrity checks?

Thanks,
Barry
