Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797091547;
	b=Xkp3HG4fjADobCYzlgB/ypKm9y0PeaPxsVSmpS15tU83jS2T3yS7AU5Wk2N+slMutGYI
	 FR+Yp/Idaf/kTw2Dlum1oZO3Hm2EXYIs3WjUCaIAc0HVLbk2MunwR28pTJ95McTeQi9z6
	 7CePpPFuW8ArZx/BZ6J1h60XNZIy9QeEJZ4rX2N8CAt2UiFpQ8Ku+/SP2cp2kXc76d/Ll
	 M3JFWx60ErOLL4mG8VIoWl3l0Tblt3AEyAlX81ZqjaRPtnzn1uE1DhoJldGYbG/mqx2ad
	 Mv3RqbZDnTcO7Tk0Pk5LV/h92Pk1g/0IDVZ2LYzPvunpLjrYWpBCcoweMSmrynsO94w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/wkfLTnLjGBQwg3NoRTmJhCYd/lg9xOi2vq+Or+dIIg=;
	b=08YlNEbm5loVLf4DIfRxHOa3elCBGxogIpvp7cJmHxmeK3MChbSfA+L1CNXKKWbaJrwO
	 iPv170BrswNnhVI6mjwb6FwqzJD1J1k18ZZTFNOifD7+fMneao/7zJXxBzre6aAapGfOA
	 nwUNXJ4rhn0XjHzwc46pNOSo0OAOENDMpNnCChiN8x/BqXLNPUaVfzKDb1DLWUtTeSG3U
	 aWSW6AbnZAzKA2l4z9dVNstuDWzZLKsiB9wqDNKrV6FS0GKiB+61M5ZmlZGnoEZNjxA8b
	 4O66oLwuXpUxrr/i56RsvA73jxTuNfWb6St5LO53MxU6ocv1Ux4ZgQruxnnxEpXXx/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nm4w4rFd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670E2606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nm4w4rFd
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db65148c9eso123518137.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:05:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797091546; cv=none;
        d=google.com; s=arc-20260327;
        b=m90597NVtbGv3GZ1tYwQNGglDGXdmVDRftIQR141tTlWkEY7dbEv1gmX1iC8tOLvrK
         tAaA7ZN501tKvbP+Q7QeIjq1AGLlsgb4trOqvNS/oT1JLn2VkZEEDsIxfMF94ljDJU2C
         U2VywF2MlJc933EACvg2M7xlm/gnLXIpVEhHZRVmoJ/FNi5Sd2M/3WGfXHIyALTN7/Ab
         bFNAi8KIlEMEh+8BwVZx6wVPCLN9sKCCobhY5gCDWJng9p6hEbmgXwrrzockhdsx9I/b
         Zyjf/TiUTJ+W3D91F3RyjeguvdQKZdXQPw6D5u7PPy4f8JG7SvmnklpVEugd5GKhd93j
         NWpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/wkfLTnLjGBQwg3NoRTmJhCYd/lg9xOi2vq+Or+dIIg=;
        fh=kKrYXYVUwEFxci6dpo4ImpvNaBwBEv3+YOc6sJF3jhI=;
        b=a4FOJv/xHz5mbcI8hSK0rOuxxXj81xl4dpvvXi7Lwg6qxwiruaTMD6yvuSolB9uWlF
         +a85nDnGZtSQJlQxEREm/l8LkUOTfm0FSifzcImVzXf1uHNfOvIDAOPNkEdGP1UskqJi
         1exnprrfV62mMM+yZ6/FAFA5vgNiCLpaUFPCwcQVF2Ze014QGCEQxtZhb3Fqy7969n8c
         XXq+VBKK4Qn/5VFm47gMz2Zjda83r/D797KTIaK4oEg6aIteC7x55jwlDvh5hQdpETcI
         F4lNSiasUnyRDkGCMi0RfmddqPtbKgo0K5j2yHS9jTbCLqKmnzYERXj50mSu93cO8FeH
         RYbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091546; x=1797696346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/wkfLTnLjGBQwg3NoRTmJhCYd/lg9xOi2vq+Or+dIIg=;
        b=nm4w4rFdOPu6I+FRXokwi9Y5wUJmlOlcQsXqrWq/JsUP4LXpbrSN3fxWOxpFWjkeHJ
         cDrPJ+y1YSM64fwqHFokgcSqZE4Q6QAaMQDcikvLjqaj6VgAn7QjnQ7wol/Zchhvk7wY
         yiUwQQFy7hebVSuzz+vg03veS7zKnq2T72YXOjZinMeGtYt4R9jlzzUT2EWQkymvCX9o
         D/pYWe10i1VsqNkbCt5QJKcj91DIQNu3T9GThjarKzjoP03PpX/oL56N6BAC52M/lbYc
         xWMLzKJSxgg2v9rTA2G5z0cZmRlnvB1ASwNlCikxo/YMXexNNQK2Cm6SgU5m1n6BRSmY
         VB/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091546; x=1797696346;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/wkfLTnLjGBQwg3NoRTmJhCYd/lg9xOi2vq+Or+dIIg=;
        b=2GOngANoNo9bayGAdE4t3eEbtRoTBTkMmFUQ0khd+Ocfm+M5ES61h3GZ7emBwuq+FX
         oo8/hqMUjNNoBy1dJtLLNDYO41wClAxyK0TCC2b8Duhhg/Fr5zmASWM/TBWiSBKfk0wg
         zz5voKM06/OF220NJf3dFQ7CmXNIudzFXpPzrB/9SVTk3taxWfALC6NVIDh6EysurLHY
         XvF0USlvv82yuJn/huVGa3DRMTyYTxGNl+WqdFl5cPPSluA4H2GPUZnZnewENyxmz+cl
         EOaOFS5KZMLm/S8CIL9X7Rwdz8Bjxif3euwM5S6ZUINdLmeEN7yqp1u7+kFpySathWW8
         9auw==
