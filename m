Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031049;
	b=fgyltvQC4dxQ4ECJd9wKcAZbk8F0HGBh8+j2K86m50xVb8KsrpDuB1sdLTU/B0NyMKgr
	 2wTzXFVZBcLY2GfsAwNTkkqSJ8FVBWSCq6R2JrVe//KLVRldgCWljtt15nARuOfHSDLyn
	 DEp3rW76U1IibTd0nbG0SswFSZG0VXugsmDe+9FdnbYhsp0yPUQdIt/QCZ6ZY16GDcL4C
	 VporfAH/Fp8of7Tr+fYbLe56ipBjfyu40l0IDF/vdwlC3H3cRvoQlXQZ9YX3UaBkZ6djM
	 ESGxxEywxpshxHoBuWRp6+mKogTS6NaVZfdtnNCwvd1Ulc9fcDq5nQqt9m2BnqrpbEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=b5T66xin2SPlNRzdawOVavD+Xihyu+Oz4ZOdeHY/DM4=;
	b=Boey9a8bvEG51LFkxOwijeRaoJIlaVUdl2a5B+Xhn3O4IM6Q6F9Rs9NOFxxGSLUvoqcO
	 K/KTZYpM40wXHHNQUpdJV/uUWs+ACNo6/aPVJpfRB4x48jKbIoljqJQf06skBnmxVKpkW
	 8IeLpbmp0tab4ywW6fnH8Ig8FoQws+BC1J0lmpxCA13KUukNtCbuPAXDh/xZ5cXgmAzIe
	 2ziaVWjKQrgKHNAh7p2oJuv28CCcwehheK3hmOT7oiGHUHIcNx98aQMlrybII8J71z0Wp
	 4wtKaq37KUXJMKlLShEsHcY6eLOS4Bn1se3PxAKKE4KVVfnWAP6MD449B4TahjZ2lsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1OHdeMu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3798606A684
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3798606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1OHdeMu
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57ed36fe509so49542b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:30:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796031047; cv=none;
        d=google.com; s=arc-20260327;
        b=Cs6T3Unm/8kZ6KupVgS6EbVlWVpTWTLuigA9g+Eqe+qZsnm/8cl67bTylc4mfcXoBG
         3ArrwBXlBtWeQ4WruO0dohcxxxTG2UndIwk32ExfW6QMpprVPCIxKiyf5feeXbHz1UjN
         siu6MA610Ta3S1Qw7WxRyp7LSkNMdWY96tBvosUSmaxKpjWENBmBfoZ85LuLpyKaAc5M
         i8jNDFUqPtbpMfU2NMYtwbc7Wkl6NG73bTp+pe9RDlNRUA7SNzCpelYJqPidfBlfvet1
         CkR5tdi2W8Lqw0S4PFZB/pldvIPZ2/Pwm072FqdVb+i9AOcY1KJAxFI1d+wV9xvFMxXH
         phmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=b5T66xin2SPlNRzdawOVavD+Xihyu+Oz4ZOdeHY/DM4=;
        fh=Xys1tvpmWL/qqGDf1cogV/Q4eEUirdmnNtqw6AaTAqI=;
        b=bJ7yzazESsZTRbVMaTCf9ZR9k9Cn+ffB3z1psQf9ithGVrWx24CJFbP/MP9eEEQBP4
         u93KPH+hcBCAsf3wFRTiCJ7cr1F5fyjFvUNAiEHxc+ghAUVylOo67qlS2Cq8wfJqNAKL
         ZqwSDPQP+8ZMQUV8YZgIqLyejUjk1jZOdOzGbJyysljJArXZZ+5Cf3U8S2ESAxvmNF82
         ASzDAQ5dNv+5Qmphm0rz2195sr5EqRKxeNpk2mQQh2XU2vN710I/QUiqoFlPZINyDBz2
         m7KeT6C+iVJsvdArRoJyTDIG1Mk35kl6o91M8UkbAM6e+CPqVns/KInh/Gv+9lxdYEJ/
         j2fQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031047; x=1796635847; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b5T66xin2SPlNRzdawOVavD+Xihyu+Oz4ZOdeHY/DM4=;
        b=X1OHdeMu8yFDMJQ4nYQuqT5sT0QuIdzYPGUndF9bY/KKtZ3jygD76HOBxQIeOC+9kT
         5oA1xMNjRbPzE/nKL0sLsjmntDgF5fxBpCysK4BT1J3CxFof0L1L6xRvRkfeEqcG8yK2
         xUHYDA4raIvt4KPULonqEu8tlGSeNQ5HPGKtclpkAEy52qsqwjONue827Xvuw+/XFr0t
         k4YOZOCuqUHGajwgiRss6Unkjv2HNXubfvl20K5Nvi7oM9O9QBJ2Er4nHktq2OQMTHid
         heel31HPO/VlXTNFwB9QeIc4UhL2nC/5cAPvl8aGI5mt+QjXhT6NZCbhaqiWfccIjLE9
         tZkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031047; x=1796635847;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b5T66xin2SPlNRzdawOVavD+Xihyu+Oz4ZOdeHY/DM4=;
        b=JZHKe3zU5QNlM0fO6Xkgbj7tvbUpUGGIFnZ8HWs2itJ1eI4hsdqXZP7OPU0qBZKYVn
         f730NwfN8mozDch2rNZ/4kW6T5NdAYPx65AZqq+goHbFylo2635/4HXcFaaWjx0giQ6o
         L6OnYDvuIRhX0GvKyg5n5UMhN7N/ny3pWpr6DRcMJKumX+HsLpBBVP9wGadVB5XLgJyM
         Hc/d1cjv2yDZQbDqOGKU+nY4CFgE58kO2SvK8exQaS5vCgJ9aFzvd1bKSz6fnES8/v6V
         +x2wuOYxdOBis8sSl9EJ5kPKVf68B4F3EIfP3f+2cITSa1i5PIznVylMDH+FkEQ3nwmk
         6Ezw==
