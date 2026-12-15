Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358054;
	b=IC18YwBrZMv2xCkfOOlT6wH3LzOv15A03OEFURoA0Ap7+LofKqpyKA4nVaEHZrowJBve
	 6RyEm+qemMVyO3/lP94mc8oRcM+inVc/MuT4zw9Wy6iVwALIwJPddMnCNJ1i9LPXZ+Dte
	 7JoSD8N1KlORcDyQZn1bsRT9k7SYrz4IdM/rksXY4ceP5t6++FXI+C3F5VjFLiP3WmJ0A
	 IYF8GGGI4buaSFOSvZY7sEY/SeLT19HLI6DIaORXsptUXMrzQS+LCe7/SYG27zSeGeMRp
	 TYX44uNyJf2UakXTw0VPzvbZYf91/USMJudk29KmkYSQXQaxBuU0sLeAkIxmfWwJbcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
	b=nQVqY1Qvis1vso7IEIOgfeK8Pb7wjAQ+hm8sG/JLCOaW1MW15u0xuKwQNCcT/Xorklal
	 5M+XEVccQLJoweyxIEr6EZGLF5heuq0uPvzFAlHWovIL0Gi8ZV6+S5amudKkCScEsr6Yx
	 1zoITw/28yEsC4hWcMEVuGnCYogapqT3Vki0ZacVS+mEjwJ+5Bm1Dfs+iDFTaf6RVYEQE
	 f+KJUh7HV996ZLAsA672aQ8XTHriK3ocJk23K9IRiiMcl3lp/XsN4jpBgC/nwGewIYSA6
	 2d7KDATg0eaIC87U5k5MtBXb7wQNO43xRda/vG5V7RNPUadI64WtmJhetTOsZErKU+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZbpF4ZE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8450D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8450D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZbpF4ZE
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3974c774fso875192e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:07:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358053; cv=none;
        d=google.com; s=arc-20260327;
        b=MDfbXJuDStT43v3bbG8CjanQOkgRSjvXuRNiFkmZMx08OlKsKPgzbbCxVzuYGsUvE1
         7pymEBQu7kepE3eEjCbM08aY5cKarSapLBdd9cX1reIH67gG4PKNS9dvkR5jPSK1rpec
         m95hw+KwXCIcuvWkeDnkD9oLcxYoO/5V6Uw4nnvDSlbwI1co90DoqHCz2KQN6YBI+o5o
         efxHs7oszg7lDj+SjQAiwq4pKuygZ/+hZpKRInllwGf7V0LEfYxbLbsHTa+tzdZqRbtX
         ofxpUNWXOwydcayL35oeIDlOYAwT0MCfAH3EDYwzcJTzkPcEqy4E4aswLXH3JdzJRYep
         1gfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
        fh=KHBolpdiX6Z1ioiMlOH2fThxlCw4dFDCp9Foxpctzmk=;
        b=iiD72iRGgWeyQVtoubschhhDrn0L6VX8IlmrIWyVzSddKtmvgsJEDJcm3piwLAB+JO
         ELN25IWfgrrOLWmOvco6OegB4mVHnC5ipPT3Hy6ydsBDouiYk2dRd4OIPjAeT0zqSLpY
         qmc63+XRLWO8cKIF1YVEMcA2tzc/whJHe/8+so4WnTKq+sbmLSeBn5+oc6WklBeO3kPW
         V9mV2IEubGagXYxEHf9XtsbvZthrN1GPeL67JhX5+hcCtI4P/aX3pkMnSaWBoGiIQAxN
         77s6uhXA86PvFpbndMJ6eqj8yT7yIfmNWwPqw0HrsXEqpS63WRgjnXQ4RFbs1Fobvd81
         Opqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358053; x=1797962853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
        b=vZbpF4ZEfNePJC6EPpte8R501a63CNwaIzoGbMi/ztzMIEt2RylAJTkouLH5NWWyQq
         WL6t7acLGzBWzsYSFKtpUYSEjVPYNfnAIzU4k3wh0FqcXM7pVGiPv9MOjYkGJyaAEj7c
         qldFvx9cGxHhbkEL5HXDSRiIcx3SRovIA9SpkH2sCMOueGSAR+KT2YPIfaHwLqSHS80M
         W19lbAeFO5uxs0S41X5+v2MARG75KUytr5gDiJSoMjsz9JcBOqb1eqCdqdyex0ccX5+C
         jMhnR2iZ9KW92nWS1soOly8cCm/YbTj+BwNZtjHaFSuWpVJagfbn4Qitz2ZGajZ3dLpC
         LHuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358053; x=1797962853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
        b=IV05FFerUk83l3Xq09nwndlu3FV8PCE+sQmfCRP5LsP6dzYq2qrFfpSeha2Kaizs54
         9YApXZlaD/5TpcPBqFn3h2jK2/WyzzENOSTd3o6/QNacSeyg3oHvsYei15RrevtEQ1tS
         FBcu3PagmQri5OnoOja82cDBNYTkYdHVKl3aigqAUvB6QHOr+pngre1fVtpthRfFmMnn
         GFA5zuR8BG0DyTfbKiLW/9mPdEfMNYeJNJx6ATSO5nWTWjq4O7BJJvhwQCOoifcSXqFe
         jUURIl7ZfRODvcyjY9pdhW63fAAFaj7yfyA+AZ3/lMzXTm69rbZQI0xZURxLdg/R7T2p
         EEDg==
