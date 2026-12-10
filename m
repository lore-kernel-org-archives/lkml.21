Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874475;
	b=pgwtm2BDu5dfsjwd7J1UgIFe26Da5zGmJKiDHoinIQziQ7nQmQ0P2tYJ+yQaG8UVi6Ed
	 DxD0azRW9+WMEg3DxoIrypOSzuR1FY7UAUe8tRcUvu8TftuRFLb0X8i/NTW3Qtf2DznPn
	 YnZgwQD0eDLuDKKU3DMahMbKlhDeCHuLYFplAMPFgs62b+u6IwHkgwFMkWZG7uH/b2PPu
	 1bNYl8BXOccd4xyupmAiZa4LNvU5/iVZi2Gwc+6NYt/iXzvCphgkg+eI5zllO25PytEE+
	 l+cjqFr6cKHuDH3GJDsrjG9JqcEW7ud2UFx1sIDCdO2z+4mg1V1zmkY3r0JAsOtCH4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jSIGTlJXbo4C9/Wg5BSlcnmreAuShjPGTHGX/u5Aofw=;
	b=KbzSGHf0VWLhPYQdkzxKiarkEFqeCdjTemMBUq/r0kmIa271CjdHlxn6qTuL7ERRgRNn
	 6XPpmG4+OHXC9XJtmYFxWh4oU1fo4+UzwxhYcZpNztGdJ41x9sDZmO9xmHMxNmGPkdG07
	 3iyaGBa13f7/opoCqqktytk9RymL0mJqQITL4S6ZfUfOS6p7pB65np5e1ySbBqrqr+8AV
	 H3+/4y3UzQFZhZ2ymMDtvAsfv+d1Kjjo9TeAVt1qNC9z4PYTiVmOsmGCdCYUMQPY3QD3P
	 KvO+vX7nyzNrbMoSgRMYPK1FxuwaRpB/Z2Y/bMa+mXlptjYrPTEOGxUuuhtRsBZKTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mu7VbqIP;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EF3606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07EF3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mu7VbqIP
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so457875ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874473; x=1797479273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSIGTlJXbo4C9/Wg5BSlcnmreAuShjPGTHGX/u5Aofw=;
        b=Mu7VbqIPZsSeCP5tEtrSuZxo/PtytgQzBK8xLVojpVikvX+JJuk6RTnPR7hQu4VmRR
         nCusvy/RyhDDdvJKIoBkjQjiC8T1a4BjtY4USbit9ahNnQlHC10P1PP4+OD//RsLck3O
         q0MFJG7rvHJOQY+gKnc8zorpfvOCUs4oOZZD+YognJsdaWaaJZwvE5cNmONP5WBv+zJZ
         Q9QZw3sPC5KsiplFB4/XxhraDR7Rj8NJJlXMWWPaIDmAcc7TNFGJR94eamh7aZ4f+fel
         jB4EGDA3n0tsMHNplLiWgD8kcwnlQcO+O1oHDaqdwtxxiSU1iTT329JPmcfkjBmTcnTL
         Clag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874473; x=1797479273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSIGTlJXbo4C9/Wg5BSlcnmreAuShjPGTHGX/u5Aofw=;
        b=WZ+yaV8ksib7RTdl3hU/dbJfwwZX6Le+F2rVBqTB3HYAx0OfqI0Z+ZYFBHYW3teKQh
         Wx7Qwp0ipahZ0uRWSGhxP0P1oETyHpWD7pJ5ZFLbmPhoiFyLGu/fLdv3oxWGYIyODjkc
         qmMjOeMtd14/uJHpLD3h6VtRVdqvszL/7ytghE5n2OgjL1FalDSUcl0KcvgIdbWIS1MZ
         V9JAT5oPrBJE45zTbwnl0IXxijq8YFHOaHKomh0Pk7BF0WN7n6eMCXQRF5uZtAKjakJB
         hvVgoqYvouOat7r+AwkOCftunwxJU0S4thZdJqo8H/wb8FDBTkTp0SJdHiylChS5g45m
         dDrw==
