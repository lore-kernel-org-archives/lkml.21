Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797674007;
	b=fg8wKSYsLCWhPWYRvVpElSvQu/CJhF5qlsXO8gJq8DNgmuQR8ep7EIJOytD4XAxDHDO/
	 gZg0+2eyf8+bs0qJqP7qIT/uIL1RmgNf+0RNtuVIhnbAxCt8VIBh/ArrHavR8coanZwzF
	 ZwtsinsOGD7vKHAQwjGCijIDPyO5GmqrN7qay1a2IZCYuZUfZPfp1TeCOJz5sYmin9Vl+
	 Zjd7Ug7S7+9Da1cMg1mT7a5UXHS0672pb0xs/Wh0H2KfVlgamIT96CdWDoAj7CAFaue7j
	 MKQkcpaa9jxw+bnpNloEHSye1bpIYvqn9Os5Ogl8S3/RinN9Je4TA9lvW4pUgDVf6MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
	b=CXHapfdftTqKMn5WESV0yFwhNS2teL7jiNsm2ok8EubWKb1NKAGG7Mc4MUQgYPI9cPlv
	 3udEf0IB2/0uqek5OwCzhr2PvCoHs3LnrhgROxOZc3nSfvNc6I2wdDvNDkeqs2wWbrO3g
	 YxDo3edbAbEe+90MJv0FmAX14toyMHVZxGC5XGj2pe5Xi0Yj780ElMtZrRtMhdVNNHvdw
	 r6eNLiU43XPn0FN8DjEoevu4TiZDJF3yIX5QRqqjsLGrGceM0/H5yUVkIb599h3Tn/LFp
	 diHFEzimh/K/GKUr8f5ocFFHjnBIgwSAUupm6meY/anwvqB4mXxsYaIwukR5X8uGKMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKzXDiEU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C6A606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKzXDiEU
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680c0245f7eso1945355d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:53:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797674006; cv=none;
        d=google.com; s=arc-20260327;
        b=qtwx7F5tGHI2L6gAg+vVhEZRV33EygIlAQS88Ps2LWj0jtHdV/m01iuFYs1PZcw0PK
         nTzQy/l7CKwos4Y3U15KecOF1rnlHtHXDAYbltdvR/DrpYXHCnE1RTkifKkCu46kFJ+G
         tsJn49CB5LuuZ+avdceHpbNnODaXixWwJqOmZDcbqSJeBdEgb9gtJgyH35O0oxX5g95R
         JfKjfgcbxQE9XNqE8abja2REdGTT3DhtBHi3+GyZrrROaPbQdRKnIbUiXVbuRFYwDXIW
         GYuMTctFm7Sj50jzNZc4ZqBpJgipnI0qM4/t1cDEhKGIwszDS2tzLayyOhtxT106fb8e
         VdMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
        fh=w9UyAy31bOizCSPJ4Z+GCGjZQOymXfdJ8fjVicGQuaY=;
        b=M0N/bemLGy9uHLaW5Vu4kUybwwSovsbtgM6bodXJoiB4wjCCAte7dwHDqjDCX9YccJ
         9xc+h6ukM8rsEuD8E1/iJnIe18PmzKNjKmbDEK2sa17drbI9KYS647RtZbJ730U/5iZs
         olrUIV1kY7/Uz10gZNnGXx52DqXG59PwcbyKOd2DO14FT25cezqPNHwNJtIaU+Q06tCV
         xrN+g7JQ5QaYVds17sIVIG4U6YfqXaMEpqTw33/drFSSyipn47ETJ7YXbFAv/crhXrYH
         zOjD18JAyEyJpfUVun5a6EJ8msawsWvEY9MzCu2d0Q4XBCh98L64kTaNfaOkCvR2Q8NR
         bRGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674006; x=1798278806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
        b=nKzXDiEUqlgMaDBI2WYj5WiYd2lF3B/32X30RaLVE9TLXq+Y5aqOp9X1REKosJ8P6s
         UGirFxypz2wdcp+IJgpnLH/fT1NxKknYn4OvY+DG0DleugeZsy6hcGylFdu/1w2fH+/A
         HTuoyUHKZQRgD0fxtNUtjQ7Eo4dFhV5H0ZVRLqVfqRXLBas8pKTSEH1M9JMszVambirf
         AD3SIxooU2sacFdABc4Xx87JIh4ttFYzdf9anlyBDIZxWU0uKGEHgNlS4eYXye2fTwr2
         chVcNYS53tqDON0kEIMHuIryAlNDfXnYg/NR8wgisvZNRAkztjj3DB6WvMGkcDsJAM9B
         Z/sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674006; x=1798278806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
        b=KTaImgBoH7utS5bAoPNmslUNZmvzB6p3JoBJBdcDoB7i1tVsXJTPLZy1tETQ+0bq5R
         KG1N+X/QLnQJvXtcjWmwzh8k+25pN8E3TENiLL+7j7w93Co3xKizskcb7mWGuW+eQzdA
         QJL1+ECltgWycGn99nZdUXTfYqAVvvoMiUaP6TMCGF8MTgCq6ISd5tr2onfOSKVl8jvM
         i7S8X8VcK8e9SX85JNPD1F0v1IcdHsf/243nBgRxUAqT3/OYB4OHoEFWAWHBmBz6A8mA
         2rJ0FK2D+Vo9zxik6j06lY2LCoV8dyypc94IU/vZ6kHNkRSJTWo2sjJmV3Syn6MRtuaW
         foiw==
