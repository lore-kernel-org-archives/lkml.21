Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796333988;
	b=RArpnziETUm6DDeaRCyBtvU5qUywoOY6Z+D1fipErXcUq9q1KpktEg2y66G5GTqknJNy
	 BU5byd38Pzjh3bzrmBOHkNJ8R7XteDultHd5xhCyhbgEFcCWDrbMl2Qb2t0D9EHhrwn9Z
	 s7vo2Nd3YIZJ5Pq284fuyc9FrnQHWWuSm7HCq1scsF7JIvTxCLic7NsOz6GYOOsnwqLx3
	 +KbAMLwKRMPRsY2riSdk7eONgi9e3QSZJaDGp6tT23BlTl4SH/M12B4h5DAZXu+ofIPWW
	 SRTCD+6hblcKxgobu+C1P+q37YUxQqyJBW1C3DZeLtJ69dI1ed/kvRIFoJv0n7d3J2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HrUiqkZEb+SxjnLX8ZSaOB6bfSpou6Em/c/7i5hVCLU=;
	b=mnqfDl1Uh38fyjD7WGUECmRV7ol2vfQaoMgcEr2P+BPPDv4M56Re5Ov/XgtMUb6fL4A5
	 MFpVkJ2qCVwKI4dVVSXb2X9vYOSPCJOVUuNGt1o2oebQDPW+/PiQbziVKclmPubw6XgHI
	 QuA1egDtDmElc6MWKlc0b6ZYWIwhUNT1GsmiRQQd29yi7HqxGc1hjPWRC4/U++St4k9kG
	 zTRzWieO6eArUd558bqNnoijpWUC6tzTfXIzdsBwi4STS2VYFA6GfZsaKEgcAyTjM25Ym
	 mKidcKgV2OYgD29iUWw8LEgYaMOvvv0Mu8Ys+/4xog5n2j0NTevNhBPoPhZcy+QsQGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mt9czhT5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844D1606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mt9czhT5
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-7f4dda21facso35837a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:39:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796333987; cv=none;
        d=google.com; s=arc-20260327;
        b=qW+6TNAUYPEnt40c25mWgqG1MayrlRmqWep7I+PFQSeDbFw7C99soDx6u7gU0a9ng3
         2up+ZRY3LJuURjiVcW/xuM4MmslTTPuBbqJdL7u34LrHC8zbdOOss2oWELzgq7kdB4KV
         aRiCrXzni1i9JUJkHDJleICfLUP/XyLmsvFAIenM6AoU3wJS/egdcSIxlbB6VfEHFAn5
         uIhzbN6slBChb/iAxhcCv9GNjAUWT0ABuVvHxNJa7ixHnSqmzliPVmnQP5o5AF43aThu
         5sduV/SNgSTg4y1UGliHYF8OaJL5dGFSOIuAgmBpErbBVgWVlQcVJ/Tv0Ks+cFZKDqNL
         bB8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HrUiqkZEb+SxjnLX8ZSaOB6bfSpou6Em/c/7i5hVCLU=;
        fh=ZT3FAjMmWhuFi7q5dHJDAxBobKs3RKh1g/gNyeQdHPE=;
        b=WOwbaorewR+H0aJvnticATXhsLiQz2y17lELPdqooJzO9aCQd4LnSeheQrjl2mnZn2
         vs3aSz9Ze3RoJFbmH0DrPvjzGJjtK16hJPMCuOtwhwvSsOOeEKxnX4hgOiqwH7JEnHOi
         c4//aKpumQWD9psPcAkbt0zm+DAWrVwZRnGIVUHjyxswUq/jyC0SCi7tu1+lbgHYHW3F
         dmJE7fLB9ib9h//qv5xDm8qFX9hD2++uF80u7vbcDBVFSHlMTXNg2igetp8qJVvwswfQ
         7mtD02hDbqDYQ7at6SDArnUF0teJVC+p9EYv5izvGI0Wu6aYht5xH4QGo2cgZbIr1r7/
         25ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796333987; x=1796938787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HrUiqkZEb+SxjnLX8ZSaOB6bfSpou6Em/c/7i5hVCLU=;
        b=Mt9czhT5IOGLyyljyF1Dpr+IYvVkwlEvwHFIzfmfGNg/VfRUHMtkDfNfwzSl32abxb
         hls4svKKWFny4ev3CKjAuAW4MbnKelvDW0cPjH5TjUh+EYZH+WyJBnMrFNbYulhq87KH
         ZCLhFKEg7xIBY4WvxjjRBYCALfFe14QXm3Z320jnxYCSoO8Qab1gyr87ZUBaj0NR4H3F
         3aLe48HKfYqzy+HoXFI01sUPpIYOdZJw/yZfnHB5egfE5zQolC92yntiBDvmYJpKg1e3
         0/AdbV8lJBNgVhRugWv8oaWbVL0SdJpLNyh0l0tNvOvnzeNnL4FVPvc+1f9rjBwBg6tm
         OOVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796333987; x=1796938787;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HrUiqkZEb+SxjnLX8ZSaOB6bfSpou6Em/c/7i5hVCLU=;
        b=10YKgTveUnpKJarlaY5fiaeKgLyPU08CMQ5id1RmmqTNfi746sDKGBcrjE99hTLlsO
         g208u9AFlqlbBSb+M2NJcnxCkTOUbCAz8P3BC5lFetWL/kHeY9BdGODzj8XXxuqHYTWa
         Mt0NlmKRq23rtyTi5GYa3PIeSm1qYHoqw8Pv2XGu+wdaayuLU4Nv1bu/MoXxmoFiB6H1
         J4ZekLdhhCXcxm83mBS90pPV2XSVcp29ZoRGhtI2g0WH4nSnFQ8PltkDGxIaqx+TvY9a
         l0F1q2UedUfLgr52gk9yhB5U7qb4jmU6F3EXdzrUnj5brfG878ZCupuXkA3t90ovLphK
         WUJQ==
