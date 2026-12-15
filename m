Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797349935;
	b=D/8xdCwl/vcquiFyNHIK3X5PilKcb02uVcET1BO3dH+mD3E7nvVLV6tknj/zevWthXFb
	 nFixFiLJRue7IMaWX5UVInsJhaZUxWSKarukbupuGUACnQ7nHUQn55zJLvmsc3E6uIxOg
	 snGTsBm+7LCaglqf4yjvoaL2uQ1AUTEW4WhhIaZQTpRIq38Jq4qo3itv/SHD0EGJSVE0U
	 LQ7ASRKFDeMBCV58ilKI7eanpEXxGPe93LDiS3r9OjikMfSijQ15WlQs7mguEjL3+fcML
	 crfSMmiA5wyQcr0i9YwmgSrD2c+NxR+mvFbWULzKQdHYCDWLkFQ9Zk5400OR/c4EMmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
	b=Ut+D2YQojVkP4lkyW2MVgyFtpspbXX5UDLKP8KPkPkes0tFmqpDKuFmPyAS5d1h/kVTA
	 G8ZVTtrnduvKjCaM9WqtOmnTwtwm5a9QpGGN/BoSKaf2mqH7sL++VUmgwZP87q12qzOsb
	 BMLqlML54w4jCIz/kEztY6+fF4iLDj9Bi8bmPpjjkYitCJtsFfyak+cqUt6qriwlpXEN3
	 TXUtStpXra+oeWcUmDrWuYppKMlyYutZ9rRe4VwitJ/oKkuD6LNydZuuHSjGmE6Ucatpm
	 Lks7igaJpPzY0Y5aJ7rCcyi5xSu2lgT4pXDslVOmtpdGdi9PZZFWlGqRH5SeiJumGlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXyT0uUN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33840606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33840606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXyT0uUN
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f45de3b78eso2071225ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:52:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797349934; cv=none;
        d=google.com; s=arc-20260327;
        b=ZQGImw1tOz7KaJxvDx/Rn6pq9gIJzRfkslcGwchHj+XN0k8DQ+C6V9LVFkxmM/IFAa
         WK67AcU/KP7/nfTj+RX2mpWyjga9mCBT+sT7+QB1V1P+McVtADlZkFJaQ9+N8hyIj8b7
         WOQjtMbX7cjORwEwkvNFPuNh0ycaRD0ouz7o8VkzORHOhWBBw/KNMITmBShK+noH0pJh
         IEQM48VeUwXQwjD+uZCp8TCTYtEZW8HvuAaR0Q7p0LgzgWxXKZHGTVCivhiTIc2dlHXb
         0o9ns9KmrYPXF+pvjLzXjzWI162IQyBPTZEFAlY5UlcRLQrTpTnUzfHaeBBLq2KcFY1a
         9Lzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
        fh=mQtYTyiVgFVrNIouQrx8Q9xL/XdS/GuXg/yrBuYUqdY=;
        b=YsyH254HtI5vNc2BLkpsOFjZ8/yQhmqLCXcNnV+CSBsIk/qJp9eU+5yZ1gZhp2SRt9
         x7pf+Ym1yYA2uZo5NFBgWtb3oFKSNvRobgyRHB16QW5GJl+uyuYa/fY1fQ5weSMt+C68
         Vhrh1Oig+VgS+7yt+9KDffncLjwmXpEtXgd45hgblO433CMMbAgCW1u5WnvLSILrwpGx
         GKjpb7Pjj58lka0fqVAfJ1n2kA1iHcFazj7xvh1b1dW5WV8zg07DS9PNFUueFqXRqH1l
         8VsfCn+tYfjA9z4YcYq9l/OyEjprRG1WGdmkSKB0NkljuuDRjKxUaDyZ0OQjscG1zKqw
         c4Ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349934; x=1797954734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
        b=oXyT0uUN970VahkcsCKucmTtUG5MNOuc2wOqKtZErNmZyzSN423hEPV9yanoCF32yX
         1a4s0j6Y00XY1l2vVEJ5Qz0Lf2Wsp94Wi9s/5tITUYluzWunp3mpXPsDO93Rz3D6tKqP
         yamlPoSOIYIBgr4rVPAp3CtvjUO2feVio3+4TuC33N0anG3JDD5x3Oym1JSTTnRj+hh2
         Fcn5ljg/4e8r4dv+ZP5TyWySTnDqXNIsWuYeEVzlA7Ri9Uoa5tbSRlPNuew+RhNtX183
         dLj7i6e8lb6rf1Ds26TSyd7vN2EdBiLkyi+6xhUnXp78GMJ+SkNhts8PYEMV0ti9pbzC
         lAhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349934; x=1797954734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
        b=ZU+Pb8YYfEDiGHE0Vg2Hi7j5RRCFleUhgm6YORc3RnJh/Wu4fW9JORfzXTawJGWKeo
         LTbHFGallMqSr6ydjv6YQwPnKNCH6Lhwg7zNO8vVFQk/5IU2nOXq8aosK25KeaSYfyiA
         R87zyZr5mbdHhp0wS7KHobStaiwkckfVqSjkaGCJr2uYK994g4423TGigpuamZyH40Tb
         eK/ilQ0NHnoGArK5pjI9g0plPHg5LIqZJecTWLVm9TYm4pwIn3sA4RajAaAnDGyeHQJq
         cJfFdFwt9YEh3dCLaXhLxXqmVrDTipHoV9oerBvkHFDq4OMa4dLiNvdxXxkFu/hIl/1K
         u9LQ==
