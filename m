Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262565;
	b=obLIiECdAY+LBp6dGaYAi0/ZZK9B8N703KTP9ewvO38jD6YLMCOYWm0JbNtyo+ZgJbFV
	 RgOlU0vZ1wvptLRUNuL2ubiGLkBbkuBlAcYVGiFHDcO6mb7z6XYwe7ALn9c5SDmYcVAA3
	 QNrfEX7+zSN8SRV22L+qBT+PNePljIMTNZ3dNCOyQ2HXLLmATnPl4r1RsTdem0w4U7Anm
	 Rftl4lsEXsjEF6Qd/unZqcebYp1YDrwGwzfkMOUSTYCT6K7w5nLM64FLa8sCyXWx8KVur
	 xNi2XWDKAhFcp0aXsMpoME8WEi/176b3fizE9T2Lrqh5y+V/xykrSCwAs+5lSqoGdjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GXkZeB1A7vOfZ+lqwfZ7NZ3tGOcusC5ipzSBItCqtSo=;
	b=nVT/VnodJfc/AUaiamd7ZihF5qosBju1Qm7t4FFue31V1OVCC32GCWH3j8ofWbHTasru
	 xVvex1qFQ43H0g1eCKgQ3YyTGkUsotg5X8Tbbjg8g+Sf0I89rF1ELLVex4f8ETx2hL+T9
	 DZPpvVv2c1RGYPZycr6SoZ2yYSmV2+36Ku9+aIJAc9YHa+OR1E3VAX+XaSKWLNEHLicua
	 dK5LWC/O8QenajNo57svjvTlquwU1SQRxKRhDPfZF53ZuJ+9lx7g8T7PMbiBUsnYJRGxP
	 j00TJvET4tP1romh0GTzcwaV6N/hLiJb58lDN8+xuGS6pv+1pNcdFHOF+T3k3t1/oDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mn/RoXI2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732E2606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 732E2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn/RoXI2
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71af372c22cso912630eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:36:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262563; cv=none;
        d=google.com; s=arc-20260327;
        b=kTbVCNmYpf2uKLUunPad/8djxFYsT1b32BY3zrK+YIkr28WMGcNAxyRRiv+Byvb5aN
         vLOGwVDVLJOth/xM39Hf7yU5tc5e4vbInG8vJKwih2CyDV/zBfx0KQtCTjw6vRvWix/I
         hhHvtLvGMPUFqw9MeIclcLGyK2hV6BWtpeT3wdaMnxemxC1v5t/Eo/AdiuoMoanUiTj7
         CEv2mkYVCGZT4FDaOOtIFX6EPTUfAzkMV2Q9+j3lGztuEkae0N4llbbMOCjR//o0pXrh
         fcDa1ITW6asnjVXvtbLqIBqCuZWetTlg/uufZYjHAfuDcspPZH84GqBrO6kr9XUl/gEk
         x9RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=GXkZeB1A7vOfZ+lqwfZ7NZ3tGOcusC5ipzSBItCqtSo=;
        fh=Um4VLpdX9f9EVhrdRV8m33f6pzO02Z1aRcqvswu5mlg=;
        b=iL2m7/mUerfWmdfaO7mkVEvn7CIFzMyOt4JkpBocw7LUf7eoVjtso7kieqHVuZsm1L
         CarQnOoCqrzEUJV+9dfn5IhVT98nDkbLHF+nmP7eQAXlGRIgEWcPR6eYvMJv+fAZ/lra
         fRe0BuK9+zyl8xDCq4mEVvq5//dzueLYJyNgiMibgBuYXpqopu2jv7IX3ODSYUuomc7J
         ti6y9tx18G8rV64/5MMpbumdx+1Eel0q9L2sObThTqePvRcm6KRK/eypmFlrIkDh4grD
         f4Ynqwld2KVe+gZUva8kfZkGjBqu8ohDzgd5L/rwv3N8s9PhzjKh/S0KvYxifz3PITbY
         PwYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262563; x=1797867363; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXkZeB1A7vOfZ+lqwfZ7NZ3tGOcusC5ipzSBItCqtSo=;
        b=Mn/RoXI29OPT7pjwScsxm1+9ZrMDCyLbG+qhp8E1wGjD9qTxdh24r0WKuQjCctqadm
         uERf4tE/U0teC9BtunUdhMnoz2nA6DIwYzpjNlt4kuN2qF0ZKR7/CKTqkKTEeOAtdUlJ
         X/UY+CBOrhWwP5XuGUynt/0Rdq9Z5cE0li+JsLC9uFskPvNHxYbq4xWxVJ0g3E40sLN3
         UYI205LxtCuvCw5x0rKbWn55kPOuHn1Xfo9z+u3laL8dp4h4Q5rg5eKJLqRuEt/fc4zC
         d1A7+YVwOdluF5TgnghJiFNtytDTHOe6hmVQ4UrLzr51vKqDpEdXKpwniHCGtAGlEslJ
         osOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262563; x=1797867363;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GXkZeB1A7vOfZ+lqwfZ7NZ3tGOcusC5ipzSBItCqtSo=;
        b=aDizkRW56dK3nMfh/pPnZLLn9/3OjI98DyYZXt2kRLmYPlOyyNpizbURBUlMHUNLHU
         AiOaKgjr8pr8huZPmRjqLDVMFWOArzpcu0F2OkSG8mUenaf16SjCBzFwj3BT/4X9UMAm
         fg6QXJ4N3DiDHnl8bpMv0b1JQEBYGLRVBwkjlMWcAHCjuBKH8Z8h9P5yAj35uY++Ubr4
         WcYdA5Ji7ZbANKwylR3QUt0qksEkYmO9xS8U5uZX1B5nAHN3CIC0oc9l4AyeeUkCVZo7
         Qdm09ZXlSIoLCxJlJ4jcldImhQo0k8bYY3AzRLZpwaECKXUsfUN4TK4gzaZn0LhQzMwa
         M7Dw==
