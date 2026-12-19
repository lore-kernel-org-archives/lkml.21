Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797724559;
	b=Em3L9Z5kwPtRzIkhcTNSsUs3SF0Jaf8vjTQc5qbJdUjaV6XP1m9LVy2+uDCYSwqraEpj
	 XJO5YBqUrKQzRonBYg7QvJzjk45VZXx8nnr3gNW6IaHX6zOq6dvwxuhaK1t9Md2PhXqBc
	 mcPxME7ZN3wW2JGwSDYumHK9dnn7iCZhsLfoaWU7gyQ3ZXwPupTc42RXdoc3ZK+ra5qED
	 T3j3xKdfv8Mnwate89i/1A8EjH9X7nDaC/valgu/7hmhUcPo9sbUqWHZxXnhrEQ2lf6Gc
	 TrNTOeQy/MAJyZtqiJB9BuhXeSN1eI1Y5sxWjApyiIlM8tuqu4qoJAh22wILhPJzT/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
	b=AJ0aggSt94yVwT518lSJZnwVT5ywxg4am7zRGgdBFMG/6Q1jA5n24tFmsa1Efzu7OJ5+
	 jgIlG2anZFn0Y6b2tM0CT6xOUJ9+yHX0VjFqRjPYlXfAZvwugfLLZnH1stmK4ljfXHqO9
	 369/0a3UwfmjJ4dmuHVsxxX6O/E912FSQBk3OvJ5l5QTbmzKRXkX2QAtTDnJHUFMRawLw
	 UQ0c2zlCjBnhTL8OXqinjnHO0gNMpUZ4Q9yY3h0Hd+BvHaaruxwLaWpQ4w0+BtsELEguA
	 4GJLxExFT8H/YwipFuRs1ReUS4lY3fFkSIdFYf6/L0CnzZ8EQ+KvBjdLJCdcXWeTiBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pentad.ai;
	spf=none smtp.mailfrom=pentad.ai;
	dkim=pass header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b="nh/cW63B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AF6606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0AF6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pentad.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=pentad.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=nh/cW63B
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-586294eefacso147489b6e.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:55:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797724557; cv=none;
        d=google.com; s=arc-20260327;
        b=am97xoVTrBwbWLOeyE/1wLhTvPbx7CFN7hcuo/jgcrZ8x4fUu/wZBIOPcKoy8P/2O5
         eRKLR+SRx4n5jAHnT7Q66+WVAhTTpgBgilWrYIbdbT7UZ68S60rvoeIL4cBYwW4wbzdY
         Bdl4i2tyTjJ7zW3wsZWSs65CXomAAhnTkZIkXoy4VBL/nueVuYCXnoQMn/ISH8YMq1jP
         jDgMr6JpkTiMeWq7TA+jXZbpntRY/F5KY73WNcXCcv+QexpdxSC5RMbeHGfuEltKWhDF
         O/8eNsmfrZ+acuYJhKM3Yo5CElANvzBEbdTH+uod3HR8264iy86jt9onkRoMV5AC/Cz8
         hKKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        fh=7Sc8Yasj3ZhmbcQw1VD7yDw5nLvvBUv6Sze8sYiRx70=;
        b=TEc8Dl3+1SCU4Fr2Nd6H+TaezO4qhc5hmPJqvFo5AA7uNGRXfoyJarnlf5kutmdpgl
         CsZUwZa6wGyPGoXTe1YxjHue8VSvsqBbgXH+EmXU34DoQPBRbgYMLtY1A+nuy7c3f3rC
         AmqVPdOM/bcnDk13966PKt3PArUNS8KVx9fKdcSFdDwlNEr2bdSUY4w4kMAoZ57W8Q9l
         lcqDhFRvnZ4DQPjdP06rMxJtSII+yUsMkvQRsFAMFciTEXA9gCFJDcb7zZkGrqBNusT/
         XMeJIg6PF2QcVufchjA+YpSMHqoNoEnm/vQUqqGuyIXlNkaShyb//R5wg8mKVcg1JdwS
         XhLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pentad.ai; s=google; t=1797724557; x=1798329357; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        b=nh/cW63BYBGpGEAS9xxV8QCcCrm3ShVXMksd6qGSpdsnQvHKXz72qx4JNFSbJYAqsg
         wHd0AqRYuA4sVreRi2pDdcPag8pCffrCylthG9wQgSULV6QowfM0J8CNVuyTMmqiK8y/
         c4e4qp3HbSBPZ7mqLAYNCkWKov8cynIOt3Hq8sy1HLG35gRWp0THfxOjiz36OkY2xUtc
         sv8FRc8/9BmxSMkSKE24ob11ho+nFuhNqQZVuZ5Voik7a9y7+uFEnJjo3+9ITACwWVNJ
         yF3x7G2oq9iBZVlq/OBjZIJhz01UHLpEWHVLYUquNRgqrh3X+pasBrZ5PxdPzdb5hUQX
         Sfbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724557; x=1798329357;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        b=kQT+Sau87w8xch1kciB+0V6P6YBh6SCNEXd5OeJoEuagOn+1QR0w1Fn0S0fjgslrVS
         iA4S9E6bp3wh54uZH7KFzGVnpamy+wjTxHRU22APjcmQpVW8k1Gv/avCxJwhtpSFI8GZ
         tyZJfLLc5ddiBrPRtCv/Po1WMrAwiwhmuCbMPdlfyiR9AW/dVXK3iHYqBUkC1Aj6NB8t
         gYBK3LGhNrg50m1iqDH6zkG0aREebcmXM40I3Sz6GaskXWj40hzxN1fUFGlkrnQiP1he
         yu4OWpArbBXSHRh1d4ZBuNDEraRsaPTCCB4mT0rVp160Y1LpHiQIpj1DJE2SXOoflhtl
         Fwng==
