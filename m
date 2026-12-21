Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854538;
	b=usa1d7KaZHAV7cdPxI/bX2KCDymQW34m+5TDuyOeChuSB30z72BPgAaRwWANVhimqi5F
	 utUT0KdQuny+9Npvk7zdM6Lvq8MaCmRKg1wxMg5F+etvT9XPOFznbPmlECwx5U4qp6lFS
	 6tFAENVXalyaBxMmN82MRJ13RgCHX1xEAEWUKN8J/zcK7c0JCyCxfPRpAYrPAkZ/fQUDD
	 bLpemRw0QLfe+59UesDKP03d4Xgk8hX/q0q4uEaXV3K/EY5/dnxILYGjYvKvxFGjs0tLx
	 rM9fMH32IBS4Nrb+bXAejnuQEoAi/ElgfFzasJ0sdlOe7oYlzHw4Jj0ofkmV3udk/ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
	b=YjfCrBIf3RMsDz06QENgN42fvCW54trcAbraQJpfO/Ox2xGwyDMAYczI6/gjSY/HW//y
	 IFG9kTFTeK34U/Rfpwn9qoSrdwWaMyo9R0dgWBgSD5yeuAm+OrGxSNrxcIXoqfbpU+fUQ
	 IITIV2wsd3m2N7kVVR0gsqMwAKoLjiN1UIOdkKKcY6jO9TZ05EGsSXiY3LPVKl72NlYZX
	 03yYVNTMf7htCAhZb8JJy7Lf+EFzQwrx+LnYD5MQAqSoD3MoyCcC/EWaza1xffcMAFnUt
	 71r0Aespjr/SyW1AiaZ9QDmtwlyCS3AJe/lVpxxOowfspNRUQ4+xX9Wyqd/JHhygMjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtsDBIZf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6DC606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtsDBIZf
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c559e9bf774so582353566b.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:02:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854536; cv=none;
        d=google.com; s=arc-20260327;
        b=Dmi3mXeSQu2x+JGhO5a5w5OS4kSA1gHEoPHbniECb1KEBRR2GwI9txfHdOpCceQX/D
         CNkqGZ2ItSSb9gKaa9RTnRGXN+6MEaHgVmsOmbLbrTjv50NL1BG7TlSG7MPsEY5nyuFr
         VZrYjqZuIOsyyCylPMUgZpbyqMjNYq4dzG2uCb3GTbVZ7V6B8g5KrUijtprG7hdCIhGS
         7Rpi9AwxHfE8UHeIajEizGYLeujDSl+wxfELWyAm5AqLvDQy0bsolRA2GLEAU98DD7cH
         gqvk7FXQaJkS7NTLGO2n3LXk5PgxuFAxZp4hq+hB9/1b1BvlVWVbvZ/sc7rh43vALxtb
         QQxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
        fh=P8s3pdoUqY6yKIMdq1RGT8Gh0JKc03wEJLoZ/hjvOTI=;
        b=n7ePABGaOTBgSgPsgKs2O6wVmObWV5O019V3rJtkf58K4Yp+MHY8RbqWP5QSp3XPuF
         aJTdfYCXc/zo6HG+XF7sOmmaPCA8pHwx6EKFZzReMglzJDAzK4pWwQ/n7D76af9RZWlZ
         DH22BKCwcMxUNPEbCJSsYQewFqqk7clotmXBNmWSqIx0ujbJuWEegAWus++Zj8sIXhiU
         Rj5ddC58gnuiTfs85/53bZvT0CA+07BbHsmEJ13gficpI4tPcMjGiliG4CX+2/7CnD4b
         r035zZSxXYW86Esoz37TRxxL+eoto2MW56l3zMzDj7j4hkt/9z0smqM4mCh7bqa+6jYm
         kJSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854536; x=1798459336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
        b=QtsDBIZfJk5aJ82DVHB70xdctKKxipQnNysxKaixbYq1aeViXPFhVzYeBIaULVOk2R
         IgGybOEu55SPtLbbHqehar3myzlyu99UnLZqW53kwxqOBH8mzPfwMb3RcuT22mVD+U7F
         0eimRyoe73bgrj3zkJeYoCNmjinjHm7Svu0tHapydEsjVeSaJ0FQwBitLCxuiRPGbYI/
         q1JSYcvyrRd7fzj0lxwdTSmz1xyZoa8SQE2YO6H3OjjM7dfs2sKsMZl9pZUiWIwWod5F
         tScIXJ3G9avVaDLv+vMdpk0GeqAdYl1mQiEfmtf0AFfnSEqrlGMPsNmTxXsN6dwYAqOv
         WhYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854536; x=1798459336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8dYOvmvEHBjQcZTKUWeRNuSYwkFUcbjwKoib+qiDTs=;
        b=CMOhaxnf0OujOgtRDMtwqse3NLayxXVT2h6T4cwtE2hrcaGBN9ZGvW9UVIoSJ6RCLN
         yqx6mekVNNefwQ4cDNvaVb7J9oLfdJzexLR2YuS6ngh/kDRC4IJTrFzwBH0xF4Op87ni
         xncM1CJvn57jtxulA3mKLyaA/KN44cL4hM1APdP9gmxpfmUVzhfLUIFngFfiaW0bfAIF
         iO/I8Ilv1prdsATi5Kqu7/M4jZovnEz2qMXXl1pE3Juu8Sqq0tZrav1mY6IEDBcZjz2n
         aM9H30WBob60tqj5237EX834F01JxHxE6dN7GAhTx7qSbD+FJN5Gn2Ei268H7Zolc06t
         JGhg==
