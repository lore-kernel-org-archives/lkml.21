Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796165031;
	b=hs2zzLpIVvwcw8MSz71Nv1sSYk6gHGRLSZGfJlnbb7+kelTwGkvYKXVGBNwG/Sn9pcJc
	 nxusl11/SmlOsxi77ffM0UKaUKaXgzG/xQm4vPyYRDhhu1IsGxGhC/tTLG4atLmtV9gyl
	 qMsUP908ZmRIGGBcy6s31+lcSgaeR/SW/C1KlmTpihMXFlvh5EsiVJTirYGNtRERYoB86
	 gM81h8hZA9Ah31L8x2GbfYU+g2Iq0g2mWs7qPzQTVLZ625G5cyKKuiSyhB8fYSB7fCpbq
	 vr1ksdyD07aHhM83ipdHqQqEBFeJxaOrXCazym6CTqoW7DtuZvoYnPzq/g4JuDD0S9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
	b=YzUZARzDl1ZrCpXDC1jvtINp//fVRqQc0d+q7onM+N7j1KGfZ5VOLGHr5zJSIVKNpN64
	 zLV05kXDZ7QZ5RRwHNhkO1Q6PkcIMc36tYjZcLNxU9snL4Q3FYP8EGIGAHR4eA2Pzt3Hq
	 RMLqrIVmVsSQ03bloRDReeGmpPcbX7WwAJZNd5VnLkNdMVcUDUjf+KIHGFi/U2zgR2ORB
	 SqjyXuqQ/xI/JIZoPOoUGIXEiozwVqf6VNqA6QFoF0Wz9mJeSjaJUGuPfHN0IJTDivpEq
	 bQTc/uiaroZVJdbB/BtZs4h/kLHGs0MOe5wrC3SG41XiI2Ev0mKxReXO7X7SvDKD39Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijRWUFuc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8D9606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijRWUFuc
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-85d6d6d855bso1415616a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:43:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165030; cv=none;
        d=google.com; s=arc-20260327;
        b=fC0NbkOCa1gJRUnKbcOYp0Mf2101afH0NuuyDxvPlGmiFtkUpzmCHmuwq0skxpjaxp
         mZPSHsLxixQqlQADEHITbWzE9d1ZM+Mr+PJ4MuvMPXvrgts56FXJwfiL5N9Ic9yEmnwm
         6w2YNuJlpL5AjXIcerCHOs7TVmPoRFHVMsuFzhd5ovhcX6neID2mdGzLVVeJ9C6nkWT7
         q6Zmb1daVADQhzp+heFY8NXRWoXBeJPhOUjX1YkiVZzF5W8fwKTH8bg/dSRUDmkf9vMq
         ngviIQresE5oRr5YIH9+8Tc46JuUQ+WLhibpzREF4X44oyfma3SKVmu/iQFG00IfeHgC
         j/mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
        fh=WGAUSn7gsenniNaqEVcjAAaW2P0MwN1LIUpq0PnuJSk=;
        b=salLb1+/oPezgL0PdBhw2xkGrwky10Dc1HyR8S2sLy/G2msnGd/MqyPUJK8Npjr91z
         lnUXaJ3+PrUpVZwTKYxExOCh+Nuhlj1MS7ET9yXA8fGaHDc2EJAUWZjVx+kNqAEbjpmk
         eIiDEU8abzsKa3LaqhZVYZqsV9GbJglJ491521yzfhABtVlX/E04DnaVbGx/EpHR3p8Y
         9+qmW5mXy7uWPj5GdoPKfdMN+loyQG/vSnv6zqLoyhtWehy/OxceRprenF5p0999Kih5
         ZrNG/0o7bC2nMHt9dwKf7HskaE80SU5SRrg0OINE2Xu92+AoKSmqer5T+PMTeES9yi+v
         Vtkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165030; x=1796769830; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
        b=ijRWUFucF//vWtFdUlpTsSUfK8XrK6o3gEuHTlqOm4LYWiq+unqAMiOSt1H6c/0znJ
         TzYFIVTWAqRBk4+qm1+uLswaGu50UxvORMjZrJ5rgcESu7bfALgbF/FAO6nnSgPxHbX7
         hMw1pJEIh3pHgz1hbCtGbrilJ/6wSt1XE9MueI3mpjvAaTjS1eT+W8KoOa38nOravlr9
         h6p5LZA1dfjLTCLL3k71Pb6m+G5RxcRWFXWEuXFs6ShtimD1R4ci6cJ5yfXenCGSCBtF
         fN2BLeGmdlGAOK84yA+8iAlLQMUk5zHN3Sz4HLoulGvz/ZCFcP5GJoKJtZBSoxAnyAWi
         HkAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165030; x=1796769830;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HySDUJokjQ8MxWh9ebqAzhOe1vWsYOG/BoEomukakNw=;
        b=Cq4jaPg4pMhptrL2SGTStNiUp+6NWuhGjcE4nZrk1j6QuJw+J/w2Ydfn+zZir91M0K
         N3Att7RADJNIUDh+VuMD0lOeCwrZNayO9PXPHJO5Xdh2y1MLnf+2O5oN2lRvqgC1CtIK
         s4FBMutOofMTVD1DNG7oceiUAIeRA6LJdAZgbG+uzZoNSYjRGUCq8H7vy6O41cHMFq3v
         ZNH7GFP2XgRmTg12aitmHy0aCEPzlUF5n+uLaQCbaFhI6R5dCh9aWE0rlHnOxX3qGJ0W
         Q6GGqLsUyjaBR/am0ME0faWyOBJPe6O/1Cu36Aw8Ps148lzlKLENqH+O9tbZNuyh5PK6
         g1hQ==