X-Forwarded-Encrypted: i=1; AL+hErHHVeHt+4/cMw4Dz2sBhVQXnj8jWt4PGT5M2zg5gKXwDlBh7kUz+D55lTqsdV+NKEWLdnn6lPMwrBq0N7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgJzD/n2Z6jBCsO1cprERI9YOksGiLQYSsoeUAebosWjqbSqmP
	BFwpJo7EpzsLVlYcn72voGgDTZY75Zt5+JnEvzu0hTEh/dprFjF5WFIIYnY+drqmlX6aMZ4spZU
	VNmP2AHholwQppdh81RsT/h3nX/NO51M=
X-Gm-Gg: AZFdTZf3oHPHUMKccW9cnZW8wBinsAnaqrKNYNCjcHH6jIVZi2L1+wh/k610zNE8q+N
	uRFpgocu/HupD59CsghibN4VY6hHtHA9zVkNhU3jPjaFI/p4zOlTv7dv5hlqcV3IH+IaYUF9+pF
	PNztZ6ybsELoR0agWpCrNj8bgFEh0zT6xKd+2UcBpoIQ+d3S425wpK/sGr8IOVIyHP6Z3XcgQRy
	YQ2ips0qw6yL42BdsGWWk2wfZEfNhmtvJdiB/MeRqB6UXWvx8VmILDA1QA7dLwCWR6/bUpBMuyO
	+R9ZmAlgtQFheYZJ9iiYpMWxse8DWS6UdSW9wSCxb8CiHZObeM5UZK7EWeQMVDXbv71kAdxMtR/
	T5fDCMpdZ0eyxV/My2qZkthNsUCTzH/HTTRXziBPdjWBSUEPgmTLNnuDx2kuq
X-Received: by 2002:a05:690e:190d:b0:67c:10f8:ae42 with SMTP id
 956f58d0204a3-681da908f41mr282922d50.157.1797674006271; Sat, 19 Dec 2026
 01:53:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
 <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com> <CAKbEznsd+Ha8Oa7hNRVz4=NPhr0OG=RNVz2Wkq3tFiyQg+V+9w@mail.gmail.com>
In-Reply-To: <CAKbEznsd+Ha8Oa7hNRVz4=NPhr0OG=RNVz2Wkq3tFiyQg+V+9w@mail.gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 18:53:15 +0900
X-Gm-Features: Aa3M54q4qvSYeuMZOg6l2Ib-1txxaLSWxVpTqkqmNG3vtoQKxvqn-jEJQLMKoN4
Message-ID: <CAKbEznsXT7VbaWug5fnuESgOxZACFmNh6U3k9i+eFxPXwmFgiA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/imagination: Don't retry a failed unmap in pvr_vm_unmap_all()
To: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matt Coster <opensource@mtcoster.net>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 7:46=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com> wr=
ote:
>
> On Sat, Dec 12, 2026 at 11:02=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com>=
 wrote:
> >
> > Sashiko's review raised two points.
> >
> > Point 1 (L1/L0 table leak) is the TODO we agreed on, so I'd leave it as=
 is.
> >
> > Point 2 (GPU DMA UAF) is new with this patch: after a failed unmap, the=
 SW
> > cleanup drops the GEM reference while the PTEs are still live, so the p=
ages
> > could be freed under the GPU.
> >
> > A proper fix (an unmap that cannot fail) looks hard, and I don't know h=
ow
> > long it would take. Until then, I think we have to accept one of these =
two
> > on failure:
> >  - keep the VA and GEM ref as v1 did: no UAF, but a leak, or
> >  - free in SW as v2 does: less leak, but a possible UAF.
>
> Looking at it again, I think an unmap_all() that cannot fail is feasible.
> I'll send a new patch.

Hi all,

This bug is fixed at the root by patch 6/7 of [1].

The fix splits the bind paths into three stages (create, apply and release)=
,
so that the apply stage (the unmap) cannot fail.

I put it into the VM_BIND series instead of sending it separately.
Fixing it on the current upstream first would mean reworking the same
paths again in the VM_BIND series (immediate mode, bind path
consolidation, etc.), which would greatly increase the diff and the
review cost.

[1] https://lore.kernel.org/r/20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e8=
3@gmail.com

--=20
Thanks,
Gyeyoung
