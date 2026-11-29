Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795933661;
	b=UCj42WNGCXNFzSvTtu5s2hcfNpqBbbTOkFvxU5UFCAsjVieiFLir4ys5QXUjhfvdrTsA
	 UVO0KqiNw70iDXLxD/m2VBSJnpJxNm/MFEoaJEKOXT7lJEnS4MziWVkZCFqkywHCDcG98
	 rC7+QjJbpJgX2BDpTzQ8ExeEXrAi3ZPY5bf3DhA2/57HUGPxuZqYOlvUBDv0F/+j9RrGc
	 urGkvTa0ignoe82Mdg9ATbugPIB7atTU0geTbocUGT6YFWCvqaPE7QyrilS/WQ4HiBF+Z
	 /salSBJAGKHfP55tyNnRN84NXVHTwXDCDatuVGjHL49EVWZUXzFNVLDd1L4CJ8NLhHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795933661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
	b=EyNGAGl10uAdwqigLd9rj3WeJ03U0KUiiF6s2WWL2rIjHxf5LokuPaPS0cWDKd2o8jJ5
	 h0Z7tWfwww3dCY31fIUPqUOdZ4hkYLGx9vXjlJCT6u03O7btB9+RknyD3dnflUY2sRdwq
	 vWtLJkuB75LmBD+BA2w7o+p9e0nDqrU0Ip++jsNX5yIHM2QtU2ecQv40VUvp/+bbOzqLZ
	 FMP2hHxNKbbBWE8aD+YAV07FFL9dAmRt7bDpnrZIjzn40Jt0ENV7NICYzwbuSGs+UVEY5
	 k6A3ueYDBp36S7yeSeiEzshzzfrArWhdFMdIDrmGdw6glMJeHtRol7FcRXucxzdCJfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgoM3jca;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8BC606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F8BC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgoM3jca
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4e246acc2so66683507b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:27:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795933660; cv=none;
        d=google.com; s=arc-20260327;
        b=TvOxaiA4xRs25ZTMNKB7Dt616YRhDGO/ZpRzcXySXszKpVVs62rirauOGw3yRLR7Z0
         Id7fUEjZ2NGjbD5Os1DyVjYad2av+MqU0Pkr6S3EGp/hZznZZfFjE/73NIkSO4GoSZ1H
         MqkPbwW8zWGse/RSr85NNcpM0+JMQIPyKQsftqBL6DVdv5/OxY8mXufcmVSTj/n251vt
         XVSyynbOdI7chyDfeWixVb64wFb58KsAkq76paofDtnVrwmmPAtKLPo+TzU8byFDXIgk
         jemNWTHMQY6VAAWDMWeshZ7r31rh31FjXPdpCKkzkGeRXs3XZgRUAVWjmAzd8BDvsIaE
         Q85A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
        fh=GvvzZ2hERcR2FOJyL8REKkz98wER5P3DyCRM4yZQUrc=;
        b=q3PZQ8tuVLj/NmDr1XeH25ZuMya4GFouSaW3uidrdY1J5iuZ3THY60hzbtHp8425hT
         fLLADXcGU8MtRACVoNBRJrp37fViKO7SwRHTWMPK2ipmr9IkZhr0aeNfk8AQjB6BM7im
         f0o+0DFKiSFpmuJPumthlAVZpR6i1S3cNVHC46Sp5vJ1rtn+sCRBIetqx8zS5acHTQSJ
         Wl+2/QPiuygp3iMoS2pEz5PU3gJXManevLyDa1jI/IviU626F/gNkasXZU6mSmxh4Ck6
         ZNUTpvOaUxsfIcNqMqr4kpeu0VFBBGQSG8FIpowvyz5GAbLJyNTI53GVj/z77NfYWarF
         GVSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795933660; x=1796538460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
        b=pgoM3jcaYAZeik5kvCYVodJeX8sAl5FVhwQBLRo86KFSXio4s94Hr3XNu+qmD+vvDa
         WHd9lUt3oDwytBPYsHBa/yj+e8jEHFFlcYi20XIjZpklnoQr7CtoHEjA3ha56uvJsfLx
         V+2JD1hLwUtZO7HNeZvk0vVJW1MCrHSX6gNHSApNOmyZ5qt5jpOf11GW42b8TTkPSM3d
         hbiqBB+P5VWMv9ro5aM7Ywb5zrj0PXfyDCfv+XuiNRMYsr5FWDQPingHaeh0BgGXEPhs
         ce3eqd02RZbOv6qzu5RGpBigjaOUUDn6q9OHBRhXazlPmjJVsHmXaJFRJ0hdWGyX7oHJ
         t0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795933660; x=1796538460;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
        b=JbsOTrUww2lIj2l4gXvuHg/YwqeBmgWZg0lkMH1gD+Z8yzPzo+bxsqFQh9x5l+RMta
         WnC4v1rMT78J/hx/xy24H40S+S7LsiWXfg1d1Ss4QYhDFN9l0TRUTHIg4QFQ7Ec5X5xr
         u/SnsE/qK1BYrC/yl7xzBeA4tHDg4jQTtlhrgdbzpHWnnDXqbcLwDrCEDNSS6C+xqrCa
         HsNAPBZ/y9/1usDbKdjgwk6LOVvf3iUG+jvOy2+wxIBC8m35Ag123HspjogcH1Gj+4rg
         um+42Uy9ZTP0F+H+YBbR0IQG4cxb4Wrw1Gjh/nEp3fbwqrvWq+2bQSgq3OW3SF1BK7PX
         QzSw==
