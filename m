Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797315197;
	b=zk/ufe93C7NihM7Va4/9xzp4/0ZvZXdtOQD9ygN3T5QCw29h/Dd1KsyVDi+qwcDZK0zd
	 Df/6HjbkaccxoWMf4EjozdZBnisKWp4KpPxdVAR6AGJhTC04tAD/mrmMnqEak2tY9nG4Q
	 QYxPpz4kB+DhGwIpMaKBNk5T20ttRm8IGVczRITheIa8KjSyWznWqB4lT5v66U90h70gI
	 pgT6P9a1bjdubfI757fe7A7M9M3nDvpAroiJvwOZLMut0UM2WdxYqjVzuMooLP9oIJwBa
	 X0q00h0eIe5JWLdisQpUZ0WMXhRWY/Q78QA1RFALikHNJ+Rojz1YVLl/p0RIG93JoYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
	b=xGMYTRtWPUKpCb/uPdl9R+ZDojji3O4PIMREcKF0a5ASfAW7JWdjvO3LVKCjG36IPCg4
	 Du6mzEMamgoXOLlYXEu7rmeTvl0RG0VVqrhPe/NgTMAWfJuD+eMqVoU6sgX5nMCHZoqgw
	 cMtIc+hSPqOdt8BRUctd8PlPNyLZkl9y/ZKAsbZnyhnVaCQ5VGHXOAKMI58a8wBMWGhZs
	 fO3yGSlXj8YFqKQtMNTDJQLNdYCqYvpvGaOsz4QnkChtg4lDhfcX6wdU1evsimJVQ3/QJ
	 Srt8JdjLch6AuZmKmyy8H/+EHmOIboltGVe5fd60e/h/65hYkhZqlSFDDYAigOWyeSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VijhMN6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54B8606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VijhMN6P
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so300694a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:13:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797315195; cv=none;
        d=google.com; s=arc-20260327;
        b=q4VloVw/rxlh6DuYkUoo5Nv1Ksft8XeMBtIkc+wkyo24befNDlUeeCfXpmb9L4vYkS
         OIrlQqfp3KC0qUpPiEAgePAEvCZvzHJnEX9klaXTQghI2zCEaWSR9k/jyTJMLgxIce8q
         3jmfTD1z8Aki/iDMOxVTTz4q1/Kz5MkHB2c7OXeo7idKJGegrYqxQt9o1MTFo0jb1097
         Mg2mKPsfV1EWnn2TMIXXv6Y9Bysjtjurr63eiKa099/FwM6TweLc4URAcFhi68/ZsWDv
         Ew/LjjrQ6VeODVWqNUfu+dSoDw8jlChuK+OfOYzkrVUksOwNjB44Z0OVT0mNIOu48mul
         kMLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
        fh=TB9HGQ6MIvmgCttAT3ZIn1pY0Cqie777s9g+94uGzcg=;
        b=ZEOEUJ7hVdLxjhszGc/+72W65PmJ/rfKD5OL9/tD5WGpGx2czabM/Y5DsSTFpz0k4F
         GEOraD7lYFI4vLDUus8T1vSviuDpm3ygbbh7e7BLK6zz5yE5/XygItSlJ/oCUfDDWhcI
         6w5oysYv9O1dZ+TTdFfiZsbEu3qpWx83l6HW/jHOpCsD88wvuzd/oiEZ+9IrBRuqAPdr
         v0p5SlHVTa5L064rUU174CtAzIRg4I68svSeJdkGbCISiaLL9vaoHm6oc3YmXUZLqcwo
         jZijhnPqh0gALS/uECCE1eN/O/thCk9GYYbjziOoWX6F7qKQLZwydrzkEDiimi5jDf6J
         WyUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797315195; x=1797919995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
        b=VijhMN6PjOaZfT2154utRYZav0tcfFWm+Lo2duj9iUKTU8IIgHp8rFqns+X7MpSBGZ
         d5gn+vfEwTsS4HRmBN+qbYRn1xPpswEvSX2OhxdKkrrMzHigZVzkXmgTx0nqTYJgkfKQ
         LxK0It0iJpFVbHLfQp3weNXLAELMEpem/ZGNpl/O0C4dGOUq8DmyIpl9Y7AAGznETOdp
         HrLTSkimH2Tu5vMq2+W77qAu+i0xwUlsIUT6xOOh2jZdH5rMyK+moxzqpIERhm7SYZrD
         75gw6llndrFtqzKg1tIzYd1zHP5QxT0niuG17DjRXXkikLRU1r2OQJFCjmfpIG4RKiTv
         zsdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315195; x=1797919995;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vyGdNYF2t+3KmF1Zj6ub+WzctjTyyGp1to/Jf5atk8E=;
        b=nSlqPrRyiiDGwfFNrb8WDj/HvlTW9OmhBqd3ZGmg+bBVtwzhkU3LLyNpPicXXJ70ki
         iGTh4FJBRhf1lTCKzP3Z2M0+hmKLGpr8LrCaKsv/z8rnbEHqukS16vRn8Kiov9cEv0jX
         wQ/skGUcrQf2Nhq9bRAZiYl4+HKZQBRlXSN32FNHFVw9u8dGT2QLaS0NXU4p8HdoMEJ2
         LRvqDugdjnsiKVfW4OzQXpE8/C4Rsl4tKd/lrtbwpcAk33zLSgi41u+GUA2JPp33OkuP
         RF2qPClv+ZjnbQzLVdkel3IGGT6cJr30hOzK0P7wvuQc9huKUXrlpJvAOAzyQi1P10Ig
         cvSw==
