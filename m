Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258956;
	b=MANFlslNDacFBPtpN4XrzQ7j4+KYQjbn8azEE9Ov4jDHQQBtFAT14Qpw9GqxWyHFrMUJ
	 s6EMzEKCw4CXoNwPe+CYnAhy9rQxty3cmDhlu/s/OpIVqXg1S9UqT0WW8RBuRzTGmWtH2
	 L5dmrPKVfHCfngy7OflY2odW/5//x1tevlFYjNQnoKV2xQeOsTC4OeirO4PoC94NJ3mVB
	 E2X4O4fqPtikEg4hmUXPK4+87JeCN6h7PsrzkVUGSJ5wTxiG9ZiKC38chGen2io9Nhl5E
	 fKB8fY+MrnqNM7IaAD/dGoXZkBwtEde7cUAM5autDO01/RDpI+AxkFTWerqWArjlAAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=91ejeMVeGuJJNLodepNH87UzY90q6XDnU6ceac2xs5w=;
	b=BOmU8R9jzsJJSmXIwaEy8yLUzPN6B/WoMNTgPHWu/RBgfGGdw5WYWvPCvoSavIx96EED
	 Csrak7HNuN9/ojV/fPREUycUTOmopqvSx4fJN+L6anBkLquOAYOOcHO+FFI0ZQhmoD0pf
	 CxNY522mD+TOFW3WcfZ5yZLEptwQ6QaZ3AvFegG8G2jPfxtTekMqqej8DIXtmFDPncj8x
	 2c/k4eTzjHL9aKXB8d8KDiaZggEtHm/njvZbyoMK182Q/8Ck+aa/A8DYhdal0FlQP72cu
	 HZ1jt+AFh/FGg67FQx25/FRL+/v9IbO0eLmC1cJrAswFGkgEIpIciSGnJpd2SBTzoPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l82UV/3n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.137