X-Forwarded-Encrypted: i=1; AL+hErF/uXpvEX+GRqLynNh0ujJX43TTFDFISpmLg8J4G97drd1cLO3EAhZR47yiG9fOxncsCTPEK/BImDLf3s4=@vger.kernel.org
X-Gm-Message-State: APuU4Z86bGxHXVeiyoMRVyjeGE73uMXiW4SdDwsJ8WSjieBvsQi7cm3u
	uGKtmmo0oDTQmDZvdgUC3OIgyY8qKOLG0GVH6x83HplugeQyZ91vrq73+l8UWit4ly2nCsXmllC
	yV7K/NI0HFjEEnOWtNZxUhj6rK097Sow=
X-Gm-Gg: AZFdTZdtJvBMMNhvXH/HfHMtvpvF8NOGTUkP68fRsFnYBuAXYoM/jSrpv7c9uAjluMy
	33+5iEn784kSUcq6KsjjPR+WHLEhrwXwM0euBPgU4MlnbIdQsJ6ur20giTxFzfFkvooTlPQocL2
	1Elb4ldfcXyILxVhbMXRbnEI4lbPMvidwAs8gTGA2aX7JbkssnBVKNRM2R4yjqGWspGzp5qzUSI
	CVqsExRM/QE8j2YdTIvKDoJELJ0BaeWeIZMk4FZWFq6LQg3Fmvqjhw3/K7lWT8Z9bDV1z32iJjS
	1ZXZP7w9w5Xg8zxQFuXjeNKTS3Ccdqpwujw5uBjbLilTaLt0GHJ/GXqlOV2eRb1p+vuk8cfJ0r3
	HhDvC2shErxN7hhRJVX0WGLryNwuHfdhTtftMChP3CoSmlHvV1cI1IxU1jj2tIYBn9Qy4QfnD7F
	RwXrqhdDM8jV7Jss11ue0tH0BECyVGy1So/WP93G8AulvvtsWk/WZb5AqdI78=
X-Received: by 2002:a05:6808:3096:b0:567:de70:d493 with SMTP id
 5614622812f47-57a0c0955afmr60337847b6e.5.1796165030110; Tue, 01 Dec 2026
 14:43:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-gfx9-ring-max-dw-v1-1-76044838f8fb@protonmail.com>
In-Reply-To: <20261129-gfx9-ring-max-dw-v1-1-76044838f8fb@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 17:43:38 -0500
X-Gm-Features: Aa3M54rjoxKJ7buZAjDF6SW2Jauq3WKs6AjJ_g7C4gOwWvYw9NCn2qWgtPvnS8k
Message-ID: <CADnq5_PJUHJp0WEfNAjVKvVU1pVkjFExgF9Yx9S6FCzoJO_CiA@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu/gfx9: make room for the SPM VMID write in the
 compute rings
To: erenozen@protonmail.com
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Vitaly Prosyak <vitaly.prosyak@amd.com>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed and applied.  Thanks!

Alex