X-Forwarded-Encrypted: i=1; AL+hErGiYkL51PKYO+017H55FX0jom87rjTlHLzBzmGXMNvpGe9N7PtvJEjBEZRaUNI+xfR3NtSgBlPZ9bptLzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP2QC/VPHrNh3+1odwakdiMqfZ/kgtG0gxgHQbExJ4rcyvfn8W
	S82dgeEW8F/iPFA8RkmD+945rVdMBaKPU3StFKVH63cM5oUKfctl+A0IZbjmju+Yb6tD2IT+ung
	BSDeHFZmVKvEjjEXkLJF0Abv8URnzKyk=
X-Gm-Gg: AZFdTZe5nqqDBJwh+bjUmDMHDvtZFqlHQulnytir6xC5MXdGH+xk2P1r9zwL7tx8mfD
	arV2covW944+8qs2pyg4FIEdsPQYa1884Gx60idE+rZikzH4wD5zQT3pEUE+YITa8jhdnvcd7VM
	BFeqmjq9/FvSK0c6nz70mDYs3+Yy6jPieZ6jDjLEOb2eLD16L5pqPOKqr/X5qcjbVOMHzW36ZGK
	qzgtyystadO469NUXzoeeyNpM1aJfM8NNFs7BRxYw0TyqsoZ7U0CpSde9mPo7hBN44+XJozIBUz
	69ox/zHaCPQFMZklbflTgu1pqqbp86NNDbW4HR/96SyizPkvgIVoyo360/W8tAD6TfLLJSn8hpC
	J+EBBpo6Kf70gi3aKTh920hy1Qn9e8w4BC7Y2fdrVIEdayZhnBcuTI/hxprgttuvEzb3uPWd8xe
	xg0fMRVo5wk9tUjIGSFn0+PQXpTklo2a4mfS+9Axa6drrMxv2T4lw1xPxacYkbRf9UceqwXr8oN
	LgaW4Vo5RPVOBJu5FF1lBSxEryIAxaDOA==
X-Received: by 2002:a05:6512:32c9:b0:5c3:9af1:3558 with SMTP id
 2adb3069b0e04-5c51894d2f0mr2854450e87.22.1797358052215; Tue, 15 Dec 2026
 10:07:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com> <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
 <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
In-Reply-To: <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:07:19 -0500
X-Gm-Features: Aa3M54pM21iG73ulFBwpuBeyuoYai_OkbXwtkiAgcUkkPTb-mnXDHztR22ytRu0
Message-ID: <CAEdQ38FwrHdLCi27JVqgi=owg0uu6Ldg2bY613xyaCTRf_sHjA@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, 
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, Le Ma <le.ma@amd.com>, 
	Lijo Lazar <lijo.lazar@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>, 
	Jack Xiao <Jack.Xiao@amd.com>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:54=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
> We can't wait for a worker which holds resource locks with the device
> lock held even when you convert the down_read() into a trylock.
>
> That is just fundamental broken as far as I can see.
>
> Is amdgpu_pci_remove() already called with the device lock held?

Yes. device_release_driver_internal() takes it before calling
->remove().

And the trylock didn't fix anything, because the worker still waited
for the root PD and IB BO reservations in drm_exec.
amdgpu_userq_vm_validate_and_restore_queue() holds the root PD while it
takes the reset domain lock, so a PCI reset holding that lock for write
and waiting for the device lock completes the cycle. That has been
possible since 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the
devcoredump").

v6 has a new patch that makes the worker trylock the root PD and each
IB's BO, along with the reset domain lock it already trylocked. If any
of them is busy, that IB's contents are left out of the dump. The
worker then never waits for a reservation or the reset domain lock, so
amdgpu_pci_remove() can flush it safely.

Cancelling the worker instead of flushing it wouldn't help, since
cancel_work_sync() also waits for a worker that is already running.

Matt
