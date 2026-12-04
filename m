Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356923;
	b=LOLer0zNYgZokeWAEg/nKYA30Sg11MEtrisM7YR0UoBRVUL1OvIy6ikXr9CPJaGo2nSw
	 AdeYHfdO/7dIAxG0u+olWfSYL/Q50v/6RZ2NJFiLoe8OEZQHpHqw045VrqaPNN4e0irrz
	 lIjeHbR/2PPiQxxSPdLwnq4J5QtP470h3l7prRvTqTxOlgKzCvfWinVgOU8CbVCNHbTLC
	 qizzAtQWeHTjIhg5L+wSsTG6N4Ld5PM/iCRjMBpNowMRwYgpv/OtA+OyVI55n1rCO0l1U
	 12RC64eJzBF6xC0cl/RaY9JeHBaPVM2cci3xzCONUE+ea3iC9iCddUeqMdAU39qcFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
	b=gDbSdZouHk+x/a06S4mRcNlMyMf24rVsalJ2wSXPRcLxRVH6f/GXveO3u3RkQGy/kh1W
	 rclUmA8+bfQnFiK8A5LfteMW0VUnv79UjJEhE19/7Pb4aLZHAuwjUDOunAlXRlQu28o60
	 ucnhm8EXdYRo2zet3VJbX9fc1gPBCcja1mHiiNTQbKBBpf/6JA/ZT1KkR9+JDJRlwU6Q3
	 4kpFc8NX/oZLBdrmzVmUxEljLVKctwE01nOb4OT0rPmplz1JvRPR+cSv904dg94mwcyPm
	 NFv8dh1XROoL1poZYfwsLSOaJWrpL6vI9TjkLmeq+ZGgMx2TVlbG8HmxwLGQ+o8mXhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B54606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B54606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so367461b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356922; x=1796961722; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=0q5dp3bj7kFe60IqDIeRDNGon7prEL+XSEAc0fF2QHY/1rGmKCtWtySS8km+1JHJ71
         HHuKWq2e/rHBFPfrEX4h8MaVscPrEtZXna8qzbFF5lCdjEo9kh2gGufE4mVzr+XWAW+1
         VaOb1PyFDArFQD5bEJU0nUdEeZr+h887KkaCLiVyUs8sXIwIVMH15Ojid4SPjSvQOQk1
         AYv2TokZGw7hrbjCTMYKrnBaGt3JX5tpB2MFCayxi6+JAY9BE/ABWx5pxUB2o4lCl6Ti
         Fgco3E8YBVIK6OtqcMH/5Tq+HkAd085sNr+UZtNA3HfO6x/rJB7tWyOaI64c85cvJJWm
         X1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356922; x=1796961722;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=iJ647KWSDlz/FblHMHQgkXgfzp6Y3Sc6MYwB3ZozOVFE6rFGSbZeHsHBccOr6zz55N
         hXgY6vj10a/7O39mKxL392MpLo+LupgoBk6IT6CGouncPgzW5dFyu/lPGkiP7aym8K7a
         6UdP7OeXd3EW3yBZuwwXCaOCHZU5XoTb0Adqru4/ucFK0CX5f7Vqywn0PeqbxAotSCAC
         DkjHpxkLt/ajiqu3jFgaMr1erT2065IXEIc9btCYTpfCrTBGSocrevV8/ghT/HcNAK4L
         Up06s6BbrJ3KUnyAO/ZDy7K1EQgbRLUm/1+QqmkjN5K3q1sYOh31wcRfVhmbL2N2ePPA
         neJw==
X-Forwarded-Encrypted: i=1; AL+hErEVUPJFayrJG4Davj/NuEFxbrUtqn0tAb12FrBKUyJce72BEk3bTMZQwdzifdALWh/MmuJQP0IHxAD/OtM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zvkczQOsCMEPjuth+GTiR5NUwHKS/IT8fbVDzWG8mmLkYo2r4
	3hcLYXsJgalnTF3Q16of1t9piKSrp2k7qcuHILV5fEvygC3c4mhzQMsf
X-Gm-Gg: AZFdTZdmtDgnWcLzxtpnuntSXw6rV6E4um6j7swiEwpszEjfvmYOzrQCB6N6cqaTdps
	VtKjuVvXNp/VLXabbc1fzTxa6lFGQmqmJuyAWnqA3e/FcQqXAUniPpNWVkAo1zL7xGOs2Et1Azi
	yTX2gelkP+ob4nyjOyVb72b8Y7kZ6t9SlacFk0V0iV89JXjraW3Ho1ScnuG3+8ORpvODIy+Yitk
	GZK1H1bTkk3l+BP5do3iiESXMlLECQhkqaZxtx6q6qcnL2w8kVRic3DMu9Y/WvzuPPI5mwYtGQn
	FLeDE+Uf4uZs93Z4gnS+zo9b4JOdtTGRL3dLhT8Fdw30dCsRP92B7SXZyY3P17V3lYscs1dXNLm
	9CA8iVtw1hZaUvygqiq0v7yZpj6IAly7zb33pf3Gh23Q8rlKmIPuoWKidBUXNP88NXVFejs3mYe
	pUYa9QQUmP/SUnAqZG52NA3DopnWlTS392zVV4C83am9sV36e/xkD+39eqBIdJKqw99Hkyy+kEh
	cdjgs4RCuLB/sDbwR+accuBGlNbCzloEkAbcTFCbKGIQia5FrzL+O6pF9cmbljoRuZr52bNL5WT
	ULGpMZd8kotx2MoOy5JgY2jRvjyXdAcQLJPKgLmUIu98xxJxk55bqbtUpry6+k33wgSBer9IwjY
	cvWZkCFiuFDiSV/YPSEkJOTrH0nTAhlsU1w==
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr687212a91.34.1796356921571;
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm6994057a91.14.2026.12.03.20.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:02:00 +0000
Message-Id: <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu"
 <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark Rutland"
 <mark.rutland@arm.com>, "Alexander Shishkin"
 <alexander.shishkin@linux.intel.com>, "Ian Rogers" <irogers@google.com>,
 "Adrian Hunter" <adrian.hunter@intel.com>, "James Clark"
 <james.clark@linaro.org>, "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski"
 <matt@bobrowski.net>, "Shuah Khan" <shuah@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-perf-users@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 1/4] bpf: Add log support for perf link_create
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Leon Hwang" <leon.hwang@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
References: <20261202153739.57959-1-leon.hwang@linux.dev> <20261202153739.57959-2-leon.hwang@linux.dev> <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com> <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 10:20 PM Leon Hwang <leon.hwang@linux.dev> wrote:
> Perf has no equivalent of netlink extack. I'd like to pass a 'const char
> **errmsg' to the perf attach helper, so it can return a static error
> msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
> errmsg was set.

It won't help.
