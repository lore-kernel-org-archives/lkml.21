Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275037;
	b=I951d/+yWpEFMZ1uxvc+tJFfVFXW8WfkMpflET+m0giPHT26qOz+4Kwzlf4CAG1KHKYe
	 NuXjYS5MHUMq2CmomZYAZcis7Ggj+kFsniX2BgYAyFCSzwKTfcdAz5zMhUta3MJgT3Yho
	 vvFSq//zzzGLItEav8BdOYFvFURtQMHwb2ODXuG7p8ni2iNccXY8IinTbywMrQpAcXlSN
	 98EWtbFrqFV5qWYCPMOc21ye5yP7z7lFBQlf16/8jyudz5z6GZFCsack+zxOw1OVh7G0p
	 prl8dyyq9m22zEPxK/tEaczZiFC4uHH8S/1ynXeUiz4h8ffW6lCs2pGWpNPQ/kBqvRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
	b=1tOv9FhFyDE9HQyw09ewq+EX/0YknkY+SwWxkumoyfsPG0ieXF+HF2fxKwPMH2VN0YfB
	 K35D5I3vkOYplYtaYCAtAX7nIrMusRYf0HC64X3B8LsjSG05Vp4DqWuLNwMi9uQy5sCzR
	 s4hF0Hyvfv/P6tvB3bRLEgxBhtYQ65t701OraxvJBZ2Hm98jBx2Fz4VMbcQyvZFwIc272
	 LFn+7bWtf9zZdXo9arwU3IU2WC8rfySb4XHOIhvq6JU6QEcXJ1hEqjUd9yF6UAdyuMmHg
	 4J3f7HrhtbDq9bn0CJttUdNJSZThIM/c0NyTnMjcSGHLvukv7ToZh5zLuqadlimC+fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpMRegsA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B179606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B179606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HpMRegsA
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-54492d8a988so74061cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:03:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275036; cv=none;
        d=google.com; s=arc-20260327;
        b=iP7AJHDkuavhrDpFE54/ZVjZjhHSSm5lt6Nh8cRblA0WCEK/EmhUx9K60PkkEVyvN0
         kQAUoyrcCX0gMCu+UnJsZtP/s0JrogcL0zf4F/8thsSvYBNvhcthBs7H8TLuH2geenMR
         XVSVsokVgtK0Nk3doOa8I/baaYW8FLdHCp6LlHLRRLuTpRTV4OQSzj0D1mCwJMTrBL4y
         DzU0utyYVYcsKXUM487ZC9F+Kb/+07psm30FRFQI224zSVUfJY4bSsnSdJ73re0BhlKa
         xQcTiwCUrMHfvBrncRfRf7TjUHb41+alGSyriF1lGcTvYSnzyBpVFT9v9+h9mvoLHHsR
         O7PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        fh=3f2m0ehbcNkFpHORu5TeSwl3AwarX2FkRLztIJ88A1s=;
        b=ddxN1Pdha/ZLQ2OCd5gb4pSBYHJehm4ZquUsSHsQsuw0CEu3+OCdz/nkLJvdbt78ch
         6/poVnMh66u1OGi2nenVwT2/URxVMwBvNtvIySlDm9vitJa9nMdUREbQC6iHxb7YmmV9
         PoU+6+/yaa74zt6lIzpbhsD26XijE+GctDGlWeSYMIzbxy8SLIa0hM5vOHIUyBFDhna/
         RzlCwQHRfCyo5cA2Dghh4PhOEA8WyyCvKhHT25JA5sbuSTTh8a89MG7pTg5L9MtIIevM
         y1oE1w/QBzgmYWRoTeFX+TaTsV9ryek8xRLL4gXjHoD7a5qR+7kkn2kZNqhJYUoOLJaP
         NDew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275036; x=1797879836; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        b=HpMRegsAp4brFGoecDwIxMa2ThO6Zt5jPZmjZsst64BVgPmmJLRtufNUGB2kXIlQi9
         QGhXjwVMRF2FrIxto4Vlt57TZqTs3SBK81n8Ng55sCGHClzd/Bs8EyLWF4wuSV9DveCM
         tZ8W+A0uvm/tTLdRfchV/5Wi9Kcc7ZPlEjjYzIs3itsIw21M3nvmKocIs2YgtrYGGiuD
         jgWB0IuY0REWpctdYMRLsbyyRHf73vHobbXtuyUVXNeuQ/DhhZDhmeL3PBFsLbg6n232
         nkxELcy1fISE5GCjYybLHDaP0qA2C0F5E2oCYoPBKdMq+jP782VYnVx9PUU1oLA+HORP
         259A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275036; x=1797879836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPA7TXRTUkYEWjYueKw9C6gBgQ0/lvaye9ikcll5wgk=;
        b=j8UVlnHoxBuh6R36qw3dF8cLD8DBTVCDiUpgDeN0xxFHPRC5PH6HW4wRu3wrdv7R7m
         vDa9VDTvVNCsuZ1TYQekPxO8/VbY1HPpBrmHVrMuCVdDORmLicDQMY8LZ3t4k22j2rEr
         NCSm1pLXStsOA0pV3N08ymQmCRpuo/wo8YhS9Z8IZQjw3y6hHPzITDx1Jxze4Uj4OrG+
         U036ufNTaB68QDuAkYXpPJU0fUHd79aHF0ddRMKtG85NPsguXMlHD0ZbQ2ZsRyyJ0nNW
         N9/46uyuqZNWyKX3SHwR80HF6lt9oaHUttmzKj+45K8+pooAWiC5cnU+v+ft+IBql6nN
         PtEQ==
