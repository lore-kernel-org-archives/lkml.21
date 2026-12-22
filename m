Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797976706;
	b=wzh54vOVoyt8L2rRqI6hILwgcTPs0CUxGb1dmo7hM/cz0wppJLpbEnAPrKDM0AWgkHna
	 LaT/rzjKSKpBsxOVmmYI6c3bbBIerVsqzAX9tdB0iSz3EW6royxKmrpielNRGscO2fTPd
	 pM5v1Ov6i5sdrLVviXgGFCALjmm+ztvcRgnKRHTDj0hdvqV+LFj1XaW7ycXEHOMxF0Xx4
	 lejWYMFnuYfOb252ENKjY8IBfimyYUxNz/VuYN6fjotZC//Za786DEyoHBzZIGQrUPcvm
	 ZdlBbam7hleQJ9FYxQ8vp+H1PDKaYedflIxBt5XFxtx0DYDWgauwPVMtd0boxX1LJSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
	b=yWcFEGT2YOF8Md6Y0MA9hFaigbrHkyXzwS/yLX/KWORioIjjKwNT2si6UNH4AOCJFdjU
	 pvPYTk/eWFTs9/qghlEsKm1qw2ryHhb2Cm2aTEBA3l5LGLAI5E6+DySs9bk5KnhmZKk4Z
	 v2hQyh1LG7yDeYo+Ku741m8gERvN2wp0y5xovtZH1tL3drIV76/N//KK6zN7NbDMRXr0E
	 ITXCfXuoem8agrraGI8mtZsC36lmAAtvHL/8DWuMiG4O7e1eBHF2zLfk/3scPcWALLPNP
	 oeJOPcChWHd2EmnLlo2Mfo7AcJ2cuYVtg3668IPus9w2yJbD1sMQ0CH0YpIwimDHqvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew6hRrFB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DE5606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40DE5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew6hRrFB
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c5c2c93c16so206838e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:58:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797976704; cv=none;
        d=google.com; s=arc-20260327;
        b=CNCaL6G/kPTOTRS36CA9MZyFMwwke8L4JykGNrqG4IhoBxXKnQlXnBPmO2OJ6Y1HQh
         z7Bn9MEG4L5eEbfUhSl4HFWh/MCxHOZDntiS/05y417FPBwMxVEqPL8kgHvB/gfcSQ9+
         vk/oT1E3icY33FqPSurRwS5j1lVyjjvTRJzPcn9cus6TT7MB47gYq+VMXB9jI3f3o54y
         bPhx68rEVf2bZYF4aRZnVqK8AsZg5Czp9BkLNFDXEV5EyP4CjP7S9Pgg9nba4u9C3oXX
         kWtpKf8SGgYZ3NeC+AmAv3vCB+mLv+LW0NFMrgYsnOh64RHs+AsTVEzlSw/PadMwxFjC
         ssOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
        fh=g/DDIASo7COiUFFvv5r51Ss2venlpDNwsXQCiN7tcug=;
        b=F2Gdj1i34/dd2xXRP67oQD1u+83xKvsw37wuJsNd6TYmPDG0HnKsf9lZLHAeV6uWUV
         /beePDo740sp/CMtGJ/R6+E3iEZTch1la8TnBWop1ueU1WANcvQq0k0N6hdH3hwk4Xc1
         DXTnyt8T6oBNV5HNDmj1NY3yktdd6d406xoksLCY/77Lp9C00Q55zDCuPdTexqA/a0IQ
         eohm4sdg+mSQN/uXmGBj6+JcsktW8wlnuZuQorzgAW4mY7d48sqLVOxqybmezH20YZYC
         63l26R7FxJzPSkTCwB7lvhic4y7wonszQHDwdawzeXmzMBowmi3aNVvFSQeasX2l2R+y
         YKtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976704; x=1798581504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
        b=Ew6hRrFBhq815aG4D7P0XHbCG5oVEdo+2UJKXjv4kxs0dC3o6wmE8H8YQvlM7T+hII
         kfCCTjVmJ/nEXBD4bX5MaxBacvwtVeX/UUFTDuJKJMG2yPSIxFX/DunIXH5epY1wCoin
         CDuXf4HwsvVg3F9iKqBknqE4i9Shiv5FraoZudqdrZX9g9iBsKOUcvgW0eHHfYC1gWsC
         1Mg0hye/tVOx/QHjOXrUPXUlQDtXgLzP+STNAsrZ5Re1fUraaiyXajQ1kSoAy19iqGuX
         mGjj2E2YQfrYU8VtEA16Oe3ZSR2I+3Z6ZFZ61SGjWzh+1FAuKyqpeySj9z5bqhgFLs5+
         g7iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976704; x=1798581504;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
        b=htxEilHKB8N9GpN2yFCYxxvIyuVJOXsmhhPPqrtQtA40nepQLN8fQ31Glm440Onc9T
         azVLpyTaV7rsyqjjpZVcWgde/fyKO1mnMMXCwHOZFhFEuX5cPwbekn1FmS9LcXcz4WVP
         B7sZMskf6EeBecmOX8l7rQEAqtfMXXZ5JFcJ5iORHoO7bHXybxNfgMFDePKGDF9f4YhB
         dE6RiA/Ru01Q8TQT4R3Blv81cshXp6iiV8eiy/edeqUhuUVGQnTbQ6w2HfFKC3ot1H1b
         vxCcpW2/+elbH9y0rUa4M/a+lIYz0hYsP8j0bdcUtJx4has6smz6Lakfl3zqMpgaFeO1
         JiVA==
