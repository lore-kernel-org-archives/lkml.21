Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351622;
	b=oC5ZHUfzA7BPBfsvjbwOJ+qlgS47At4YOkvSYOFPxs7EKgcjV1Bj4hitOdStI4HKpF9+
	 dLPNEj93gm17P0OBIMHRVcW8NaE6NAjRe28uj0w1dCuNGayErVIJoLg/oFpBAy46IngWm
	 rTlSEZD5r9DK27X6rdnsrKjrepykLU2lEd80Pfg0FEL+4MyZCEfXhd5N3w8B2GFvw2Dfl
	 tvunx+Ry+vyVEyxSpyesaA8JK7A401jC0qGm6q/GuD1CzcjM7BZNOZlfs1uPJyKrVhf98
	 IsKoo35JEHt/G8xcwNExKGaXw/WJ77EzhgbUi9R5WFEXDlcpad2LXIPy+NCfT8P67DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
	b=3lS3BqUxPQFW8RvhkOOpqbAcl68D9FDEMKQtHo6uAt3UJxABmLtUHvpVNCKbKLS1Tg/R
	 xjHHG9S60ert/4dSxmPyOzfv6Gv2+NWhBNBFNhu2daos/F6BibaP99g6mGfqQwfqYu/kz
	 Y1h6HC1OdUTai1s/mjfPBmmt5zvQSdS1ta76NQ9PIRXlJIE/gURtV/4DoPeu7cfRiZJE8
	 l7bgpr2cGVr0cbb2QXaalsHNL80HT0Ju8zBAATiOjrxFiw96VBD0g3UMbjxgpMXGXScdT
	 DOpD2gD7VHIRFEIqV9ki5XgKATJEO9XvdVWLyZNSfyu1DusfjEfriSUj3wvdKPtR4nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xitWh95g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495A2606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xitWh95g
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1ded15e50so83728a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:20:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351622; cv=none;
        d=google.com; s=arc-20260327;
        b=Xa7+/nja2JsyobR3hYFPNU8Fvwb5pUlR0CkGGUNXJh3md2oeNd7G8ztGJUj3TxroYK
         kTf3LSrE0wPMe5FxgccFSrbe5wxnx4jawxIG9mX2WM/fZh3aNFyLfpYGOBcLuoX5JZGE
         GC+2wJ1LDtXh2iTkIStNOiK7CqdqVvToDED+vr8ob83FUxadQ4Lx/fEL4b62Xs/zALea
         /z7twEcMg77s/oO7U8f/PfxIwcak+xjyvLabDdMS+XrIuZL1A5KUNtLhGPO27RnCjUlC
         apcDgpXZNk0nopukoPgko8J9wvJecj7pd0mJffk0ukgET7y8PAgV8WHE9iiks8xoQb2u
         ziyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
        fh=m3PmdT1GO5hWCUSgm9yY2/ntS1Ek/p+PPKLdNECoK5I=;
        b=AwzQR15MYXtIaAc4OtxzpBMhlxqmDkBhxyvrMvd2NShW7j4onsRhTr8+MrZMjpa7V5
         bHHc1PNZFS3CqTDLq70tzb7RuG0nwCgR0tTexTVS6R3/suDD2D6pZjoA2KFzy9G7CRx5
         0bODkkZjVZUpZbFUoPE8vMQ/Cc93Er13VuBmv1QBHwHzCD2FYFtHXi1cdqE1LyU7Qyap
         akNeQCKBp21/kLDRgbsqjVdOH+6QIdtb1Tj4QPgnfWnkyCJA+Shvz6VgITNhwwOI0sZN
         qKbWb0b1KGRa6g0MA8yzmrE2i/wGHsNchs8ZTnuiaxWhOSuZrCKFFE95ONInHRs8OS9u
         HTyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351622; x=1797956422; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
        b=xitWh95g8Xiihid5Y12uj4kB+fAk7FGLKtkKUr6t4HGn9N7OyE8oT+HDWMg2s7sswE
         Mu4ogjvb60TVi6t3GjBjZI9O0a+zIU57nEfTgd+aStojxz0VgG4xW63gTX441xQ80KoR
         4plaelCNZyYAFWxzeedZLtlSoa4fJDymcCvdH+s1rZb7lRYq5QEp9eIpiruKorGaKdY/
         ESYkOj8y1BooDQ8n394LzhUonHEb6EnSdvuuioV/0+dMHSDMU7LVasGss/2WPX0bAH2c
         U+O6i1mx8q/5CUMUl6Ujrp0YaB2LQLGOs0qThEplObGrWWQEEPqB9QzZ8b854Qf6gDHJ
         n5Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351622; x=1797956422;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
        b=HgDaLCf3RUquOLa43gm2E211YsceI+Dh4ZgEjeAT16IXurzxtQbeWGUxjqHZpwfpha
         AU+gZ08RArhMN8v3LCKPlXzzRmVZgg7vmOS6fuYN0nS6nIW1pTphm0to8Q6/fcxYGR9A
         E8JvlZwaMoTGaChMMBoe/4+gwairCTXwBrliv9aQZ/3Y+jhffo8noQXY1nVXjvBAcNqK
         fbMZCDLWNan6W/aI/C2M30u4PIgT6So7zv15Q3BJaZ6zJ2CVDEhpxVUyLCdHE5686Chm
         z+3WnKlHT0agC3vkeFYtlxN/U+2JeNUkamgMN8OKxt2FUbXWKIYSSDSGnLo6Eaij5vzc
         gjOQ==