X-Forwarded-Encrypted: i=1; AL+hErEQMw2UXWBK7k07GxBzaAgThCw/MO5yIq13ViX3JDmNdPRbrYBLWgQi3p+j4cBGz8KSBwRWqNF8uqrZo9E=@vger.kernel.org
X-Gm-Message-State: APuU4Z91jRfrGIeQogD0v9NHV2BRX6/t5vfD82zuuHgIM8RIBhV/35Hi
	pKEehwjkXf6lwtTkGdCuZqfkd1JVlKRoeppGd79hIKjcVlZH6TA04P4NU5frX4fRmjmAVg7D8iL
	YpKxMXpYMRWYYYyo1B/BXtHct4yxQe+TQxyZmaTxd
X-Gm-Gg: AZFdTZeYcB/0KxSVQ5OTdl9OTYKoWC0rRkRwDNq9Ra7jE5uPoyMqT2raRXrLhpLvikS
	G1jyY4AgeKyipOrwulZJLuIibF2TikGv094MZOB1mKwcnQq5mUslWBTvUfNLf3TkXYLOad9mCY5
	2u5rTRNkuvyN/zh5AB8lrr1Riu4fTfT0KvcmFvyaFMdc9OzvduJP32pXgf8cV0ZbZ9IkvDUUKke
	zcQD5AQQpwUfUHHYOPHK5CdifVZy0x8nrLvodBmEUdj0o683B/Yg95OSXutHs59bg4NtE7TAvef
	HBaXdMKA9nh7NmRuBMDpSwM7Lo7E36IQi41oz2nfRysoED03PCFJQVNPujMfngAePmHCGQD0KGW
	veEi4QSJZcOeuQ84vNv1XJFO7M12SvZC/Ssty9qTH1oF86SDRBBRH9v4lU4nPvOLFsUEYJPwkvf
	W4qYjQH4OoYwjF
X-Received: by 2002:a05:622a:4c16:b0:55e:36eb:dfb1 with SMTP id
 d75a77b69052e-5602f406597mr561661cf.27.1797275035737; Mon, 14 Dec 2026
 11:03:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109080126.417161-1-irogers@google.com> <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
 <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
In-Reply-To: <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 14 Dec 2026 11:03:44 -0800
X-Gm-Features: Aa3M54oxZCo7T-dUC85Fxr7xAb6Hs9WwNHr2mZPJVhoUs0ql81xDVmoeLw028Sk
Message-ID: <CAP-5=fWRD0AgdF6v70=t7sStNV8VDf-aJGj4hMLA8S-+aTsD5w@mail.gmail.com>
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:27=E2=80=AFAM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> Hi Ian,
>
> On 12/13/26 17:38, Ian Rogers wrote:
> > On Mon, Nov 9, 2026 at 12:01=E2=80=AFAM Ian Rogers <irogers@google.com>=
 wrote:
> >>
> >> Motivation & Background
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> Currently, Linux lacks a standard perf-API compatible driver for the
> >> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
> >> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
> >> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventi=
ng
> >> integration with standard Linux perf tooling (`perf stat`, `perf list`=
,
> >> etc.).
> >
> > Hi,
> >
> > Friendly ping on this v19 series after five weeks:
> > https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-iroger=
s@google.com/
> >
> > Current status:
> > - Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
> > - All three patches passed Sashiko review with no issues.
> > - Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
> >    BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
> >    and another contributor independently reproduced the v18 multiplexin=
g
> >    timer starvation on BCM2712 D0 and verified the v19 fix restores the
> >    100 ms polling cadence:
> >    https://github.com/raspberrypi/linux/pull/7671
> >
> > One note: looking at the list archives, Patch 2/3 (145 KB) did not make
> > it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
> > message limit), though it is archived on linux-perf-users/devicetree:
> > https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-iroger=
s@google.com/
>
> I am intending to give this a try on the Pi 4 and will let you know how
> it goes. Would appreciate if you could also submit the DTS patches at
> some point?

Hi Florian,

Thanks for testing on the Pi 4! I just sent out a separate 3-patch DTS
series adding the AXI PMU nodes to bcm2835-common.dtsi, bcm2711.dtsi,
and bcm2712.dtsi (with the BCM2711/BCM2712 VPU monitor at 0x7ee00000):
https://lore.kernel.org/lkml/20261214190113.793840-1-irogers@google.com/

Thanks,
Ian

> --
> Florian
