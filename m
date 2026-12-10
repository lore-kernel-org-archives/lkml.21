Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899415;
	b=bugax0GGTOP9h4+JcOflIuR3oX/WpW1Jnc5CkafudeH5cgMy/S7fdDBjjXiuozIr+xGm
	 mH1emXhJUEk8wKagP58L8hb3VcGtSk/Kd6NUdfoHBffxLuOHtF89lKU75WdDifh2td10A
	 Lk5aiLrGOj3qt9LxriP+1jy1o9sQK23I90Sc9kxO8Bunrbg4ROj3GT3bb/D4+Vzq2hWfC
	 FUX75oYuOmis9asYUlStp+RNknwWoDC5bBJXuTp1BbFiBehE0f5Phds6iBYz3aS2xsx08
	 londNdv7QKOEzv7nTuWMl1zAnqtoY2TvGuP3JJZWkHBuVkylOD8BJNfhLnpMPsfHhPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eF5Nr2LLi7p3J4GJxTHZCF9uco29aQitsSIOVci633c=;
	b=Jr42O3EdvK0Xmr5lOX1Qf/Pz2mWSPs4SZGYZ3gnew6M3fWTQo7gxMkJssCnMOVd3oCQ/
	 omwkx3Mrbh2UYKYQIuh5PwizujnyLhvVUIe2zX3eKes0jwkNxk3NpAz0Gs5Lz1Lij8bfi
	 y3B2nOwKsmB0nyFn9IzHFMa67hNsghUxLxSriQq+2QYAJCaNWBvMt2XkyMpij+tBuUmMq
	 vAHhCVnCfjeLAob3BLWohNU0PDW4Lvp+rSxdOV9gdmIUG5LV/wNN7oHFB6vOaDfJqACP4
	 Gwnpi8/JZfa0614wsklYJcAVzz4eQXEOUeVwfXbred7XfeKdqazVsX9Kos4V8SeLflQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S64sBmM9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C49606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S64sBmM9
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so2286425e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:43:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899413; cv=none;
        d=google.com; s=arc-20260327;
        b=LVx1XzQBgBdIktEp0FUsSD5vd4zrzAvyOVl29wXzvEjdxpyw5YpyKbELhqx3LTEc76
         WgzPHW2ljvvl/7FZzXWZ5iGjRCxD8NQM4y2BepXSFGydc+VzGNiDIXUm92AWeNCnwdzt
         upxZ1kQC2QgZWgQ/oIniAK1vfQ6S4OCnSOBKZ3mLlOhYY8RId014OHAJwH9FVQJR/Wyr
         7nL9+SQ0D02+sE/FplJX45agvI0oOK4XGs1d0hbsJHaDyXLkCUm4ZaVFqaU7IryULmyq
         KdQCgSmSXT35/2ext1OZY/L/oceWEJeuDymnJPYiMF7oZXYuLMgCB4RStmd/EiWBn2LJ
         dT8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=eF5Nr2LLi7p3J4GJxTHZCF9uco29aQitsSIOVci633c=;
        fh=kxdFwY0OuFPR6gF0NX5279pr7Xk+OI7FZ40T+pftAN8=;
        b=NpC9SNEpgOnDjAILoo1W2M0bEV9iaOVP90k8pXr0RqvNGq/QfWsmbB5pXU1FBpZON4
         47fGXa2zD8NHaIniJzc+QAvCFsFNNZSM/GlzrX7Ol1cGHdfn6iILwV2XgCg3ObAWGRXJ
         /fPevfOgxdzzBJV6iHada0bgTktQSAaYBvpl4dQA5n/dRcOXU8wwbS6U2swO6OSWbv5a
         GzLFEGQY/LD1oFfvojuik9AxtLMzRpt4x/nDOY6P51V2547Efpev5rw5dR5MyAa+gDSY
         c1HYE4ZE+In7wEEnIH0pyaI2dzjqFZn3Mu5q0uY8WZ2wXvcRgQbpIAP21OXPnQziugAB
         fIew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899413; x=1797504213; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eF5Nr2LLi7p3J4GJxTHZCF9uco29aQitsSIOVci633c=;
        b=S64sBmM98QpD4uSYi9qe6FyCFoEBFdT+FuF6ua3SogqKNNT5fSWsYL+GOU+Y6OP357
         BoYU6s61y2hfkEqPdtXGhdtHBGpaoEN/fiurDHv8hviaJ2DVPSDV7NvN8VXweC92OwwY
         oOAps+hA/khspK/57Qd98RC07t8hzQLSEiOcwEjSgSmoErv1vZqpbuiIBF9KJpL4UD8h
         xtDR9vM+YheQRZIkmAVOFWhX1x/kKcoSFR0WNvQaQpwTdM9DQ4MmUuvA2UnBjEW0nj12
         hlrzkr73orepwvYN9ONE5PxyQN1f3i7vm/opBGJZztLGL7b0wURTJTXF36SF59dDhAF/
         Bt3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899413; x=1797504213;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eF5Nr2LLi7p3J4GJxTHZCF9uco29aQitsSIOVci633c=;
        b=fHU2w8sGwYC5ftfMaNkK/WQgp1VTgrGvAzA3rIZxRNvf4kykSMRbtn1ZDxDtT7GKdY
         clZ2iFkVqQkS/GH0hWHAlWdEJE0dzJfomjzvDKyRLGCOppQNlysMyKG8pW318PbjvvpF
         XZWNaaPPdb+OEqFUuIzT91Cgd0nc6uOnPPuWEqC58I6H85kcixVmH87x/5ToG8tOtzm0
         oFjLE0l9IvwQ3Hm/Pb8akQtGuJEmO8uKHpsq8MFQ8wJ9eRc/CnCH4i0phf0Gsxlwrwf3
         k6E7MVA7pRuVjfQcQjwDWMfRSoiJ0yw00usLPIsjXAUsfxwMyUlMaXTBIUF5HnCHOkF8
         CWpw==
