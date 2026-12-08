Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766317;
	b=N0MywriuhbYrRxexnZurmdUvIFQRUAc9BjNPCG1Ei25JjA7cIaC2hRrSRIcCqLD3tGf8
	 7oK2vncw08gdwzLnCOE4OSlA/J8VUkS714qTDQbMRAetSZ3Bid/xNv/8fcoJQuheQRdiV
	 vNYAnBtmfM6ls2JYuueR5XBKn1U/DrwjjZVm8uL7oAAzXuj4jasikIUBU3czZMkJXnJFF
	 VwgdS6gxaRb/Hrh7REe5uZSiD/06EE4mKStcQ7gtJKzLqYvmKcLMFEdPunbqSO4rU9UwX
	 e8yulngf5dYwzZyrq6kgY/DeI2lx38JbrApKBDaLYZcmiSp2lo+3Gy8jvN9yBe7NJhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=X/QbBMx6aWeqtOx9ImtNju1jAPO8lNQU2pCH5stwxVg=;
	b=hwik4J+qW/JwzxoC0P3/pB19kbkdLpbpCcmzxrpO8ZYGBoQemCCIjn/eB986VfuBHULy
	 8dlVidfVLPidEDuv380WANYsOY22BX8xY6dvPYQR1vQFeJXpi7kb/P0CQorGDh8KnOpzQ
	 S0RiNphFqq+PnV9ips2RQo7rdThYn7nBKvkTHFsIPKKW22aWv1mSrIAI0+Xzb0SMvkJiO
	 LGXzirleouZ5LgD9uh+T7AW8VlbqLAqCDROiVe7FoBITGsjkW+X81x6s0MHe1sJVribK3
	 bUZ9c/f1JXzR+yrzAdWIZIbylUbUl+9bIx6YDF1+Di8xJ1Zst18hyoNTrQKX7UhVWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eNt4TFtz;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50ED606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50ED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eNt4TFtz
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-49e379ab077so208646fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766315; x=1797371115; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X/QbBMx6aWeqtOx9ImtNju1jAPO8lNQU2pCH5stwxVg=;
        b=eNt4TFtzR3zf2uGjCk3PfglVyLR4lG7iYV8NdXbivGN5nOwv/XzGwHjBcmC4iK3aKF
         Iruir1aGJPc9ibEjBt8pdT7pE/YKydQhhfMtmiPZJ4D1AYkmYAMJmfvE0sG8P1ZKfCVp
         eRsFdOmTnruphRqduaubjzYrO7fQG0nW9oUwsGw8nhQr0h4OJa5AxNefGienzQ4POYJG
         YU822gaw8/Lpp+eWl38ks2gcZ/K7SYFRkKUe8v6/j//JuWWtMPJvuOvwlzRsCXEPn7ig
         6jnqxX1YuVX7jVmFkaweIByY3HF/NuBtIki9Rx9Bljq9SvUhB3J1nVHVjsVLEdd7FHNj
         bpVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766315; x=1797371115;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/QbBMx6aWeqtOx9ImtNju1jAPO8lNQU2pCH5stwxVg=;
        b=yGUz3pXsLRTTuTFBFo1tWDCH71s3hHqpu0kdIU9TYZY23YUnvK274E0bWTnZhFUE8N
         zmkv6o+l0T/XilvnKpeCha6QA/7yhocHcIEOGymm2fyjw09+GQOfyfnKRECB9R2wGmxc
         aOYx033/pz0ahjLHygb3qu652TVb9nr765PKPe+GOW/c2oGwhZ1qGRhVXcio7a2S62/E
         fRjVA5uoYOczrLndIMaKKOR9v2/bJKvO2YlYii4N+baeEpP3lC1YldcUTu1PhKhUS7dP
         52sasXqt5oGxm7CVqBeYRTfNxiToA6QpB/r4elA2p80Y7V/7a57xyEiYD6QRI8M2zq87
         R7QA==
X-Forwarded-Encrypted: i=1; AL+hErE0drVwMHmE3BmMnoiCCqW4mByMqDhzDzaiUXsraCkSIDdlpB4YUpsahDWHBArNYjgE2PfJq34kMAXGLgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu/TprRtwucFOwRiRODNVON7hpmJEI4lhu0syCdyokPq03g4v5
	zyG+wcUCGFJQa6qIAcg7Q6/JVhUIXblUhrsmOiOcz9dziHg7gGVJOMAg9xp/P8ez3wT+F0wI6PV
	x+nyjITmRbA==
X-Received: from oacag6-n2.prod.google.com ([2002:a05:6871:9006:20b0:4a9:5262:cb18])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:788e:b0:4b6:7d67:1ee1
 with SMTP id 586e51a60fabf-4f515a29f74mr279317fac.22.1796766315332; Tue, 08
 Dec 2026 13:45:15 -0800 (PST)
Date: Tue,  8 Dec 2026 13:45:07 -0800
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208214508.2300690-1-irogers@google.com>
Subject: Re: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for
 lazy symbols
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Alireza Haghdoost <haghdoost@uber.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim <namhyung@kernel.org> wrote:
>
> Currently, the DSO data cache (struct dso_data) maintains a single file
> descriptor, page cache rb-tree, file size, and error status per struct
> dso, assuming callers only read from dso__binary_type(dso) (such as
> instruction annotation or Auxtrace decoding).  However, a single DSO can
> need cached file access for more than one binary type -- for example,
> its runtime binary alongside separate debuginfo/symtab files used for
> lazy symbol name resolution.

Hi Namhyung,

Thanks for putting this together -- it's a nice cleanup for the DSO data
cache. Sashiko and Alireza already covered the specific issues on the
other patches, so I won't repeat those; I only have one comment on patch
18/21 regarding the lazy_lock naming/design (replied inline there) and a
quick note to Alireza on the load-time alias pass.

One coordination note: v13 of my symbol-shrinking series (sending
shortly) already adds a dedicated dso->data.cache_lock rw_semaphore and
moves dso->binary_type / dso->bintype_searched to _Atomic fields with a
lockless fast path in dso__find_binary_type(), which lines up with the
Sashiko feedback on patches 1, 2, 8, and 15. Happy to rebase whichever
way makes merging easiest.

Thanks,
Ian
