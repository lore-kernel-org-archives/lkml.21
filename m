Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500123;
	b=lEm+AmmndCbozuyDIkR8wbPi1tyolEl4K3uMuWxgLK6wDi+wW7xz0DupKAE8LrHI+YxR
	 O9nxKQhJ6doUpmKcZizSNxFT0yHu1nwrpC+32/nf4ozsWtr2Gn1zACwLJ7cGhz3xbD1SR
	 FxAvdIpEb7JMI/yZBIYdsUIbXDwYEftM01UcRceCTKD1jjhxAP9mXKb1jDvnH07JSfdmO
	 qIUe0WmlBqtDrGWrjOXkW4XMa1iVqtBKE75//tAJRemtg3lnK+7K15YQLGU+jmZvVzogJ
	 4b0+Am08erXndI4amDFbf2xBjnnyJuZVdl+M9MEw3hWvYCnWMzYV2zblBEbiqS5VB2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2JnT3QTNBULTVcqdptuJKT3Gzm/yBQP5KAe0P6QFJ+o=;
	b=ThzSWAq9uzKlKQV75mEsM9b3Gb9U4uVGuTy76WP9R/oiHpUmCLhGP094ujbn/AA/Jn+x
	 MO7A7qkI5gLlTghjsLxM+V5+nLTbEhb5U1r10xTplqhIOeExqdSTyXnsp9jawmuMHPn/y
	 xaqdKhKFcrEZsGZmhIDMqMWPjC/xSRqXOyPUl7Da52oGAnNv/GWZj4oTyj35ShWAY5j1q
	 Kkqcin7gICRJkgjCG+dzhAToAViuXaSHKLKNvpgLbm5/Ly+gI2ZLH0E7uKzTKvl0HlKq7
	 ob3D6Hh4ETufGIpq5KEDFWgpn8CAysJQYNuFYuk+6I7qfHz1n9fi+Z0Z/kfoqo7IKVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdKrztRG;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D5F606A330
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D5F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdKrztRG
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b91030a189so48073077b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798500122; x=1799104922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JnT3QTNBULTVcqdptuJKT3Gzm/yBQP5KAe0P6QFJ+o=;
        b=VdKrztRG3Y6hQiVAzjOB/d3lUUQj7Oct1pSlBZADMc7yEkdVi+Rg4A1gci56Nn5Q8J
         ZPkLA/A780REzHSXmvKpQ4q8CJ/bofvKqShPpnIltuwQJaAN8+5u9wI0/9QAx7i0A9hF
         TSCmvBVM1JTuUn37VuvAPkNJKjWcvJ+OZZamcXfm2bxFyh7Aehegozov9wVdm8NKkonW
         UW5YpAJAO4Z2SU9qNQ23lvWg6xhWiSIaHDV78v8mMG3Kby4BHNrS2pdIJ1x4bJnNZ5Ux
         D+b99Wr5DhQTYpOrXdF+MsgjT/RWO8qTm/q1vpz1+zbmtzunvSUJfFRie57m7jJO6+m7
         huVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500122; x=1799104922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2JnT3QTNBULTVcqdptuJKT3Gzm/yBQP5KAe0P6QFJ+o=;
        b=2NaxUUBI9YyH+pfLHIeu3VcUtvrpLcrcORHqSSP93s3nTbQIq4GcPVo8Gd6ByV5o5G
         wCSndoAIsCbfXNd89B6bnmLC+D3hH3Vgqw0d/2ZJFZIqMfG705YmcnYGD63nARPFLSwI
         apf4dfGLXwaG2djaQsTtlXPz55melubvAKp22HQM8mdpfqmYZ3LJ0AljFO8saQ42B8QR
         I+zlzCztTGTaYTPOPWRQlDrHF/3GJ1ibOaxCuMhQpMlaRFA024Vu7rag3tTv7tDTypBw
         eFDokHO76Q1Vo9544RnhmwJbpzbUOPan/n8VX0Qr66uNkY9wSQVjQxyJqikz3S3p5JLJ
         TSvA==
X-Forwarded-Encrypted: i=1; AL+hErEP6EQx2puSH9zRkmdnh/3fMMbuXHC8UaduP5bNdYbp9nsH3hEnckpqpCSoR8uuVH37yEFW0lmz2mCf6RE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcOPvNmdgMPY2XnrHRpfRInZN1YdIpcaZdxB2RXO8xGeQqZS1H
	OZaNEd5tm9p3WmUrqFZXyOjC5v9+Pn6QKQ085HkgLsF9+06rQzfr27/o
