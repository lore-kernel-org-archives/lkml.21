Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797171991;
	b=xV8HnmsQ33+iH0QNH9SxtpFkeS6xcaZrtzdmiKZJVZeMZ3ewdwp97/dd8bEkXE4bwV8m
	 YyEd8pepfv5mE1QdRo/XZ5dU7bUZ28x/hJguRmMd3yzqVD/WYZlx7ciP97dmqLKmN/dTh
	 5Tje8hwYUIXxKgpWPVetqydwSTXdHRYL0quqP5VQS9DNCTalx4V4N52ehwMt7m1lO8vhT
	 c3kY2RuG+qFb5APNsNHQUGpyTsD4hd9tKAic1AOkF7b8u0ygt5HFht/UmBrGxwo4nGuyL
	 NDgvQbEEjmECGuU50/3tNU3i5wqoDJIs7pwR3FsxP724mVOIDJLk+ur9pk/gw8XrcBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E1dDf48PNsIDkrJ3nxDfwU1uSWwjqoBPzPyAMINv4hU=;
	b=duujoHduyMO3Ov0nqCfOH5umLodCIxOFZ5t0/yN3ODuZBZLH7Mt+NIxdZkPyq4sCog4F
	 Ho8XHs0+zBssuNyedffOV4KexT0Bll9mvFmy9l88F3TbTWmHaNncnEOH9sSdO1BYzoYxL
	 EsAoNx4CMAeuk2JePSuzSs50hHr1h33iyALgbwOhac0DXCaaIiR5SYqADfV8cDpLMBshh
	 qj1YoqJIQg3Za5O8FoUcnWXZYaGPqYj1fhlcNnJpVCa5FRQef0Qqf2Odosf1ULpaL/OIS
	 CrzUMbQpu6er7n4HZpN+9a+EUIeRDg9RzxWy8Q4b1oLQHb6mGwGppB8h5AIdVqhGM+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tR/usjQP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE58606A331
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE58606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tR/usjQP
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1772710f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:26:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797171989; cv=none;
        d=google.com; s=arc-20260327;
        b=EsM/zIezKnwOp5wOX31aFEDA1/Vs5nxqJemnVuDu17db8JhMqbb77Z7vCpA2O13yz3
         RRg3MtsMFIFj6plosrsOAnLo+FwA3NNdwHKNABYKP4ByJrfx//ldGEfHWvXsRtqSH5ci
         ZRLy05yAiia/37Lc9TF2nhGdrf9aI9FuRZbqs94akLndu1cwUQkVV9JW19PEL/Pr1YwE
         BsD2J2tQYXHxifcmF568IDD4C7DqGQoumIE+g1fVbXY6eRtZPOKXtJ5pE9FkpFPPBtEO
         Z2RNawqz/PktEC9eYZs69t1iIy9QBMhOnbc6JRxBR+kfETmPzKjvW7p1zZj7I+7x90g6
         zSmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E1dDf48PNsIDkrJ3nxDfwU1uSWwjqoBPzPyAMINv4hU=;
        fh=WtgKdKHR/trlUEGTq3+p/cTcCQNZyse64rJotvrpGbE=;
        b=Jo8x+1BzQjB/OA/YYJWB8N4/TuR5aw1wHQ1saxRuD/4r/7TwT3zemmJmnjN7LKEtuR
         F5hjicIGEVLJh4OxPzycGvzcOY9JcgWxnhXYCZyDqj58SahpaBz5M3r1eWzelMKfKgKA
         vJ/DIFCBJzi9s8pgDkbTRaT4cLZJafIPP03tEDrUz8E8gg/5e6zcrftIq47mUEMSMwCH
         e1eTMbTHnbQ43JczQYIL3yu62KGLIIlkyjNdejxUrJ8EuQG46iyIy5HQjY/Y/zLlLOZC
         5av3bAdMhhVUrardl/c1ew7szjbjclvHngBiOcGbdEzjuGxNbUYovGHpvxSZlkQHfKJG
         KXLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171989; x=1797776789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E1dDf48PNsIDkrJ3nxDfwU1uSWwjqoBPzPyAMINv4hU=;
        b=tR/usjQPc2AsatafnV+oU3gMq8bdrg/QXp4jmjtoWFrcJQAdUfQyYzXf1h0qLWO4+m
         cMd+FQHUx4wHrpEEVs1jGz/fV88DM4+ZIsmlhV/kGbKclpKZulv3ibUy7ga3YYwS+fRP
         9dx+5GrI6uqNBO09tbVW/fpfKXHC53XYWVPVYRcawYG/op8xn/XHjfUUY9xEpZ5ehXNX
         um9/9B162TTajdmfn2XzvkdPJDymV3Z9TOH8Bd/B3a5lSO1A5Ok3FVGCBJFEV67Keovd
         RtOFIrYx4Wse34tRypCA1N6mr986ud6AQdJzBrFc7x+reokB/gPjuGAAHU/7swEEMzgV
         fIOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171989; x=1797776789;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1dDf48PNsIDkrJ3nxDfwU1uSWwjqoBPzPyAMINv4hU=;
        b=vyyqiCSNr0DakAawoKi3GvEUpALAeHRMkt1Gkjd36H6uLRCZMGyeyFie701q0mbryA
         o3BPtS2Dywcy+IQmi8oWhqCrnUP4BXL27KCaS3CfaXszC6l0p4rI5ksz3FyMG07jfJbk
         AZ6gJRrMem9j/zuW6mnkrCdIuu3DRKmTcZXETIZQmVHm9ZiTCsWbd9XMM6cz4ej0WlOb
         R7bDxbqcmc7BNnF9bhQcb6DsvRPFWZ0ZcOR99F6MXmzEr/QedWaaw34lJmVaTLc5JjKl
         C/s3qkz9jAJtCRnaYub278UuhJu8afP6yTkqmjIddS0wxHv9WCMCuhYHdi/V1VkxUrwX
         AAdQ==