X-Forwarded-Encrypted: i=1; AL+hErGT9VoyDmCCF3vZrnwXXH6sEjpRoWcdDwbN6G8v93WSCV8W2JtUufSKTPIUK2xhRAZFulW1qCGuygcCxBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z93Lz07+smGYSCOTVnYAhuhhi5f62zBCUBQb4CeWAknGBZkyPLC
	Kxx5/xjRMpxecYa1yo9Ijny3p/7aANV7LdexuAXwGsdJx9qs1T2CCqml/IY4Wj+RtUxpS66SLM7
	nlSPx9itBCK8WaSnSkAlUczuH+M7GD1M=
X-Gm-Gg: AZFdTZfFFe5uLjLTi9S3lXqad0nIdiFNgCPXhooTd43eAKA7I9Jl193tk8UxY0F+mWK
	Yhv9bekBpSmTLchVXKl6RlNznJf+ckGi0oVMRyq+ZqBEYVuuRo9F2U1Cl0lEACU54ot2DNZSQvs
	1hkYac7CK2AanUUVp6Tb1t4Y1c9oT7+BxAiVwo+Ac0Vr5gHIhMtnLj4ZTRL42vP08iz1kdA1hSK
	y8NsuIsLrkWeNaJY3DiHtPnH6/8mN/syE+FvmsWJAGwN9x1BkHm47ywkP+wJqi4QHDJzHlx/eBP
	dnePK5J6346yWFwMI9DAhDUUct6ATM9r7cVnIFur4VQ7Lj49STAZYRdFL+fgLyt7eDX8ETT0Lxb
	pSzgfuOairQc/ViCbVQ8li8UN75gS9O8N+6XZBACoanJu90Qy34BFEMhSIU/KntuuLYNhq8LIdi
	fKHzB3WH9e1JNYf5YZgQUEbTk=
X-Received: by 2002:a17:907:5189:b0:c55:a853:5d98 with SMTP id
 a640c23a62f3a-c55f3853f3emr506263366b.10.1797315194808; Mon, 14 Dec 2026
 22:13:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
 <CAEdQ38FE-+FPt1xW_eStpiQT+W0f89Hzp7G7oSSyo+1HqaFtWw@mail.gmail.com> <ayCsxEtrZPbJ6t02@google.com>
In-Reply-To: <ayCsxEtrZPbJ6t02@google.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 15 Dec 2026 07:13:03 +0100
X-Gm-Features: Aa3M54qM2TEGe9xwu1n4JAimigQ7rt7NmZqYhT70R7wsy7WSaYbj_iP9CZ7z5yY
Message-ID: <CA+=Fv5Rr4KAf5Tx522REghHx=YiYCh7yREvgQha1SvjK7Om7kQ@mail.gmail.com>
Subject: Re: [PATCH v2] perf regs: Add alpha support
To: Namhyung Kim <namhyung@kernel.org>
Cc: Matt Turner <mattst88@gmail.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, 
	Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Namhyung, Matt,

On Tue, Dec 15, 2026 at 3:58=E2=80=AFAM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Hello,
>
> On Mon, Dec 14, 2026 at 01:41:06PM -0500, Matt Turner wrote:
> > On Fri, Oct 16, 2026 at 10:02=E2=80=AFPM Matt Turner <mattst88@gmail.co=
m> wrote:
> > >
> > > Add the alpha perf register tables so that -I/--user-regs and
> > > --call-graph dwarf work.
> > >
> > > r9-r15 cannot be sampled and are left out of the mask. Perf register
> > > numbers 0-30 are the DWARF numbers. The pc is DWARF 64, the column GC=
C
> > > uses as the alternate return address column on alpha, so libdw's
> > > frame_nregs is 65.
> > >
> > > Assisted-by: Claude:claude-opus-5-5
> > > Tested-by: Magnus Lindholm <linmag7@gmail.com>
> > > Reviewed-by: Ian Rogers <irogers@google.com>
> > > Signed-off-by: Matt Turner <mattst88@gmail.com>
> > > ---
> > > This depends on the kernel side, "alpha: add HAVE_PERF_REGS and
> > > HAVE_PERF_USER_STACK_DUMP support", posted as part of:
> > >
> > > https://lore.kernel.org/r/20261016-alpha-perf-regs-v3-v2-0-1765474222=
6a@gmail.com
> > >
> > > --call-graph dwarf also needs libdw alpha unwinding support (abi_cfi
> > > and frame_nregs), which I sent to elfutils-devel:
> > >
> > > https://inbox.sourceware.org/elfutils-devel/20261012-alpha-v1-0-46760=
216dfb7@gmail.com/
> > >
> > > Without it, libdw rejects the thread and perf reports the error;
> > > -I/--user-regs work regardless.
> > > ---
> > > Changes in v2:
> > > - No code changes.
> > > - Fix the link to the kernel series, now pointing at its v2 (Ian).
> > > - Link the elfutils posting.
> > > - Collect trailers.
> > > - Link to v1: https://lore.kernel.org/r/20261011-alpha-perf-tools-reg=
s-v1-1-2a5940e22548@gmail.com
> > > ---
> >
> > Arnaldo, Namhyung: do you want to take this through the perf tools
> > tree? Or should we take it through the Alpha tree? I would like to
> > make sure it's in v7.5.
>
> Is the kernel change merged to the Alpha tree?  If so, I can take it to
> perf-tools-next for v7.5.
>
> Thanks,
> Namhyungll 19 failures are known C-variadic cases reporting E0658. They'r=
e scheduled for the subsequent opt-in test run.

New regressions: 0
>

Yes, the kernel changes are in my for-next:
https://git.kernel.org/pub/scm/linux/kernel/git/lindholm/alpha.git/log/?h=
=3Dfor-next

I'm prepping the PR for 7.5 merge window now.

Regards,
Magnus