Received: from mail-qv2-f9.google.com (mail-qv2-f9.google.com [74.125.230.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E8660A260F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E8660A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l82UV/3n
Received: by mail-qv2-f9.google.com with SMTP id 6a1803df08f44-92107bd48adso7618266d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:35:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258955; cv=none;
        d=google.com; s=arc-20260327;
        b=ePwj6tQl44quHIPtRY09WRJQhYFQlavaFySdnet005lzEGxEfJursopZKkiXmEI12T
         tyyyAg+E9TqMXvkqUeThYkOdlwDZ5aUEEfddSZOjJoDdv2XUHzzg4u/Jna7lA0nkfVFx
         sOuaDzId3qmsm94RdLwEdVg+18NXZfBmw1LZY/fM7yYwWSdzOiRaxfYg7/XelEiUpKGs
         70byHzX/yqIEilJHwfYyMbvrFBjTeVx9cgVqe8FopV9JkJxUpN4KkDcAAJYhyDBbnv+7
         uFfUWCyyEL0IBwDVg+7jFLhUKBNZ8MUTfCzr/yfKjo/+PSCPHNU4VwqhQuXgJ5IZLvtF
         JPLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=91ejeMVeGuJJNLodepNH87UzY90q6XDnU6ceac2xs5w=;
        fh=Siem+bkMFpYSq2dB25U6twltT0ZOgxy3YQaNGAm98ik=;
        b=UwXF4RoVrnT4uCsaR+lppQFHb2T+nhK3hnW/RiFS/4adlaVmjEGz//84GqaWhmCsQT
         626cqqMykqr+zGu5Z3vVbiB/K/CS/NpQXM5eFKKhGMwkSAaVC2ZKBuRy6c84E1kcv5Vt
         mpd8KPNWM94B1uBySOo5lNsdDDyJT7yMeenIuBEPrVmuYF+nvh4J22kQvits1VbC8WnC
         A8dQQq/29frzl3sMwfdqnAbqwbcPlGtF7aHmXmfr1wVsYRakIQPKqakgP535/NjrnKlH
         YSqSeDsYegiE5cYdla2Ar73CcGujG3C4G8Pr6WnltgESJA2GMDFG2SpXHXWqpoqfp5BU
         sY1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258955; x=1797863755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=91ejeMVeGuJJNLodepNH87UzY90q6XDnU6ceac2xs5w=;
        b=l82UV/3nQb/49fpB/MIqdcmtAIZDgT/qpb2m3Wj0LbcOdLYNHr1l5jCI2JnXlcXcLJ
         hT8V1v+IfDvXQWgeXwwhvej6TUIBWO4i6Oq8XxPvWQ/V00fYe1+wp7DzwjzCEvHUkeRI
         ZHFVluvtnvu8EFHmXDnjiAiXEPOZttzWnAvhJUsmXzsPGRQlc+mCrh+c+BMNHfFoWaTc
         ReenPa+xkRmPEB+CNoZlvijYYTTJpi4hzAIPSedUq97WbXLa8BvnUprPNqsMUmJs5Yci
         dQO0cGwfhtqXWNJdEKiCP7FRvK3hG0l2Vas4oyHKsrbEGgmxASUEf+ApRwkjq1Hqjjfx
         8hAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258955; x=1797863755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=91ejeMVeGuJJNLodepNH87UzY90q6XDnU6ceac2xs5w=;
        b=1LYrxijC6ldrUOHjOmfgdwlKW6IztYfAcQIbhha7kZ1RZg+No/FZZvV1bWjyvjudwa
         bvxoN335qK5UEoJfEA2+CiM+sipJLWLMxXrwCd/Uj6jvOANdyzCtTPwn2vA0Vn2I0lJM
         v/7aFRr/2mm3kgAazTJgb70DY+sfvKfbUhipGE6kBh/xZj0RcAwCv9eLk+XbaHBU+p4r
         jUtgTMtaA7OworhuhRCZdNQnm11pT2vuQiR1Kw+zMW0KchN6D/D/tDPKE6CkRilFOU7+
         d5UZjifIgbMHJot8jr7LGqvAT1TGjaup9SZRDej7pqKkkx2hOMJ0/uJsDKIcMSkPvv4h
         fQuw==
X-Forwarded-Encrypted: i=1; AL+hErGEn0/8cfLRB2EUmZq9dYqDkhI0DU6dASwpVd/XPPsJxQHc9PYFC1H+tdwJ1fTsi8qYThJnAL1g/C0ATdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXItJzTmEuTCUEtXJOlU8oUTzwfY6xYN4lMtoG+gxkR8SDyYDm
	gmLjJZi9jvS2EMw/5XsDOtl1OldF4AbElX8duGy6qSPWDZUFfLxtmHSaXfiiOlZKKKLpcg649BG
	vQzROmOPROzgTLgEO8qTRo/YXn6pJbMvYpnLq5F0=
X-Gm-Gg: AZFdTZfUMOUWp4H8PKk7cYWnGJJa+XxUVSkgUGVPBXn/PNgG0vSF8daB/TRCQ9DFc/H
	Nq2CtLNeLo96qDD8M/wzGKSf7Fb2td0f1uM5y85n1Ih6b4JikmJa6+J/I+DigMkEm3/C489b8k6
	OMIufcmaCaqgWguCyTfXwA/Sg5mCDqdU9SMKmymCmSCA5vvSGgOM+yRK1BxHGiejvkcWZ4XvBtE
	+6pgiM+ebSPJRP2BqofruAJN3ZjnFGzGmklWuQAaj3Xi1pus2Cwqw60mS2IAFhLefQS8TwthLVP
	DaPlxXLhA5Wvt5wvB4HjrfDeI53p0uFEacAvdofs4oBGTVkM9Rc+0cCH6iiYTCaYsnrmT3Pr37i
	IeyMQ53sGo0SkxNJuFjSCmu1mleTlW5CaL1NG8eJl/3dhqyZ94Fp+0G3B9cJi
X-Received: by 2002:ad4:5c66:0:b0:923:d170:c3b8 with SMTP id
 6a1803df08f44-9241e29f4bbmr3423976d6.18.1797258954630; Mon, 14 Dec 2026
 06:35:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030749.1724864-1-thaumy.love@gmail.com> <20261214102633.GM2668804@noisy.programming.kicks-ass.net>
In-Reply-To: <20261214102633.GM2668804@noisy.programming.kicks-ass.net>
From: Thaumy <thaumy.love@gmail.com>
Date: Mon, 14 Dec 2026 22:35:42 +0800
X-Gm-Features: Aa3M54r-dtL9Uab-BUsor9BlGzwwOS9j6DqLxEppygscNls90nRLx5jpLyLENhY
Message-ID: <CAKTNovFvkwed-9BBPBb4ST1V2hqXwqOXrENU7HyRUxV3qLXgTQ@mail.gmail.com>
Subject: Re: [PATCH RESEND] perf/core: Preserve the hardware index field for
 missing branch stacks
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:26=E2=80=AFPM Peter Zijlstra <peterz@infradead.or=
g> wrote:
> I'm thinking this here needs a Fixes tag?
>
> Is bbfd5e4fab63 ("perf/core: Add new branch sample type for HW index of r=
aw branch records")
>
> Correct?

Yes, that's correct. Please add:

Fixes: bbfd5e4fab63 ("perf/core: Add new branch sample type for HW
index of raw branch records")

Thanks.
