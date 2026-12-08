Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743508;
	b=HWwXj46PwEiYuAW2tybNhUPFAB5n4scO/ekxlrgirw2vnmLlPBDTtvwnZpdJz7Vn1auF
	 AokqnKrkz2RVccfwdJIj5qk3Bo76XFvr/zXmIK/7kjxkxbdjgIz+UNomvUhKXLqg8gYRh
	 dio9Zgl/Fpe5QWCqOfbQ7KdHwDgsvi/9YCxdRAko4VwwwCtRJNS2PaTps3ftJEXlQO1mf
	 h42wl4UGADj1/i8PERq4sdb28lEKxgINHiFPU2V4uyA3waue2pjK8YrW3zm1j3Yf285WF
	 Hgdh8MfI6kN+a4H0X9mBxiSfo0mDNY6OWLHXhRAdtYLIbtuYrq/A/VCiHgc9kWT3H+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lINX+6sWNpWWCjQRMMtbuvv5IyGsVINnEGcsFwwOHYM=;
	b=TtxpsXbXbZIis365IPp+3aQHzLrOmS3jGTf0gE9s3LSmTSgW/wUMoKf1uZShlxsYTE5o
	 QVNj6vGhzZYX667qTl87CafD07v3WWCqSRL6kyyb2OJIhZWDwu7ZWuh0D6E6tS1LX40Bh
	 8lYikMTN3gnp6gLNEaDLzBnu+L0HadetXf0GihchF70wr9hc+7TxcITujRcUgxuKCEii+
	 mtQfZDsyAqmpeFqK7oN6DLLQLc/4MGTXUWgnlObpsstlC91ZSAvqXp0zLZ/Z6taqTrKvA
	 Yleh2HAIAM1iEh07ZagxWojBWlBeBhmWMQbmre9B13JPDIu21mpOnNbD6lOoc3FGxlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b="A4HK/RUl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABDD606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BABDD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=A4HK/RUl
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67583c777abso1293071d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743507; cv=none;
        d=google.com; s=arc-20260327;
        b=SsLhaVh45OiFyc3l9sjvR41/YCEmA/t1u45Lpp7jYhBdZc/yEv0WcAo8nPQEOoXj4y
         QQ5ctq0ckyygF+tQLaHCrXo+ZP+S45nVeP71PazxPNkmU2AFpJwKo1GEQVyUVbOIqGBO
         6SMV6PhvrfdF6pbNRlPHOdfz2jHTPcqP8YkuT1+LLgfNOZfuzh74YsTSdDq4fhGYjM1v
         YFJTjIU8aS2y+sP59LDsySxsD5ZTChXIpG/ZvavTppmdr76z7pcrYnXX+Y23qGOSeUEF
         3FReg6487i8xgZw64CG8uJgmy2ny1BKoPeE9GgdL7mMOh6cREFi7LQgS0e3g6kfEf2xz
         +AkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lINX+6sWNpWWCjQRMMtbuvv5IyGsVINnEGcsFwwOHYM=;
        fh=UatQEeYLd1XuTMZGVjGOFTy3bUCkvc8ZcEZdSPtx8bQ=;
        b=LiKWk6HlrAJOYCsw+NeTIzK11VOUyPR4EafeUMED17RIQwNxJ63udKi33zIMONSYTc
         ti3H03Vo57KnykiH/FgKjDUOQofBVyoGqOYeLjaTSHW+wEw8NZyCnDu/ktdjPJ+HqfPA
         o7X+kgEdBf2y7/mdnBcPqpebCzc/aFaBCBx5uFHozg5b89iLUgU+V4wTHnrNUs8DzPtm
         +17Kh8Ggq+1Kcft0tO1ryONgrYi3Rz11gQZNmRG4fr6laKLso95t7EFQEgsbYLHNIKFs
         YziW0stXaabaJ7H6YLWVnGBZPXzpH49k06yTsvn3f33y5j2tJP5+MCx4bJkffv4tMinD
         H9Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796743507; x=1797348307; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lINX+6sWNpWWCjQRMMtbuvv5IyGsVINnEGcsFwwOHYM=;
        b=A4HK/RUlv9vaQpvYN12qMw4XotpPik2E0DCwXTlADxCHHmpFgTK/L8F/gvYnEhFI0P
         FHd9yRmh6spnCw+E1dFYZ5HnAYSiKqGAaJs7MSvn2AlvNxue1ot6PThod8ihSVDhmdva
         luHHFXfq+XiKbKWFivWZwEymWqKPapJbEKcGI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743507; x=1797348307;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lINX+6sWNpWWCjQRMMtbuvv5IyGsVINnEGcsFwwOHYM=;
        b=ed1u9a/n0VSSzgOWRvruAiiIVBufrgJLmGl4rp0BIUjAu1nsOxvk24ocAPvfb12Vuc
         9hj1webT9bDY39qIac/GW8OdkvlKWUcHy1UWY+ohu4JWVmpzeY8KgBaZSNATlqcyo6q9
         4Lp0PElQqXpmvvKS0NBxoLtLY55S4rMWcdF5NDAFTV/u/U6G528LwxkkKfamfUoHzXDf
         Fke9/EvWnvqKBXthATdkTWWpXWsVV3L85bIpU0HTjZPhM3JGuSL3Qr6ktrJWmcf+Bp7p
         pDZ++R0TFVKfRr/99A0ElV8LBcIk6xq5ehjTQqMnysFenSHVoFWDGsesEQ5BROxMbjaW
         empQ==
