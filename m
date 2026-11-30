Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078025;
	b=N+fUuqj/K/kRU7cztUKlXitKQidms2yXCOnknqn/Q6XkVeJYvGtbszXscJiW/1ORvEne
	 VbfV+HOQttxxQLHNkb9E1HxdMYKVjqAIGgIM6NDVqgrt6bLpGjkJwGovOwsbt17VZkqxK
	 /l9Bz0LY/4Xxeqpl8WL0pq62CK6UquNjtuNkTqC51Khb/nimZDFoK/wYqBbdKs8oHAZw5
	 VXzghdaXQFpoB+eVwt2dp5GHtynIi9zOoqTGIocyCHjfYGpYhqIoTwTvj6cc3uJzgZYVl
	 UsIr4dgTatu65F0PsupzloSnBWlERSRkjdJ2pGpjfg8JclvcfWbiN1hUWEkdIsSt9lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type;
	bh=4If3ma6DG6s9MkWlTlW4MQOyyK2dWfZehSCIZuiRBJk=;
	b=fVFyV9QHF9Q7KHQT6Eq3gE752EdiXFs0N07cWl+v9rCX/uvMb6AiJqF7q6rbLD7YXLBn
	 m6mBrplzqpA8hJPl7JBdqrYt20DF778osFdJvoLaudFVgKRq+LgKLZ6wDy4TyeK0Mkqz0
	 uUmYZHeFbJpDE1XhM/YqKI8U+4QpUWI93cxPXLEyQm19YqYX+7wxwcyQcU+95vQolHuV0
	 JBp3c9XV3Aj+xWVzhzFMsrVV3/oPHPWNcKpVQntnmNk71Fka9HuXhP00wKDo7YeQ7AELP
	 AZlCVKkwEIFNtkiI2iZSyFpOSNsbYJgkaWYZIonnImRZz54To7q77rZy4NGN1U3alyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Pgd4oP/X";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D3B606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D3B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pgd4oP/X
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f146d5607aso83505ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796078025; x=1796682825; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4If3ma6DG6s9MkWlTlW4MQOyyK2dWfZehSCIZuiRBJk=;
        b=Pgd4oP/X9ECeZCYruUdpUnjWBdcBGutdqoKPAiX1ZJ8Z7wJmUgBoKVT4p7P9Ti1ZDt
         MopoIVp7JROiZN3cWDbYoWFdo5cISydL1k7zRr653u/FTHOcwmFZDY8CgT+KAT2GkB9n
         mDcnkvmqCJYT04zHUA1TwczViJ1P8+1xDm0cWsj+VeSfh11RIb+cx5vnINYWV/emI6/G
         ILnTQGxs3b9ax/WD1uKgKNme7i/bfPhvdpVFWoevgwL0CGmGqgoxpF4v2+oYL09ZoMfa
         5okvvB+NtoqZYYqRTWIVP4u1gY1MXk5tByUJFTRFAxVx3907R04uvfBNOmf3FjNzSocI
         KjXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078025; x=1796682825;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4If3ma6DG6s9MkWlTlW4MQOyyK2dWfZehSCIZuiRBJk=;
        b=eR1e7o6+I+YyfnVbJGWvqgNsfK8jImhEt1hHFMmLCUQo5F/PtWX0Tf2+5qDeXje3l+
         TptpW7CeGoH2J/UO9wHE7qaoDjgEhWd58OR7IOkcm3brnP6H8ZmFcxKwzwG8UtbSJA2U
         gCtSzrHG+fovzdvsEnuTdzrksWaA/oI3TdNSxIykNOLNd/NITi4d+GyXgFWkjHzE5lNy
         MuOCzdXGPubEo3ZkwWWpMdtEI6NW6RXR+GNfBgZUTecf6or7tIfis6WzgyIV0Nx25ltU
         UbR1An3BNAoeEWJNX7yxWmcmoOCBEjYfsb12l5DkrskZVSBEuNX5hPYMY7r1rkxUEoVI
         F7vw==
