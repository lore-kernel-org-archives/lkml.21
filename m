Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429448;
	b=Ln7wyEYeKKROMknKucSa0+58+u6xwgZ9kbkXs6CqBSahR7pA/w4eIjKYZ3JoA/rJAbYI
	 PeTtkXI7dF+mEF+9to08tor5Os88iyvg5iUZ1DwQLO3n//HciRMOnryPwy5VgWrhomISP
	 2vgcyBmZi35iHEKNDi82T+N2qitzNgLH3nfkNnjNwHZaGjcz0MuVzVVvzeaHaLYMKEvRt
	 AEuA/bJvyv7BcJFPaxW93krm13htBrdRp/eJH786p8Vzfy1MS5V06FhNWmlFW3jOBl+hk
	 9KknyzWa7AZnTk1vXaOCDwfFbpnBLl/LBtstq+QhE0wtREaSRjKmscO6DxGbON4kU7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LWqn8PBZH88mpZOCJBRq6V2xFGZjuv5QqkB05SrlRM4=;
	b=DR05auWWUk/XrdCxleUKvg2dBdw8dthqQrtJ9KlmrrxkbRJX4sKpLVHfE6ikHyz2eqvI
	 MBO5EntsMhf5lyu5lp9c2QGAXcItdR2u1pLnCVDqw7s2VRiHKbeb+XD7sIMMEXkLzXkwI
	 Rl6Rf7uD7bqow+JcIt1sdBA6F5Wp/TImJkFO5/lLUdWeb+lVGTX/CIrhz+WmJ5DwGUJs0
	 FLUjCvKbV6izngHYx1yw6rqjvGsVrneKtZ8FlFBVwtwNMgCzsjfO+VIA9yszJibS0PNmx
	 NM3qYl0mqALVIRsZf4F4EOw6PhYGa8VGXG0V34sgttee2ehnGlmBG7BBjqhfG341Fxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcPDLDK4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1920606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1920606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcPDLDK4
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680b0717916so271292d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429447; cv=none;
        d=google.com; s=arc-20260327;
        b=gzhfFQq+zCeW058StZ20Ab8Rm0TmHA7c21MjPg3MqukbRdwCa/4iI97lyvb35h5hdC
         Tw1ed/+0IglaWqKd0feqldvQwb6eONQy9Jx55que9oUf1daU4Ewr5mcO213Sgs5KGTV6
         P/DZiIMSNI9AIfpCEMpbKwTqXcMffP1SX7efNPW86MmQiEofX7HuOzitktVk/XLWVM9k
         qSX1vcUScGdcl8reiipCkXJwA7qYK7weIiNHzbC/FKIjACrvCMaVYlYXYXdyVnz2i/KI
         7Lsd+qdEsyoVRfT1Q7rLhwEqCRXdBijvZyXWXBySGLlIDj1t9xSOZkErnUDT+UQNBAi2
         F2pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LWqn8PBZH88mpZOCJBRq6V2xFGZjuv5QqkB05SrlRM4=;
        fh=KTD8FdK94Gu4/vBpp5PjFsBGUWwZ/SrfC0LkEYXVres=;
        b=dzDMuQVZWcAxEF/c198q7E2w8QhSQW8Sbmdzb9ABNhHqe4C7FeZKHYZDoCJDTkq/5H
         RnN1Gue1PsTpmsJU+uMgqE+4j4emBwdLI1pXhmAYJdB+2G8ybiWoWfz//n2/i1bbBUuG
         DhnCSShtcIxofkLtApUIKmkvqpx4qb4TnTA+qQOQ/xzAmHxiFl/RUXgGZjeMNpq5UaF8
         BuvXGtsgcVj8+vrO/u/h4Cnn53TS0RHgYJLoK7L+jx9Ai7dDsb9rt4M4rRnpLaaMwom9
         xaPut6iTqlz2AYKOIL0Rpkj5nEq+Fb0PEPAUJ1bLSFO92DJOd3IuMt7BzlafxMl5+uPn
         WXng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429447; x=1798034247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LWqn8PBZH88mpZOCJBRq6V2xFGZjuv5QqkB05SrlRM4=;
        b=VcPDLDK4rWVYwCMPLvgWiQGP3dyXXuL0RNjvBXnkDvhNlb6ZJxi+2pfZDa/sFhlgie
         GJLt0quGhyYhjfdEFsOdKStALhucHOwpj233lWIL6lrRB2QS9kmgCbFHQvM5A7GLU+0B
         EM/+hXL3EGECnI3fnlUgVhjiEJ3B4MCoPRiKB8BAGdYxfYZ75h+YsUd5U++Kex4TWYKI
         WNw7hm0lzmuztRnnBwLMt8W3FbrbRk8fLPHX8M3R7tLDxphabpVqClVQGz+iaom6n0DD
         38t3Ibu5XEq2A6IX+JrTGarHNQ6CTGw4rlvXD/CoQUdsAfeDUnN46SIGGonI2rzWpDpL
         7zFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429447; x=1798034247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LWqn8PBZH88mpZOCJBRq6V2xFGZjuv5QqkB05SrlRM4=;
        b=WnDK7/O0U+NW2ZQvDrrAjKszELg7NYpB4Yq+6t326lG48pDwNAo403GXGlbwuS48ES
         jtBQKRuS6gXlY1FECB5/mTPxs508Sk/19G88v+XGLJTUYrZYqfkRETAmosqGgEXZaGGq
         M6lhDGUvo0A+h7bhauAeU0MenNC4ijeaWYhVfC2bP5rIRUZJpvkWCYXdcO3FENaC58/U
         S/4pk8RW9+fq+guISdwZVGOMkJ/5ZdEaPgtsTKMesijZFFJty9iLVaZSvdoMlMrswbox
         O1wEdnKQUIOEq6fqhvUHYe/uw5bIecd8p5kSoApxHh4Tconx6qoi9SVCNC7eiIz6IFJv
         F1iQ==
