Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352448;
	b=B0v5RHzOYX8dDGAtneQGpXytjZraNz20Uk0cWwWGanXsBBC+jf1LHbbhRe1S9+4rWGCU
	 /t1hECvg3l2eddR36DB59d1gpJh8CS/SJIykPH/NYjbtJmcLu9OwhGEkMrQOZai+4lN2S
	 Qg5XIe9ME6CfV24tT/TL3Ks98D4N/8OZ1gEvnHZ/nfG1HASFUgeDYzHyi94i0zhvnlyQj
	 9Wklssj/DXmCr/TcS9NDSKrtgZ3EajNHHLZegKtts2uUWDID7t9zaVYFOdXjukZPSQalk
	 +LU6NmYUHHFIpwZim5UlcPepS+Nhrn91dQrBn4x4hhkw+FzHAFNtFjwsSD6jsG+4TxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
	b=4LwryaKfRajRF+QurOxxd+lJSduy80NsoLuen6MpNXmyNr3SYx5LZnAgJ55H2MsKZR/w
	 uJSEly62QXZakxxL2UyRaTNaCpz9txUYkIooyQ6UMpNGpLcu0/YHO+yoRPr0C2V39Dz5w
	 vNnPRkujoSCVUmz7czQq3dLdKuJgk8XlaXcFZhqx7G2JjjcLr2OakkAcxwiiGIMd5gzrZ
	 wTGg0qss1W3UbI49S+SItRHtXCp4W75rnZtuvWvvlVrU6NJIF/0t3NSEnfzoUnvSn04Nv
	 Fjv8gUpxdR/l4Ya87rBlny0w4HMq1ITtCBW48en3tmVEJVewkYCAyjhwkvGb+CqO8eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+eMjNkr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F33606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+eMjNkr
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f066274caeso6758265ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:34:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352447; cv=none;
        d=google.com; s=arc-20260327;
        b=DJZaFt30CWVVi8JTCyK8olZq02oJU36ZuTQR5e1fgznz6Wql9OevFsbNi2qM+0YQ/c
         tO+hGGl4KBYNYSqQvHCvfTtQ62Ly/xIDgg+xecM1NvC2mYwgx/h0zZ8AAQ6kPaRspm6q
         QmSDysDjDYyB0un8sd4YMM0W9Xt/iCZT1YjvTCfPTCdi5zSHmJ+Nhm8xQQZoR10JMWHr
         q4m7wGOJJ8EUvChA+LGFI3HbN6RDa1v1JgpKOJzOQkKDG6Hp66doBCe+WLxK1eCeHF0r
         6zPKV20u48o5hImfDZFHjIhwTd0enPaBu+2v0SsSF/T4k9O7B3N/7EHJfPv4eN8nbxJe
         NznQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
        fh=Mig+BvgFIwhX7Hkof36DW4/mNqyO1hfX8udPHs9EQFA=;
        b=onGA41ZjKvGFUP7RTt2tKSJSbGIp2dk8cBgZ4xQlPwPOgtXfAdjAKhX4MI29gXQyTA
         Z19uslLTZmUVpRdAmosDOqZEm696As+YhlRQJJ6sEqx0CFi51/HuIFuzdBdp535cDv9X
         EA9KXIvfIGd7jIoIN6BJV1PT2FNzC+qcAbgcplfeY7jccT3eeCkKz2ADsnTGkD/PnNvx
         cyyfT9O7WYgnSP1p6oF0HYYGKTz+U++WGsyK6YRs3Wy7ruBaq0CH4dl28DvzkhlNqgmo
         mNw65QGNH7hiFHdtAfcGP7v+Ohrr1GEtuIdWlCZd0WgZlvqeEdugva0dNBX3dM1/t3nd
         YGHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352447; x=1797957247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
        b=G+eMjNkrnyAZ0ra1Vgm3PdmlZ19yrs8/6LOjyrWp2nif29Gtbz5S1l5NEERyqbEbsK
         PQRYYk96C9St54L2dq8Y7GzX7hrSyeS3q9/NMy1u+5GzhS/6TfP31tZBrDLAzExwVg/H
         ypPSnmmjlCSFAuCSea7cR50WgKtU/nD13LKLr69rE0iD+YgeugH8VZgYeKsUe3L/Xae5
         Xxgez1xre/nI5WZMG20exTBhGfBU1pWC6YXjFMf48nDb5QX60zodSPvETuA6mD+lZm11
         obf+LGcOAT1b7/1atAX5TfKivVKXDOmnYhTtrc2x7vgMSJfDlZNhN8lB3OqvUuOBv7vJ
         UTZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352447; x=1797957247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
        b=hghNbG2hWISfrhAsJR0U2dEfhtWQQWsluM6SNpGGQWYMo/uRvhEyPXxIps3UDQq0C5
         Gkx50DRriPcA4c6QQrkiKX4cv6OmGv3pQHnOxNQgDMwlPWLUg/Zmj8fPt6BFTFr4IUNO
         7SgumOwjFMxZta/ySz2xrs5tSuVKTFcqI9Ifp6L/059W4MRRul8r8BSHPfrzmji2ycOw
         GcY2jC2L0RPobTc8fzMdYhT5nG0ELvaIuu1eoqdFAYm9fwSZB35vDDEzAo8Zb3DnORR0
         P+r64FXfo0Z+e5KFNGZuO3uSedyEb549y6bt77gYkXbt5tljsIJrCY+8urRKDLHXgBQB
         w/AQ==