On Sun, Nov 29, 2026 at 2:51=E2=80=AFPM Eren =C3=96zen via B4 Relay
<devnull+erenozen.protonmail.com@kernel.org> wrote:
>
> From: Eren =C3=96zen <erenozen@protonmail.com>
>
> Commit f7053847051c ("drm/amdgpu: bring back the ring parameter for
> update_spm_vmid()") added 5 dwords for the RLC_SPM_MC_CNTL write to the
> emit_frame_size of the gfx9 compute rings, raising it from 145 to 150.
> With up to 125 IBs of 7 dwords each, a worst-case submission is now
> 150 + 125 * 7 =3D 1025 dwords, or 1280 after aligning to the 256-dword
> fetch size, but gfx_v9_0_compute_ring_init() still passes a max_dw of
> 1024. amdgpu_ring_init() therefore hits WARN_ON(max_ibs_dw > max_dw)
> once per compute ring on every GC 9.0.1 to 9.4.2 part (the ones that
> use gfx_v9_0_ring_funcs_compute): eight splats at every boot on a
> Cezanne laptop, and a panic with panic_on_warn.
>
> The rings still work, because the fallback after the WARN raises max_dw
> to 1280, so amdgpu_ring_alloc() does not reject a worst-case submission.
>
> Pass 2048 instead, as gfx_v6_0 already does for its gfx ring. The driver
> forces sched_hw_submission to a power of two, so
> roundup_pow_of_two(2048 * 4 * n) equals roundup_pow_of_two(1280 * 4 * n)
> and the ring keeps the size the fallback already gives it (16 KiB with
> the default of 2, up from 8 KiB before that commit). ring_size is again
> exactly sched_hw_submission * max_dw dwords.
>
> The other rings whose emit_frame_size that commit raised still fit in
> 1024 dwords: gfx9 gfx and sw gfx (972), gfx10 gfx/compute (969/1006)
> and gfx12.0 gfx/compute (927/986). gfx11 already counted the write.
>
> The Sashiko AI review pointed out this mismatch when that commit was
> posted.
>
> Tested on a Ryzen 7 5800H (Cezanne, GC 9.3.0): the eight WARNs are
> gone, the compute rings keep their 16 KiB size and the debugfs
> amdgpu_test_ib ring tests pass.
>
> Fixes: f7053847051c ("drm/amdgpu: bring back the ring parameter for updat=
e_spm_vmid()")
> Link: https://lore.kernel.org/all/sashiko-outbox-217433@kernel.org/
> Signed-off-by: Eren =C3=96zen <erenozen@protonmail.com>
> ---
> f7053847051c is also in the amd-drm-next-7.5-2026-11-19 pull request
> as e9ebb72a64b6, so the WARNs will reach 7.5 unless this fix goes in
> with it. Fixes: uses the amd-staging-drm-next hash; please swap it if
> you prefer the other one.
>
> While checking the frame sizes I noticed that amdgpu_ib_schedule()
> emits the wave limit twice on high-priority compute rings (set and
> restore, 20 dwords each on gfx8, gfx9 and gfx9.4.3), but their
> emit_frame_size counts it only once. This predates f7053847051c and is
> not fixed here. From reading the code (not tested): at some IB counts
> amdgpu_ring_commit() would print "writing more dwords to the ring than
> expected!", and on gfx9.4.3 a high-priority submission with 123 or more
> IBs needs 1040 dwords, padded to 1280, while max_dw is 1024 and the
> ring holds 2048, so two of them in flight could overwrite each other.
> I can send separate patches for that if you agree.
>
> I used an AI coding assistant to help analyse and draft this patch.
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v9_0.c
> index 2d8ab438c9f7..b6d9943a8c20 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
> @@ -2191,7 +2191,7 @@ static int gfx_v9_0_compute_ring_init(struct amdgpu=
_device *adev, int ring_id,
>         hw_prio =3D amdgpu_gfx_is_high_priority_compute_queue(adev, ring)=
 ?
>                         AMDGPU_RING_PRIO_2 : AMDGPU_RING_PRIO_DEFAULT;
>         /* type-2 packets are deprecated on MEC, use type-3 instead */
> -       return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq=
_type,
> +       return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq=
_type,
>                                 hw_prio, NULL);
>  }
>
>
> ---
> base-commit: da37959f4a22c6bb25a337fcc7946101c8a10f7b
> change-id: 20261129-gfx9-ring-max-dw-4e2e680b846e
>
> Best regards,
> --
> Eren =C3=96zen <erenozen@protonmail.com>
>
>
