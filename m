Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797665086;
	b=NGnCEvyCMTYptmIrXnXITCrPFWKbMn2a88zQzdEjMTt2pAGngRCgnstoT5a824E52+gE
	 C/T1MA/u9oTYFOoKWD1xF6+gmyEpi9RezaWOYJJ+11nT+zxdthV0FVOPRas+eiVSnsVZf
	 KdgDzwwau36g9sP5oT1fqQ9Q1UcAd0Y3WS87TRnmBBOuRCkju+nCr2SZpVKowlsintLTC
	 /QXOFd2gwLjqjYAFpvMsHtFxo+ss/k/bLkPO2g546MDwFCn+ONcONoWmgQqah6+eFtYGf
	 P8KVq5UdhOHLROAMcGsn9i/+GbA9Eqnhm0J5gBcuk1LoqZOdfYf023DRX4dN1XC/u2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
	b=XMT9+n4be6RxjoBDkkBAtzFQLabodKTON3mp2m0Tv7eBus9kyyjde7qFg3IphvKB3Ipr
	 wCtuxBDAlzBjnjBdtUNngD1HeUodnMfQHyvzrcX25vlMWro6Ru2yjcjIKHeb1R9eeFxqI
	 +eyFs956LRCZBBzQ+t9n/ycf8o8VcawHr//M0dzqftw1e1xmeBVCYbYdgB2X5OPIDrL+U
	 V6WonfuW5DTF7+PnbGJgxx+nEcGFjdZhNT2gwnTThab0ToMGm8m5U+/HxvMRYY0fSiUwN
	 QAP+0ly7GFeii4VTCs4aVRKv3nIlsNC6RPHfJbp8tSyQj7RpQi9KV50FsQx5SyEt9oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMFWlTTA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D26606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D26606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMFWlTTA
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5606ff21b94so86841cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:24:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797665085; cv=none;
        d=google.com; s=arc-20260327;
        b=VhTipEDI4EsDKcdjW8/LPXuac6RWo/XFuUcHTGRHaa9DwVqB7pIQojTYCAT/jwjOcw
         X+RRT98Z3f2IOoTp242Msv8A1wGteQDgjM1EpC/6FULFtz7lJGBHPBRIcd0GqwgFVrcr
         cnGh7t3VP8lKZj/fyKWAPON6Qnwu5jmbbo5G8JNhlFJTrA7DkA+/MarPcAetaKi5sdtP
         04lDNohj35sysRr8STpdxDQAlZnrgL8xP0VOq80KpJxSwMeWcoNjYnBSwjRCfDh6HWLk
         SKAgSqhW2PCITNwLrKlDSWtshteu2eX+ODerxx0XwR9kthvmF8aYA6ru2TRtJJeDcqWd
         5bRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
        fh=IwspqCfRm62Y6yTII38UgjuQkBGF9lueQ8GP6g6GpJ0=;
        b=RzH45w0JoVgP5Y1zKmaWgv5vyTIuNpJxTYTVEgBPWuYm2WSai0FVWT9Jz+XMH7CtMC
         CTzZHJXEm4wQ+01CmGGFJ2lpKL76hE/DgowBBtUaQqTo2AScitLNpd6ttkxqTIXCloqf
         SnTyM++H2WK+Sl77OnZfWLuPr1bZb+ZoFWJUlattWQxjv/QmpQtCoNWh8X5J4GO0X9Jk
         e4B+AAb28Fq7rrZtzs2639qWz6CmQD3gz6l2xjolTAoVnD3zE/porKmuoBzu57vcuoHH
         9j9lnj1bP9LMFD7hKqA4u+QjMySY6JP3As/4RhWq53v5Di4D4rOOBJK40IB14sfSUhqj
         pgsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797665085; x=1798269885; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
        b=gMFWlTTA97aGT4AzOH+iGbZLnC9KOMGVNIGCByub4m9PwkwIqPM0B+mu4woIBMVKfh
         eQMCWyTxAGq/MKpwSjIECBZV8tn1FCf+IH2sIjrpv8LFsNFlhNxoa2hpxT2tiYSFve8y
         7nFviO7+YFVoW23betDum2H1w5VY0vzLFKs7HFaUV2nth5i8mgXxklenlEqioyolpBY7
         gqKIjZQc+hW/sRwBMD6tzahilV6TI/1+N1TjVu9v9LlOcuKwpEHvAYEnl2W0K0yj7g8F
         whNJI5KKb/h+1bKSW3qF4NqOH5b2YdbVKhrpvie90tRPXB0vzm3NvdxD0Z/oAiDtqcK8
         2Wkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665085; x=1798269885;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
        b=lLOfsBMi3i0Gp4pOedHP3jFLheyUmCmZ0+79zRlQn/9NJ+gPE5LY18qcYDC3c3DnvW
         9XsayQQQ3BT95HlOx/mUSSIbvXuAQb4aClr3RIU/27BBEldt2veA3HWNxgi4ghuvnNYe
         2W4PjDJ7bk3vpr2LAJzuieSEnoIdeE8cwbwizyaX6S0SFR2W8SXdLD0drTtzfUyMqd1b
         p5Cq3o6jpwJT+IaJl9Xijpb/x4LA9tjhfSZfjjWBMA5EwvAiD251tYIhBJCYHsR8m4b6
         gpuOPLpVfpfb8Vu7W539EMfgzwM24ULvc3FqnDk9fVsh6EFtQLl/75yme7gAuymG2rpi
         AASg==
