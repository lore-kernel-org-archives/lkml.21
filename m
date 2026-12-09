Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776344;
	b=azlPHgx1bEZgg+/2W28n64iCX8T5ma+RSRlW5G4gYrvn6WHnbQv6OMXyBp+iY8ej7rJa
	 LAjOeonHkO78fD9zjnAOsutfbQHAVMXwfWZ0vLZT+PPARzEozuv1vLgSamO9HW+lEztbu
	 6vwLLVesuCBtiCWRW/DSiK7yrU4LAhpEJxWH5kxLm/NU0oXEpR6G0b827cBBbv3bZv8Cv
	 8nmzNxil3140Y9zyJf3BNHK1hQv/UvnHNXSaDa+EOwbnZl+ZKuvlLsWf6G6P+Dd+bUDQ6
	 AQ5EZkmHhhy8IKHVVKJqXxHTUB0KXtbAGGtxq6sFjigeivpReu45KUvHHM2033coAgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y3uhpjxUZQKyC9lXOKoo8zd6Cazy5cS1AH/FpqEVa90=;
	b=JnUj3JzxGUSTtRnfVRfM8aWFXWCJkSUf02xoIp0jVK95MX1E8dmQ2HM3TSc4h5Iezhxf
	 JcwsK25OUSlT0+367rQj7VHX1XK+WpNk/VwSAPbyw47rQgULE/V5W3zReUhVG0kKMBzTX
	 v0lbyY1SgPIHxDL/39Bcxw/uMYAuZf958QO36unJQRWCENESUxCg+rlCXBO/5jh/mMsIz
	 J5M+dQr+t89ExJctAOYpE6wwaj0hQm1qrG8vehSegIYV7sRyzMXFC+tmWDxPJ9IioVHpv
	 f/LosuN3YHgnoAoAx4ht5F32YM3+shNNnDeyZWzqrGWCmINoRqXe67K0SJrtBF2sjvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ILx8o106;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9CC606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F9CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=ILx8o106
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c554de631e7so48229866b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:32:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776343; cv=none;
        d=google.com; s=arc-20260327;
        b=M7zIyajENJuIzfOkW/cqDuWz/eZfaRV9syr6YIXI6bYGrbsbIhEHulZ3cC3pxVPuP2
         iJ2ylGcqL6aKMW5wBCkMdRj0YK3xp8v9dmcYkIQSOL43cA2zIHSuVpRj1rLDheTljPfq
         1cgM8GBhsPW8lAhkHWEuiwFPPYgPLizMkFlvOrsgLMm9jtU14IBhmQvRJo81y+0c96Pr
         exuvTA1AcRRsNznvz98VZnyS+dRvAIsykQB3+8Pn9RK6Ll0TrkieqGSIdGsJMbvrXISd
         Mh+EzLz+PJKYqWAmbWYuejMtEAwLSZChzwFMdXL7CI1pDS6t7GOe14/fr/VxWiD+1utY
         Tv4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y3uhpjxUZQKyC9lXOKoo8zd6Cazy5cS1AH/FpqEVa90=;
        fh=vyHbxP8vXPhgWYnH9l+4MQ568djMAZ8V5N60+QnWcn0=;
        b=GsUeqhT/TT5A7BDhkYq4L1KjrYgN7YjC+xoo+AaQOS2FoLKoA70LqaWts8oZIwezMS
         NCxobzwFLFjBr3cYx3xkIONq2yzpiB53DEwMpDc1o8Nhj7Gyc8gDKwaoPubCIvz2PM4j
         5TSGmunmdHIhOrxX8gmCNGpUlw0ZjcXMkKV/b1tqIh5nMvjjwk5repPmXlWmcNIecFw6
         X+qzNdPYTT9TQY/d16YTTEf08g51I5aR1cxxyJERgUFZkHzCNSceqDPgehdxLOd7b9a0
         63YGLIqr5j0d3tmR7L2XpsP9bHYl3eCCqyT5rnwy/2ezzZm/hgwneoLKjP4mBkhZtYGs
         CPYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796776343; x=1797381143; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3uhpjxUZQKyC9lXOKoo8zd6Cazy5cS1AH/FpqEVa90=;
        b=ILx8o106eHpzpE2YsKqoMqMReEAwd3Gdl0W1qtevbtYWLJwPNcQfhGR43L8UqPzwqf
         vY9HCjKdtwYkwsZelueFMJFTam/rnlXrhnM1yCEW0c3zVcW9m9SSM02zMkoU3YCekGA1
         z2JasrNyU3ijOmwM2GzWXwjTxL/AFDZzJ3hY48kZXAYcgOf/SwloXo4SgShi4ooVoSnC
         FsjTpyV5tFqRcX1yLc3cBEf3TuQPJaKVDI2jQEKR3QdyQIGN43XGIW0ezbENu7GRNU7i
         WXLMqT+FiajPLEpStXAJ/FFvesuq8VCWcm+NAQMSGG9iy2rdyPjtaWReDLEVPM8Dn0YL
         14tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776343; x=1797381143;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y3uhpjxUZQKyC9lXOKoo8zd6Cazy5cS1AH/FpqEVa90=;
        b=ZiBX0uFVm8m847gd5TEwj1TmKBR0IXTUJhjVdFsIiQFb19UafdSL7bNSIkXi77JLkJ
         Xs+XULliruHz7fG+U9YVEkp+7nYJGPhL52d78SFhAT5ZOPDfgorZmgFk5DQV38YZ+2Gk
         g2plGx8c9er8irVcV4NNBIXY1oCP0vFi89EhEySAhRimTTJf4MkrRbrBt3SEnRKoKNSO
         M7+1rZtOZ+pNo1wXREj9yL5s5fYw+B9cSYnfiXJy4Ct3GYKz7HijVToMAx/t+EhHtR5d
         /vxzBXRo25bdYos+9fvRtoeaNHEy1M5QMV3qTE07QeRjm5jxbEjaPuT6SKcp+I5oHe/f
         UANw==