X-Forwarded-Encrypted: i=1; AL+hErHHbYJkXQeofHnk1EVwSu+MUKF3keMV8YT8d/nLp+xIti+DT1gVswgeUQtTijmr5KEKHdShj/ZZBKx3YTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV1iMBZgQM55JigErv/JKVGNrJIUR3xQ3KlShG2PQLNnELTn75
	33Hmu8YEF1Mp4v9EG7CAVYh12Lkohp39nbsD1RjGN/Ak6gedg9fmyRqIoWINjHUewUTGhK3nIi+
	rgbKPcwojZ0cf+6rOjEsmU29oAicJiy+O2t4yjjfzk8g=
X-Gm-Gg: AZFdTZcDORdZaC0aS0tFDOSFOQNX9f0KhEmbikJYxLySKfa62lKcVFs9hO4dcEVHsTO
	crRgicaS4m4iLzMIkIhzH33zCGwrEqL3BaLroqECd8D4zT6PX4JawHHrcKG+QolI3dqK1Q1xmvY
	NAT+pKDoBTNApT3YZYx7yNiSnSmRm9kXLhVehQET7GIVvRAFz4a8o3AWgIn0DutyXEeVGUraDiC
	Gp+4W/BenpZoIyFTQJgDi3jGQ/r2hdN0MSkzLIbRRR2H4yq6dHy7usa4epSTJUeai3Xp2UCwB/E
	qJCCPRrqQJOrJ9gRckit/S19QBzJ0jdegjrHNQjlG9NVBjP91CHFchAreoC+5v9RLDikAY8xTDn
	HEhTdrEB1Sp47B+tcgLgqjfBjjYu5+NOAXB7xLD9OcMcyNx+n0C72h5nvJ9A=
X-Received: by 2002:a05:6808:13ce:b0:580:3771:bd3e with SMTP id
 5614622812f47-5856877add0mr2144022b6e.4.1797724557569; Sat, 19 Dec 2026
 15:55:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218220842.97513-1-vdubeyko@coreweave.com>
 <ayWy1VwicI2CWpl_@linux.dev> <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
In-Reply-To: <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
From: Kendall Clark <k@pentad.ai>
Date: Sat, 19 Dec 2026 18:55:46 -0500
X-Gm-Features: Aa3M54qPRcRgBRBbM2UjNDvg5ynH6nnjSBZX-RFjHl1lhdIlRPa7a7PAlJrzFoY
Message-ID: <CANR4Qds=kqfT=X1ZDjRSVd=f4PYyquHtB-idomTmRcBc+Oi0Bg@mail.gmail.com>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Viacheslav Dubeyko <vdubeyko@coreweave.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, sdimitropoulos@coreweave.com, bly@coreweave.com, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Content-Type: text/plain; charset="UTF-8"

Follow-up on point 3 of my earlier mail (our storage-engine load),
now with tracing.

First, a correction: the host was not busier than in earlier runs
(guest steal 3.4-4.3%, same as before), so that does not explain the
reader p99 result I reported. At 64/256 MiB dirty limits this
workload does not hit zero-rate memcg throttling on any kernel, and
the reader p99 is too noisy there to say anything about the patch.

At 4/16 MiB (the setting of the PostgreSQL "pressure" runs), I added
a trace_printk at the pause: label in balance_dirty_pages() that, for
each task_ratelimit == 0 pause, records whether sdtc is the global or
the memcg domain and the pause's index within the call. Same
instrumentation on stock and on the patch. 8 boots per kernel, 3
loads per boot, boots interleaved:

  zero-rate pauses            stock     patch
  memcg domain               90334      1476
    first pause in call      83648        13
    later pause in call       6686      1463
  global domain              30025     33519

Per boot, memcg domain:
  stock: 10575 26929 9390 2380 9691 6083 10991 14295
  patch:     6   248   80    3  782  324    24     9

Every stock boot has more memcg zero-rate pauses than every patched
boot. The global-domain pauses are about the same on both kernels, as
expected: 16 MiB is simply over the limit there, and the patch does
not touch that path.

So the patch removes the stale memcg throttling in this workload too.
What remains in the memcg domain is mostly later pauses inside a call
that already flushed. I have not checked whether those are stale or
real, but they are about 1.6% of stock's memcg count.

Kendall