X-Forwarded-Encrypted: i=1; AL+hErFf5Q/NTvUPKEGchatzHSIjSn8wBoYJHyAZ76R100ZYJrYG0T0rpQ4s2zXHR1qnOBMXreiaxFuJ1sNonYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuAEoqgq/NWdS+q42gJ1oa0C6SD0Z2VfTPwkt7nVp2CLZNzLik
	MTp2pzM1h02au7UFlm0EO1B9BU2TXaIzkLWvg5chNttG/UpbPRhUjlmBtlzhH2hw/VXLKDrmDGo
	T9pa81reoUaO/WU63DGLNFrJYufecL+8=
X-Gm-Gg: AZFdTZffRVbCqVtJgvePutSVsJ/6jowD5Ezg/So5PPVZit8xaDiNuBAupmo4UnkO/kw
	iy/urhpnmn6PreMbMMFqUMolyYxj8+hLKj3UGBaAY+BZMdRJsEEU50INUP46NjqcMPYfXVYGD4C
	s85cCKMrXo+t807opWQFDqv4XkLwvo0l0AiQHFSF6ZncF+wQmSXpcsNa3e9Y3KqCeiI2iMF/rgs
	Z67On/Y1u+8ienys2v4ix3emybHUUW+ZnfnggvyKtOTTGXAGdDlNeiVCWpKITES3IEqyABZNKJD
	+VBrhcgMSCXv1xR1tKBdjvq1TufTp6onPnZLdCLpdaPgUsmkwRtsXdcv9TvHhlWPNoc4+grbG2q
	oftMOnZmt821GmRDlbWfquHGxUJq0h8MNaSOPSM7Ypgimd19ABSCkLIK4msk28A+c+IkLVytR58
	nCqSME16JIuUpMYlpXxFHzH7YXVeErjrvheSh6
X-Received: by 2002:a05:690e:4395:b0:680:b379:a4c9 with SMTP id
 956f58d0204a3-680b379acd8mr105550d50.4.1797429446700; Wed, 16 Dec 2026
 05:57:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-drm-err-shrink-v1-1-5a985ef13379@gmail.com> <07adec98-ea1b-45f0-b55f-3f69b8d3444f@suse.de>
