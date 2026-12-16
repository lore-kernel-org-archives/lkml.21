Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447235;
	b=0LmO2z+fXDe4YCMzBWyaW3ucggVvS0IfhxD7b1wjZuFKN70dpY8Sl4RcbnGEckYeMSyG
	 rCiCYqIa5W9VdqTV3XcgSZ04pqTjztm0ykH28BrCjdN04SzEVVRBwXjHneH75dgwWvun5
	 QsW7wrCHo0Yy01uU1MWMGEaTxF/mxa3C811g+yGKM0ccmUTVmcNYLmZA0ViXa5+bmcIY3
	 s4NeTQYC5BS9al9QgYW4yWh18rkgwvQ4N+bGRxs5JlnNSn75nhhwRvd+5RNOzN/s6NQdF
	 8BLerK8DrRCVfOLLEfdg85ppUoNsq00EjyYKpg0Y+KleylyS12aHYfS3DDQb7nZ9fgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
	b=Y5NRKsQSeaxeoga9yvFQISK1+4ClytyanTzp3UKuqa9IdEis+tTX2NnXlsHbyFqhLxuF
	 POc1UdyrnYEHlwlDWDa4LEXMuTKleQlc8YJdWjfw3O/PFKuqh0OzcYHNfXIbcsV/khpNr
	 LNRaPHdzvesChhKoxS2/82a5B+3SMlSZV33PRARPwy03ZM0rQkK3xL6FIfFj/TX2/nV6V
	 Hqiggah0WRd3fcsFc2U6Ts/wUbLKr9bo5JF/pxN2onp159dF2SjH2LlCUCxEBLW3a+8Zb
	 MtucKmUH+wh9mL8BLqM5UCUry8GbQhQa+SGoN9v9ZkBzhHvx1KIGRHwoO0YmnjhQYSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBUPRVMx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03826606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03826606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBUPRVMx
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f09190e85fso1864535ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:53:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447234; cv=none;
        d=google.com; s=arc-20260327;
        b=ZTMytQRyUL1YPbWyV9O4Fkw0jXHmgEeZe/u4MdT8Fq2YZ/h48tL0YDA0P7OrzGI6YL
         xVtbtIrWhTylQ8AFgK4nZX5DbCuZHHweGgvdXgP/BoJKT2QHDQ5Jhfg9RDRXLwNz0iAw
         QJS2D+Y3u6+UEObgn9O/i6bHT3vewWiP0XDsJvxupLk+054xyXCX3ppmjSgHsv8q+DRX
         Y3/flzPkoFUbgKGiUZLM2Uhm+FhPDWOzC5Kx/WuwC0TJx8Y+svAiuH99FDHvCnF+C3sL
         2zJWvpipSgQCedJ7h65YJL7FN7jMRDyueIPK+maXJO5WzUgMIPwpBlql6AIzXHA88bmq
         buVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
        fh=wJa8BZtu+k1f8sXZFGqtfQvA9V9u9Pwt4DEWl2QJb+M=;
        b=ngKnUS0rh2JEMGExSZNJidq6dBYgH1aLsNjxMknUgu5a+k2wsOsQ2UVeNGD2YUdqm+
         O4DdZBu0v3+AO+MEgIjkSRl6FJO8+BfLhNXTzqzIDyKPpv2dqtNzEo9lpLvo8bnY9NxN
         G7F9PEHM9YNh0oGYB8p1aMMwaBRvYVQLQ/PGgAExoF+taqMCrr6ScFJ72m0xLRdbqFKM
         SD9GA/+PCw1lR3G230yA5O9ekfwZDVTZQRqd70rXRfPsKes6qozOe+1/j8buG1sbsouG
         z4hugdJfRSWwz6ZGmxc7Yz+DZ3kjmhXQpP0j/zHJG7FmHerqtyvhq91jVAxF179mNArC
         QyMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447234; x=1798052034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
        b=KBUPRVMxyEBCWOQmJVgBU7nRuiEhraMCjZTg9IHMVDW0wPfMHL4jf13k6L7yw0V4FU
         qn5Aw+RNNSG9IlMzIVmbDeNMklmGDXEVgiHkwI5jdD9XLfpsych6A3mF9rPRyC7Z51tc
         VulNdMJATyhu0W9Wcf9zHAWc2bY6ziSPVJXDAqamiA4YaLc6mSwgddr19JVpm0OG0Iv7
         re7fYcrHobjOeQUdECt5Q6zVolzMBn0UagU1SnehpEoKOvEabNZHot6/j7r/h9bfSVDl
         z05rPMxgltKS+9pbmD/fApBHUyYlaSuuY+cMQotb0aDoelM6HjTtHXpRWmk8/VJ/DxcQ
         //CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447234; x=1798052034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
        b=I+gEWIpKAcOwXniRdJ8UXr6EWWZdiQ1BgZIMsiITzJKzenlYRrhzPwoc0KPb2pScdh
         oNRQ8+bO9OcscByMy8Jb20Z2GWIUr/C1qtGeGUvzKG8H69FQFWxei1puG3ti2vUEZ4xd
         j5eAKIh2NzzTXmSuw+2WSGUWUfMZjHeicCxZRUjKoLIT321J9qcYr0CtYFdUCyEAK8E9
         t3/uFjzMbFSKT4DsrgCnUX3AmItmDDMeWfo5HxBq7anp7Nc8HZeZ4TVFraGlAxJO7Gck
         QMT/k8Oy1kdkSgnOAjSZVFGJVNyyPj3jyUOyz99LoEdUrXa/C7+8fk4/wrvDirxRSLn1
         eyeA==
