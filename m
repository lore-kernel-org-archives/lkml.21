Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854255;
	b=zXItD5UVOEuZ91+zFVDh5k3M/mZnkMXCWVA3JHLsyg7Untkb3kiPy2LUDBAwaNFhqf3x
	 FKW48E0QI2yV9H/j3JPFuD3DFm8d1dmj6lr84voDtj98mSn+O0c7IZcqoxQLTgTXDjr9v
	 7IKFM6g4+nZMhkgLZqlav9bmCVJ7Wv1SWQgmQR3RAAwuIjQHIom7Mdlf81OFuyiJf9zyX
	 koBkvAQ2JbG1q4JadzIdObPgTwJW4OtOD2lIjBBX9LcI537HeFZrvmi5m1sF0k2NFqzkn
	 gzVxwAZ2a04BWSoaq6RQI/6MPdm51l0twSueFAuzK4gCCysjdrtTd0gctxEnGcPA4zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
	b=ZCiiuaCgQ0vKwEtBqAecLD1st2BUvWSeXuN/qCdEGxXA062flj6mNRlWwQ5WMgCrfGAZ
	 lJ1SXh5zgBGZl5/B8UHzf/kqymA1Z5/ih7YrhurgmzZ1F/FWtpoOUgsny1vtF8YP3v1dX
	 OQ98eb40a6sPzhNX5+dI5bHMoJyS05sEflts84fW5ZCVt6w0FdBJW4in4D+BSDOplYv94
	 MoY6ORoIROgZeIYyp28kaYZmAYPNDhj0V67SblRmHrJdMdRPrHD3MZpX7iEtM0eZi4AA3
	 avv/jU8SzMn8ISJrWjLM+8E8TQj+WqxhSVR/izNQHJHPKyX2+5cQPPufsQ7LfQy+EDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFBrreAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B9D606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B9D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFBrreAi
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4732708a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854253; cv=none;
        d=google.com; s=arc-20260327;
        b=a3YSoAyowL6bQrXoffhuSyabcMPPJEbLzOIjUNsHT0zt5t2+x3pOjMAeSA0nquKseG
         S0KqQqt95QbkUCPr1+prizimgYG6FSP/J1UJT0TvNBGq1rRnujZDfYPFPrmFGkKLq7RN
         NJYtW0VUDAJJiwzSQKE6P8W3b1Fv9YHiF1XylSCkGfSJSqvsU7hhGFUSMPc0idPFfQQT
         DGR2Rq5h+FeIYV6OSmTlbpfYDAP0MbKVrfEweRKSV21xYJwdmo6AhMxaoj28xJ1Vjm0g
         kBniAwsrt0PmopK+R15LXDtKI8DWSRdUCSYCa8EVh6fghR4obXwGZKNAVm/GuAnY4QQR
         jXiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        fh=PJDV+eZ8USzSEu30C+94//4gFCypWqTyYiz2Z45Grq0=;
        b=qRLQCmIivJjpXIu01pEv20CXgh0B6gFsEsN2B4rjSuMfAwQFI+BabmGWQFdQ5cgP53
         nO6DBTXL2pU0EUlEttabJbuuFSc+DXNoKve8soD5+kOTwJnnaX6Np9Wm0P2+IN5cMlDW
         L/TmKy1snqsz76qYRf5eNA4P6lc12/4cCifVCoWHEjfirAQb9WgsWDmsF/9NxNFIGbD0
         u2xdaUavj5NtHLkcjp3HCG93uRdXq31yPMyuS64u6a5anH94Z1+6yq5HdRva4KqcJa8A
         /Ows8C66SZgrxaT8AeiCs1aHq/jD7u8Mrjbj2TF3C+0Aq7ENKR7qRGRGZ8/ZV7tC/he2
         Nlug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854253; x=1798459053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=qFBrreAiuaMOiO8dmmmTRqmd/IB9OVc0MgbzpPNUH+2NE9Nr/ZwwW1aoBV6A34irgY
         QAmlv+0CTghoPQ9/wlNcsoA1ntzcP9Zyq5qwugnDUKPdhpOcXtgyd+Vt+oiO//KwuKDK
         YyL2PbHnPmMXaPBA9m/Vs4hBoU3Ixcx2bXp+czpEywGzaEl7iiTOLXRUJLMMYCMW5bvt
         ZVU4XxljQhMjI6gvikQ9d4fwF6X/jYt3O8fR43mpj9U3IBIzgHhBs1YI2LgzjjolN4L1
         KSvS7ycjRpRjQCWY2Z1H2nFAKDYpAJlbU7L5tkboIr2SvVP71RE/rkBN9feOfEPQ50A4
         jx7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854253; x=1798459053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=tirS6CEKDksCjbs8CF77QM8RF2BQwcobY01G0l7ks6xTuQfzp1noK3rkIXGf8zwZUH
         qX58wj9BA3WZzdxgfmd4q/zLlru7RIlSAv2s2jLrd3DauN/qNg3AHVtSsW0PrQLSTab5
         FLg1grhUKqiBm/pLoWRufIoK8KoegTwMU+GIwo6KsUY0auGjg39k87QvuPhLgdcESYlF
         L85HdXpgPB8nq4dsAvey/7MuNLBPwzSpBNlwQWnI+EluBBXj80NTzua1d7HeddEt7Oba
         xFWZJdA/iJaZUMFOJTBRfJBZwSoEbk5X+gutB/htf4mL9ZUc9axpTmqe0iRh9ow0FuUb
         VthQ==