X-Forwarded-Encrypted: i=1; AL+hErHWNDv4sdPLX/3ycjjwrw+tCqU4G09y77C+GEtUdoCCf8QsDdol6PcNeVzzXWDV1/E/8oVAZkIipAjZmww=@vger.kernel.org
X-Gm-Message-State: AB4q+uH18SatjGAVfUxqVl6TgTvAQVYRCVR2KiADm8kcYs6YrPOcSpXS
	7KS/tMD5/dmQVOvUEOL+M7uCvlPPFRTmeSB+Vo3tlPpUOctWNBEePWNn1x6X/etIj29V6f/GUhH
	NFBs5IY07c1COKdx16drFWW+MoR63gMs=
X-Gm-Gg: AZFdTZfdfxoRb/dkUHz+wRmdn7k7sTwtG5Bhqgz90meuosbgqc8+ws8Mgv50x4mrKXE
	MtODXUExvQCahruEMTRbp/6KinAMW75fAGBzEbkFdq328TGZ9hXdnUndEf2XC4sFwF8h32l1u1r
	NBYKuZe8q/V/VFy6c7xnf8l+4InadBla//UtjB3yb1nqRg6eSuPp+HhLd/nLkS2TtRh1cdO73wG
	TBPZXlDPfEhL4aL5cQh1+R/pz63n/tFa9MTDVSUi1tXnSA5Mn9nsAhVIAjXv3P2D2CtNWd6OgPp
	7YppOfhtTkmBC8CWksdkuyLNz4AEm3pDIjYl5/eURVc2VA6RIKBKezL8n9mb5a5CVdsAZ7pSFrW
	sSPaYNMEWFUeWnVvunVqI27RIbzKiRM0qKuXnqBRmBqL+ZOMPMdfN7PGJx0rbT8neGXyVmwtuG3
	tyGeQ=
X-Received: by 2002:a05:6512:2286:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c5a3d06b04mr658697e87.37.1797976704296; Tue, 22 Dec 2026
 13:58:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
 <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
 <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
 <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com> <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
In-Reply-To: <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 13:58:10 -0800
X-Gm-Features: Aa3M54qFPPkO2Q_FniiPGebSyLJY9heBnOqNMB2Y4Cz2OVHj9rS7-KTQjMeHBrM
Message-ID: <CACpmpod2KGWfbiVc0vSWunuE4yzVpwMxn0F62MzaQ3hheYHUuQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 1:37=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> > > > > Hi Yosry,
> > > > >
> > > > > Thanks for sharing this. A quick observation: there is a signific=
ant
> > > > > slowdown in base metrics, as compared to what I see. Are you fixi=
ng
> > > > > the CPU frequency, if so, can you share the frequency at which th=
e
> > > > > cores are running?
> > >
> > > CPU frequency was not fixed. I am not sure I have access to change CP=
U
> > > frequency on the host, it appears to be firmware-managed. I am not
> > > sure if fixing CPU frequency would be representative of real setups.
> >
> > That explains it. For performance benchmarking, the gold standard** is
> > to do all the following to generate reliable apples-to-apples data
> > comparisons
>
> I don't think people usually do this for performance tests, at least
> not people sending patches to MM, but I might be wrong. I also don't
> have more time to spend on this. I did reproduce (minor) improvements
> in sys time with your series, but they came from patch 2. I don't
> expect this to be different with CPU frequency fixing.
>
> I won't discuss this any further. Drop patches 5-8 if you want to make
> progress here.

I don't think this is a logical or data-driven way to proceed, given
that the v8 data I've posted is with a sound performance benchmarking
methodology, whereas your data is generated from an unreliable
performance validation methodology where CPU performance can vary
unpredictably, which affects *everything* you are measuring here (for
the reasons pointed out in my earlier response, based on the LLM's
recommendations).

I would like to get inputs from the other zswap/MM maintainers (Nhat,
Johannes, Andrew). I would also like to understand if there are
fundamental disagreements with my performance benchmarking
methodology, as recommended by the LLM.

Andrew, are there published guidelines for performance benchmarking
for MM patches?

Thanks,
Kanchana
