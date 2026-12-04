Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796346989;
	b=0dVhNiwXs4tSgp8SQnHPyOAC/iezFT4Km5Fta/ZfQU6tw283MTUAdVOdB6EmiKENsw3h
	 4oU/YLV9/yMduFposTaJiUirhsY0mJ+1xcIi9HvcmbYqMV//cbP8ZBGh0fH1wIKwW+gIZ
	 zTnglzvKd7ioFOdFQjNW7VIdX3aQabYoCV+joZmWY1++EEFNu/rLP5VWmqnvmUBLnJtu5
	 /kjrsNU5FzAM4AnOWGNing/vOJwN16i9uehF5zsrqI4KG7JhiFshjYahXS+JBrNr4qguO
	 LSqGOcjM0LTGnwtKR7H19vk59nDYx+K4WEWo0dbl066n/2QwXVns3rR76MhPVHlVO2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x9knBXsV0a7G6PW1LXEa1MZBwNBnAZZpcQi/y/8MYN0=;
	b=o2sWwGuE5SQ74qzvSlIDo/cTqxF5xmsZAOwfqu6D5KgKgESUtKiEfkqBN6HcxgScE/tc
	 89BLK8m/99H1XcsTcnCq+TM/zeAG9C4w9MFD7k/MH3GuVIxO1mIjkFNHapCNTdSOtm+/S
	 gF/7g8PcxYsLsGxCBIs3WZWEKnKwOJhUBZRauO7kkMwe/W7zVWtO6M2yrsxKg0N1eGUGK
	 iIXk34BFjAhG31jCaTE5dYzYGD0ue8oohh997jiWviTUlx2J7U8kWKYtkWhn5Ve0Dsx1a
	 jlJ8VjgDCvW6WUfEl8ixhd1Phxs2uH8qwZBbDtK8DjNvPFqonnE0mYjr2S5bX3aMkxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6oLzVtc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AD8606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AD8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6oLzVtc
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5430f70c827so4265751cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:16:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796346988; cv=none;
        d=google.com; s=arc-20260327;
        b=WjeH9c572LRspLv3qZIyaH1tRhjftl9FwWygkpNjHvG9D3hoxLK8pOhW4t9uGesE6G
         GnDFmoc/CQbG2KgjMuUOrg5J/HonphPVQOZpPA10SQkAV73CDR89inEX23hLuWtAWbfq
         yQwlgshKIuoa3tg1vHcIfZ/kKH24gT01EYRBH+/AnuL4EP3enwNk3WihmkyrB4yLGZbj
         ZopHwYSTVcZLq70KEfFa2EXoh73ZWsj83dBr6nUV5+kF/gHlLCJObE9T1h9irbE4nRX1
         oL268HtbMzmcUKRoKsMl+HgHT4b0b6eqhbjPQqedFZ33Kc6SD/qmeaBjDGjGMFhFNZYY
         ayzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x9knBXsV0a7G6PW1LXEa1MZBwNBnAZZpcQi/y/8MYN0=;
        fh=+CRLLM3F5VK6yrTsdj5CKhhZd2Ga266ndDAXj9ZyhG8=;
        b=dbtFk2PSlVhMyr0Ch880nEC6cvUwamdxhrF5ErcsJAAGe+LYqsmU29oze9fehW6+el
         Xq5yXeAvcKIFOhnmwgY1iOX9+ZY+XNnHPedfeh3hh+Gryd3RpYorDASfhtK4+5BA1cwz
         yw4BEV694LAP5WHa0Sx6cXCbZ6Xj543EKbDUM3+PE9HMcNNyLRzGJzIT4sCkVkZ0cm/Q
         +kMarJgrv55jelMlQ/IdPDK7P43exnWkdwaFliWZQnWDdjALJ9fHDAi2Vz12TsYjgVuc
         xIMbgAT2EmHiqyQsvLvuKlEyblOqB3AE6esBh2Kt+SJuf8Or3peb9qNqsAeVa83jNi5t
         EmDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346988; x=1796951788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x9knBXsV0a7G6PW1LXEa1MZBwNBnAZZpcQi/y/8MYN0=;
        b=Z6oLzVtc9NVh0vkKD/Xe7Dj4dHIb5fTuK2P7zrgKCris2A1ckLAa2oWBHoy64n+Zt9
         0pUxoSxtKkI+vjbX38NHzWWFzFWz0w4sWwQPp19rzmXJBHBH6AmL2kJcTCUkbdWCxlfT
         xrYyPIb0ERYCUjGTCjvDpvucZ6+5ZWJzt2rLs3BxVbABdOZfcp1eFRQBUlJ/g3vy0y9V
         O6lzkzHEQ8XBMm+dTkGQCKnEAO7gjPRi1QIGZj9U/Os5YswJvvb/w0csHYWw0pUepDrl
         8Lu4yJMupmOpkFahNOtymq1vjrFWnGVV5+sIyhBibcKl/r2+eA4Qs08J/HXOFmjTu0Gk
         VSJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346988; x=1796951788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9knBXsV0a7G6PW1LXEa1MZBwNBnAZZpcQi/y/8MYN0=;
        b=i72Com47GjnxKUUVTr+kL4geuHNmzIKFrGlNnNyu+sh3bfJLroCfrgjB7OsjkpBVry
         ZV5NWNgW2tmwRrLdxFbImedug8wkdidjg7Oxs1AAnjJ6vCR2Hn2ym2WBFL95i10qksL8
         cF/maWdIY82j4kSlomXgnDzqO6MFgAdeTDmQXe+LO23hColupnjuhi+Py3RVx21a82+M
         Kn23/F6ikzUxKDYevCAwhA0/IaV/aljOsiVY+KpQ0Ki6pSa8ZPEmMquF3coxJ7EUIvFa
         O2pYFP7Z0Ahkz7LCBEjhU9yIvDi0AjNDhqsVpeCdvyil58Y8G2QIiMSBVcu87Zg8y9Xx
         opUg==
