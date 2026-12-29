Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507185;
	b=f+9xf5OPs59ZU5sBH3QTj16oULUoOuyV1WTffJgKFvBkqGJii+srYVaGYtYjMk5vNa7v
	 FbV0Zy/k/xKadp7dChh+gucViDdhisQEIDwvJLt/znn3fe6r54rg7dagtE69QK9MJTM9F
	 lRhZPMRn6+wbT3+HlGJGGNjj+kqNDNaiG1WYsDTypP6RIC0JCYptuPmVVwB12b7MJFFjZ
	 PdHI3VH5UeSlFRTxVJ7NTH0VZ8I05Fn7yugs8RvXDQTn/kSGhhnTqFhHz2hhB7b48PSky
	 Muc2SMtNfpUELam56MmHJN2EYN/O1vJGfWcQd8VvYSttxSnlo3gaKAoVyt3FD7qJJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rKxfKTLb/HPvXdoTyH6KqWtJaj2Pl4yN31f9lZYoFFg=;
	b=HsxA+VZH1C714WdlujUZheddyF3JnGoJDrdtLA++u9SHvB9gEafjghURct/alz1mLzkf
	 7pfMNeXEZvxLRHyvO2hINHPy/RZLj3v+ESfPkJZ0e/InyL2J/YJ2hLld35gb5sFPep/mC
	 XDEgesS3zmNF6VKm3Wu9HpwnGwycpJRLXk3Qvb5HiBsNufKGrZXw0/lq++sqMooUOP1pl
	 b4LZX/bNL5u9ouptK0YDzPPqgNoDIY4BGQiJGLoamrXIj7WBNcVBuLL2JvVlu/t+CRgMV
	 2rZpGv9kjS+YTD+qeEcB/Zp2CpZtB+tZK9DX0LyJOForA+0lefsam6R3fh3kmlQjQ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ8FDlln;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015BA606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 015BA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ8FDlln
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso11430384c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507184; x=1799111984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rKxfKTLb/HPvXdoTyH6KqWtJaj2Pl4yN31f9lZYoFFg=;
        b=CJ8FDllnIAfKWNXQCp0tVpVqcxSgp3BZTBQMdTwxYIT4+qwnOT+g6XzMptZbw/Lqit
         JZyDE98phwGRcZDTwVY+88pI5LTm4dCXuoywWCa1LIGy7B/ca99CuFZEEIvKZCgCuBSq
         +QvV2oWSbVjXC5b1cPeU/67KgUZD+Qs051ZZOW/nwtH8lEdmUqhUzOIlUiXRjMDa5i+m
         gXqLqN/bai6S7htj1F8wGKPz6iACXXBZzp+XNKsau4ALzUJ6bxVLzEa0IVDQqlbjxHT+
         K+DCfwN45/0OmFgO6G86CBEQU3aEnTPBb7z1yZu7v1SmeKgICA0jQOMoXosXiXzsZ6Q2
         Ypqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507184; x=1799111984;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKxfKTLb/HPvXdoTyH6KqWtJaj2Pl4yN31f9lZYoFFg=;
        b=mWWiM/UJwLbwROQORecJ1XJABbQ6Q2FEmevX+RUBqW1FkrCSq2dwhaOA9rtxqcpdvW
         RsGhVTwMy0Vl2kx5yoLnqUosO+mwKQPQB6RRvK8KS8gVJo1SxiuU7A1LMHZMQOqMrl2g
         obH7XdUXwh5Q3a30br+VMjvSaTBrE9OFajHzHjUEzOLPbJyuv4YjNsGolZ3+BItHeeQl
         ImKwVqvWKaxLgmxOH7vZs4M9L+2K5m6bMkLBNf4QogcfItORg1MJDZ7UafLQ7Nc5LCso
         M8Ig+z/+iJWVOjEW3tqjQehPxeRrm5+AFVFj8569HaSwiHQfUYz5rzFUMI8B986U6mWd
         7MiQ==
X-Forwarded-Encrypted: i=1; AL+hErERxZxsRgNKX4ipJ6ZuagESkuEeq2imP0IaFk9FlAjBNMMaugONPssoMzHOSPzbdwefMGZ3Cv2U6iC1UBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiHNehQhmC76gKBrRv0IUw+OdqgUKJqqpxiEc/RKkIAixlWu+a
	9WcWKH2+3TS1o2dE3zfuTv7uzp5k0vS3pUoiMyYS0/+G2hyL3L+r1Axf