X-Forwarded-Encrypted: i=1; AL+hErHwaN/JEd2KnUI3CkH+fu7R8+BRShV7B7CoQir2i0ETJS1CypQOkCISYQN5nIeIUKdbzmwMpELpnFtS6/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uESWlNoyTEABtHGPrl7sFxbAQm1xL5SgzoqW56iSR4H14jsi7Jx
	NqRZ149Nj9UDdP2sTixLBa+whYYXeLAm6ZXj0X4IQ71s5a2V1h6iLdetaslMShoG8q1Sa1YMQY/
	hJZR3B2zv58Dcx2smHwVmGYYGrVYzw+I=
X-Gm-Gg: AZFdTZeBcVZMgCMYpR+fYxM9JM61bBv8VsQ2m964OFso9SsXlzSmmuj0V8KeJgIb7aA
	nzMxmkQ+VUrVMEBNMQYvUqbcAbiohgewn0ECoScyZq5OJ8J7JVp3uiMHMv3Jyf4B6QT+9QyecEz
	nVw3gfzpDN0W5ivqZY9DS6s++0c/SXx7m9dcBqSZWY08pXrslSmZHFziKuMq5c+rHKXviJ95Rvr
	wEGBB+f1f0SyAoWBv6HCze5zBpQaoqLDGXKeppPLGCEFnpiufvFRnBy/RHkefdzYQDIlv+ceOQC
	1yV6PuJMEhWBMOmHGNxXkjTIUMBNyF6Uek6Ss0RBFTX3Dhjz5HLsdN7fxX5VuMH0oXA6ckgl7zV
	+mFque0j+OsK2xalpWsI/JaADO2UGxZ0Avg0JbB09BkNG0MiiESWqp4s6ZT/pSeVjkP6ilHgE8H
	r8bgrnofgeAGHhqr4=
X-Received: by 2002:a17:902:ec86:b0:2ef:c13f:5e78 with SMTP id
 d9443c01a7336-2f51f32f0aemr53794885ad.4.1797447234336; Wed, 16 Dec 2026
 10:53:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
 <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com> <CACSVV03WotXsHoFieX2+D1r1D0G78ZZDL0o2kPgqDA7_QbAwsA@mail.gmail.com>
