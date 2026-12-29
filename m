Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527863;
	b=J4roWsVE4/K7MqWKpWTmFtxjDpwNLK1vIPKRh1Xe7LCeneUYhYuvQiRW48lTw67QBWBt
	 qoPvGlJVNJgYWK3h/8HTz0nLaeUuapVUPXHJCLz8I9rUN4fSzdw9Vo7y4DUjxOUpQxPgf
	 b4GyGDRDt4WkHLg59YojdKDf6AeWscL3h9uYUmKTfNiujc/joFoS183kjSqz9mnuYtDDs
	 rPTfwJhvnoCnI5nyw3e0BWtjrrXrlPRXsYhOnLQ9jXEqrEGlIhdpsi2g4KAPtxyfFedV0
	 16ZQvhPy//0Xz+odR3WLm/Q0i8VWtYcC3T1VEXAmsYn4NkZPZ+Dw1sQAlO4gW+6qfJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pW+u6yr9aYis9YYObfaQtYHmkQFl1+S6TIq8p+xN+QE=;
	b=g9wuP7nWV5RoM2MOeW/RuFO0XNwz1fFXkXUY6UFiAk9t7f5cXO8hKYLtMhCtKUCC2bMy
	 OOQa1pz735jiUsU0bNYp032jDe1+qpkx+GddtonrN+uedxqEJmq7ywk49dpW3y6GSygHi
	 q2oc9h836EwsOstTHIjpZEiEuzAabPzm/suRCKl9IYIZ4+virYWzR/8g06+4AogO9gzxz
	 PbbyD1WmmvkklPnr/g3ZF+5bvKItkOTtiYmZ31+hMSJcjhNKFTpHynhD6jXgjeHwxc78S
	 AQw49KxQlR2D+O02pmPPf79B7tsXpSKRVAmBF+CqXIWisFcPU0tNtNsY3Kc1jEjLmkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=gzxxFpL9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD94606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=gzxxFpL9
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681fc99628bso4146889d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:04:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798527862; cv=none;
        d=google.com; s=arc-20260327;
        b=G0BP3X+UY3SGEWRr3H9KFjwWIOVazL29/rakvm3G0obOpbc7Xb/CH3iBaJ1LczKl8J
         ArFkTMCSsHKwJOlvqKzlaT1Lfeosg9A6Kqa9H+mLKbyOZlRL2dk318futEUYZGUj4HHU
         UE/RjA+F+J3hP54hUp6RZ75WW6tC/chw8nFkSAMXXrGQDjlRmE+3NwBXonIPcTQ43KnO
         7nbZ6NTe91prf1nRbbd9pEDGgvSjuCMTHRXDtQgE9PuqkGhsnOxDxS6Th52JGvIN1EF3
         so/tzVXHzOr+e/ORFZBGcQ3tqQcF7ELWODgLz0zs9O1MRRDoE9ejl07ap8vRdOqHdAeH
         HSHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pW+u6yr9aYis9YYObfaQtYHmkQFl1+S6TIq8p+xN+QE=;
        fh=dP/DOf/XUL2v/4cnBj1FsRaiUEzNcqAgtiycBVuo1Mo=;
        b=HsJtkRvIzdRhQJpNBQt64o6Nwp6HxZl+y+RrxqoE3ExqR0RpgpPAN5GfTbauu0byEp
         c4obA++9+dvjHZDzU/WxXjmO/0GYvBgOcoGKYB75eYaWQ5eOoJsp4htOmGSloi8Y9vpq
         KCpF50qordLPjAOlH84blATcBnbYwb21Cnpg6HhdGs23ytDjxUVl1fgd4bqC97Fq2i3R
         OP5ywVuLZ0sBNYzsy6VuCX7ih0MuAm+OTyuhpXs2mXunTpp91ohDUNKn8nXTfxfLwB3i
         OtQImzW3Uh33crmPr3jcf05kHZpBSC9eL2JrZ1KtjCF9cVyrkiGJ6ttLeo31TOtv9Lpw
         CKgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1798527862; x=1799132662; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pW+u6yr9aYis9YYObfaQtYHmkQFl1+S6TIq8p+xN+QE=;
        b=gzxxFpL985a3QstM8cfmJHkRrrQt1QDYxn1qjmaimovf5uyOpQrcO0GBpmosHIJDkr
         tDfDNh/9tLRxdhw+v2ihURPdV9HoHCs6RsMaozck8m3CcTg3JmhyJUd2gZUgPSTR9a8o
         x7jBugG8DWj1Goe3hswjkmdffOe4k0Nfb4PZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527862; x=1799132662;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pW+u6yr9aYis9YYObfaQtYHmkQFl1+S6TIq8p+xN+QE=;
        b=1U8Z5AihboupxoQ4u468ONAyVtir3KSFvRR2d2wzZmHIiG5FCtK9emBM9xrT+tttIy
         XlAhD99eLZ8Ltju3e31tgDq/BG7Tg8Ry+lxSkrOMlsApWyRhft7b6eWZ/oISSlUljBz+
         KNzbXGmlSeS3aaFHD/HvJ8t/OhwG9UBleeXe20J7s7diZNLRCeFd8CWQk+ENDUjss1SJ
         pPyx9PSDYmR5e8y5GnCVKdlLQpLrVFB+GBGCa2++n7RJVkbszHpLuFf/dYaoUFs7BRtj
         kNfqP3sy2EN1/Th35nLprQ+mOHVdSNKncszi7flS/xTCEYT+4udrkolcBEuAk62do935
         QQgA==