X-Forwarded-Encrypted: i=1; AL+hErEJXmdRMM+32ixwKj9A9wr2MpdaEjZ+PFMrHNOI4XuGMVZbcQWe0KQISckOWMop3ZaLVElzB4OEq0yw4KQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WrXmd3R/33MtIm7W2jtarMgncvFL2+CSTMXfFAKb744zncUAH
	pe0XfkqZrzj9CKFnosYPS/+85b87qDC8fNPxPCRbhdPK20hETjVZsDbFoAdkrG4kpa3aJLq6N7d
	tsx2ne4R4GoKr6iyWNXCHSAzCK25gexM=
X-Gm-Gg: AZFdTZcW47MxY1ymKp2iBB1ouLOwhYTYV2OMqOl5FeZysmOXeg5nfoBz6euXySBdUo6
	tzsgYMyye4jJTCz2fTierkPimejlbpP/Or9XhrTilJSFnCnFDPIeOUJQAYlQHMCWaC0R4TEZhQg
	mDmBaY3sWllJ6LD3vWdOPNH6LRq2ZtS/qOmE2kKgjxe81EUuyuVKtro0IZhaoU4G4HPD1ZfRfX/
	LmDzqSsZ/CspIQ/1BP/NzDxox5uI1aMODrqbY65OPAsSWiXowMjky7EWAycKxCkLN2xGcumKItg
	3mFFVU2bzYht8mKyClm0mRSEUMC/opZX6dsezZoFrku8yHFDkK1UxNsTzalm3ZW5VUcI8+eNFjv
	a7qyaeh6NzV9Mh8ktAfqXl2ETF028IAO4AwhkRVYedhRJnPzTKPEI+tK6J2ADguLdTteg/9yN7A
	PtqgZnJwSipXsbbVbMLcdUpsb3/gnNE5qP4y6FIA9xfBv4up5Y
X-Received: by 2002:a05:6820:a07:b0:71b:d0a8:7ab6 with SMTP id
 006d021491bc7-71c5fc285ccmr6835197eaf.85.1797262563225; Mon, 14 Dec 2026
 07:36:03 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:36:02 -0500