X-Forwarded-Encrypted: i=1; AL+hErE3Q4ra3NIJvl+tAtSm12Ic4Flq+tinuLeOQ+bnbtT1MiFaGa157zWNnGSyKWoFCHj7ioRDvFmLxuRDeus=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EqORbjx0Uiuyg6L5Yxu5pyf9S8bxENLuAIbsNomkwSTNf8ICv
	twRNlsTyO0jnW4it4RDt6OKuuVnyPO/fC57+cuAjaKtrVQr3+Pgahho9bQC550UsLZdZnJx2KSW
	LAFCj3wD0b80R1MvMVW9+hrinR1vOz4M=
X-Gm-Gg: AZFdTZeXl/NN3DHWd7wuYQh3upu54N4jLg/8Gd82CRbZpyipLD9vg6/LMz1edOjUIoe
	0p+EG2QCeEOFp1LcjBG63dsYnwYPHj+WOhgIRcRNS34VN/ym9F6LGcQ+x+H6p6kXqtU4yl/7/Tu
	auX02Je/ZRCtCdupoiTYjsOBe0mNrNZ1z+WEzSEa3lPWCozbTbM91C0lEXRvrUsag8GQm0KgPRU
	I8cwFa0/wDDHVg5Xs56Hu1/JbVFYSvKiF0yijY/GSFH/sFF7tenH90T/5OXdjQwvpIp3qLnzjr1
	8wUlFeSV8WZ5sbv0XtloFvvkikG9l2VZIksptjnhU8vTI8hwyihZixg6eKrHmuNhJ+lodTytdTI
	fkAkTeyHTWVuWoaUIcLVwVgHI/3KUDLUpER1+RqQ=
X-Received: by 2002:a05:690c:4a05:b0:8b4:f721:fd62 with SMTP id
 00721157ae682-8b5204e1c88mr115387017b3.48.1795933660072; Sat, 28 Nov 2026
 22:27:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
In-Reply-To: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 29 Nov 2026 15:27:28 +0900
X-Gm-Features: Aa3M54qeOX5tuclyubOk4Uakof7n-2ChFNHqE7JpAi5PWMMuEi9B0U-s06-96NY
Message-ID: <CAKbEzntvh2jEzM01zta6G2jsZfqGn6ztjECb7ghe0-TPzyz6Fw@mail.gmail.com>
Subject: Re: [PATCH v3] drm/imagination: re-check firmware idle state before
 runtime suspend
To: Baihui Liang <liangbaihui@linux.spacemit.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Yixun Lan <dlan@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, imagination@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baihui,

On Fri, Nov 27, 2026 at 12:41=E2=80=AFPM Baihui Liang
<liangbaihui@linux.spacemit.com> wrote:
>
> pvr_power_device_idle() rejects runtime suspend while the firmware
> hasn't reached ROGUE_FWIF_POW_IDLE. The PM core doesn't reschedule
> idle notification after rejection, so no further pm_runtime_put()
> arrives on an idle GPU and the device stays powered indefinitely.
>
> Move the idle check into pvr_power_device_suspend() and return -EBUSY
> after pm_runtime_mark_last_busy() so the PM core reschedules the
> autosuspend timer and retries until the firmware is idle.
>
> Factor the power-off sequence into a helper and call it from the
> removal path with runtime PM disabled, bypassing the idle check.
> Power off before destroying the job and free-list ID arrays, since
> the IRQ handler can still process firmware commands during shutdown
> and look up free-list IDs.
>

This looks like the right fix to me. However, testing it on J722S
exposed a separate, pre-existing issue:
- The firmware doesn't seem to report ROGUE_FWIF_POW_IDLE after boot
  until it has processed a command.
- Without this patch the GPU just stays active after probe; with it,
  runtime suspend is retried indefinitely.

I've sent a fix for that separately [1]. I think that one should be
applied before this patch. With both, it works fine on J722S.

Two minor things:
- The Fixes tag seems to be missing (as sashiko suggested)
- The reproduction steps from v1 (repeated vulkaninfo on K3) are no
  longer in the commit message. It would be good to add them back, so
  it's clear when the issue occurs.

With these addressed:

Tested-by: Gyeyoung Baek <gye976@gmail.com> # J722S
Reviewed-by: Gyeyoung Baek <gye976@gmail.com>

[1] https://lore.kernel.org/dri-devel/20261129-pvr-fw-idle-after-boot-v1-1-=
f56572cc8f4c@gmail.com/

--=20
Thanks,
Gyeyoung
