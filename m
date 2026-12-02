Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796247746;
	b=cPWGCrliMjigaa6G+kh6RmNqDP8VcAJsiRujpRpCHKAafYHeAv0/i1Dt0AiAbEGwqF21
	 0tRYIgTktfvNNjIc06s2BAtxH2c+jesYP503NDjjfH11SCtsaaIETIFBwWnGXPHZ3T2G9
	 AzhQpvTKSVTYiSWuoCJHOVLtIpYv3xwZFzy4cWK+gve9WEVx0eqqyGI3oAEFMOjjdaylo
	 4e+HIX9y7ACIr6sXqE4fxO9LFe0FKDo1XC1LUBzJ2HNSRxlEw5qbyhqPSHLTBPhYBiO/P
	 rYJgdPs9QvgT8uM2Lb0ZDJctt0CkzzUmFt6A3CH1x9I4WAgXBWQio6bY7qbMj7zYxQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
	b=W+MsqFLDCU/yTQD3pCFgrOKA1AqdZc6gIYj36OR0H9MnJWLcZQ54Q7gWyfF1tq7Go3eW
	 ERW7kRyPfGTvRGzF3UeCakV0qXOxSoGSmdTetgkJhwQO8VCsW/0cOpxwNdWK/i7wlQo/5
	 8QF75Hq7mOvceYro0zQsHcMqdJPjQ4+ktusvG0yqhfDn4hPgfcMWvzlgKzvLeEsACJGgf
	 JbHpbC/gZcH1Y0R5eJpg9N+Au0FVHtsU1L0tWvJriDZo2gB97ftxQZfDQ7MhudsbQSflq
	 yIwY7hTgltG3bVYwftPCKaehwqNC8okkD6mKqKNafzhqw81G9R54X7muJWlZt8VygDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=joelfernandes.org;
	spf=pass smtp.mailfrom=joelfernandes.org;
	dkim=pass header.d=joelfernandes.org header.i=@joelfernandes.org header.a=rsa-sha256 header.s=google header.b=Q4XcUwQX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7606E606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7606E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joelfernandes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joelfernandes.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=joelfernandes.org header.i=@joelfernandes.org header.a=rsa-sha256 header.s=google header.b=Q4XcUwQX
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso18502715e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:42:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796247744; cv=none;
        d=google.com; s=arc-20260327;
        b=mK9kCro1UkUw/ehb1/6ALmnr9cXBkmDvy+FwX7iDHeN88bSFUyqu9E6hLMTW0Wlwpd
         ooFIjzvcQMR+myAHqemjfXAeZimHLsbHW5FhuuWi/gHKqk9yTUmDoaA8BzRsEJDINxUs
         ilrIr8h9adCZY62+qB1yINuYWBqneLU+dz6jOMxAyhnLoUaMOdTHzgzY+x2+jZ4y9StU
         H4gqd15kGWFQTjQBt/0iVVeEuggR2cGnnQGHj1AyPKdSpasjAZNhRXSL90MFnbK5CClR
         f7VqNHE4fyExYcwTs8/N1WAIdWqTkFVD3Pv3xwtI8tFukWZ4qSR23e45N0pmmBKmht9P
         +CeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
        fh=bXOzGUDbgPr2t5h2fRR2EV6R5Bv6Ju3Enr12DopXKbo=;
        b=Pf0dadhshL+vRqUYtotwf7XbueiWxbv0RvslTq9phfzZvDwk9WUSL5IN9EaZlSk2hH
         YSgaO5mPzh7+gRaZsWIim3eO2/CcucWuUO0ccnGl7t1CcroN1r3fQNxjaOzCj4aUryyw
         Yz0ZEc3XHkhmm3QJbro/a2QxELk6pKhnBctMqikGLK72gB+5hwwC5iOGGeRTgyAVgzWF
         Q/PyGdEaMyOr1kkHuYl2HzOTTi2UCK7cQQLGW8Gv9PBX2CCB1nU/nNhkm3QraShGesGJ
         8I6dEe+d/+MnRpIVFMKySJK91a5zNWfcptt64EQVyB8HWgZ1XypntymVdeC+aOnd2hEQ
         9svQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=joelfernandes.org; s=google; t=1796247744; x=1796852544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
        b=Q4XcUwQXIJc8q+g9v6RiJBS+WaptVIgpaz4pOblxKj0owsCN8EffIxKl/cOgNcbq71
         KzIDYWCLr3NLyv371nYQhfAvy8GUV7eHcdMof83TzfCv9d++4KQ9stDVpKz3B+XU8J5Y
         YHArunELwept+a9PIpJJ+k0C/ooIi8ZKsYkMg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247744; x=1796852544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eAxhS8w7PkcaE8R7J/JFK85gr47HyV9f6jWTPAQ14Xc=;
        b=Ku93yoIVEG9JwVw/1q9SWODTGrprTopOQO6u77bKEcrooZHB1tMhu7isjLtOUhmVZa
         SVT1ehleHQb9IOPx/1sRbnn/fJYfjvRqu/20H2zG0UJwqrAO1sw8BwkxF0pQe//dbSJy
         Td9YYqKnFUo+rNfdgg7HCKEVRj09TTphz7YfKL3HuJeJHmo2vgkkax6lebAOV4on2d49
         VZ4kwQUIUoMuhDWOGI80iE0seHhof2c827n+si6gZFlCvJ1WKrTGIkf8xfYHfRBSpQDG
         MKX3OioYuWfvja5CKLMrCScprPB4YMKnNxeIbWjqi7LdM7dmtr1Wdt0GqbIHbc4qSfg7
         TrEQ==
