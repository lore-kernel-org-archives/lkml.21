Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934550;
	b=A8SCshJS2K2pfBNE0i656S1Oyr01oZIERkJjihVUDvkDAmjqagkkYAzEe8FsJqkiqPhf
	 GoOFpKeoYw/wjOdoNAh9w7+LbS/jWlkTyFh7J0f4maormxesNmU17hZwGnAkEg4hBWmos
	 1Ym5+l7EexiKlFgGL4sfW0Al+2Qg07OlFSnambwl55pmp4ybcV0EiAecsjIP2MUK8CNHj
	 +2izngHMpKrJ3rW5zbrKoSmua55Pdfe3xpaftUDCHpSQ3BUCxkf1xh65NOw39Q/8nHjW2
	 /yrCeMaEpj4Z7R9knDQLf/BRaGW7HKl3lrwrxoZkNQUcW+C+Se9BeqtK93tMQa65ArA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GOy0OlTAWFgRZdYOjA7jl8IXaY/7E4YXsa3KoIadCns=;
	b=HuWvC4TqegFdKqPRi67WyJ1u+kLZ8qg0bIV7gYdOb9VsikuL/ONQg53vUHSZeYZkZx0O
	 0KyeQ/OPXi+d7p2velCLmfBswFcdMlnMJqKYUuYK0nNUbosFu0uk8jX+G+4FiAl3W/AFm
	 fUXLgz+dQXsLMAqZ5qM79Lkm5bufIiY+JcYrW1J9LlbIBsPPW/8xKIQUuSuFtLt5xjMn2
	 ZEvyhqu1hHguivotkUD4CV1YKovmGFA+MFEl8OxLcoOV3ldhQDBzOsHSHYTdKaXIdV7/k
	 uR2Kv7pfrh36RVYpNi3hV/ZGv5eKLpuVZO0yLh+e9BX+mxfR3tgaea6oZ8H4rkTEZtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=ZQYdCFNu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9190606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9190606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=ZQYdCFNu
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5c0d8a835so1737407b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:29:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934549; cv=none;
        d=google.com; s=arc-20260327;
        b=PqEh0X1cPN4UVJnPrRUt/qN1R7jGSLge9aVodwEpKF7ado3VHl/aGlSl3s8hqAiCnd
         taQnEnEyWaUhCvcPfluavDe9UmvlGTNf/pj9hCn3T1FGbEb7UVn9+fLzTrG6DC3F1b9q
         DxewK+KztogyNoOGFdPGUry9goI/7j+s1RaRMrXWdd3ljHY1XQIOTMl1TWaBw4JiSajs
         0Q6fOz33cwM+T7sViSazSTzvfFDQRrfmSXXTW0Ma/PnhGuOoE3ZzyAcDbQZUgwXeDW84
         zy9cdaaSroh8ybGliZwbwApo5C2B/jd7XdIfW0vYKCb7d3nb96gblVNh0/wjJ5XR4YW7
         CJ7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GOy0OlTAWFgRZdYOjA7jl8IXaY/7E4YXsa3KoIadCns=;
        fh=8I6gX6gttIL/0ms0w3vj0hWOUrwW0lpdvJTPk58WxaI=;
        b=ByBFj1T2nM9/bvOIQjwCIYKr6mDzOqTUXtI8en+hMmpDvmI3MATP7/uce94n+/E2Td
         5nWJjrALozeo4t8w/qNo3DcoSmOzU+I7pJJsy+yxUjrypcFvRHWWtARqlVpmNLm88y0Y
         6/LA4pPov+YtAkcBkwib5zXsv2kPXbEwlCEqn9NbHhSTaIqfnsPXT0l9RtXt2aari0Em
         F2oWq1hjGNn/R7yMMG8jLgDEb+JJRuZibPAcx/Hgui9XdoAHxBCpCYOHRuC1I05F0wrC
         0rHr8on3WtvTt/zVEGYqQ4ITFasi7ko6zDYbceWG3gE1NL+fxMxR63rAnVuhwsO753CL
         p/nQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796934549; x=1797539349; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GOy0OlTAWFgRZdYOjA7jl8IXaY/7E4YXsa3KoIadCns=;
        b=ZQYdCFNuldYQXMSDvVqGbaY6YzUb3HEmu00dnJoKAzibGTTbtOgoShrU5q7Ru25HaM
         NOvEbvmtKX0a0aE9gY4J/+ooBKkQ23KsHssJl8BaONNDl7EOqWXrAZtk648ZLoWS1Nj2
         2w0wuIlCQFPZxTcP627gYsSD1GbBeSKF2D37c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934549; x=1797539349;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GOy0OlTAWFgRZdYOjA7jl8IXaY/7E4YXsa3KoIadCns=;
        b=LClfpaCEs+YfOSEtWxwhCRwqx8UEVL2p17+aV5mPoD7f9MTOsbU5HA/0s9tjofX/Au
         3M7nuAdJC06sm5ng7BydZ0h0i+MyQnhfHPktgEhLBABqpiq5oBXAN1MAQD4o8lSFp+/p
         QeBcpXXkT0eclq7P7Lngk4kmGOTFu1LAeKMzwYXZGd7+IzjNbZUU1DWmUM1fT4shU9le
         t6id0DQF6hfioJdLuagkt6bQj+SIByhpnFptlAJbD83a+E9kkuLHu4A00H7Ot5pM2IkO
         iR1n93T9PoBlTKGefHSYxD18TUaFcEcZYodgvbqxYHvcv2KHZWxNarsN1E6o5o5FmYID
         pONw==