X-Forwarded-Encrypted: i=1; AL+hErGlVzeMWW50gN0uIWKOWJuTXAXf9rRqiqL8xJEcxeBCyABi4ZfveNNfG1bgykL8po7YdUcjV+P6iy0U0nw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MVUXnmeiwDttezY9XIlXNzhjtrZSYDIX9BvyuZ671n87weDvI
	VsqVq7ZEyzrA+rUPkiU6K9woKsaI0exA5g5rU6gsaluOqMrBcb/u6xMQkSAK4/V90yIF5/5Pn/G
	ugofNs/14RXlpinMF1F4OK2OcSyq4Ugg=
X-Gm-Gg: AZFdTZe67V9LiQixqdiqCNgfwh05/l7+0j3JdJFZfsXJmRYr+r0T5hdmaaRsq1ben6e
	1Rw5/DBWVT6bueDXN6VNSbj+z92inouZ02sqlLn1Mc7BMud8RQ/HK0j2xw4vVMWEbTbyXlJmFSA
	CFX6gFJSwyiqYuslgl8c05VrRj+V21kwwKa6FbbPEbFmYzHIAJrr+q2kpb9cmfErqtKwFTpw1Ez
	9RGGHE71GUE0ng3xrFz9j+ZQNcQBJqGBuzXbi6LpIac7I3QpNXB4kUNerMjAb2feaz7DDAxH1M/
	Z83nEC+PrYkiCbOyIy6mcxmbIZD2qUwZa2RnegSP76LuoIAC5mRmf6uHyZBcRV+X+JxFLI4cpP+
	zzcw4aQLuwzHdgOtU/BHQVjSCYN7ODJR73fob
X-Received: by 2002:a05:600c:5343:b0:4bb:7ad8:99f2 with SMTP id
 5b1f17b1804b1-4bc11e2c971mr50822835e9.0.1796899412611; Thu, 10 Dec 2026
 02:43:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130092742.61003-1-ziyuzhang201@gmail.com> <20261208150806.3485-1-benj.saiz@gmail.com>
In-Reply-To: <20261208150806.3485-1-benj.saiz@gmail.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Thu, 10 Dec 2026 18:43:19 +0800
X-Gm-Features: Aa3M54r3BYnZWGIvPBT0tg23UUpFV6eDpyTP8414v-MLcjyVaovXJbIhaOE0TeA
Message-ID: <CACPoYJwUSNi52dqRbLGWP42rQGpPtizm0OWOtYO--Eqj+4OEGw@mail.gmail.com>
Subject: Re: [RFC PATCH] scsi: aacraid: Fix reset_host deadlock behind a
 pending ioctl
To: Benjamin Saiz <benj.saiz@gmail.com>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, mkp@kernel.org, 
	James.Bottomley@hansenpartnership.com, aacraid@microsemi.com, 
	baijiaju1990@gmail.com, Sagar.Biradar@microchip.com, bvanassche@acm.org, 
	thenzl@redhat.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 23:08, Benjamin Saiz <benj.saiz@gmail.com> wrote:
>
> Hi Ziyu,
>
> Your RFC leaves out "a rule for when an aborted FIB returns to the
> pool". I raised the same question from another path two weeks ago,
> and it is still open [1].
>
> In my case a signal interrupts a management ioctl: aac_fib_send()
> marks the FIB as aborted (done = 2), and on SRC controllers
> aac_intr_normal() completes it on the late reply but never frees it,
> so the 8 management FIBs leak one by one (reproduced on an Adaptec
> 6805). The reset flush in your scenario reaches the same state: it
> calls complete() without setting done = 1, so the woken waiter marks
> the FIB as aborted too and returns -ERESTARTSYS. aac_fib_setup() then
> rebuilds the free list from all FIBs, so the FIB is not lost there,
> but who owns it during the reset is just as unclear.

Hi Benjamin,

Thanks for pointing this out. I agree that reset needs to know when
the woken ioctl has finished using the FIB before the slot can be
reused.

Thanks,
Ziyu

>
> In [1] I proposed two directions: (a) a scoped handover for
> ioctl_send_fib() on its plain path, freed once by aac_intr_normal()
> under event_lock; or (b) a series that first fixes each caller, then
> frees every aborted FIB on completion. A completion the waiter can
> tell apart from a firmware response, as you suggest, would belong
> in (b).
>
> Adding Sagar, Bart and Tomas from the earlier thread.
>
> Martin, James: both fixes depend on this rule. Which direction would
> you accept?
>
> [1] https://lore.kernel.org/all/20261124124758.3485-1-benj.saiz@gmail.com/
>
> Benjamin