X-Forwarded-Encrypted: i=1; AL+hErEof/cqIw70+dLQkxGIGTthmiN4pCFZ89JJhnZ/v65H2HhMqNv4dVoVmz8ScpNRJNGREpSiM/QuWB+jvTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx0HQbkhGt5OtHW75+8jW9DHhir+hkLWLCr3QCdsMxbLB1eLU/
	7KggyoiABXOLZXiKa+JxWDj61THW8ukxSUzNesuiTuhey6EQ11/noiOfjAP8CcvTyjyOWFIU5pd
	2jOr6nZI2BGWANM0CT5FYKCDuXZ/2nM0=
X-Gm-Gg: AZFdTZe/PYRdGvNOxK0fRyvss96sixEYEk18t8jEtM6UsRWKzOoS2EURcGRY349io+3
	GlTb0V88t721rbAmxENaB6t53z1KHCGUs/GBTlK/2TvDaRat5J/M6qNE6x2J/TC2vBTufNpi21Y
	e6iNl8gfLRKa28a50yMUX746p3CEUTZ5z/8SckPk4WRVdq+n0XXsDyyoN+lyscLsa2oVEa09xHG
	NuBOfxMFPEqEMkkORdv2xSd0u0kepcUHzDhpY0sj7T/H51AQS25cNx/Qxrb3atgq9gr86PaYvla
	4sDPFL1piSYd2Y6r2tCSjHC521ViRTG+8ToHYFK+SlqqDSY2NCykBPpx6pDdNUAneGgNnwxy/GC
	t2/XsSq316T2d2yg9TKv56HEkXwu+F7nZKNvfbyWBzlZCB5mPJwxM/bxCR7atGhYhg6FS245Ago
	9/Zk29/K92FqNgtnHtmVx8t8x+J2pRi5Y1rmTrtVkXp6FaKcy6Xi/3koiN+aJP/t88HCafTyxjf
	3PenVwwuF1k1oMTge6uLJSqIe4P
