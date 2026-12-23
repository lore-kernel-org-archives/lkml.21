Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049790;
	b=WCSJ3TuYj12DwXt74mxiAQhPY6mkgq8DITxzJXzm31cMde7B0M5Hczb7mIAgdeI2aQwH
	 rJZXdP+5yyv4R66dc7YShFDuZCa8i8jB+q8ADIkPqO70TEF5mGQt3YK9MfjaX7jLvDyC5
	 ZGso/T4seJPvbW7AMtFJx8kQlx0B26BXSga0LvbTg5HIz1+yfZ7eBG6kxOWjDMAEcvw/P
	 tgmM4jPEqRtUXJ4G7JFfXCQ4gaGvYxbQdmfQHquA5KVQ8MWvzkMkll9jJiRyeU7MowDkO
	 e5kbm7BvNlAlxqgeiniEM5m9uBsJS0pS9Kuk31XjchJR1OHELHVR/swS4+1wB9cZTfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fWdU/galajmJuyIDwgDs8Yloyn40V5KjSz9yabZFpb4=;
	b=wOPzAuv+BbxOMbs/L9Z4Yq4l+NPujIu9veoDVJXzKBzhvhPWYFZUW+Wo4YtvjLZbI5pf
	 m9udzhhqx6e6O1nfBaUptrBavBSqLQOD7+OWnoanhcl746AUo/tTW8zcPD/Ebi/52eYDt
	 WaiqFhpMeHDV0uC1H8rsD9TDxetaY2+/S26RcdHKk76/OEJEyt2xKy2J5vuOJwzAbmUvN
	 GGigYcfKozA/CInJq8PTV+Rvmn/8HrQq7GZw4zdhnCNbQ3Ni1kWczwc7HVZQ6se2TM+0C
	 uDi0wAafITCW178Sui0G62rcWGjeMvr/q2yXO+tEfJ4YXxMY1bv9jM0WKNXUX9O8BLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=GrVT6Wc6;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DE9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=GrVT6Wc6
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so3397232a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798049788; x=1798654588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fWdU/galajmJuyIDwgDs8Yloyn40V5KjSz9yabZFpb4=;
        b=GrVT6Wc6YVGJ4ZvTz17L48vw9awI7z1nkwvTKdCnCd1Rp7NrNKsxShGtNpzMIgveT4
         pia24MDETtu7SCNSHXJChKqSUywARKIu1p/lgMYnQEVa5TkzVxjHJ9fYmlwUg6vpxuQb
         4WdXmtjpJNqMBadFbrjRU0AS5z95tecrNJ1tM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049788; x=1798654588;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fWdU/galajmJuyIDwgDs8Yloyn40V5KjSz9yabZFpb4=;
        b=qnK4oeuB/NiJ7vdhax2l3ZVDfWT3g2yC8q4JcdPzeV7IxogZ7ECCZKKPXs3y46ySIi
         MF/FIiZA3vC73LgUcPoHrLmOcFKI5iouktUbUDH/sdl7ygdyYBFU/VcQxbtxTulG4Qcc
         fr57adNs+cxj6Yem1LEbI/J/KNeFNDpHxPsfdaFbcO1GkNi03ELnfCBj6zHkthdzj1UG
         lJbUrOSRciFNlmQ1iqPW4tcFEhT9+r6pvfTgKszx6CQBARJRjwgZaK7R/dUC0AcvzbjL
         As/Yh86Nvad80/82lnM8pvevBYcrmDI6eJe0ER4UXqgBtzgjLP7+VxsczfnYc0Q1yl86
         3dBg==
X-Forwarded-Encrypted: i=1; AL+hErHxwA14zgDZVUWIqvcq1wlbsDOR686yX6+BlsKn3Ed9USpSXKRE0iA+uvgxvVDnirrILeAgyAYlYkOsG7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uESiv82TfPMgAzHm9ixSx73Oe+R0PWG5YPWmjZhr3MoSVvxeChr
	Lg9GwVT/axt1fv+P0liiFnyoIFgAlzaBSNr67vsV/gG6OeWB1PGIAtYyu/iSwewmBhZrZ1w/QiN
	Nq5p417k=