X-Forwarded-Encrypted: i=1; AL+hErFddajHYexjZS29GoOAcGT9yYsjCymmhkFRpvwXzN0Zq3GuUNTtPC5fUL5aWS6ba7WYQcHG0tkRW0ObgGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wcSKIs+NpulJUFg3+V3r/32eJHsWBmZeqisvLoAPn8SukCcJj
	KXmX/Ibuk8ZsNhZQXn64EhG6izkFTtPXvxbOvwyn4RC+IaVy0MacYzBLkdwjXT3QXOaSwercGS5
	fnfhHLgCIHKb54k5z6yCixWolkkqNmQX4eaHY
X-Gm-Gg: AZFdTZdHfJEd7eh07xtQ20ciVaoOUp6qWJZQQXQHohbuKDvaBXOlxcRmf6tBUSxk03L
	6UbPABjAktvtaNaq9RoDM/ryCw5143MksVI/bgRAhJvdWHZ6JqSUW+HVLSjvh4RPq/je7a7bybr
	2Xw89CEPcJzYT7duAk4g4eaFb/pCSbN5MVPwsF7ZwxMs9IEYkezLPJr+jDsy2V52c6VCCLo/Mt/
	I/Q0FxdDydSmMe5ymLAcZXPrbvAhoK1j9eOU7smrzuRliQsou73Y8oW8cMtq1/DE0MoXQ7wWPS7
	N/dOIE2E1VALook213vZcSoVeyhbhOC6ZFXHVc2VbDFqXgn+qTX8gChM4X4rCykPP0SuzOX5IP/
	1LaMtgzyojIkHxajgmQTRrlObsd54rRahkmuOP66yyFYDDuMN0wFHvDmW4w==
X-Received: by 2002:ac8:5f0f:0:b0:55d:343e:8b35 with SMTP id
 d75a77b69052e-55e3859839dmr6154541cf.3.1796346988029; Thu, 03 Dec 2026
 17:16:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202073219.96697-1-artem122novak@gmail.com>
 <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org> <CAPufuhZVOArUJUe_PQ_4a2jZ_ju1hfARdw6SVudoS_RRn2j0dg@mail.gmail.com>
 <d04dc637-544c-38b4-f4ce-ab63cdd5c972@linux-m68k.org>