X-Received: by 2002:a05:6102:1645:b0:7db:1f42:1139 with SMTP id
 ada2fe7eead31-7db87261e6amr1321110137.2.1797091546232; Sat, 12 Dec 2026
 08:05:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com>
 <axxsep5o05LiSv3S@ashevche-desk.local> <CANGTaSqdL3LzN1og7YuaSBt5AsofMSHF6GkAqg0PmaFEFvyK0g@mail.gmail.com>
 <ax0nMf1CNgd6V0ac@ashevche-desk.local>
In-Reply-To: <ax0nMf1CNgd6V0ac@ashevche-desk.local>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 21:35:35 +0530
X-Gm-Features: Aa3M54pXZ8piZcXiSL2IjYqjRazsWoyapHnq60dvEj70yMAaCtCy-IPmmusmW-g
Message-ID: <CANGTaSpWKmiL18KVu06uP0=-oESBhj-CsMv0svxc7JaFf68wOw@mail.gmail.com>
Subject: Re: [PATCH] iio: adc: ti-ads1100: fix unbalanced regulator disable at unbind
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 04:21 PM, Andy Shevchenko wrote:
> I didn't get this. Are you telling that pm_runtime_disable() calls
> _suspend/_resume hooks?

Not pm_runtime_disable() itself. The action that devm_pm_runtime_enable()
adds, pm_runtime_disable_action(), first calls
pm_runtime_dont_use_autosuspend(). With autosuspend turned off,
update_autosuspend() calls rpm_idle(), which suspends the device at once
if it is active. A dump_stack() in ads1100_runtime_suspend(), unbinding
right after a read, shows (abridged):

  ads1100_runtime_suspend
  rpm_suspend
  rpm_idle
  update_autosuspend
  pm_runtime_disable_action
  ...
  device_release_driver

So vdd is already off when ads1100_reg_disable() runs, whether or not
the device had autosuspended.

> You may avoid that as I said by moving setup to be after PM, in that case=
 PM is
> still enabled and only what you need to check if the device is suspended
> already or not.

That works too: with setup after runtime PM and a
pm_runtime_status_suspended() check in ads1100_reg_disable(), neither
unbind nor a failed setup warns. For v2 I will follow Jonathan's
suggestion, a flag kept by the runtime PM callbacks, which leaves probe
as it is.

On Sat, Dec 12, 2026 at 4:21=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Sat, Dec 12, 2026 at 05:26:03AM +0530, AYUSH KUMAR wrote:
> > Resending as plain text, the earlier copy did not reach the lists.
> > Sorry for the duplicate.
> >
> > On Sat, Dec 12, 2026 at 03:04 AM, Andy Shevchenko wrote:
> > > Same issue with the commit message.
> >
> > Will fix in v2.
> >
> > > Hmm... First of all, why wasn't this a devm_pm_runtime_set_active_ena=
bled() call?
> >
> > The driver predates that helper. I can switch to it, but on its own it
> > does not fix this: its actions only disable runtime PM and mark the
> > device suspended, so the actions registered before it still run with
> > vdd already off.
> >
> > > Okay, but why can't we simply check in ads1100_reg_disable() that we =
already
> > > suspended and ignore that?
> >
> > I looked at that, but I could not find a check that works on both paths=
.
> > pm_runtime_status_suspended() is also true before pm_runtime_set_active=
(),
> > so if ads1100_setup() fails in probe, vdd would stay enabled.
> > pm_runtime_suspended() is false once runtime PM is disabled, which has
> > already happened by the time ads1100_reg_disable() runs at unbind. And
> > ads1100_disable_continuous() would still write to a powered-down chip.
>
> You may avoid that as I said by moving setup to be after PM, in that case=
 PM is
> still enabled and only what you need to check if the device is suspended
> already or not.
>
> > > Second point is to move setup after PM runtime establishment and wrap=
 it in
> > > runtime PM get/put calls.
> >
> > I can restructure probe that way, but as far as I can see vdd would
> > still be disabled both by runtime suspend and by the devm action, so th=
e
> > device still has to be resumed before runtime PM is torn down at unbind=
,
> > which is what this patch does. If you and Jonathan prefer the
> > restructured probe, I will do that in v2.
>
> I didn't get this. Are you telling that pm_runtime_disable() calls
> _suspend/_resume hooks?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