X-Forwarded-Encrypted: i=1; AL+hErFlPa1tsW/bYJcsujrAonJj7tRPapdMZYrAcP5Fmd+QYHMpV37xS/1Ha9xUbbaQREBKyblsJDepZJbORZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EwOXgmT+nKxs46rgsXGzmVAz+DF9x2u0/ovrwHptoX3Xee8+L
	8chFCAMk4KyR9XIIxlRFeROzriShqsLG3J4rzyT9KkxwBIDR0j3Jsix8eB1rJW2Ai26XsqyunWD
	LZLeW6aYcWmanxgTpFRlQKNxPBMJXGsA=
X-Gm-Gg: AZFdTZc1KhXELwfd154que6AG9aHp1MhRnd1PFqO/x7gQZ5fYO19Rr3qqFnyLw4qBxP
	zJe1WnDIGibqZQLRKkULIQRwSEFKnyqipVR7NBh068Xb0TcsjS1k0uvOkh1G1jadSdRxKU/inek
	W3BKg6BjRu9VYNI29X37AGNBmWHUM9q/bQtewgZ6HILv1U02VulFISWy4gIF2n8sI5UmLfZ0dO/
	RiUOTJ5mRJN+C36M80G5fzTmYhSkT8/PtGlGlYctW5XPpTWui0vVscO9qwbzDKWFN41pS7cH0S0
	ZWQhguu7e5N3xOZt9y10YvaIzT0iqmnFStg4gRp8KJVpaqOTXpiuJSjujVMdMs4spH6bh9r1acx
	u2R9ZZXx7Fkz/EWvCZ2g8LXos3BqvnRUEZE98d2es3eRE/PR81AqthhhtXv3yCIXqYZA=
X-Received: by 2002:a05:6808:1483:b0:4d6:92d4:c804 with SMTP id
 5614622812f47-57a0a917df4mr35452542b6e.60.1796031046690; Mon, 30 Nov 2026
 01:30:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 01:30:46 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <7807a6d3-1bdf-4a5d-9f55-3a8c2f107aca@oss.qualcomm.com>
References: <CA+m4KrAaEbbZywwCq38BqvTuh9dn2+23br6N3FYxB-mix_+R6g@mail.gmail.com>
 <7807a6d3-1bdf-4a5d-9f55-3a8c2f107aca@oss.qualcomm.com>
From: YoungJoon Lee <getfeus@gmail.com>
Date: Mon, 30 Nov 2026 01:30:46 -0800
X-Gm-Features: Aa3M54o1phE35-ReHQRgHfo83Bb6v0MxetAZkrIEHAb9JxKW9klvLP0i7cr7Vi4
Message-ID: <CA+m4KrDHi8xZVhnRY2m5A1_B2RtCGch8hzrir3GUcMaOED-3Bg@mail.gmail.com>
Subject: Re: [PATCH] soc: qcom: rpmh: Return the first error from flush_batch()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Konrad,

Thank you for pointing out that later batches can contain independent
requests. The proposed immediate return would prevent those writes, so
I agree that it changes more than the error handling.

I looked at retaining the first error while preserving the current
behavior of stopping the failed batch and trying subsequent batches.
However, returning that error would make rpmh_flush() skip the
individual cached requests and leave the cache dirty. Its power-domain
and CPU PM callers can then reject the low-power transition.

Is an incomplete sleep or wake batch expected to allow the transition
to proceed on some platforms? In particular, when an earlier batch fails
to find TCS space but a later independent batch succeeds, is the later
success intended to make the overall flush succeed, or should the
failure be retained and the transition rejected?

Knowing that contract would help determine whether to revise the patch
or leave the current behavior alone.

Thanks,
Youngjoon


On Mon, 30 Nov 2026 09:54:45 +0100, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
> On 11/27/26 10:31 AM, getfeus@gmail.com wrote:
> > When a TCS write fails, flush_batch() breaks out of the inner loop
> > and continues with the next cached batch. A later successful write can
> > overwrite the error and make rpmh_flush() proceed even though some
> > sleep or wake commands were skipped.
> >
> > Return the error immediately so rpmh_flush() stops and leaves the
> > cache dirty for a retry.
> >
> > A mocked TCS writer returning -ENOMEM for the first batch and success
> > for the second reproduced a zero return from flush_batch(). With this
> > change, flush_batch() returns -ENOMEM after a single write attempt.
> > The ARM64 kernel and modules also build successfully.
> >
> > Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
> > ---
> > --- a/drivers/soc/qcom/rpmh.c
> > +++ b/drivers/soc/qcom/rpmh.c
> > @@ -334,11 +334,11 @@
> >  			ret = rpmh_rsc_write_ctrl_data(ctrlr_to_drv(ctrlr),
> >  						       &rpm_msg->msg);
> >  			if (ret)
> > -				break;
> > +				return ret;
> >  		}
> >  	}
> >
> > -	return ret;
> > +	return 0;
>
> I think this is intentional. We may have a number of disjoint
> writes to different endpoints in the same batch, and some may
> fail, while others may succeed (and not have any dependency on
> the prior).
>
> Konrad