X-Gm-Gg: AZFdTZe3X7umGPwF0RIPELWBG009H3xC5sd8vxFZNS1GbYLSoczY2huVGQYg/GC9lhd
	djaruXg/jTKqqJiVSb5mg27G9fkLRvGIwxDl0uLuvEKCYBYND33xY5uQzliQA4jeJycBMBZdoK5
	m78iQyqWchK/ajK9u2XfibjrLHShVAie6uxIoDHpw8gz6/+IIqCdPbF0fNz50QU9o+p0xV3vp9B
	/S8xBH2l2IWSdjiEzKBX4d2CjapR7HHPyQmF+xEKbOyf6ZqIao0y6PhHPoLp8ng03n8NuowLFNY
	JEbAxKc72cD8Uos5V0XiFlUfsDLVIlMK2pB1psg1VBtZAFieSmR07518PxCt+W3KNaAgAJISx0X
	lMrgK5VI34mG5JHzJWAUL+/YhQTpKgGQsAlpS/Tk/9pmi+6D916p+hLTQsTIkMvJlGZY5DDt3+2
	ItRc3eiek/Qoxegp6Ncjzms1MH9DJKeKilY6InvQKTZdp8q8vDOY5j/fX+xTTweLv7cQMl6qPJg
	fGcDZsnswTZ57S9GG1m4E7lEwwLhcPxH90293tJbqW4gMF6ZG/QwvK8aRVjx2+l898jFhhGttFY
	JuXef7vMsLwxlzgB0lli6oHTF8NV21muVd5FovR7jD+uNDfLn4VZWRtFttO2UR33waqkuSs/Q60
	3BZybbra/Y5l7
X-Received: by 2002:a05:701a:814d:10b0:1b6:2b65:a574 with SMTP id a92af1059eb24-1c9b7bc8367mr21791593c88.19.1798507183822;
        Mon, 28 Dec 2026 17:19:43 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:bb70:e651:6570:98f5])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm90678335c88.0.2026.12.28.17.19.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:19:43 -0800 (PST)
Date: Mon, 28 Dec 2026 22:19:36 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Lalit Maganti <lalitmaganti@gmail.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
CC: Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
User-Agent: Thunderbird for Android
In-Reply-To: <20261228232159.4725-1-lalitmaganti@gmail.com>
References: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com> <20261228232159.4725-1-lalitmaganti@gmail.com>
Message-ID: <9AB7594E-E96F-408B-856D-75D6570909DD@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On December 28, 2026 8:21:59 PM GMT-03:00, Lalit Maganti <lalitmaganti@gma=
il=2Ecom> wrote:
>On Mon, Dec 28, 2026 at 06:50:02PM -0300, Arnaldo Melo wrote:
>> I'll post a series for generating Firefox profiler from perf data as
>> well, planning to then move to perfetto output from perf data as well,
>> not using perf script=2E
>
>Thanks Namhyung and Arnaldo for looping me in!
>
>Sharing the protobuf encoder within perf sounds great=2E Perfetto only
>needs varints and length-delimited fields, so a small generic writer
>would work for both=2E
>
>On moving the Perfetto exporter to perf data convert, I'm generally in
>favor, but I do have some reservations=2E
>
>Mainly, this comes down to perf script having a lot of shared
>infrastructure for filtering samples, setting up callchains and so on,
>while perf data convert only has the bare essentials, with each
>converter setting up its own session=2E
>
>Specifically, I see the following missing from perf data convert:
>
> - DWARF callchains: perf script sets up callchain unwinding for each
>   event, which each converter has to do itself today=2E The JSON
>   converter, for example, writes empty callchains for DWARF
>   recordings=2E
> - Inlined frames: perf script shows inlined functions as their own
>   frames by default, while the JSON converter never shows them=2E
> - Symbols: options to point perf at the right kernel image, kallsyms
>   and binaries, or to limit the callchain depth=2E
> - Filtering: limiting the output to some cpus, processes, threads,
>   commands, DSOs or symbols=2E
>
>The first two in particular are very important to me=2E
>
>Is the plan to port all of these over as well? Ideally they would live
>in perf data convert itself, so that every converter gets them and
>matches perf script=2E
>
>The other nice thing perf script perfetto does is open the trace in the
>Perfetto UI automatically: it serves the trace on 127=2E0=2E0=2E1:9001, w=
here
>the UI fetches it from=2E This is really nice for quick iteration, and it
>would be a shame to lose it=2E

I don't remember right now is this was implemented in the support we have,=
 implemented with perf script, for generating Firefox profiler output, I re=
call we discussed this as being interesting to have, to streamline the conv=
ersion + visualization=2E=20

My interest in this is more recent and from a blog post about off-CPU prof=
iling, so I did some experimentation, there are even several fixes to send =
separately, it's here:

https://git=2Ekernel=2Eorg/pub/scm/linux/kernel/git/acme/linux=2Egit/log/?=
h=3Dperf/offcpu-firefox

I'll try to resume work on it to submit in a more formal way=2E

- Arnaldo

>
>Would we want to support this in perf data convert as well, or keep a
>thin perf script on top which does this?
>
>I'd love for us to align on these points before considering this
>different approach=2E
>
>Thanks,
>Lalit

- Arnaldo 