X-Gm-Gg: AZFdTZdPB2VUXHv2/Y9lo2/Kv8Jr17+xptyEIcRwOuUAzWLyF6dFJ47x4PJ2Cy4Ws6+
	Ej2PFk0zN9O9Te3IvjuUs1mnVgZ3JvCtztjMteAuN5HeyhhpYGkp4Yc6czx7vTeJZ1nruEGphnM
	U9pGWeQB0AfO0S2ptrS61BEwaPIAjIR297NYiQrD4I2RNbOZVVruMK8mnkw/WQWhSuo3BRLAyRd
	IJ0OPzTPFl6BJeCc9qqQAqZwdBDZfojHWLnwSF9v3Ez8g/ueSdmJWtxIg8/lwbDBaa2AGIb9gzc
	vMFgaqU1rr00DhWHZuY8A3o3bep6Bqem/PbceHXXi7Ke0zAYmBTGGJDlCaeDfVQnaunv5NhQvyw
	ZDWnU5Oxdlbw/JV+CbbACBPmK6tGPpcaHemu5eMgvZjDFjSpHm8ZEHDXJRaSLmEgyrvXEcF0x+B
	WC/+Kq+Mt/K6lypLqAvketCVc9y057vUSROOl9/AaOXrghn6flRaNBCRo1iQa64u5vailGttiXn
	RZ54YkM6R9KFTRccM9VS7moswdPM4elOGu5uKiKgZDOqU5QsZIn2C5aE/NRUh81G8310wC8/2I7
	O1d9uBt5cMr4mDaHWWP0vDEDv3i1ldatfJQ9gc+J7ku6ZxBTMueZotiKvul4jfJ3bbKtmGjYzKN
	uuXIE6Q0UrVNG5E7GnCaTeXm2GAh0NtxxqFKKmI4spknfYfJdy98sLfIsXm3kVPcF
X-Received: by 2002:a05:690c:d91:b0:8b9:4207:c0b7 with SMTP id 00721157ae682-8b94207ceabmr34151757b3.62.1798500121956;
        Mon, 28 Dec 2026 15:22:01 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef25dbsm128689047b3.34.2026.12.28.15.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:22:01 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Melo <arnaldo.melo@gmail.com>,
	Alireza Haghdoost <haghdoost@uber.com>,
	Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
Date: Mon, 28 Dec 2026 23:21:59 +0000
Message-ID: <20261228232159.4725-1-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com>
References: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 06:50:02PM -0300, Arnaldo Melo wrote:
> I'll post a series for generating Firefox profiler from perf data as
> well, planning to then move to perfetto output from perf data as well,
> not using perf script.

Thanks Namhyung and Arnaldo for looping me in!

Sharing the protobuf encoder within perf sounds great. Perfetto only
needs varints and length-delimited fields, so a small generic writer
would work for both.

On moving the Perfetto exporter to perf data convert, I'm generally in
favor, but I do have some reservations.

Mainly, this comes down to perf script having a lot of shared
infrastructure for filtering samples, setting up callchains and so on,
while perf data convert only has the bare essentials, with each
converter setting up its own session.

Specifically, I see the following missing from perf data convert:

 - DWARF callchains: perf script sets up callchain unwinding for each
   event, which each converter has to do itself today. The JSON
   converter, for example, writes empty callchains for DWARF
   recordings.
 - Inlined frames: perf script shows inlined functions as their own
   frames by default, while the JSON converter never shows them.
 - Symbols: options to point perf at the right kernel image, kallsyms
   and binaries, or to limit the callchain depth.
 - Filtering: limiting the output to some cpus, processes, threads,
   commands, DSOs or symbols.

The first two in particular are very important to me.

Is the plan to port all of these over as well? Ideally they would live
in perf data convert itself, so that every converter gets them and
matches perf script.

The other nice thing perf script perfetto does is open the trace in the
Perfetto UI automatically: it serves the trace on 127.0.0.1:9001, where
the UI fetches it from. This is really nice for quick iteration, and it
would be a shame to lose it.

Would we want to support this in perf data convert as well, or keep a
thin perf script on top which does this?

I'd love for us to align on these points before considering this
different approach.

Thanks,
Lalit