In-Reply-To: <07adec98-ea1b-45f0-b55f-3f69b8d3444f@suse.de>
From: jim.cromie@gmail.com
Date: Wed, 16 Dec 2026 06:57:00 -0700
X-Gm-Features: Aa3M54r0Es9LyGWhIKxqPo0_JArvgrdChHnhviH1cxj3N3mdXe5_v4DFdNC2qKw
Message-ID: <CAJfuBxx_p-TOXtDVteWpODfKXQic8JaD46m+5aZkgY97GY-Q+w@mail.gmail.com>
Subject: Re: [PATCH] include/drm/drm_print.h: Consolidate printk prefixes at
 runtime to save rodata
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:23=E2=80=AFAM Thomas Zimmermann <tzimmermann@suse=
.de> wrote:
>
> Hi
>
> Am 15.12.26 um 23:46 schrieb Jim Cromie via B4 Relay:
> > From: Jim Cromie <jim.cromie@gmail.com>
> >
> > Measured before/after on x86_64 (v7.4-rc7, b0-dd config:
> > CONFIG_DRM=3Dy, CONFIG_DRM_I915=3Dy, CONFIG_DRM_BOCHS=3Dy,
> > CONFIG_DRM_VIRTIO_GPU=3Dy, CONFIG_DYNAMIC_DEBUG=3Dy,
> > CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE=3Dy, CONFIG_DRM_AMDGPU=3Dn,
> > CONFIG_DRM_ACCEL=3Dn):
> >
> >    vmlinux `size`:
> >      text: 28486961 -> 28484136 (-2825)
> >      data:  8749366 ->  8667494 (-81872)
> >      dec:  38458635 -> 38373938 (-84697, -82.7 KB)
> >    vmlinux ELF .rodata: 7202894 -> 7121006 (-81888, -80.0 KB)
> >    drivers/gpu/drm/built-in.a (433 objs):
> >      .rodata: 771011 -> 746618 (-24393, -23.8 KB)
> >      .text:  2992038 -> 2993516 (+1478)
> >    drivers/gpu/drm/i915/built-in.a (323 objs):
> >      .rodata: 611184 -> 592366 (-18818, -18.4 KB)
> >      .text:  2379174 -> 2380368 (+1194)
> >
> > In non-debug DRM logging (drm_info, drm_notice, drm_warn, drm_err,
> > their _once and _ratelimited variants, and DRM_DEV_ERROR), the
> > preprocessor prepends "[drm] " and "*ERROR* " to the format string at
> > every callsite. Because concatenation happens at compile time, those
> > prefix strings are replicated across object files. Across
> > drivers/gpu/drm/, there are 2,432 non-debug callsites, with 656 (27.0%)
> > in drivers/gpu/drm/i915/.
> >
> > Eliminate compile-time prefix concatenation by passing raw format
> > strings to a new __drm_dev_printk() helper that omits the caller origin
> > and calls __drm_dev_vprintk(). Prepend "*ERROR* " once at runtime insid=
e
> > __drm_dev_vprintk() when the level parameter is KERN_ERR. Add
> > __drm_printk_once() and __drm_printk_ratelimited() wrappers, update
> > drm_warn_ratelimited() to use the ratelimited wrapper, and adapt
> > DRM_DEV_INFO() and DRM_DEV_ERROR() (dropping its now-redundant error
> > prefix) as well as __drm_err() to avoid duplicate prefixes.
> >
> > This preserves existing "[drm] " and "[drm] *ERROR* " dmesg formatting
> > without adding caller symbol suffixes.
> >
> > Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
>
> I was skeptical at first,  because turning RO data structures into
> Turing complete code is usually a bad idea. But this change looks good.
>
> Acked-by: Thomas Zimmermann <tzimmermann@suse.de>
>
> Best regards
> Thomas
>

    Thanks Thomas.

    Note that after addressing sashiko.dev's v1 review comments (marking
    __drm_dev_printk() __cold, keeping DRM_DEV_ERROR()/DRM_DEV_INFO() on
    drm_dev_printk(), adding printk_index_subsys_emit() for
    CONFIG_PRINTK_INDEX, and adding !CONFIG_PRINTK stubs) and rebasing
    onto drm-misc-next (a7adef83e9f8), the net size reduction is smaller --
    mostly because __cold moves callsite setup into .text.unlikely:

      b0-dd (x86_64, CONFIG_DRM=3Dy, CONFIG_DRM_I915=3Dy):
        vmlinux ELF .rodata: -12,288 B (-12.0 KB)
        vmlinux ELF .text:    +8,192 B
        vmlinux `size` dec:   -2,231 B (-2.2 KB)

      b0-dd-drm-all (drivers/gpu/drm + drivers/accel, 2,804 objs):
        .rodata:        -36,016 B (-35.2 KB)
        .text:          +24,595 B (+24,033 B in .text.unlikely)
        net (.text+.ro):-11,421 B (-11.2 KB)
          (i915.o .rodata -10,564, xe.o -10,376, amdgpu.o -5,904,
           intel_vpu.o -2,680)

    I will carry your Acked-by into v2; please let me know if you would
    prefer to drop it given the updated numbers.