X-Forwarded-Encrypted: i=1; AL+hErHB7LUEcmiN3Uke3whpEGfQx3DA7Ew2dWLE6+cmUWBhR+UNSMpzBeZR/2UPlds0Ahi+keyHw27YhvWjgiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsMkl45vj/QM6IhMtAwn/PpNw1xM2/+jSuoD3VUt/6YbvbgsJU
	JY/tkhpiYw3hAE7WE+UFQwdMR41ILYEKXweivvk/ag+gZNL1kb7SUanZCONqqZVSw1FsmrgOwKf
	EFs6pSdoSZdcFypBpnw7FLHHSGXO108w=
X-Gm-Gg: AZFdTZd844/12q3EoYe3/uYX1Qo36Oxxcg7ggywz41NtkJdItCgnzEwIhfd8QzOtmMt
	lkX5TEcoeQHyPOx+7e8j/Cop+JzXDXjjs7ED7iIDV2Y7NdESBolrJ7UES1HTTPmlYH0OAdgtSXA
	LQJV8m52sXhTfmmDSl5iU+XB/6XAvRHYTek7VO5N0zQKRkXaBMWxJBrKU8F+nMj4oi3h8OC4XA0
	Kyvwmbb9gDFdcuuk6WLSvhftbsB4LODD5REhrs61vPOpGv2dqrT+Cki5dIykx/eQHXITgwCXp/e
	VuG4Vhes8ORpi1YALFIH/khOFuYKPT/rDzMRUOwMjZwCnImdVRAQSpISzDtN4OvtGbP4bcwmdFj
	K0UkQueBLatGK2YeXXFUd2Z5t2QW7X56lZIl4BZQm/+IRVpc1C3UZ