X-Forwarded-Encrypted: i=1; AL+hErEs5lRGF13rRz3Gd7MIljRfLIo18dyoFnA7eVh1mLBgkq2krNTUbbxAMEqEsaiMM4FXwMau3d0T/zy994U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfCMPxMuOuit0wXKwOGE3QgLCsMO6QaD5ix8S+WhcyP/LB1azP
	zMEDzmPT4i7RJngvdnwlhUiPFW2SdgIzdf0gjPvU83g97kHlfyk+v3fBj6uPwj4NKoxmVDt6Ckp
	bwia7+zYhg1ssh/vC5uPGdwuJ3AEA/6Y=
X-Gm-Gg: AZFdTZcSdh31lBpPz+yhXVWsD+SYxdZWSZxheo48fqPN3QUoIz+YhsjjNhcd6j8YslT
	xkIR9eP90zW0NAlnbR6VAcPd3BAzw0cgPA+aPFMRjY/0xoma4+zIjXv4ErTrLE+/6m33qN50fi7
	mvc+2yL6OYcsUI0cc8bM3fN9TahafPr83t2i1YvZOsuxhzkdkrPkD9AnkoV8lmv5eP5CWE2HgVX
	6mHWN38snlXd8onK9/EEnwLGtxNcOtCnenHJxAU/m8WZ+6DFA5mEuxb/z3z+X8ghuFiMpLvwuzM
	MxFFuD308sBZue2m8zpJqiYwVLzxxHvOyDAiySSsDTJiFrsswFXg+CYNiV4s0K5PKxutArdGv8E
	dBBh0k7jh59LEEJhBz1enwHiEkKGSqASn0HRdLTvdzOCEg6VbHM7Eb7pKrImp1HZcEhPUOkUoVp
	NgE5zDYN7qolfBFvs=
X-Received: by 2002:a05:6000:2409:b0:4a5:33ad:8724 with SMTP id
 ffacd0b85a97d-4e5543b96c1mr6139891f8f.0.1797171989011; Sun, 13 Dec 2026
 06:26:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-apds9960-v1-1-969115b7febf@gmail.com> <ax6mAljFY9q-g094@ashevche-desk.local>
In-Reply-To: <ax6mAljFY9q-g094@ashevche-desk.local>
From: Wong Steve <shyckless@gmail.com>
Date: Sun, 13 Dec 2026 22:26:17 +0800
X-Gm-Features: Aa3M54qMUI9NsYyfpYc8Jusja4wghSwqPYAYx8RMNrpY24iqr57YVKEl8G7_MWY
Message-ID: <CA+X8SdgN5gnR+106S9gspW-285TGEZEhRoOSOge4orFOdsnY3w@mail.gmail.com>
Subject: Re: [PATCH] iio: light: apds9960: Disable runtime PM on probe failure
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, sozdayvek@gmail.com, nuno.sa@analog.com, 
	dlechner@baylibre.com, linux-kernel@vger.kernel.org, andy@kernel.org, 
	linux-iio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

  Hi Andy,

  Thanks for the review.

  I will move that line below the "---" if I need to send a v2, and I
  will do the same in future IIO patches. Jonathan, if you take this
  version, please feel free to drop the line when applying.

  Best regards,
  Suyuan

Andy Shevchenko <andriy.shevchenko@intel.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8813=E6=97=A5=E5=91=A8=E6=97=A5 22:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 13, 2026 at 10:41:28AM +0000, Suyuan Wang via B4 Relay wrote:
> >
> > apds9960_probe() enables runtime PM and takes a usage reference in
> > apds9960_power_on(). If a later step fails, for example because there
> > is no valid IRQ, the error path only calls pm_runtime_put_autosuspend()=
.
> > Runtime PM stays enabled for a device that has no driver.
> >
> > If the probe is tried again, pm_runtime_set_active() returns -EAGAIN
> > because runtime PM is still enabled. The error path then drops a usage
> > reference that this probe never took:
> >
> >   apds9960 0-0039: no valid irq defined
> >   apds9960 0-0039: probe with driver apds9960 failed with error -22
> >   apds9960 0-0039: Runtime PM usage count underflow!
> >   apds9960 0-0039: probe with driver apds9960 failed with error -11
> >
> > Undo the runtime PM setup in the error path and power the chip off, as
> > apds9960_remove() does. Return directly if pm_runtime_set_active()
> > fails, because there is nothing to undo at that point.
>
> > Found with a static analysis tool and checked by hand.
>
> This may be moved to the comment block below.
>
> > Fixes: aff268cd532e ("iio: light: add APDS9960 ALS + promixity driver")
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > ---
> > Tested in QEMU with i2c-stub and no IRQ, binding the driver three times=
.
> > Before the patch, the second and third probe fail with -11 as shown
> > above. With the patch, every probe fails with -22 and there is no
> > underflow message. I don't have the hardware.
> >
> > Stepan Ionichev sent a devm version of this fix in May [1]. The review
> > asked not to mix devm with the goto cleanup, so this patch unwinds by
> > hand.
> >
> > [1] https://lore.kernel.org/linux-iio/abf95e4e9a43c08ce429578ea067155ff=
5178d73.1780051096.git.sozdayvek@gmail.com/
>
> Code wise looks okay,
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
