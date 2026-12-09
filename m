Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796853391;
	b=E0dt3T9bEpWo37An5wv2+iRSGgffOVNqSm4FwKmobwUuP3PSXAVPy3gGfjmV4yeKQrXU
	 Dx+/i4wABjF/pP3l24PiPygyIT4YnzVWfRwpqDlGG1rkjdR7blVxkULAl1WPDTqgOc+Xe
	 /Y5q4T9x3m+itSeMgXouzxtGi/bl/a5bZus9MJ6aZWMU/nlgqPveVQzZJAaGcsAeba9Wg
	 x59E9TudcQR9oL2dOXKlkSZA6AU/KeNnVhBfSgqThff0RPMDn/bCRxoTFQ9Aq7EVwdgWX
	 e5mv9E95KDA12i1aR1oXa9/7vrL7x1Er1/Fdu++GjMDhw+V090vsErYMk5m6PI7On5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
	b=n+Tb4GZL2TplD9CVrQ1tRvgE0FUAXaLQrGi7ucPiPqzutz+DitFzcrhGDZR66Cw+8KIx
	 CGsswaruITb7m2t6UrLAy/TZukZIRlS5lOcHUPOYLeF9LSfO+bN+a1LYPQe2mQchTG5+e
	 LCfq7a1UWb3HpykwtXDxitONk38iEETShAY6vbkjmZEyXIkaITyNIYRJt2EbFTgtyBF7E
	 4QyloRs9BiwcVg9zUNkgmtAxnm0xLOrnq++9aN7iImSjZC+M3EiJyDxKjbDf1wPXzEshX
	 0G5vduiRKqxrfL3Aqk3GtMmmohWFaZbrQc3t0pOSp6L2vLr0XyONu9Xno60Q0rMSg/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNCrX5vh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D172606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D172606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNCrX5vh
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6dd8e918218so67636eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796853390; cv=none;
        d=google.com; s=arc-20260327;
        b=PcdeKUlMPSUwKaFeE6UgD1ulhE7K/P+FxqJEsIwJuVTKj1ORtUDBY/sBay/LBUYpLQ
         s13m0dfG8kQDL2DYYR2fCqq2FrRSmqb0kABAE7TUzMDuHYxQyFmcuY0PFT7pY9MiWoYZ
         bHuLy7TYrjjBcmOQNhnAIKsgrBZNrqPi3MST0P62/S9ksBh8HCSM5vupyVeFQLCE9mVf
         TYRfOQeLgcL0uGiSSXxGvNoUAuagPidM62c9DhleyxrV0OIN0v0qwYABSo9pWlgEVrxv
         LNDIoTWFqL5VqshStR5KUOWTDf+dyykGlChwUtvPlVACQqxsdW3pXwPWWWQPqnWhCyEI
         DPew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
        fh=PHmU769AWfRLhNBwC87lDmEUSdWiEa1xKwBkB2IedfA=;
        b=Jxv+Uc5FO116Shc9y5CRQJ2Tb0KQuqyBO6sB4zMIy7mzhX2yZSvjWwDXLuDAVULF0T
         aZ81dIxsUIhZJbpkkIfj4s3BZO6z25jSTB9l8PLkh9F2j+mjJrWft9DjosEagPm3tRew
         GRgRwcY+BN0ywKsff1LnMH0Oo6ejYa0j7Th0/YhaXNN+2Q9ZMBSWCfvIaOjSGn6LUg63
         y4x9p3kRaJy+bNbBd7ZdjRW9d2s8QJTpyTH0IZguVR+XqPg0tgcZUn7oh4ls9095a/I3
         MMlWMvVD+rlHst1ZVQdUZAQwiJFtVNfdeQgN0WXsLOZNg/BoAQkyvMaMMR8MD4mlyHTg
         gKeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853390; x=1797458190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
        b=GNCrX5vh/+vpXQ3K19e2WwXabs7WuGX7yOhQvoF/bej8fDpz41sxGSClvUSccCHhRi
         uKt/HZ608Hk5v8HFhiVqUmkg3/ZK0M15bKqk+5sZFBSDx7F+91pHSK6AHiACbWlGKiie
         huPPL5IDTI4FaPN6jmQQ45qga/fjo2eSI3vOvHXQfFym9E6naIXMSwMy37AwarT80wFa
         GZjyaZvIi3n0dzN5eq6RJGv44QUH5R0SZ87XdfYha1lLRhionEHJULaghq/VBG8N4X5i
         iYJfznU8HMurKcd4bdi+SS3LuinZ34ef+ZRs1NGg4XZG9lEOLhy4SkBUSArxWgoaMwih
         NX2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853390; x=1797458190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
        b=J7HisVkZjDJQT0NsQv526UnS7LX2uy7acMFIEIiuP+BEOvw7OvmsKN/F9U0Im3OmJh
         /DuozEUAvUromlYZ3HKhuQGgxpAcU5IhJGgl9THaQHaexJAQmQBr08EfgfKSe8NrPhlu
         Ts4+QUrEBTV4xdD1YdR9TUp+sAAdaSGs5GFh5iNHgL8lAdEiUiwlSdG3xgYOaDgtZ1Df
         u9vNKlZtTxUySb29jlbKUuem5WkJhdBDaZwoxo4sGOcssdsPRxX6v3cHl1RMDbxc6/8w
         BhRMUBNOL+axU6sWS0fJRbSPYw8God9oxPlNRwNDCfjdze89IZbaKogOqm8LdEMfb/Rs
         9stQ==