X-Forwarded-Encrypted: i=1; AL+hErHr5oVXgYDyo5oDtzbAeBN4zxxJ5/YyAqQoD80GO2tsFKvnZR2Pjs8J/ZWDLh6+x4BvUd5WwE9AaURkSCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdoXZTiIij0JHWW9szWsILVUGH9bB/MKXys4V38/Ej1u8d81DC
	rexgk7qLWiUXEo6NxbnzuzMS+KJGsqoIEAaLwbHx6eXjQgNyHY4mC3CNCWF9Ui5b7Jhpk5dVven
	sJREAxklkZ+ydwkVr5JbDBlctUbxm26M=
X-Gm-Gg: AZFdTZfVafr6vALGorIaf37j8IOnOXRxNko/kWTfQMsOwYSpHT/42BhLsDB1Z/NxAO5
	UdYfAsGIq26lgzKMu1T4xE4+8i5LXMmGbhQ2wVmGtixlTCTxPOySP7tIYncLjcixxkpK+3xGFbi
	xD4o0hIT1Dlqf0wKlHESPIe8wYNLorj2zHrGA4pStdwbEsxwAPUq3t8f/l0D2SMykl3zMyxe0ZL
	EqjE0d5AJZmKbXOLpm6GGiYM1z1rEzz1e3y+V4HwTZgePdrJUECuqjXS6AcxwBO4rZUzz7ArHic
	ho6E6lFdTqv6NCuBrcfRvu14aDoYcQnE0kXC7JhfGQZcV7T3vjjIHSpuTr9PZmta5CAZ13QW180
	e7e4Sp6JXDbeCEUfCYtmz+bdhNjBAOmEK/TwJ78hELBoEVwJrsRgN5ylGhNG2sm+T3ugCughKRI
	eijxAEtJzbRoULPg==
X-Received: by 2002:a17:90b:4b85:b0:3ab:a188:b898 with SMTP id
 98e67ed59e1d1-3b945eead11mr15952a91.2.1797351621551; Tue, 15 Dec 2026
 08:20:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
 <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com> <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
 <589d8791-4e48-4299-a9ad-0f16d7b5c867@oss.qualcomm.com>
In-Reply-To: <589d8791-4e48-4299-a9ad-0f16d7b5c867@oss.qualcomm.com>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Tue, 15 Dec 2026 11:20:10 -0500
X-Gm-Features: Aa3M54oTDrBhTtbV07uKtxE2qAe26lMEDkeXRoCr_-uOFTXZXnakW7AR923SgN4
Message-ID: <CACu1E7Esd8fXv9dXCwEwPPGOVc19bSt2sweOVkKM3eDb_pjdgg@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 11:01=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/15/26 4:52 PM, Connor Abbott wrote:
> > On Tue, Dec 15, 2026 at 4:02=E2=80=AFAM Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> >>
> >> On 12/10/26 3:58 PM, Connor Abbott wrote:
> >>> When we initially brought up preemption, we thought we could skip thi=
s
> >>> because we disabled save/restore of performance counters. However it
> >>> turns out that the counter record is also used to save/restore
> >>> RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Cre=
ate
> >>> the extra preemption record and set its address in CP_SET_PSEUDO_REG.
> >>> This fixes save/restore of RBBM_PIPESTAT_* on preemption.
> >>>
> >>> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx tar=
gets")
> >>> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> >>> ---
> >>
> >> [...]
> >>
> >>>       ptr =3D msm_gem_kernel_new(gpu->dev,
> >>> -             PREEMPT_RECORD_SIZE(adreno_gpu),
> >>> +             PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_=
SIZE,
> >>
> >> can/should this be a separate buffer?
> >>
> >> Konrad
> >
> > It could, but I don't see why. We have to create and destroy it at the
> > same time, and it needs the same flags, so it would be more code for
> > no benefit.
>
> Non-trivial sizes bring about non-trivial bugs.. Hopefully LLMs can
> watch our hands there.
>
> I don't _really_ mind either way
>
> Konrad

More buffers also bring more potential bugs, since there are new
failure cases when only one allocation fails, more places we need to
free it, etc. In this case it's simpler just creating one buffer.

Connor