X-Forwarded-Encrypted: i=1; AL+hErGIhq6IJ4jmSaD9M8KxVUwhV9dog9nbDFGVpUnifcNibR6h162g3ygU5cugShWEPfmzRfX/hpq9EYd6TUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbsycajWqt2MpbWDvoRy1BPhcNn7+s7qO9eF/ubhtd7TjJDigU
	l2nAEMbJKq1Ag728DLgoTPiu/GOuf2RS6viSdB+JVDTZaHVbQgAhjJHL
X-Gm-Gg: AZFdTZe7O38SboI+9t03KxFtONAfPi0Flnkn3qJHD7209ZlTMLnav3UAGKAfFRe/aKs
	v9Re1HCQoAm9Fjp1ZaEtlIMZK3jHHun0+OEhCb4y4ANuQBIHB0zRWCqtfcovLsuqV6i0ZSdYeLI
	jI6O9ddAIKm3bYDitzeMBbbBAiAOsDTW0F6jgcLNPeP4Dj291LBWH3I5HxQmTOhlNbWpPmvv1CV
	SAioTp6b/v1/SMGqZMa/u0d67krSHmmKcqm+KnV35XB+aMn91M7UNLgBt9p5xl7lqtkQ6pqn4yD
	ylsgEAk7au+5r/b0N+gua/zxRnxpZBJyVuueuSnaYHQNUmCJY+GTeMAqk/W2FoGn1G0Oz7mMUyb
	6J/WOFinGTcuX4OudsLfomJf/9n5Q08bcWuQX9d6VMLP7RsLPmmpdiOar94Dxei+74w/IKNirUS
	tfPwhjIBVKDomKp8wXeBTg9i1K10r0xn7BmYML3v8cUrxX9wp2Z6fNqbUiLWQHJnwJXMtADzqmT
	Gaq4sbTRd85THDuyFYz9TtPdMxSq0tcNX0iRxi/He3j7pCVISKTqVWlbrr/MDpd3FmCJu9XqKuQ
	UPQ4Cr3peO/NfBepmWsLxy5Vyx5pNyi0fBuMQjE6d8hare94b8BhNsnD
X-Received: by 2002:a17:903:1207:b0:2ef:d7ed:80dc with SMTP id d9443c01a7336-2f42c55da9fmr50915555ad.49.1796874473256;
        Wed, 09 Dec 2026 19:47:53 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fdf46sm28868575ad.69.2026.12.09.19.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:47:52 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: peterz@infradead.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	irogers@google.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	wangqing7171@gmail.com
Subject: Re: [PATCH] perf/core: Preserve parent lost counts in inherited group reads
Date: Thu, 10 Dec 2026 11:47:44 +0800
Message-Id: <20261210034744.3515340-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
References: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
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

On Wed, 09 Dec 2026 at 19:04, Peter Zijlstra <peterz@infradead.org> wrote:
> Oh, nice one.
> 
> But, given how __perf_output_begin() only ever increments the parent
> lost_samples count, all the child lost_samples count should be 0.

I agree with you, __perf_output_begin() only write parent event and child
should be 0.

> Which is probably how you found this in the first place, righT? A 0
> value where you expected a !0 value (is this worth a selftest?)
> 
> But since they are zero, can't we simply write it like a sum? that gets
> us easier code.
> 
> ---
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index b9053434ad0a..d9a57eb974be 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -6179,14 +6179,14 @@ static int __perf_read_group_add(struct perf_event *leader,
>  	if (read_format & PERF_FORMAT_ID)
>  		values[n++] = primary_event_id(leader);
>  	if (read_format & PERF_FORMAT_LOST)
> -		values[n++] = atomic64_read(&leader->lost_samples);
> +		values[n++] += atomic64_read(&leader->lost_samples);
>  
>  	for_each_sibling_event(sub, leader) {
>  		values[n++] += perf_event_count(sub, false);
>  		if (read_format & PERF_FORMAT_ID)
>  			values[n++] = primary_event_id(sub);
>  		if (read_format & PERF_FORMAT_LOST)
> -			values[n++] = atomic64_read(&sub->lost_samples);
> +			values[n++] += atomic64_read(&sub->lost_samples);
>  	}

This easier code is better.

Selftest result(with your "sum" idea), by ARM64 qemu(task-clock event):

Version     before-fork forked  child-exit
Base        495         0       495
Patch `+=`  496         496     496
Patch `if`  491         491     491

--
Best regards,
Qing