X-Forwarded-Encrypted: i=1; AL+hErF0KfOziur3UShhK9ID2ToeHEfKdTi6xZhOKzlEPQ7QqaQG9lRek7HfNt1kQjzsaaKqRQjw4b4IRDKbFFc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eGhQyhV9WYj5RIBSndlvych0eiToR+lPuybgr2HbgY8tppzjv
	a7VdbXM8Ze/cU7x5HtMjWmFTsUbaIw8OEx0EGyRT/yDTvp80bBUbZCCmh0Tb0hZZCqHmBFYRaNG
	cwDDLp30Im4QPIcOuWSmAiQCeaEKTzz4lsM5poAYE/Q==
X-Gm-Gg: AZFdTZduXyuc7N29wSLunOFiXvFPrBfM8KCYcV4TwApU9srJafd0gwMhwi/f/gLYqcJ
	tl6O7HhFe75b5IyBfI2rsdEx/hmZJFGMWUFAMCtWoGr4vQSOS65UXXBflr6rGHZQrMsQ24PqsBQ
	qZdCSt7gxkuw9PSc+GcdS6dSPurA8+dzdQQTYltDZKdkO5+MAH/+08GoQPgvGbVN5hwc+CRBNie
	Cc8ytS6ZMzk3ORN9XLY8BABH+MAH2sBxt4iJdECJadRIcYq2mDcdu5pLyjcO9G9CHt8772aXj43
	p2LwAGprBy36T3PSr+6nSWjSjJpIdn0xpuMAu5nZHxgLbcq7gJtCtoVhSDLuMbJ8OCELzbFImeb
	HpbHGDPmozi0yFwaHCxiwuqV2y+UqENBgVBv+E8YMlhsxKFtuE1ykiE+Js9ADJNXuoxb8Qw==
X-Received: by 2002:a05:690e:4886:20b0:67d:b023:9643 with SMTP id
 956f58d0204a3-680500d7b69mr215150d50.42.1796934548368; Thu, 10 Dec 2026
 12:29:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210074926.84472-1-namhyung@kernel.org> <20261210074926.84472-26-namhyung@kernel.org>
In-Reply-To: <20261210074926.84472-26-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Thu, 10 Dec 2026 12:28:52 -0800
X-Gm-Features: Aa3M54rhJcihiZZYVD08Y2C5cUG8QqeavPQkwnr6JxT6llpBuzRuhJKNnnXJPR8
Message-ID: <CA+w=M=SuTNA7QDuhRDZnBB0xmYVUL9hN8Hg7emj1X+jb3RzjcQ@mail.gmail.com>
Subject: Re: [PATCH v2 25/26] perf dso: Free symtab data cache in dso__named_symbols()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:49 PM Namhyung Kim wrote:
> Once dso__named_symbols() loads all pending lazy symbol names and
> transitions the DSO to DSO_LAZY_NAMES__EAGER, the cached 4 KiB string
> table pages are no longer needed for symbol lookups and would otherwise
> stay pinned until dso__delete().

Thanks, this covers the full-walk case I was worried about on v1.
Holding dso__data(dso)->lock across the memcpy looks right for freeing
nodes under concurrent readers, and it nests inside dso__lock(dso)
here as expected.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