In-Reply-To: <ayAE0GURvcfXbmrC@black.igk.intel.com>
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
 <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net> <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
 <6e9a4414-49e6-401f-aa13-e2dda0dee936@roeck-us.net> <ayAE0GURvcfXbmrC@black.igk.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 10:36:02 -0500
X-Gm-Features: Aa3M54oG7I6wyqaeOTTaY4rLDDu2ygrawjgH_HSX6eRMO29bH2QrnNgi4OLCiHE
Message-ID: <CANOyQmGYR_UVak0be-SRq86n8i_535u77n4ZGAmSKFSz4QaBog@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
To: andriy.shevchenko@intel.com
Cc: linux@roeck-us.net, dave.hansen@intel.com, jdelvare@suse.com, 
	dave.hansen@linux.intel.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, asafbertizlioglu@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andy,

> So, TL;DR: my point is that having somebody without a
> record in MAINTAINERS is a bold step.

That's a fair point. I've been actively contributing to the MM
subsystem for some time. Of course, this doesn't substitute for
experience with coretemp, but I hope my existing contributions can
provide some context here.

I volunteered to maintain coretemp because it was orphaned and I'd
like to help reduce Guenter's workload. I'm certainly happy to have
him keep a close eye on my work, as he suggested.

Any advice would be appreciated :)

Thanks,
Aveline

On Mon, 14 Dec 2026 16:01:36 +0100, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> On Fri, Dec 11, 2026 at 07:35:14AM -0800, Guenter Roeck wrote:
> > On 12/11/26 07:18, Dave Hansen wrote:
> > > On 12/11/26 06:08, Guenter Roeck wrote:
> > > > On Fri, Dec 11, 2026 at 10:22:51PM +1100, Aveline Noir wrote:
> > > > > The coretemp driver is orphaned. I'd like to volunteer to maintain it
> > > > > and share the workload with the hwmon maintainers.
> > > > >
> > > > > Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> > > > Sure, why not. Applied.
> > > >
> > > > Asaf, if you would like to add yourself as maintainer as well,
> > > > please feel free to do so.
> > >
> > > Not my subsystem, but I was cc'd on this, so I'll offer my opinion.
> > >
> > > Aveline, it's great you're contributing and volunteering. We as
> > > maintainers need *lots* of help from other humans these days. But the
> > > way I'd ideally like this to happen is to see a record of contributions
> > > over months or years _followed_ by recognition in the MAINTAINERS file.
> > >
> > > A quick git log shows a single contribution from you to the area:
> > >
> > > coretemp.c | 9 +++++----
> > > 1 file changed, 5 insertions(+), 4 deletions(-)
> > >
> > > commit 19ed1ea2376ae7b3b36b96c0965ec1c918060360
> > > Author: Aveline Noir <jm5905938@gmail.com>
> > > Date: Sat Dec 5 17:12:43 2026 +1100
> > >
> > > hwmon: (coretemp) Fix missing sensors with uneven core...
> > >
> > > This is a good start, but timed a bit early for a "M:" entry. Maybe
> > > starting as a reviewer would be more appropriate.
> >
> > In general I would agree, but I am starved. At this point I am willing
> > to accept the risk of adding sub-maintainers early and monitoring them
> > closely over having to deal with the entire subsystem myself. In a perfect
> > world, someone from Intel would maintain this driver.
>
> Indeed, but not everybody is familiar with it.
>
> > They don't, so I'll take what I can get.
>
> What I wanted to say is that having a person in MAINTAINERS database goes
> beyond just a help or co-maintainership. For example, it gives some permissions
> over Sashiko dashboard. Another example, it gives some right to get some
> HW for free (I dunno who is sponsoring that, perhaps LF). I deliberately don't
> share much details to avoid any possible abuse of that information, not that
> it's hidden too well. So, TL;DR: my point is that having somebody without a
> record in MAINTAINERS is a bold step.
>
> --
> With Best Regards,
> Andy Shevchenko
