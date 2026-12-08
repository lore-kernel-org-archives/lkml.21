Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761676;
	b=3AVmXRqtOelU1gtbQ4QTyFSyrfjYJBoRyiuhcnvvmBSO1GQXT60k2HozHKkAwH6eOf20
	 b0hrUuGNfIL7rW01ru5//O/jD1+KqOS1NLtkjXP7ceK0s9sqi6QME3MCKJEVUs69tmOIz
	 4xPP0c1crRqEJJknMVGR94P3sT95zSXAxemUEXnkuMpI02znyOMzwR+Y7yuwUeIZClead
	 d6QWgldzZuskAwMMrcFhLuIeLhQ7ZGzKd/oFBBBlCIhWV2vrkX03nNAYkLe96lcnRipck
	 jAA8hWpWeTDEtotsrW5ebGCL3RRQpSlcdBxdGT83JU96du3GX9w5AAZ9QhsDXHjDj9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1bl9ZpcsQGGiqP1M4bV2U6RVtvCXlAEoadnzkd3XTXo=;
	b=0ILuj23m6ZvVogcn04tBKcn3hInHPIKfxYHE6/99AA1rPWkRgNxEkgZebNL8JG4hdtOk
	 8coWqSA9ARyHXSqcAFKEvtivzYPxG+meTv1Wg0Pcr2DufhWsVNrkI0Se+fzOA0IXP4DKW
	 6sVjBKYuhM2HOFQSD7aWLJ1/tLlYUVfa2tH84ZEN68ksfYyxLjvKrZEBTv1lTvcCJO8wz
	 teVYWz4z4HPCGEI+lvkeGTXmHcPrYsT+prZVRICm4iL0GMiJWGvNbBczYQ+okNA3QLxEJ
	 a3GdLEmUaTMC9eOEK4zti0tq36GL0vJ/w8dCmKp2BUhCjQ9KINU0SvPwUpuAFu4fP5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b="TV15imM/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2D7606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B2D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=TV15imM/
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4ea3c5afaso2374237b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:27:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761674; cv=none;
        d=google.com; s=arc-20260327;
        b=XlfKQ/ifS5N72C3jtzfSXt/UuP1SpHvC0+SLnsPaw7FFcZMT24IB7ScsS7Ljnic4s2
         lY+AtRbgGGVDVXbW7LMJxuc/EtOQJa/5L3JnxqgnXpJv4AwCxCSprLHtU8dvy7darVN3
         EGQ/rkIaC2oMsXh5OJDnC7A8iPBingHbBkQOVj8nGeh4BbY25CWmkBzGxAYEdeH3p933
         9FDb7/JzQLwbkV52prDbmRdAA6LqoMfyrGeKj7WnvVTiun/6Fd6DflRtQf4mdCwlNdHI
         0xzepfEJ00Y9XD0oiM7IfuTz/Jfg3KODl5GGLlciCv7R6psaVpPAtXt2pHyMWWaLnhKw
         M5CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1bl9ZpcsQGGiqP1M4bV2U6RVtvCXlAEoadnzkd3XTXo=;
        fh=ulH4kZe8I2NKbuqmVELqJT5Oagm3+KYnG9IaCyQoURA=;
        b=MtYGSquHKxlhwLWYoEzAvhDSq5G19BIBs7UJZ+SuaYk+NV2g7n5WInvwbvSaXx33vT
         0umfFMRGv/WFcYuB1enGdzKqFdL0jhSvvaxI4/O/6pNNKuoYcSOQwjweB52Kll/4EsIY
         e/wOsUYnAWZNavyICDxwMGJdgpAIcwQ4DTz/X/Kp1Azd9Y3IeuAG4lA9OVZVGTYOyoy4
         qq2VJQwvJZveV65PgYeeVyKXwh2PVcABZ8A0JVW3pNYVnwFzC2YO4/zVmuDTG3zLynqp
         5MepmiPZnATp2sKTS7tily0Hm33CQ5PUa78EeyV7Vu8rtNa5kJUXZzUZjNgUPD4Q//3B
         XXjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796761674; x=1797366474; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bl9ZpcsQGGiqP1M4bV2U6RVtvCXlAEoadnzkd3XTXo=;
        b=TV15imM/ndTN7aTo8cD/XQBX8OqNSFklLaaTlFbQr9/52wt6Uq+sA6icEiUkhMJ5fJ
         vh1B3yPSv1dVCJ3HJSMaR4R9MdY12tcKtReq/DYZPJCYfnptqHs9DBdJ1BPOYGr3RmqF
         OjbQ6aeaAoErwWOcGcuax2KNlpL1HHBixKb0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761674; x=1797366474;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1bl9ZpcsQGGiqP1M4bV2U6RVtvCXlAEoadnzkd3XTXo=;
        b=M5QPopwF9hSedCxvTgg6Fh6YcTk/I3eSfsJ9A4Wv0tN2le/oCRdTvALld/B6p562mT
         cib5pBkNOdBN5xF++iyHK7nadUfnMDOmPZvQgPQxG1ewshMGFw3cIjvSmMcefgADZvZJ
         CPsqCG6+e1nSIteaAr1+mNInv734OcR/xnJ2ALL/GwO4oNiiMRJT+v/+z66J7N+IhiV3
         ENAlsW6F3zvNF2Ro4kC/srxpl9NdeeUDpEkrMGBgl61srSSPGjGAQ80vxRS19Kf7DRbj
         eLddEdA4XBzBYpBeLm1szenaPLwDdjXMJdse5KynTNgKKRmZBsQr1M3ki/KU6v2V7VKN
         NglA==
