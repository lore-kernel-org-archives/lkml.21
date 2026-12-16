Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436748;
	b=5o7927Whq62D1iqgcD2mCjNaABE/uwvdPmFc76fFLmB0M4piFT64JR2YurD1y0OVebsJ
	 N7kB+cOcf5j1ePmI6HyRfDqyHvsEoW+MwCDUNeqz2fS2wDyE+T9Tx/7fgCOAEpPMTIfO9
	 IKcLe5E2nlZaRx7qQA6R6Uh0b5PRZgcrUlzbjSrgkIV63LvAPaD0sv4182i8ru6TKcLCq
	 RZ5hjSSpHubwDwGZkSDEPHmDCFGGOEkuoSZpITtjIgpyDAEN3mrkrbrhDDk67RAEUjO7c
	 FxTZ2bgnRyJphVfKjJCvOXg3pwtyvMZFFiqR2wAwKhmhLz+esvbdTlEMnLuSZuvmzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=88N4mDWW5+82u02Tmvl7OYFrJzScNLbPR9BlD3yVZ4A=;
	b=ZnX5+ycncdaU9Tzp9IFdQx2wWCtPRr+J8naLGagq/XI67SBYopXdDlr8PmyMAHatGszR
	 4SUxAefwcnzDHJPfMaoMIVhHl2Do0XWw0YeAI3LkMuke4z1hPfAUx6akps9lVuEL/Q2S3
	 VzQwaLmvAhDR7btxZRZBQ3/9sGuNwFPusEmPwf/xnL1Ef8SfHsRFKTvPc/sP0SGfx2PF6
	 QopXLRSEv8nrXfpO/TF1xqcrlzzGICk8kaA/45A/73U5/5rSDSGEt/CIF3cuR5oQMMlei
	 4/chRD/MRIFvbkHlPWyoF/qwL2qo2Pp1bnIeg+ndz2y+nK1ewxIC5zTRrZXi1dqDzEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QvyoaE3l;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A807606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A807606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QvyoaE3l
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso1049810a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436748; x=1798041548; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=88N4mDWW5+82u02Tmvl7OYFrJzScNLbPR9BlD3yVZ4A=;
        b=QvyoaE3lhC5cyIHrfdhzKLBRCO5RUqPhTENHe+3CDOwzKuA8pta5etoPtrJXMSzLkH
         oqCceYJtX0olPJPjaPDsbVwXCBMZwDdOVhN7VAKfoN7jBQZE8Wrx8HdY6sVRrUxQw19y
         FpZ+Za12pixJjnuiIBiYGML1vEBHPz8QA3ZSaRPZWB/uGxBZIdDqigKfPF/Rh3CLLTGT
         6jBH7Y2ZfQgwqUevSQ4ODthDw3TFh9RFU3NdW2st8oc3g+nifFOVFQGTMdQzVV2SkPbT
         0eRecj8siFlPVor6vzrE8uGE/BaijfGEaQVH373bcfJHxQAiFZLDiaVEYVEhRZZj02e+
         fycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436748; x=1798041548;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88N4mDWW5+82u02Tmvl7OYFrJzScNLbPR9BlD3yVZ4A=;
        b=CBjjAzVm9U3YX7na2DL7ngK6n7B00rjHh8aneseHOBRYCrtaWTnswK+NnJnIRXYOiV
         XihR4r/2ZG2/Rfi5dNZxjNG2I5DLFAQInktin4GopifJQaF0DuGxRmS8Nd3Xv+vWgCTI
         laN2kL+WGFvDv/NKXd2yMZYitVbQ87uvdDlKZa9NfETGuqEkL2V4SFEetlmksN3EHjti
         X93hfUJTGqLg3iC7dOMzlNxgmRpG2HKGiNH34yj31ZLZjjZR0GZR6+58v3YaM3MTNSnY
         IZNfJxyNqSMuNALcdDV1F2tT0AhDMZo9vE9549x1AcvKuKCmJKebZwOBvupg6olXPwFI
         1h2g==
X-Forwarded-Encrypted: i=1; AL+hErGZt+un7Qb8jaUj1IMVB7bCm8AXABGCDga3/flR0qz/OlzRb6rEA0NgbxNWKVe6HnAPuFHNol8Jp/8vggQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa1fJo+a5eDXCniYO/TnIxY1Vl+qxU+6/XdMy8lddzJD9oFhHd
	IRQJo6sUfFFwjrrhiHLAtLyxH540zb/PlG+fyVS+Jfqp+9+ovx4aE7kz