X-Forwarded-Encrypted: i=1; AL+hErESVauJzYxpKcIKzoIuUq/6lFaaTG45uIo/pFA7FbwchN8wTc2zbRRG8m2nIalsKR+TjwffIMFqgE/I8lU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+19vJtoCRSCEriAfeo7COWOucvwS8Gt+tBKQQQaQSX0gP4+Jfl
	KLfjdSlmKvXH4UZcM21P9OzBvdN7TUhYCi7e6D0r/avYculoU8aYuqg0NKiKaxFAQlzRveDanrd
	hZETBNQkspZ6bhgNOOJk55YhEJwrIJyw=
X-Gm-Gg: AZFdTZdq6QDnKfxw4f6NHiGZsGdPBQrE8HHnFsy31wkb8t/pTKLwAovSnXX0DKCVYQV
	DaosSTlaMc2vx+mG4gds27TIDNRMW9fSgKJM0Bx47N+nqFBc737hEnSNSsGL9Wt0/PpLbFxGn6c
	37pkib50SSwlmDXPlc021exCKOzVsuLzVVH0QhpHmcOF6nRMqC3wynQ+HmLbKGQ6/6RbjdEPqwQ
	3RkXr1tOtRz5u4UQvV/1FwSuaWHRGsQbpdTl4xUMFMSvuVSkCsMlgRd8wX5aruk5huGnFtL/sGE
	mKUtB+1ao/6Ai9a2+K07+4xD1hVt4edcUtq+Mp1dqnTBYyAGUNyQJVK6zv9wSrIn9RIUqA4bqxv
	DywyslbSYF/Zf/iWv/X8pfwyPHZO4Ra8u1WbCzYtcHw5jVN7SAthZz0c075rKU4e6jOB3K7dQSl
	B736ISC/rH3TBt37mo/IjuZhLgCO9dKQfeNUh4VPWfF+VWmsfP3ANdINIHQ6g=
X-Received: by 2002:a05:6820:3399:10b0:71c:279f:c8b7 with SMTP id
 006d021491bc7-71c30a1e115mr2444561eaf.0.1796853389914; Wed, 09 Dec 2026
 13:56:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-amdgpu-gart-v2-1-cc05c81ee75c@gmail.com>
In-Reply-To: <20261209-amdgpu-gart-v2-1-cc05c81ee75c@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 16:56:18 -0500
X-Gm-Features: Aa3M54qv6dVy8g14Vd-t9aRtss7eqbJhTmvlJT1vSALL5gPsf64P208VaTCJIbA
Message-ID: <CADnq5_ODSOyaKJ_DNADpWx0Csv+A=yL_O5dVn7-C0hN1GgCg4Q@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: Unreserve the GART BO before freeing it on
 bind failure
To: shyckless@gmail.com
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, simona@ffwll.ch, 
	Felix.Kuehling@amd.com, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	airlied@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied.  Thanks!

On Wed, Dec 9, 2026 at 10:31=E2=80=AFAM Suyuan Wang via B4 Relay
<devnull+shyckless.gmail.com@kernel.org> wrote:
>
> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> When amdgpu_ttm_alloc_gart() fails in amdgpu_gart_table_ram_alloc(),
> the code calls amdgpu_gart_table_ram_free() while the BO is still
> reserved:
>
>         ret =3D amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
>         if (ret)
>                 amdgpu_gart_table_ram_free(adev);
>         amdgpu_bo_unreserve(bo);
>
>         return 0;
>
> amdgpu_gart_table_ram_free() reserves the same BO again, so it waits
> for a reservation that the current task already holds. If the wait is
> interrupted and the cleanup returns, amdgpu_gart_table_ram_alloc()
> still returns success although adev->gart.bo has been cleared, and
> gmc_v9_0_sw_init() goes on without the GART table.
>
> Unreserve the BO before calling amdgpu_gart_table_ram_free(), and return
> the error from amdgpu_ttm_alloc_gart() instead of reporting success.
>
> Found with a static analysis tool and checked by hand.
>
> Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU"=
)
> Cc: stable@vger.kernel.org
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Changes in v2:
> - Return ret at the end instead of a separate return in the error
>   branch, and add Christian's Reviewed-by (Christian).
>
> v1: https://lore.kernel.org/all/20261209-amdgpu-gart-v1-1-873601df54d7@gm=
ail.com/
>
> Compile tested on x86_64 (W=3D1, no new warnings). This path is only
> used when gmc_v9_0 puts the GART table in system memory
> (adev->gmc.real_vram_size =3D=3D 0), and I don't have such a system to te=
st
> it.
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_gart.c
> index c4c21dbbbdbf..614c112062e8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> @@ -200,11 +200,11 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_devic=
e *adev)
>         adev->gart.ptr =3D page_to_virt(p);
>         /* Make GART table accessible in VMID0 */
>         ret =3D amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
> +       amdgpu_bo_unreserve(bo);
>         if (ret)
>                 amdgpu_gart_table_ram_free(adev);
> -       amdgpu_bo_unreserve(bo);
>
> -       return 0;
> +       return ret;
>
>  error_resv:
>         amdgpu_bo_unreserve(bo);
>
>
>
>