X-Forwarded-Encrypted: i=1; AL+hErHZ7FzzL6wX5zMx7wTO0kIF+jv0FCH6hI+q9sfy8HwKUufI7LpuRCclV074GhFpijGK66uYFQAGpOgB61g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9I1npBtCriE/fExiKmMoYiedYlp8/VYvo9mQYY0Cgwd4msS+qz
	MuRT+Y/KOhi8YkYgQU4c25CIq9Lu/PpPcuDlAQuouALm+dVz+lkwzIvA25jLqmZSNJrePikRH9u
	UwJQ4sOJ4kZYGQl2Ys+JwY410fk17JVP+XtkozCxQAw==
X-Gm-Gg: AZFdTZeF9+J/nw4WRrcCGsODS3201e+DSwykvCtHWGf+DKh40UgwDCjYzPEcIrvJ0Lz
	PZguHgpl/u1iKpgOU9sJrPFC5UYxUvd9mzXO6rCLqTT5H0V0DW/wOzfzuUEOPee6iSjXt4Yyb0/
	wjRQKu9QffDdVsuHkP72mDGJvbF877gNvnqGsOGIcfNEFt9RfpeJYq51ezVCY8GexzitO28mMwH
	AJfdREb7vjPiJ7VZ1mcqV2yfEZFWr4C9KN2VEQj0g+LkyikpK8/hznPab1K5MFIfs6GVrzGXJZ/
	r/J5RR3tAkHHjWDmOj4GzyTYYTCimf3UQoalFB98TXCroZ7I/4dj/CE+M6ItKt/kIthb8j2WKvT
	JshomPIiC3M8N+nbTLzyXnp8r0nH0gHv2d6lCcHxoOMMnS6CgDot/tBcST/FEVM6n/GOO0khBTA
	Q8lEm/fv8ThDwG850OAr+o86C4P+c=
X-Received: by 2002:a17:907:1b0b:b0:c55:6530:eff0 with SMTP id
 a640c23a62f3a-c55962d4bdamr103337566b.47.1796776342732; Tue, 08 Dec 2026
 16:32:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-8-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-8-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 01:32:11 +0100
X-Gm-Features: Aa3M54rOOo0KWVReDeq9kqYlJyWFAWTLvVwv96qR1DVg4zYCIYI4-9FYyeYjRz0
Message-ID: <CAOJNxR+3MkeCYvgJ9fTrqOm_LR8kF8bYyeRGqn6gUTz1_CJYxQ@mail.gmail.com>
Subject: Re: [PATCH 8/8] libceph: don't reset the sparse read state on a
 keepalive timeout
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> The state is now reset in get_reply() before each reply, so drop this
> reset as well.

Not tested: like you, I couldn't open the keepalive-timeout window.  It
is the same reset that patch 6 drops from finish_request() and
osd_fault(), and with that patch get_reply() resets the state before
each reply, so dropping it here is right.  No Cc: stable is right as
well, 9d813c0e303e isn't in a release yet.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