X-Gm-Gg: AZFdTZc8T+WBikKuZLow7FwXkjjSEwL6SjpoEhOhhLR2B33wI2AqptnRt2r3Q650HnY
	chM4XHvddXW8rwXDo8q8Tp1kp1t5OnynwqHiwv03+b2mrarw0NmXmQmM57SWRiLHrL+i2MVoODt
	eeFgswCOXa4wpSDOtoRxbmkGc7oEXKoR4JI6Qa8Is+QT7Tsisj+jVi9XMtbv+sap5DHh8++tpqL
	vccWmWXBcQsUEaWaOflGsRBM0CopKToSISZFrTkBD8uI7d7NB4fgE8OxUxo4uqKT0wZLPCbkxDg
	uZ4Rk/kwjcZkPdQ9yTTguhPXvXdQOba6FEXYULHO1u6xYq6nZ9iqggXn0LqdzbSvDwNH7mQwz94
	9dWed2PMjig6d3EkvDJUDzDIZq95YPowaEnc/FwSHnBBv4mwlMFrqVrc7h6/CmJDB0RMRwTkoVc
	/3Fr+3wL5No56BRGMkg6kB1dvmb8yPRxVUvMWMPeMAMwMAZVrQ+1ihLyVJYX0mFk2MdH+LzA8up
	qtIxOUMRmcNVTlrwQLlP2cs3iAjI9fR1ISXsQ+r0x8Dt7SF3jA49kAkuwY0irvteuHRVYVGw9ak
	oSBmRC9j5K7rT4TTR3hKoYBpLEHg35HkwQdegi+ZtNSu
X-Received: by 2002:a17:90b:2803:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b9461b86c2mr2366684a91.52.1797436747327;
        Wed, 16 Dec 2026 07:59:07 -0800 (PST)
Received: from gmail.com ([183.12.113.150])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm3342198a91.0.2026.12.16.07.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:06 -0800 (PST)
Date: Wed, 16 Dec 2026 23:59:01 +0800
From: Yonghao Zhang <hyz3367@gmail.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] remoteproc: core: Guard against a missing stop()
 in the attach unwind
Message-ID: <20261216155901.auukcprdeor44545@gmail.com>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-4-hyz3367@gmail.com>
 <axgdukNX2yZ5cVt0@p14s>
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
In-Reply-To: <axgdukNX2yZ5cVt0@p14s>

On Tue, Dec 08, 2026 at 09:09:46AM -0600, Mathieu Poirier wrote:
> On Tue, Nov 24, 2026 at 03:14:08PM +0800, Yonghao Zhang wrote:
> > When the subdevice registration fails after a successful ops->attach(),
> > __rproc_attach() unrolls with an unconditional ops->stop() call: an
> > implementation without stop() turns that error path into a NULL
> > dereference.
> > 
> > An attach-only implementation, such as commit 1168af40b1ad ("remoteproc:
> > k3-r5: Add support for IPC-only mode for all R5Fs"), has no stop() and
> > can reach that path.  Skip the rollback call when there is no stop():
> > with nothing to roll the attach back with, the processor stays running
> > and the failure is reported by the attach attempt itself.
> > 
> > Fixes: d848a4819d85 ("remoteproc: Introducing function rproc_attach()")
> > Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> > ---
> >  drivers/remoteproc/remoteproc_core.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> > index e44b45510b4e..8c3fc85b8f04 100644
> > --- a/drivers/remoteproc/remoteproc_core.c
> > +++ b/drivers/remoteproc/remoteproc_core.c
> > @@ -1357,7 +1357,10 @@ static int __rproc_attach(struct rproc *rproc)
> >  	if (ret) {
> >  		dev_err(dev, "failed to probe subdevices for %s: %d\n",
> >  			rproc->name, ret);
> > -		goto stop_rproc;
> > +		if (rproc->ops->stop)
> > +			goto stop_rproc;
> > +		dev_err(dev, "can't roll %s back: no stop()\n", rproc->name);
> 
> Please remove this error message.
>

OK, I will remove it in patch v3.

> > +		goto unprepare_subdevices;
> >  	}
> >  
> >  	rproc->state = RPROC_ATTACHED;
> > -- 
> > 2.34.1
> > 