X-Gm-Gg: AZFdTZfn+kL0EFFr2NvwwMV/3jYYVZv46QagnKEgySJbrnKuR/v8zivz4keP3OO1Tzj
	XpM8HRZx/QJf38zbMeij6CweCz5mHUnQaJqkaDaRIhRl+HdOYHgKXjdWpTs8/HQX7BdIbZsghUE
	MKfvc51+u9q/kTzph7OVy+VH48Pzgmo+wDGw4oW5/AeE1eUrg0cWR80ETTsowHFTbKBs+g7RGbp
	f/BTFjpB3iLXkv7toachw+JeUHpYnsBTHD0KWU3UEiCJ2uPMJl8dfVu2xzhwbVxcWjlwdPWto3J
	4yTsTFxwnS30IciZrytl2GfTnQRC/1TtnYd+AlA0xAnl8drhiS/Jdxx3lUd4YGm82oQfE/Af+CE
	sgkp9TLHyo4mMlWQdZXtA7C0qDOpkwfCcQ4Ge3Z6qsziOJxHbS5TuHI2ugZ+lpeTUUI8fiK+vIS
	m3wp7RO99TeueovwQijEgGYfdmBUGaU+0n2BN7hM5fpXYoQ6xwCtlYufI1o2r3XyhXBIswHntt4
	nWyAdR43DJbvyRFm7LQVn/DNeXM74N4Ftwd7EQEJ8+wcFUA9ii8pC1T3AgVZdNS2MUhKGcSCKke
	01Mn8g7NFnTgZnSeCQNAnvpzBIZqMbhW2jRWyGkD0u1E68lVKcfl8K8UpuhqQHzdaI4Ux9kNxBz
	xLCifvuLbpU7I6kAWRmKTOvMf
X-Received: by 2002:a17:907:859c:b0:c51:e671:1263 with SMTP id a640c23a62f3a-c59ea8041d6mr424216666b.14.1798049787875;
        Wed, 23 Dec 2026 10:16:27 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec36sm348453666b.75.2026.12.23.10.16.27
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:16:27 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2438761a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:16:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEAgoMX/+VfZGbziKIcCwbNDImm22UpkmiuPhPog5F4tlkC4xsyuDdqwxtT1Kt7b0HUMuyggdpsSIwpbRk=@vger.kernel.org
X-Received: by 2002:a05:6402:2423:b0:6b4:2960:d38e with SMTP id
 4fb4d7f45d1cf-6d30083aff9mr3765293a12.26.1798049786978; Wed, 23 Dec 2026
 10:16:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221232859.188683-1-namhyung@kernel.org>
In-Reply-To: <20261221232859.188683-1-namhyung@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 10:16:09 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiYTsM+R4rL7j3YN1XXWsJUwMdFYVs+ca-E73g00nhh=Q@mail.gmail.com>
X-Gm-Features: Aa3M54q9gLPbRXYdw4PIQHQnjOm2tbCpUyJsIRowy-GtzKIEZLTs0vViVMx59dA
Message-ID: <CAHk-=wiYTsM+R4rL7j3YN1XXWsJUwMdFYVs+ca-E73g00nhh=Q@mail.gmail.com>
Subject: Re: [GIT PULL] perf-tools update for v7.5
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, 
	James Clark <james.clark@linaro.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 15:29, Namhyung Kim <namhyung@kernel.org> wrote:
>
> Please consider pulling the following changes in perf tools for v7.5.

So as pr-tracker-bot already notified you, I've pulled and pushed out.

But only after pushing out did I notice that this causes a ton of
untracked json files:

Untracked files:
  (use "git add <file>..." to include in what will be committed)
  tools/perf/pmu-events/arch/common/common/legacy-cache.json
  tools/perf/pmu-events/arch/x86/alderlake/extra-metricgroups.json
  tools/perf/pmu-events/arch/x86/alderlake/extra-metrics.json
  tools/perf/pmu-events/arch/x86/alderlaken/extra-metricgroups.json
  tools/perf/pmu-events/arch/x86/alderlaken/extra-metrics.json
  ...

That may actually have been pre-existing and I may just not have
re-built 'perf' in a while.

So it might not be new, but there's definitely a .gitignore that wants
some tender loving care.

           Linus