X-Forwarded-Encrypted: i=1; AL+hErGz1Om0CAdil8myFQ0ptl4sze6UDriD3Gj1phxodjIoxUrYU8B1LsNKXyvF6gtHrbqpMoQ0akf2+myFQJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgvk0MHXdGu4JMMDNbWecJPnNLej0acgrI9m6tjBt+m60LlTLO
	GyDc5tBQWI1NMXvj/vCUx7L4PfP2YWm0+gUDgahvpDP9mrcvh7gYPQ5n7OJbXEP4jZGcj02VlYe
	GuH1Wo02ZLYprQ1zjMRbtcTEWoT94pQu4WMrYdstC9g==
X-Gm-Gg: AZFdTZeoiYG3i3Hm9Fv6+3bWAHyC615kIAD3XJOjONFD1R2qULzcjcUnfGwSg9fIFgd
	Da9r76PCBp7UV9KSsGTc5QuuHZbS8mnF1sbdMa9mu1hEIrtRLah6E+BlufWfU5L3CsoOe6rgWDB
	07ImTO4gYz3Dqr+Gs/1qM7RH5aZJ/SrP1BEHZgCPaTlCt0+aMcv8fMUc5kH8n4Q1xBAqmfsTY6d
	xAHOnjKeBWeieg9YO1YvxY4hDOzEWe/r5zz6CfoCUBgvaoE+MZrREA+Pmtf2+GUCYmTvJ7nHREK
	CW0+uz3Cwt017miEN/N2GPxko6hcPgWzilm3RAR/o20Aa4GPnPlBvWzusC/b+YhAyDzjFS3bq45
	g/cIpqDccpBMjMbYxeqq7UpwdVLQ4mwUs8Jp4NONEzQa4DYe/wI7dBzXOZgxXbk+vb9RsmMD7m8
	rU1V2hkBQGVkstgs0W
X-Received: by 2002:a05:690e:12c9:b0:67d:b155:883d with SMTP id
 956f58d0204a3-680182f3090mr1645662d50.16.1796743506252; Tue, 08 Dec 2026
 07:25:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-3-irogers@google.com>
In-Reply-To: <20261206190053.3584-3-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 07:24:49 -0800
X-Gm-Features: Aa3M54osU8ACVPuLwdYnoY8bzqejxuqZMezDk3h3VvhSTRk3giDbYoVul68MRYE
Message-ID: <CA+w=M=RNyYQG3R=e4unJZJov3EszA1f2GDNJvk9D8zhXj3ifCQ@mail.gmail.com>
Subject: Re: [PATCH v12 02/12] perf callchain: Use deterministic DSO
 comparison in match_chain_dso_addresses()
To: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ian

On Sun, Dec 6, 2026 at 11:00 AM Ian Rogers wrote:
> 2. When two sibling branches in a callchain have equal cumulative hits
>    and belong to different DSOs, rb_insert_callchain() preserves
>    rb_root_in order, making perf report --children output depend on
>    allocator heap order (which can differ across runs or between eager
>    and lazy symbol loading).

Thanks, this also makes the eager vs lazy --children comparison in
lazy_load_symbols.sh deterministic. I haven't seen it fail there, but
it could have.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