X-Forwarded-Encrypted: i=1; AL+hErFgTguLECRbzn4KWyPK4Kd4r8hZsYIDyCoBDycNc2FUFvE1mkdZ962qw4iFoFD9en1Y8Cj5lApFqCmmp9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiMBdiht4gPpEhQA1cd/Jl1Yu04dvQ1aDHPtBRTHs/o68IqV9e
	B7j06N4Njw0LIFi1Fw0vEwIVQnIRZcM+mv5AAA3PJQ66mR9mbGE6TVWo/ty6pFYXFCDCnhe69Pf
	TVNmsiWRA/FvEceLtYVZQgL2EE6jbVbY=
X-Gm-Gg: AZFdTZdnn1iszVU/bmmTus4ItmU1/zq2nD/t4kCLOefq6AQDV90S6BcJ82XiZyBovon
	Z9FZn8KsAphoa0djbN8o1YjDrXPBbMAwX8zxZsdFBtS3AdmHYqvC6lhL/lTlBWKDOkpvkFEK2HZ
	KtOjVITqZoQQz+MmscNf4dJWLAtlirhe+Mt68zcpSKDB+6yYqFexSzl+VY/m7IueTS5762QRrHt
	CnT96J1kiqpb4tLFEo94TkKeZmFozkHsbtf9fUAWf6cpq7vr40c5Rw5YtEbXHjaqN/6vmQ7aXJD
	V521D2z+SlkVmyLASgRB4TILcrz1U2YWF5RZF1dA3w1q8yeOeNC8lyIPeTjF+B8LFEpNgFXjg/s
	OHJgf6W0h/hhHpQhpzi9kY/YjuYwH8csHfjFIVexEOMAC3H5RHDjdMLdoJwwO4KA1sfz7o3g2OO
	MRBKjqjc/ibof+WYQ/bpo=
X-Received: by 2002:a17:907:d405:b0:c50:f0fe:438a with SMTP id
 a640c23a62f3a-c599c55b413mr437573366b.8.1797854535430; Mon, 21 Dec 2026
 04:02:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214143216.238361-1-puranjay@kernel.org> <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org> <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com> <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
 <20261218104648.GM7232@e132581.arm.com> <0d194756-8d9c-4e1c-9f3c-34c505431ec5@linaro.org>
In-Reply-To: <0d194756-8d9c-4e1c-9f3c-34c505431ec5@linaro.org>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Mon, 21 Dec 2026 12:02:03 +0000
X-Gm-Features: Aa3M54osWahDokCHW9D4pO89l6MiMLUWoFRJT5hqivW2xIipV2k7-c6-Rhrx0OI
Message-ID: <CANk7y0gLKvQRy4BXiYSG-SsVk1JBbecmesXHYC4VqO+Qn39+yw@mail.gmail.com>
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Kunal Pathak <kupathak@meta.com>, 
	Andrii Nakryiko <andrii@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:53=E2=80=AFPM James Clark <james.clark@linaro.org=
> wrote:
>
>
>
> On 18/12/2026 10:46, Leo Yan wrote:
> > On Wed, Dec 16, 2026 at 10:26:38AM +0000, James Clark wrote:
> >
> > [...]
> >
> >>>> For v2 I can add an opt-in format bit that leaves FZP clear. Asking =
for
> >>>> it together with kernel branches would fail at event init, since the
> >>>> handler's own branches would then be recorded. An event with the bit
> >>>> would not be scheduled together with branch events without it, the s=
ame
> >>>> way as differing LBR filters on Intel, and a group mixing the two
> >>>> would be rejected at open. Without the bit nothing changes. Does tha=
t
> >>>> sound right?
> >>>
> >>> My take is this patch effectively reduces the rejected samples for us=
er
> >>
> >> Only for this specific use case though.
> >>
> >>> only recording. When both user and kernel branches are recorded on th=
e
> >>> same CPU, this patch keeps FZP set as it is today. Would it be a
> >>> reasonable trade-off to avoid adding a new ABI?
> >>>
> >>> Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPU=
s
> >>> that support it, potentially reducing the mismatch cases.
> >>>
> >>
> >> It's hard to tell. I'm 50/50 whether it makes sense to make this chang=
e or
> >> add a new flag.
> >
> > The PMU driver leaves PMCR_EL0.FZO clear, so counting can continue
>
> Yep clearing FZP makes BRBE consistent with the PMU counters, so I'm
> also leaning towards V1 of the patch now.
>
> > after overflow. When BRBE records only userspace branches on a CPU,
> > the kernel is a prohibited region for BRBE. With both FZO and FZP
> > clear, user-only counting and branch recording can continue up to
> > IRQ entry from EL0, consistent with the sampled IP and FP callchain.
> >
> > I'd also consider whether llvm-profgen could safely recover rejected
> > samples by checking callers. We'd need similar support for kernel
> > profiling anyway, and it might help us avoid adding a new ABI.
> >
> > I lean to this patch, but I'll leave the call to the maintainers.

Thanks James, Leo. I'll keep the v1 approach then, and send a v2 with
the expanded comment and the Fixes tag.

Thanks,
Puranjay