In-Reply-To: <CACSVV03WotXsHoFieX2+D1r1D0G78ZZDL0o2kPgqDA7_QbAwsA@mail.gmail.com>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 13:53:42 -0500
X-Gm-Features: Aa3M54pNrf2uFf-TuGvWgck7cA_jdR7F6kEb-Szxx0DLGNIyr5S5nkNE0soQYuI
Message-ID: <CACu1E7F2ALMU99THg_Z77jSibLXgf9tcg=RPJFH8tRHFHyWrfQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
To: rob.clark@oss.qualcomm.com
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>, 
	Akhil P Oommen <akhilpo@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Marijn Suijten <marijn.suijten@somainline.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:20=E2=80=AFPM Rob Clark <rob.clark@oss.qualcomm.c=
om> wrote:
>
> On Wed, Dec 16, 2026 at 9:57=E2=80=AFAM Connor Abbott <cwabbott0@gmail.co=
m> wrote:
> >
> > We can't fix the existing MSM_PARAM_GMEM_BASE since old userspace
> > accidentally relies on us returning the wrong value on some a7xx GPUs.
> > Instead we have to create a new parameter and migrate everything over t=
o
> > it. However we can fix MSM_PARAM_GMEM_BASE to use the single source of
> > truth for GPUs where Mesa doesn't rely on it being broken.
> >
> > Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> > ---
> >  drivers/gpu/drm/msm/adreno/adreno_gpu.c | 15 +++++++++++++--
> >  include/uapi/drm/msm_drm.h              |  1 +
> >  2 files changed, 14 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/=
msm/adreno/adreno_gpu.c
> > index 2c0f4d4dad91..9e31cb88f2b9 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > @@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct =
msm_context *ctx,
> >                 *value =3D adreno_gpu->gmem;
> >                 return 0;
> >         case MSM_PARAM_GMEM_BASE:
> > +               /*
> > +                * This is wrong! However it is kept for backwards
> > +                * compatibility with (broken) old userspace. Older Mes=
a relies
> > +                * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but =
the
> > +                * actual value is non-zero for some A7xx. It still rel=
ies on
> > +                * it being correct up on A6XX_GEN1 through A6XX_GEN2, =
so still
> > +                * return the correct value there.
> > +                */
> >                 if (adreno_gpu->info->family >=3D ADRENO_8XX_GEN1)
> > -                       *value =3D SZ_64M;
> > +                       *value =3D adreno_gpu->gmem_base;
> >                 else if (adreno_gpu->info->family >=3D ADRENO_6XX_GEN3)
> >                         *value =3D 0;
> >                 else
> > -                       *value =3D 0x100000;
> > +                       *value =3D adreno_gpu->gmem_base;
> > +               return 0;
> > +       case MSM_PARAM_GMEM_BASE_V2:
> > +               *value =3D adreno_gpu->gmem_base;
> >                 return 0;
> >         case MSM_PARAM_CHIP_ID:
> >                 *value =3D adreno_gpu->chip_id;
> > diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
> > index 3d363f12f66a..d48db0f5085b 100644
> > --- a/include/uapi/drm/msm_drm.h
> > +++ b/include/uapi/drm/msm_drm.h
> > @@ -118,6 +118,7 @@ struct drm_msm_timespec {
> >   */
> >  #define MSM_PARAM_EN_VM_BIND 0x16  /* WO, once */
> >  #define MSM_PARAM_AQE       0x17  /* RO */
> > +#define MSM_PARAM_GMEM_BASE_V2 0x18 /* RO */
>
> So, the primary important thing for uabi is the abi part.. meaning it
> isn't unpossible to rename things (with or without backwards compat
> #define) if that makes things clearer.  Like SAMPLER_BASE vs UCHE_BASE
> or something along those lines.
>
> BR,
> -R

Hmm, we already made it return the correct value on A8xx (where it was
safe to change it) so I don't think we could call it SAMPLER_BASE
anymore. Maybe UCHE_BASE_LEGACY?

Connor

>
> >
> >  /* For backwards compat.  The original support for preemption was base=
d on
> >   * a single ring per priority level so # of priority levels equals the=
 #
> >
> > --
> > 2.55.0
> >