X-Forwarded-Encrypted: i=1; AL+hErFL8matZrJDq2naU1ZnY8mS8YkAvqa5frFOddYjID6DfenbEFcCAiJ74zFh09fzon7b/5wZHLDA/ZhMQkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB/sxjo0EowGWvwznHreAurCI1SzGCoJ2YSNeZqlW97w8tzgQ4
	RK+fUGg8E2PY/WWlmpi/CxH77V31FpD+UJQby/m9JEN1QxCzviC0+1zCCx21IBqFTlsKpTbKD14
	MbTI4srwI9ELam+uHPdh0S5VUe9ywGVM=
X-Gm-Gg: AZFdTZey2qEE8xzSFrX9GDR5SZPIMOPayhqJuSdzJgGBk+8eRw02ARE3CAZcquNyPR1
	ZsfjlM17bib5SZD3vzKb7HT6kgIVSuBJYJ39zzBtujEmPEvaSPzuRCNglc5jA0/9b0oZWvCVz3e
	zUt8IPF6+6H1AcmPS2aIMZ243mVp5xZQrg1HjskW7OTlYg/u1lz1cmEvBX+02GQCh29uNf3uGQn
	8SoIHRmOpq7ls/tJ2hy6Et4ejzW37h9p0G8sFeFrVHdtYgaUHefS8mUI8dLh1Jn7KYgds7DAiCs
	2ypxNzik6We40Ss2bbMhl5IokqvCIXMka9myUxllX2OFI52bgE2BDU3UGZDKIjaLC9KG0O88D/3
	cQtl1ZGsFnWvC0LRGgl4dHI+NN4cDIGQnID6ngWae4q/fOzKvbhfpdGHd/tPERON6rmlxtsDfDA
	TW6iR0EjAJz7AAgH+631QqP0V7wnxQazMccRY=
X-Received: by 2002:a17:903:1aad:b0:2ef:da10:beaa with SMTP id
 d9443c01a7336-2f50441f19emr43321535ad.1.1797349934366; Tue, 15 Dec 2026
 07:52:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com> <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
In-Reply-To: <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Tue, 15 Dec 2026 10:52:02 -0500
X-Gm-Features: Aa3M54q2nPzNvV88m26usrmHl6bTW7hSwAjBHX3tZXATXfC3UHx4rgFIOC96o5w
Message-ID: <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
Subject: Re: [PATCH v2] drm/msm/a6xx: Create preemption counter record
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
	Konrad Dybcio <konradybcio@kernel.org>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sharat Masetty <smasetty@codeaurora.org>, Antonino Maniscalco <antomani103@gmail.com>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:02=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/10/26 3:58 PM, Connor Abbott wrote:
> > When we initially brought up preemption, we thought we could skip this
> > because we disabled save/restore of performance counters. However it
> > turns out that the counter record is also used to save/restore
> > RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Creat=
e
> > the extra preemption record and set its address in CP_SET_PSEUDO_REG.
> > This fixes save/restore of RBBM_PIPESTAT_* on preemption.
> >
> > Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targe=
ts")
> > Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> > ---
>
> [...]
>
> >       ptr =3D msm_gem_kernel_new(gpu->dev,
> > -             PREEMPT_RECORD_SIZE(adreno_gpu),
> > +             PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SI=
ZE,
>
> can/should this be a separate buffer?
>
> Konrad

It could, but I don't see why. We have to create and destroy it at the
same time, and it needs the same flags, so it would be more code for
no benefit.

Connor