X-Received: by 2002:a17:903:378b:b0:2ed:29a5:7828 with SMTP id
 d9443c01a7336-2f4a92b41demr87325005ad.11.1797352446937; Tue, 15 Dec 2026
 08:34:06 -0800 (PST)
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
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
In-Reply-To: <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Tue, 15 Dec 2026 16:33:53 +0000
X-Gm-Features: Aa3M54r2cuk96o9SIpI9YovTjJfr-lITVlDoowhb5wpYHr2k6VekZ1J5bSsk6YE
Message-ID: <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 4:13=E2=80=AFPM James Clark <james.clark@linaro.org=
> wrote:
>
>
>
> On 15/12/2026 16:02, Leo Yan wrote:
> > On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
> >> BRBCR_ELx.FZP is set for every branch stack event, so the branch recor=
ds
> >> stop at the counter overflow, while the sampled IP and callchain are
> >> taken when the interrupt is taken. Branches in between make the newest
> >> branch record disagree with the callchain leaf.
> >
> >> The freeze keeps the overflow handler's branches out of the records,
> >> which only matters when EL1/EL2 branches are recorded. With only EL0
> >> recording enabled, neither the handler's branches nor the exception in=
to
> >> it and the return from it are recorded, since exception and exception
> >> return records are only enabled together with kernel branches.
> >>
> >> Set FZP only when the merged BRBCR value, which is shared by all event=
s
> >> on the CPU, enables EL1/EL2 recording.
> >
> > I agree this improves user-only profiling. The kernel is a prohibited
> > region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear=
,
> > so counting can continue after overflow. Leaving FZP clear as well lets
> > BRBE record branches up to IRQ entry from EL0, consistent with the
> > sampled IP and the FP callchain.
> >
>
> Aren't there use cases where you do want it to stop exactly when the
> overflow happens though? I thought the whole point of FZP was that there
> was less skid, unlike taking the IP from the interrupt handler.

Right, with FZP the branch records stop at the overflow, so the branch
stack has less skid than the IP. But the IP and the callchain are still
taken at the interrupt, so the sample describes two different points,
which is what llvm-profgen rejects.

>
> I'm not sure if we can remove this unconditionally. It also makes the
> results inconsistent because sometimes its set if someone else is
> running a kernel event, and sometimes not, but with no transparency
> about which version you are getting.
>
> Should we not have some kind of opt in option, which then causes other
> incompatible events to be rejected?
>

That makes sense. Intel has something similar: it clears
FREEZE_LBRS_ON_PMI in call-stack mode (to avoid LBR_TOS corruption
rather than for consistency), and events with different LBR filters
can't be scheduled together.

For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
it together with kernel branches would fail at event init, since the
handler's own branches would then be recorded. An event with the bit
would not be scheduled together with branch events without it, the same
way as differing LBR filters on Intel, and a group mixing the two
would be rejected at open. Without the bit nothing changes. Does that
sound right?

> >> With FZP clear, BRBE is no longer
> >> already paused when the interrupt handler calls brbe_disable(), but th=
e
> >> ISB in the PMCR write that follows it still orders the pause before th=
e
> >> records are read, so only the comment needs updating.
> >>
> >> On a Neoverse V3AE system, with system-wide perf record -e br_retired:=
u
> >> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> >> bogus traces with the freeze, and none without it.
> >
> > A side topic, could llvm-profgen also check the callers if the leaf
> > doesn't match? This might help with kernel profiling, where FZP
> > stays set.

I think walking the callers would recover the samples where the program
made calls after the overflow, but not the ones where it returned from
the function the branch stack ends in. Kunal can say more about the
llvm-profgen side.

> >
> >> Suggested-by: Kunal Pathak <kupathak@meta.com>
> >> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
> >
> > Seems it is good to add a Fixed tag, as Sashiko suggested.
> >
> >> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
> >>              }
> >>      }
> >>
> >> +    /* Freeze only if the overflow handler's branches can be recorded=
 */
> >> +    if (brbcr & BRBCR_ELx_ExBRE)
> >> +            brbcr |=3D BRBCR_ELx_FZP;
> >
> > Could we spell out why leave FZP clear for EL0-only recording?
> >
> >          /*
> >           * Set FZP when recording kernel branches to keep the overflow
> >           * handler's branches out of the buffer.
> >           *
> >           * For userspace only recording, leave FZP clear. The kernel i=
s
> >           * a prohibited region for BRBE, so recording stops on IRQ ent=
ry
> >           * from EL0. This keeps the branch history consistent with the
> >           * sampled IP.
>
> I think this doesn't get to the end conclusion:
>
> "... consistent with the sampled IP, which is taken later when the
> interrupt is handled, not when the overflow happened".
>

Will do in v2. The comment will tie FZP being clear to the new bit and
include the point that the IP is taken later, when the interrupt is
handled.