X-Forwarded-Encrypted: i=1; AL+hErFH+FZhK7eXO1jMuqNPgCU06jZAyOj88wK3HZbwRtTZmIXjJK89MWtqTcR4DSVLnfTT4tRetCHCV9iKuLw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wHoFcCH/32ZlMar8nizQ060Fg+rAWYY+aGrTDOAfqxA4zhvyK
	syr5xn0TvgpDjWAT/wz5iJeHeF6OXjZ0qKakKPQW3eDmSb/rosAnsONPZvWIalj06J1wGwbM2hW
	iV5EWzNcjR4pT/d0/AJly76zufyJ+1KNbz/aE8kh7Lw==
X-Gm-Gg: AZFdTZfaO3lSPlmd/2sedG2x5LPml0UtYnOMifO8uhA6EAbTQ1xesYTDTBCvCsnA0w9
	dXK1K2deLv8d7ACqHsU4bP3BnHyem2HG8rCOld8xvIyaGzBrMJcNoOB5V8gAM7bZKLX/kNkcWxr
	MgFORd2ZECwSSPlzUX9hqouf0AUiRm/iyqDwOk4fMOb6ZjDYaqw3WOHaMT8VeCFJyWehF6G3CR5
	p8eaE1iV/zVB/tjyiRZvGYv2wwrCR8MWu4BkR2JcBCXZiY6NGHAefp5svNM/zNU+GzRRuqj6gmI
	lgFa8Ofq5b3ZlQW7VassXv0SHVsNzixyRFOwWgEWE7/mgAzJYLamZ+ZbY9p31v/tW7XdHIHqNpL
	+3z7xkVF3cSuHj0iyTZwfBYYN2Cqb3iIef7CoCRXpyHMTueJeFoXczrO5IL7Iew==
X-Received: by 2002:a05:600c:4f0f:b0:4bb:87f4:3674 with SMTP id
 5b1f17b1804b1-4bb8880ef40mr1044379185e9.15.1796247743777; Wed, 02 Dec 2026
 13:42:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202170448.2675647-1-jfern@kernel.org> <e01f5660-ce6c-4323-bdb9-3b124259dd3b@paulmck-laptop>
In-Reply-To: <e01f5660-ce6c-4323-bdb9-3b124259dd3b@paulmck-laptop>
From: Joel Fernandes <joel@joelfernandes.org>
Date: Wed, 2 Dec 2026 16:42:12 -0500
X-Gm-Features: Aa3M54r2RZ-T3p1T2_el74Xg8s97p0-kZikPhPGVvO9d69ZkCZsNQT7DYLZi1uU
Message-ID: <CAEXW_YT8HcDvxnWDh3z=8bWRPwmJU5NsjgWCkgeaQnXv_KeqaA@mail.gmail.com>
Subject: Re: [PATCH] rcutorture: Run TREE03 priority-boost and
 forward-progress tests separately
To: paulmck@kernel.org
Cc: Joel Fernandes <jfern@kernel.org>, linux-kernel@vger.kernel.org, 
	Josh Triplett <josh@joshtriplett.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Shuah Khan <shuah@kernel.org>, rcu@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:10=E2=80=AFPM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:04:45PM -0500, Joel Fernandes wrote:
> > The priority-boost test holds a reader in an RCU read-side critical sec=
tion for
> > up to test_boost_reader_ms of CPU time, which can hold a grace period o=
pen for
> > seconds. This interferes with RCU's forward progress testing causing OO=
M
> > errors.
> >
> > This commit therefore runs TREE03 with only priority-boost testing by s=
etting
> > rcutorture.fwd_progress=3D0, and add TREE11, a copy of TREE03 with only
> > forward-progress testing, by setting rcutorture.test_boost=3D0.  Add TR=
EE11 to
> > CFLIST so that both are run by default.  This costs one additional scen=
ario
> > however it prevents modifying new and existing tests which lowers risk =
of test
> > regression.
> >
> > Signed-off-by: Joel Fernandes <jfern@kernel.org>
>
> Good as a workaround, and has the benefit of being simple enough for
> the upcoming merge window.
>
> Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
>

Thanks! Will carry for 7.5.