X-Forwarded-Encrypted: i=1; AL+hErFGZsA9EfZszZYSIWP+Fd5+fERT6aOrBm5CzuOCTTxhAj/hqVDZo6eSJjFjBg6PkBQhdebzRV4nVv+aheA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ApJDPLRXSj0fU1Kwe1C84Ear1oitJ9PntLrKKjvHTghO6SST4
	1mbEzVn935VpFqHoobrCyr2MgqDnZT6GfaZKY8c32Rjs3ujeaNm0txIp6cu6juqzDhMx98xmyuC
	7t2Busw26GENSSTMcSjtRHpqZx0740cE=
X-Gm-Gg: AZFdTZfdkbb+NJYN1ei4WaVS7uM7vjyNfSxTVZJGQ3mrb/KOJHaRNpBlld0W01yNcsf
	pMKPa0P6DAt2/0ZAog8oTPZttuUbDte4Z3ycdPwbgxhiHLQ/29+Jta8AaO0wHhNvMDXzwI2woYt
	FslFmtVCaEZ1DIJOMioRh0ehSpl6FR1bP1ry3CWOc8K8ob9/4MGdG2HlTOfmguXtbXL0e1kZ2G6
	+eVtKgfyMDT+za9amj7aKSE6ryVpyGj0jIgL59Hf1ZDYKHdbsyL7fMyr/mhg0sAc67EaMuan5JD
	gDcJLCjzmzVGCRNTrga3ZPqTWLKdtWLP1iM9vXNHG39pYnD0nHsK+/WzRwhMlzCkBHBGUGwL8Ez
	5OW6P8CWqkPc+2JXy0og8UDDTruR8hzi8IsYo7/pVubrwAZRAqaJhGoNLcnXoyjmFR5zI+rPiqY
	jlG1GbF9luZsg2uIUKB5eTNOXIBKuwMz4d/MDSQsycRxZeuRVOVPOw6NLbN6g=
X-Received: by 2002:a05:6820:5291:b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71be2d0c596mr2965081eaf.2.1796333987377; Thu, 03 Dec 2026
 13:39:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202212247.2174902-1-julianbraha@gmail.com>
In-Reply-To: <20261202212247.2174902-1-julianbraha@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 3 Dec 2026 16:39:36 -0500
X-Gm-Features: Aa3M54pNhhXNLgwbbaDsh1x2rInHcnIoPcyZtpxv5-A_FFic-te4J6Q--PuZ2Ho
Message-ID: <CADnq5_MRZJAtgp8Uh+2oQBXP+jYvQbDy+O3gvvACokz5NmZGXg@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: cleanup dead dimgrey_cavefish_reg_init.c
To: Julian Braha <julianbraha@gmail.com>
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com, 
	simona@ffwll.ch, linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed and applied.  Thanks!

Alex

On Wed, Dec 2, 2026 at 4:23=E2=80=AFPM Julian Braha <julianbraha@gmail.com>=
 wrote:
>
> Commit 0d055f09e121 ("drm/amdgpu: drop navi reg init functions") removed
> several other navi register init files, but seems to have accidentally
> missed this file:
>     drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
>
> It is not referenced in any Makefiles and not included by any other
> C source files, making it dead code. Let's remove it.
>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  .../amd/amdgpu/dimgrey_cavefish_reg_init.c    | 54 -------------------
>  1 file changed, 54 deletions(-)
>  delete mode 100644 drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.=
c
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c b/dri=
vers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
> deleted file mode 100644
> index e9f177e9e3cf..000000000000
> --- a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
> +++ /dev/null
> @@ -1,54 +0,0 @@
> -/*
> - * Copyright 2020 Advanced Micro Devices, Inc.
> - *
> - * Permission is hereby granted, free of charge, to any person obtaining=
 a
> - * copy of this software and associated documentation files (the "Softwa=
re"),
> - * to deal in the Software without restriction, including without limita=
tion
> - * the rights to use, copy, modify, merge, publish, distribute, sublicen=
se,
> - * and/or sell copies of the Software, and to permit persons to whom the
> - * Software is furnished to do so, subject to the following conditions:
> - *
> - * The above copyright notice and this permission notice shall be includ=
ed in
> - * all copies or substantial portions of the Software.
> - *
> - * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRE=
SS OR
> - * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILI=
TY,
> - * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SH=
ALL
> - * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES=
 OR
> - * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> - * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
> - * OTHER DEALINGS IN THE SOFTWARE.
> - *
> - */
> -#include "amdgpu.h"
> -#include "nv.h"
> -
> -#include "soc15_common.h"
> -#include "soc15_hw_ip.h"
> -#include "dimgrey_cavefish_ip_offset.h"
> -
> -int dimgrey_cavefish_reg_base_init(struct amdgpu_device *adev)
> -{
> -       /* HW has more IP blocks,  only initialize the block needed by dr=
iver */
> -       uint32_t i;
> -       for (i =3D 0 ; i < MAX_INSTANCE ; ++i) {
> -               adev->reg_offset[GC_HWIP][i] =3D (uint32_t *)(&(GC_BASE.i=
nstance[i]));
> -               adev->reg_offset[HDP_HWIP][i] =3D (uint32_t *)(&(HDP_BASE=
.instance[i]));
> -               adev->reg_offset[MMHUB_HWIP][i] =3D (uint32_t *)(&(MMHUB_=
BASE.instance[i]));
> -               adev->reg_offset[ATHUB_HWIP][i] =3D (uint32_t *)(&(ATHUB_=
BASE.instance[i]));
> -               adev->reg_offset[NBIO_HWIP][i] =3D (uint32_t *)(&(NBIO_BA=
SE.instance[i]));
> -               adev->reg_offset[MP0_HWIP][i] =3D (uint32_t *)(&(MP0_BASE=
.instance[i]));
> -               adev->reg_offset[MP1_HWIP][i] =3D (uint32_t *)(&(MP1_BASE=
.instance[i]));
> -               adev->reg_offset[VCN_HWIP][i] =3D (uint32_t *)(&(VCN0_BAS=
E.instance[i]));
> -               adev->reg_offset[DF_HWIP][i] =3D (uint32_t *)(&(DF_BASE.i=
nstance[i]));
> -               adev->reg_offset[DCE_HWIP][i] =3D (uint32_t *)(&(DCN_BASE=
.instance[i]));
> -               adev->reg_offset[OSSSYS_HWIP][i] =3D (uint32_t *)(&(OSSSY=
S_BASE.instance[i]));
> -               adev->reg_offset[SDMA0_HWIP][i] =3D (uint32_t *)(&(GC_BAS=
E.instance[i]));
> -               adev->reg_offset[SDMA1_HWIP][i] =3D (uint32_t *)(&(GC_BAS=
E.instance[i]));
> -               adev->reg_offset[SDMA2_HWIP][i] =3D (uint32_t *)(&(GC_BAS=
E.instance[i]));
> -               adev->reg_offset[SDMA3_HWIP][i] =3D (uint32_t *)(&(GC_BAS=
E.instance[i]));
> -               adev->reg_offset[SMUIO_HWIP][i] =3D (uint32_t *)(&(SMUIO_=
BASE.instance[i]));
> -               adev->reg_offset[THM_HWIP][i] =3D (uint32_t *)(&(THM_BASE=
.instance[i]));
> -       }
> -       return 0;
> -}
> --
> 2.56.0
>