X-Forwarded-Encrypted: i=1; AL+hErE4Nx6VnPNyrbhAQ7Ll2bml2HYE5c2JvJ7MqVQTZZ6n7X/TfTmYJjaJe8swOQmC6kF9eujMhi5ISBohlNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMvA1R8iwnP/kb447sfCusYHOvUbOy6obrwi2tGhYC9X3mBZxs
	1ylecC/Bt6Ut2JDtNoOFVo5T3xLLJJtVKfojQN91sPZPOFm7bZqzc1Ktu3q2iSniG4gLoDco3uK
	MXyBLwRbwHJxaXtjzAULmvqZzYMt1yh7kQL3hIyB10w==
X-Gm-Gg: AZFdTZfHtO99IBHiu0sNB+IVz+SyosrXBy2yjvw+/++0l4aRHNGFahCSB8N/f1M+s4Z
	3tTtxLaS0zW1Bo3x/oIH6ZrUDzrKT3hRQQTmf1Fejg+2WKjqjvlD6X8GHs6NBx7X2L24Vx6KXt+
	xdBjYFXJzIl1eus+xG5WFdQeyyO2BOV1I08QHqk9rj8dIxtwnQDe8BHrzdM8hj7mWfq6OZ+4LmP
	pdcsBD58QdqfpP9qG1hcVrYx5aIU8caHAc/jtXvmvoN2YzMyZJq54nHJWSFpfyXfethLNW+Loun
	oU90WLhimY9HJqVv7sqP3NtXq2Df7ArUzrg0X7+7xJEpJlmjENh/9ChTsvM0KJ3kY7Hjmr1FNTP
	Z8tnWKeAKYAdPtqMqDLLZ7INWCupUo6TvkCQs5xi1N+e/u2suS04hUq+D5fQ/2YgINNsZHg==
X-Received: by 2002:a05:690e:4810:b0:67e:cb84:2eed with SMTP id
 956f58d0204a3-6802db03592mr52674d50.109.1796761674017; Tue, 08 Dec 2026
 12:27:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org> <20261206224731.3306351-19-namhyung@kernel.org>
In-Reply-To: <20261206224731.3306351-19-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 12:27:37 -0800
X-Gm-Features: Aa3M54rsiMcleDjfDa9bdiME0rzGJTfUK4d_DuA5SqsNPku4v0n-yQ4uqoH99XQ
Message-ID: <CA+w=M=Qj=J7PR4mw=t0w5VKofNxC0nDEuxgk9ZPQSQUs=Y3KVA@mail.gmail.com>
Subject: Re: [PATCH v1 18/21] perf dso: Add lazy_lock for lazy symbol loading
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> Add dso->lazy_lock to serialize lazy symbol name loading separately from
> dso__lock(dso).  This allows dso__load_symbol_names() to be called
> without holding dso__lock(dso) or symbols->lock, avoiding lock-order
> inversions when reading symbol names via the DSO data cache (which
> acquires dso__data_open_lock -> dso__lock(dso)).

I checked the new lock orders: lazy_lock -> dso__lock(dso) and
lazy_lock -> dso__data_open_lock -> dso__lock(dso). I couldn't find
a path that takes lazy_lock with dso__lock(dso) or symbols->lock held.

dso__named_symbols() copies the symbol pointer array before dropping
the locks, so the name reads don't hold symbols->lock. If that malloc()
fails, the pending names become "[unknown]". Seems fine for an
allocation failure.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