X-Forwarded-Encrypted: i=1; AL+hErHw7002vf8tC5cz+J/sD6lDvlBJDel5jKOAH0MS46kE1e/ZsEtiRHcLl7h5+TzEdzXb/wM3hcJTQ6Lrhb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdcZ4QgRwhaAosBbqBPU0bnIEzbRKjGqAhdXXHuuqERyvoX+NT
	nwZnH63ErKIEQz7qO9zE0ZI6DKHkFDjD2rx61/o3QDtOwHduzgtLSDvPUVLIokjOyyqUWe27o2w
	6IXMrF7ecgNrkW/Fb7ZotQROYZJuO43GGYi5mxsbrzQ==
X-Gm-Gg: AZFdTZeZy8nHZWGtWvB718SfrCFrvAmGCkAQ9XRvkopXCQ2x9RRhEGWYwrU95f0/tjZ
	oho4O9LDkTfrfPKCq/gZ6/omXqkvm4yPV3u6hfnxOYHQo9c1lReiKAhWa+i/fRPVrifGMvtbL3F
	IT+/pEs3osCkV8YlR6kfsai6AnbDrh2R2RYrHkFqXtMn+4npr2j5DncN3awWc4utfQYNkcyHnOq
	3CMBo05knY7f1Sii4Z+6bi+6EgyYZqC7ifPpfkFLNsIqVBFh7SPcdwigH6xMR1PJ/Kc96Vq0zAr
	o4nWkSuQvNTzSkw2AKfAqxP9HpapkhY0/lJZrZx8e6ztKXbebe+KVS1KLDMotEw4Imtc/fD98VK
	+vTnCpWViKj0VgsIcYdcF4lER1JT+kbH+Rk6LTweLLHwP7GWkdmVGZ7Yf2duca7zxGVD4N1AXnX
	jX1pldn9tkfIbdDuo=
X-Received: by 2002:a05:690e:1516:b0:67c:1a7d:d968 with SMTP id
 956f58d0204a3-6820ebde0a5mr7230706d50.92.1798527861734; Mon, 28 Dec 2026
 23:04:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com>
 <20261228232159.4725-1-lalitmaganti@gmail.com> <9AB7594E-E96F-408B-856D-75D6570909DD@gmail.com>
In-Reply-To: <9AB7594E-E96F-408B-856D-75D6570909DD@gmail.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 28 Dec 2026 23:04:05 -0800
X-Gm-Features: Aa3M54rHLlcdBW4yJk8dAq4sV8oDUk9gNZZCrxtmaFIxAYQsR1ZEv7qPYYA81Fo
Message-ID: <CA+w=M=Q11iFB2kPJs+Pu1rw7gZmeF8KmZqyKdJuh5zhvV71SdA@mail.gmail.com>
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
To: Arnaldo Melo <arnaldo.melo@gmail.com>
Cc: Lalit Maganti <lalitmaganti@gmail.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Namhyung, Arnaldo, Lalit,

Thanks for connecting the threads. A shared protobuf wire writer
sounds like a good approach. Pprof (compact aggregated profile)
and Perfetto (timestamped timeline trace) serve different use
cases, but they can share the low-level encoding code.

I can split out the generic wire writer, keeping gzip separate
as patch 1 so both --to-pprof and Perfetto can use it.

Lalit: pprof is proto3 so my scalar helpers omit zero values; do you
need explicit-zero varint helpers or anything else for Perfetto?

On Lalit's points about perf data convert:
- DWARF callchains: --to-pprof already sets up both DWARF and
  frame-pointer callchains (and tests DWARF unwinding in patch 5/5).
  Sharing that session/callchain setup across converters makes sense.
- Inline frames: --to-pprof disables symbol_conf.inline_name to match
  --to-json today, though making that configurable in perf data convert
  is straightforward if converters want it.
- Symbol/filter options & UI server: --to-pprof currently uses
  --symfs, --time, and --lazy-load-symbols. Porting more perf script
  filters into shared perf data convert infrastructure sounds useful
  as follow-up work, and keeping the local HTTP UI server in a thin
  wrapper (or separate helper) avoids tying conversion to serving.

If this direction sounds good, I can inspect Lalit's encoder needs and
send v2 with the generic protobuf writer split out plus the Sashiko
review fixes, without blocking on porting all perf script filters first.

Thanks,
Alireza