X-Forwarded-Encrypted: i=1; AL+hErFfzzbyM7V355KYewDlBJE40wLgCW5JVcaxFJhPOI8WANJcipWSw+SM3haWhNdPn/5Ergou8++O+VoMiOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAuAlpR9jXEFLyBohpa+4FT4uLzLZpeYYshlCJi7rLW9vRwJPR
	uZyMXAio6smIrNlJtBRkpPxU97JUD89kXiixOeSOCGuAEfSKMsgJIeZ/02wh1HEAd2WbauPYe6v
	IsuUPYXy+d+avsBTGXtCDibLjI0WVjelktr6dODRz
X-Gm-Gg: AZFdTZfUT6gvKrrqf9eAg6edsxXy31OdIefJnHtR8XgbjQYDmihWG3FSYMHkrV9dyRT
	S9EXfP+uG9jPDqmHXrW/Tnj+XLW01GrLyzyGSNyJra5VO2XcoDQAMQNa+tA2vZBOZwogM3H24pq
	ByMyQsVVfdXkjCnxpoKea+XzBRL/T70qlhVgjjCRDKgUr24E+7s9daAE9KcXzklsUag7blK2s6e
	He5FKK57Toc0lj7/vYx5axYHs9GANGGnz+qZfXiR0Qq/dPk8qCWnKQYzECCV1qVXt/UUcl1Nhkq
	KCc5WH7cBZepzv8DmvdEJwgP2YJJRry8Asle35IH1c6IAPwHjmb8fQFjHfn0RX6IVHfG3+9TtAV
	FBYh2CIIBmDbN524TudDI9nYjxcQD0LFhBq8Xgpa3BEaRefoZleaOXt28pCkf1uYlXkqnT/p/Xv
	nSsV7JhkW4mA==
X-Received: by 2002:a05:622a:1baa:b0:560:2430:f975 with SMTP id
 d75a77b69052e-5606c4a8b84mr9223071cf.69.1797665084795; Fri, 18 Dec 2026
 23:24:44 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 23:24:42 -0800
In-Reply-To: <ayYItNsuTvvbVrTa@Oarora>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com> <ayYItNsuTvvbVrTa@Oarora>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 23:24:42 -0800
X-Gm-Features: Aa3M54odxvKwC4uu55GzDfJV7IXEZDTL-ly_iXUsEoY471BWZ2qKSv_605p-of0
Message-ID: <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>, Haneen Mohammed <hamohammed.sa@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Harry Wentland <harry.wentland@amd.com>, 
	Lucas De Marchi <demarchi@kernel.org>, =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
	=?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Oarora, Louis,

On Sat, Dec 19, 2026 at 05:47:21 +0100 Oarora Etimis
<oaroraetimis@gmail.com> wrote:
> I'd like us to start by laying the foundation for VKMS: separate the
> ConfigFS lifetime from the drm_device lifetime. The device owns its
> runtime state, ConfigFS only builds the configuration, and ownership is
> handed over once at the enable boundary.

That is a fair point on avoiding two mutable copies of the same fields.
Having the drm_device be the single owner of runtime state once enabled is
cleaner.

Two questions on how you picture that working with VKMS's runtime paths:

1. Runtime ConfigFS updates: `connectors/<c>/status` is already upstream
   ConfigFS ABI while the device is enabled, and live EDID swaps plus
   dynamic connector hot-add/remove are core use cases for us. If
   ownership moves to drm_device at enable, would ConfigFS forward those
   stores directly into the running drm_device (guarded by
   drm_dev_enter()/drm_dev_exit()) without keeping a duplicate runtime
   copy, or did you have a different interface in mind?
2. Teardown with an open fd: even with one-time handoff at enable,
   `echo 0 > enabled` or `rmdir` still has to tear down a live device
   while userspace may hold `/dev/dri/cardN` open. Holding a standard
   drm_dev_get() reference from ConfigFS and calling drm_dev_unplug() +
   drm_dev_put() on disable/rmdir handles that overlap cleanly without
   any custom kref or RCU.

Does forwarding runtime attrs into a drm_dev_get()-referenced device
(instead of keeping two copies) match what you had in mind?

Thanks,
Mark