In-Reply-To: <d04dc637-544c-38b4-f4ce-ab63cdd5c972@linux-m68k.org>
From: Artem Novak <artem122novak@gmail.com>
Date: Thu, 3 Dec 2026 19:16:17 -0600
X-Gm-Features: Aa3M54pa_toXltKi1kkIoPADfBOe9Ihz_YdJynxgydlpyXWTGhjS1EVSQ0RKUOU
Message-ID: <CAPufuhYvGhg1J5pu9E0S5g9Cx6Vwn8m1mpPsAFzbUP-L0aytEw@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Finn Thain <fthain@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello again,

On Thu, Dec 3, 2026 at 7:00=E2=80=AFPM Finn Thain <fthain@linux-m68k.org> w=
rote:
> If this is intended for CONFIG_VIRT then it's hard to see much benefit.

FYI, this isn't intended for CONFIG_VIRT just for clarification;
I was considering it as an additional compression option for m68k
kernel images in general.


> You can help reviewers to understand the problem that your patch solves b=
y
> following the usual kernel development process:
>
>     "[the patch] description can be as long as is required; it should say
>     what the patch does and why it should be applied to the kernel."
>
> > Regarding the reviewers part, I will provide steps on how to verify
> > the target in the v2.
> > Also how am I going to reach out to them?
> >
>
> Please read Documentation/process/5.Posting.rst
> and so on.

Read through this before, but I haven't seen the pointer.
Thanks for pointing this out.

> > > A compression level of 19 would be infeasible on m68k hardware as it'=
s too
> > > expensive to uncompress it. Compared to level 1, level 19 costs about=
 30x
> > > the CPU time (measured on this IA32 laptop, with huge caches relative=
 to
> > > 68040).
> > >
> > > Recall that any bootloader needs sufficient RAM for the dictionary, t=
he
> > > uncomressed kernel image, plus an initrd, as well as whatever overhea=
d is
> > > imposed by the loader operating system. So your code probably won't w=
ork
> > > on small systems (anything with less than about 32 MB of memory).
> > >
> > > $ f=3Dvmlinux ; zstd -1 -c < $f | ( time zstd -M1M -dc ) | cmp - $f
> > >
> > > real    0m0.089s
> > > user    0m0.037s
> > > sys     0m0.000s
> > > $ f=3Dvmlinux ; zstd -19 -c < $f | ( time zstd -M8M -dc ) | cmp - $f
> > >
> > > real    0m2.835s
> > > user    0m0.049s
> > > sys     0m0.005s
> > > $ f=3Dvmlinux ; zstd -19 -c < $f | ( time zstd -M7M -dc ) | cmp - $f
> > > /*stdin*\ : Decoding error (36) : Frame requires too much memory for =
decoding
> > > /*stdin*\ : Window size larger than maximum : 8388608 > 7340032
> > > /*stdin*\ : Use --long=3D23 or --memory=3D8MB
> > >
> > > real    0m1.404s
> > > user    0m0.002s
> > > sys     0m0.000s
> > > cmp: EOF on '-' which is empty
> > > $
> >
> > Oh I see. I'll revise the patch to v2 in a day or so.
> > Also one more thing: does your testing laptop have i386 instructions
> > or familiar?
> >
>
> I don't plan to use zstd on IA32. That 30x I quoted was merely a ballpark
> figure intended to give you some insight into time-space tradeoff involve=
d
> in data compression in case you're unfamiliar with it.

As I said before I would investigate the requirements before submitting the=
 v2,
so do not worry about it.

Best regards,
Artem



>
>
> On Thu, 3 Dec 2026, Artem Novak wrote:
>
> > Hello,
> >
> > On Wed, Dec 2, 2026 at 5:38=E2=80=AFPM Finn Thain <fthain@linux-m68k.or=
g> wrote:
> > > With which bootloader did you test your patch? How shall reviewers te=
st
> > > it?
> >
> > I tested the decompressed kernel under QEMU,
> > but I haven't tested a bootloader loading the Zstandard compressed
> > image directly.
> >
>


>
