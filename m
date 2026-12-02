Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213465;
	b=p5JGWqwXqXOjKjhorvqC36jr7g6LgNYXhDrMMW3zcBLjn2GrioK71Ej+U0EPxjjqtwO6
	 5xYPz2mBTxFe/IpkOFaQjyZVqTrNfVEqaBBeMxUvM12K88Io64fWAGIi5xBUyS0nAhIza
	 gsZ63hN9ZauDiEUAvDrESG8zIOYxe/ZjC0X806gc8w1mNKApyBLGw2ycQTPZd3vstayoq
	 AGTFA9BxgbcM9Ckt6haxPpUHteZQ8y6lf5SVR99feTTMQvt5p8USpLYfYb3zlXLsWtAVI
	 WlrDUPZITz94rZh0c5SfAtp6J7yvLvsEBs39yMaxdJXncmHMPkc+NhMrcXAKoH3hCXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ehO+7WTY1zUC/isc6D9GXDNRugnJPffnRDL7Y3Ff+JU=;
	b=ftOJcVSg0ANGhFh8ObQNAp4NL0B6OgrfBd2G10krNxoboeZo0A5utPl4L8vHM+Cj2xcg
	 Z6MZd1EtfoN4eVmIhovSSNm4rsWxaimofXirRgBs+3FHaqSUkt+ZjbKt7nqWGLV29sInb
	 jmrUj/E6xPapqqQHpgg0q+5Em8d+e6TJGulmsSwf6LPa/6wC4x1yNS7cQ2W3WCWXmvLqh
	 C+CX0HRQOuAyHCKDJqplOuYvgxLo5c2wEJkI6L0Yv9+Ax/T2TF73O6YCZxG6dLMXvewO5
	 AC0YgclEWkO45IFA9aOFO0/ykP1lET9ZbCLY2XQx5iKk6Nze3YKL8pgFpH+aJRQW75A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZMEiKTX;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712CC606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712CC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZMEiKTX
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38644aedba1so21831517eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213464; x=1796818264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehO+7WTY1zUC/isc6D9GXDNRugnJPffnRDL7Y3Ff+JU=;
        b=lZMEiKTXnXJqYgWlkURDBSiq3tuegWZtArNMF3m6vEle4sWuEZyUBCNX807AnVsf1N
         Hz4+SK/mBoxajlNkSuEH5IOAY/BaXGXKdwPj52+HygZw0/0zDWonnvXKQyoiW5Sz6Qh5
         zfqTRep/KOczmfEuix8rjFwgEHrFZcv4Q7hvYA7/9LYcFJLMdUGvw5KVVVQNcpk9PfA6
         kZp5eaCwOoMMdsfKSlWMy9hC0dMeG0CMjkz29UtWctWvP6cqxAa1GtzHNx7peBxaK/Qg
         TthOX+R+GmaF7yxmlVbEq0zWA8AzQUVwwkjVk6hWxoNlvPTlPmkI9yxmJJEkThBVYC7f
         QMYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213464; x=1796818264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ehO+7WTY1zUC/isc6D9GXDNRugnJPffnRDL7Y3Ff+JU=;
        b=1ub/LBuiZbiz4dJl9MUrP/ta6oTIZdck03CuRz85C7mXmQJwNPwAZdAcoYPNb5cN6R
         PR213zuQNcH/ltpj9DpVMjX2C5X87rxxue16p+rQYm4BJEbu+yaEfQ2vw/4Npqq/AvuS
         UeKtw7K6OSQR4QQqGSKqmIFgdavJpU0V+Ai6IsQGaJMyarzZiYUdmpfLwVraLDlzMHIC
         WaPIlsHtJoIsTUXIWVwMbu/iFSj7Z4CepZoYfZ2JANoUpihFnJBpWYjxvbr9xhSPdas9
         U2xhZ8W0yVh20Ed2eBd/eTsX6JLaViapuAT19iPAH6SepyQKMI2GjHs4YI1dpKUQ9zTW
         GuSg==
X-Forwarded-Encrypted: i=1; AL+hErElXvMfQbC1wDiEJJZblZmNVNgBaDrhsTmI4UJPKphrqAT+Chxfu32OvWFq5U0BSxPM0laRCV7B2fC9YV4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8y+GrlYSWSkvjebdvn3AQxKKWBrG9MZGVGis4AodwvwY0/2R+Q
	THZ4+Y6RaGKu9kML90JfQrKAfblmvOHS1LzteQO4aWeHC/4uh4o+C11A
X-Gm-Gg: AZFdTZehC7uxcyuRaoFD50MdfUpzISTu5oPOH/jSGa1Pz6KQfYdEuSxPMjY3HzgeaG5
	oGzHgF97La4Sm1nLz7FHIdyVtDfHlscwjCYCf3IgE/WR51n+JZ+SyoqfhkYxuhurOLZp1zNHJ6d
	SVfzBTohA+vfM/OXImzeKHtGwldqgvRwaKjv/fdhWQzz/1eappMQ/ThYxOdqR2WY7lviUBB7Rvm
	FnJ1x/Xf1OxqowgPRtPzQRPxGicQP8erc4XiRonx8xXhLaTDvmajVjkuowaobzSPefNANnx+rrh
	/rIsjRCEz7S7jztM8l74vkiYYT1GxHvp52pC1cTz9BheeVpQAoDikFzfmHMhFuIDgIkwY0hUlU3
	XYktOdqgJABD1P/Mik3idLpp1v1K1VD1p8CBFZa0M59NRKwe5lT6Doqto8UZMFBjHQPKVMfApcT
	1jRAWS3gFPKGXB0Wt+zapOttnL3QHlb0Wn6C3DEhw71aie/XzY8EmsgGRZENny7h006AyoFk6N5
	V3VksufFzsAmRArJ+qf7DrLa0Ci/Qm53SlJ+cn+MhscBLEnnZQ+QlT4Zh9qbHvAHZDHeWsVVE0x
	bptB16M08gAJRnhDJdJMF4vZGM7MTAu82Eooe9AkLyxU26uYhL9r0YZ0
X-Received: by 2002:a05:7301:f02:b0:386:a3a1:6f24 with SMTP id 5a478bee46e88-386a3a17d5fmr33113630eec.24.1796213464441;
        Wed, 02 Dec 2026 04:11:04 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm110542594eec.7.2026.12.02.04.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:11:03 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	irogers@google.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	ljyoung04@gmail.com,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf/core: Don't expose kernel page sizes to exclude_kernel events
Date: Wed,  2 Dec 2026 21:10:59 +0900
Message-ID: <20261202121059.589515-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202104456.GH2883950@noisy.programming.kicks-ass.net>
References: <20261202104456.GH2883950@noisy.programming.kicks-ass.net>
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

On Wed, Dec 02, 2026, Peter Zijlstra wrote:
> This is a cumbersome long Changelog for what is essentially a simple
> patch.

[...]

> This is a separate issue and should therefore be a separate patch.

[...]

> I'm thinking this is doing things at the wrong level. If exclude_kernel
> then neither data->addr nor data->ip should be kernel to begin with.
> You're now randomly fixing up one consumer of that data.

Thanks. v2 filters the IP in perf_instruction_pointer(), where data->ip
is set, splits out the pmd_bad fix and has a shorter changelog:

https://lore.kernel.org/all/20261202115902.586760-1-ljyoung04@gmail.com/

The cover letter has a question about data->addr.