X-Forwarded-Encrypted: i=1; AL+hErFdO1jF98GL4kTcpKyK8bTbyk+Xp+MXAfBuzGgRlPToQeySP1o616pHnElwjVRq3djXfIsH2/Q/y1E04+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RzGRhGksKukBcjTN3hUcNhnC/PN/RPA0YUmvumUkXSqoIGrSp
	L8U+gXQprcxNEC5tGNOTsB72Hm5SRoswTPmkOAP545eNW+dreQhk48TI0c2fSWk2FA==
X-Gm-Gg: AZFdTZf3/zEcsaF69lgi4hEmNQ0qlZZUdgvWi0n8a5Rfz3tnHM8cTSSn1wlPIRccUK6
	1dgXUc4r55Ce/+dhI2dkn30CAqcn4Q3kEL3MxvPkk0AcI+HxJWCm2e22Ysh1ES1uyWXEXc/GS95
	3JcnelQ0jqsJHet290fdS8gv5BQ67aQvKvhy31w3lYVAGSn+kL155jt1rVNJEB78UdioLV8qjxs
	prQGE+Ekb22YMOGDp++j1WFFYSeJJnkLC5uxOlRbhOe8/MDsiziC75+i9bKURnhIDgZGIX7Kk8h
	/84UlyURy6drEwFbB/lPHgKW0mkNuRUwHVBSj+M+pqJ6QjRV26hb1B88qz6X8UnVQxWOxS3weAM
	3ktx8T0o/L7m8WajtCRUIUS6Leu2reC0SNXbduu7wzAdDx0A2FxrfhYUoniJNS+VQg0zbbcep5b
	XezbPgjijKoqrIPrSQ0LRG6mOg7Ypu9Dap4OKMJQxfJ8pdYpCvKrJ5MAkvHwCM/vVLLjhq27jC0
	ylaP3PMj+GTbSHQeITRgbQypREn9issn8E7kYdGORoAy0oM5wqDe3zJ+RpGE/TlvIh8s+NylY4+
	4ywtUToOScgROMC82qAby/TsBHN0oA1xn0oBMaVzQBTU3WELo7jn26yx/0acqNRbswsOfjwK5Pi
	3Zjls35uIhsn+raat8w5bwidoKxbb0khZiSpq7GgdRiCn6DI8V0icVnLxP6wlb+g49N0712NuMQ
	mrhmQPT/Xm4/MlRKPPXJI8CwssBim2RKxkhY5v27YCSoH4jsAiRj9c8MzDU3/ztGnC
X-Received: by 2002:a17:903:1905:b0:2e2:dfb8:8184 with SMTP id d9443c01a7336-2f0665a6717mr31007135ad.11.1796078024149;
        Mon, 30 Nov 2026 14:33:44 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:c2f7:c5b4:c05:2e42] ([2a00:79e0:2eb4:9:c2f7:c5b4:c05:2e42])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fe711sm24902995a91.1.2026.11.30.14.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:43 -0800 (PST)
Date: Mon, 30 Nov 2026 14:33:42 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
    "David Hildenbrand (Arm)" <david@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>
cc: Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch resend 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
In-Reply-To: <1a4f2c62-5e7d-e8db-792c-94da59486b35@google.com>
Message-ID: <5f42d36f-f691-4186-7fcb-2241941a5bf6@google.com>
References: <1a4f2c62-5e7d-e8db-792c-94da59486b35@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 28 Nov 2026, David Rientjes wrote:

> Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
> staged in mm-unstable.
> 
> These are two additional tests from 2009 that we've been carrying
> internally since then.  They were converted to use KUnit just like the
> vmstat variant.

Sorry, this resend series is obsoleted in favor of the v2, please see 
https://lore.kernel.org/lkml/20261129212551.1812084-1-rientjes@google.com/

Sorry for the noise.

> ---
> Resending with email threading.
> 
>  MAINTAINERS                 |    2 
>  mm/Kconfig                  |   26 ++++++
>  mm/Makefile                 |    2 
>  mm/tests/page_alloc_kunit.c |  490 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  mm/tests/slab_kunit.c       |  614 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  5 files changed, 1134 insertions(+)
> 