X-Forwarded-Encrypted: i=1; AL+hErGDAgxBkjgib4vCR7Mhuj1lvieo/znm6Fc8YUqRdF/wAzMUz3Q+FgW6QIuQS33Xe1iC3B66JxsM1ut+V4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEczkM+ea4sDM5vvjPyUs7WtWPyKsQjOcdIoB3WqW/8kX/R/Y06
	RF9qRdfFPgvvb7N5zgSP3i3i9vwItDhfC6kFGH5jRkBSCuqJLljY3ADpA1MTx2dnryoZWmZZWu1
	LO4z9x9vNg+QpCai/p5JHVzbMzsAF3nU=
X-Gm-Gg: AZFdTZf24dQhJu6Q9EkSDJnUJcrk2/bWd/aWjeN7Zkf3ESiFfDb6fZaNFoAudNozBLv
	u2OpgoYUtc2ccs/DKu3Vzo9nqOJevv+/hmV/fn8qBAMn+iGEYDATEcI04ZA2lxaU1pZRP9Rlbyv
	FZJAwjjIrzGJWH09jPNEO36KMOij6ZRU5x1lJCWC2ojx3TJ83WY2HfMaVRkSEfKL34nVV/RgLmw
	RPFZ1mG6GJwkY3Ljh64BOMdT/NKov5HCrPAaImdHtS9kohStx4uK/0KCih0l4YyV0R9sPsW5e22
	Zm8b9H3m/SmoFG1ugo75oF3eQ+tUYAW/zQyFQDh4bKugDtqL6ubEFOJrZ31FlHy7SB0azSRsbjx
	j81vK/23HD3vPMYB9UwWJoqr9jxyZ6DGEdA7zLbi8V2T46oP9oo4F4l3rvbfrR8E13OZyFnNu5Q
	==
X-Received: by 2002:a05:6402:2488:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6ce612ece57mr3260828a12.2.1797854252948; Mon, 21 Dec 2026
 03:57:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260810164622.1829843-1-puranjay@kernel.org> <CANk7y0ixo5a3Vfzj_HVhVHRNce2Rsit4pP27GCtXd4jHHzmiKg@mail.gmail.com>
 <CAEf4BzapC=7YM2QLMyKKfyOWGgBTfEJmPPN8e9Jf5xT9SutBTQ@mail.gmail.com>
 <dfa8362e-0dad-4f23-9d2e-dde03cb5facc@linaro.org> <CAEf4BzZ=ahQNtA-1KdZFRONXMOEkV9Nb1OUY==JRQCarkbMM0Q@mail.gmail.com>
 <5c7f4a5f-fe5e-4367-9c60-86f1818346e8@linaro.org> <20261126180214.GB809232@e132581.arm.com>
 <9a471409-04c2-4f6e-aec9-0b23bb9b69f0@linaro.org> <20261127111128.GB861809@e132581.arm.com>
 <20261127112426.GC861809@e132581.arm.com>
In-Reply-To: <20261127112426.GC861809@e132581.arm.com>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Mon, 21 Dec 2026 11:57:21 +0000
X-Gm-Features: Aa3M54pR-76Z5RdDw7DraGuD4p1L1TbjmqK7WvCRPT23vb1v0mHZcE6XGuN16Y4
Message-ID: <CANk7y0hknQTKYwak=nEq0SWVUHQky3hY7Bq3AyS7fD4jm7sYjA@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] arm64: Add BRBE support for bpf_get_branch_snapshot()
To: Leo Yan <leo.yan@arm.com>
Cc: James Clark <james.clark@linaro.org>, vladimir.murzin@arm.com, 
	Mark Rutland <mark.rutland@arm.com>, Will Deacon <will@kernel.org>, bpf@vger.kernel.org, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Rob Herring <robh@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Shuah Khan <shuah@kernel.org>, 
	Breno Leitao <leitao@debian.org>, Ravi Bangoria <ravi.bangoria@amd.com>, 
	Stephane Eranian <eranian@google.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:24=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Fri, Nov 27, 2026 at 11:11:28AM +0000, Leo Yan wrote:
>
> [...]
>
> > > If any sampling BRBE event gets scheduled then the snapshots just sta=
rt
> > > skipping and returning empty.
> >
> > BPF program can be attached to interrupt handlers (even it can be
> > attached to PMU interrupt handler). As you suggested, we can use per-CP=
U
> > flag to return an empty snapshot for the nested call.
>
> I should have distinguished the two cases in my previous reply.
>
> BRBE driver could return an empty snapshot if a sampling event is active
> on the CPU. In free-running mode, a nested call could do the same while
> another snapshot is in progress on that CPU.

Hi Leo, James,

Thanks for catching the PMCR_EL0.E problem, and for the free-running
idea. Not having to mask NMIs or stop the counters is much simpler,
and It removes that problem too. I'll work on it for v7.

Mark, Will, Vladimir, before I respin, could you say whether this
direction works for you?

Thanks,
Puranjay
