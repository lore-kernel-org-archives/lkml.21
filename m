Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926136;
	b=tVfLmp536/w78nADbzDjYLuKP/VWFJ/rRpUGJVCG/yjQ6ZyKUJoaB7VaPQMWkVMt0ZZi
	 k2p/ij/44Re5nL4D33z73UskRWwPk8RQ10oT7r/RqlE+5dze4/GiP0aXWKan8LWXJld3r
	 Wv6ydf64noR16Mj0V4w4B4J7Iw1fLxJggCsHTp5iYCaX311rIhP0Ivy5+moRgo9yFBIeM
	 9LuTKy9Jk5h1q9UTDUcye+2a/Vny4S3Rjm8egEtDMRyNCKAcFeFXibtNUddT8ghrxt0n+
	 BFriY2fFTpxWxymCXnHHpzw2Xh/34ZvOGGrZiJxJi8omZiTOPsHC2kOwWEsxQh+DyWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
	b=KGyn0J4Kf4yh+PDEDzvrq17Pm+OanYZeezN4xqL4mEIVFu9IAn1K/6T5jx3Pj6FUVWVU
	 72DMAkidkNzW4RuApCbSF9LcRkFA+uZSvqieEQVtWUbvbTDYj9gf1qoHFGBhetVnjn/Li
	 UjGME3sRvZkZ7UAJXYTtIA0ODTWBgYD4fLEmpTIO4f4T64foUTHaNfy0Kj1KtzdIuTgAK
	 yZue3zKZFP1trivjXCsyCae/xzqlUed8gAyJo8lGLLf2OMI1s14AYDJMLE3b/J6rLCUiw
	 PZrEZ09kXHk/4YL3Jaa2HoGhtcUHKGZ4sjxzmHnWiS6Io0lvQqDqbvUSUSi/hckjdeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ShL5rOlB;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEBE606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEBE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ShL5rOlB
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so12062404a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1795926134; x=1796530934; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=ShL5rOlBxdJwR5B8JQYSXZIYPALGSI9ypN6ILBAzeUiTi0DlO1435uk+x/UDretsS8
         A73RtvgE+LRVT7MyJTWbnhvc6hWBM+ROxPGqDVK3kxbyutbsoNT+iS23uQlcT2pSS2uJ
         gCJOQxf+4L3RBH+RCpgm5nhUI50haXQina93w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795926134; x=1796530934;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=b/PwQQVm4CX5xllae3aGOlWL+VLUw/OdFyUL/bGF0RfkQ4egCJ0mYaNWQ/v+X8jOPf
         ohhAhbwRvHdVQCEJK+/5MOoql/gWIYuPQYh6LBCiwP9/au41NKXsWX6u0QIyaeJTlERr
         1HKA1JkuQbqsKT0HxRWC2KYQVwjHNl1oWJ5P1+39uxnJh+JMTtlLZh718xPMG6f1XSyY
         Rc29sxxg5WuFhZJLg6eX6M/smzvUsvUmYlSWUSD1TDxNFLMcfhXDOx1L5F52myeCK5um
         VRt671MluL60jQAZc2FlnwmmGlbYXTDfhY8LNr7dqPddd0mFGDay4+tCRRLaJANpzHrz
         okDQ==
X-Forwarded-Encrypted: i=1; AL+hErHpDcIU2O0lyWwJA5UT3etiasoEK4XH+6nLSG3VfBWyR49Yig/tgLXMm+PryTJmnoSTgkRWhIYfINZ9iLk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+f5Q1tUmTS74zxYbhYlCNztPGOk4eFEIlHY/xydvDddTb/lxZz
	wiU4gePyyFD1J4c1BXI9q73lZidbBfo1gAgHRkyTV3n76f0jAogqZrz4czftyWrjXjOKOaePueh
	UPZ0vyAs=
X-Gm-Gg: AZFdTZfrmebmggZwXtKzoXTYPGxtmngBayb5TWl8wAU+2IU/7HGLJSqMCd7tnFAajoj
	J7rmSrqBvpesPIdQiM1dqZVX+PiMEMM0ml48wVqLqQPiJ+oK2x6IGVfwAL3iocM1UALG8YSo5kL
	3Ls9ZqrETl8IOtPLqt4r1MudNdJJOLxIOAoeiEvLx2WgeN5PQOYPzc2KL8FOrgLcQTBfoil8SDn
	+1hwSQ7An2I3vRpf4cU/OUow31rVTXxM/Ue84Pig0++f3574I5CQTsZcQUTmb8hN0FevV40KO+G
	MTsBSI0MN6znsAkRVDCG/P58gJ4NCrs4TXgVFz/XTR0599W3QfDsrvuSiEID/2CBBzl6GLTezpp
	T+YycuxBpAX7Ba/CB44vVEWeKrca1i9qLH09YKmiGvHAR8lu3iUhgLgt4GlQUtm6M+WdzZf4FqW
	+rsOeduFN99M/2fPeu4AsTPeb1EZYOrAJxz3hilVNndHjmDLC4TdaQUzcrpi/xGHYB17R1wNRCY
	SKqQiV6cOHn6/2+FNgg3FAvneZ9qnuPkESQ9ERl6lfcqWqUAUsuZIrXJCUDvqOYwuVVvJF3WVv3
	kkmTz29HQN9SMbyB+h2AcC7KLSWrjtgRlO7nJT23VMc1XuhVIyxH+TirjZWP0osf18LvCELPjsT
	h+Hs=
X-Received: by 2002:a17:906:48cf:b0:c51:638:7838 with SMTP id a640c23a62f3a-c513aad0dddmr1727270166b.33.1795926134109;
        Sat, 28 Nov 2026 20:22:14 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com. [209.85.208.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea8063sm1018822066b.45.2026.11.28.20.22.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 20:22:13 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so12062388a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:22:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtNLTAIWvXzQgv64XTd5zCJYepLACXxHX0/MNw0dOxEbdrS7bL99jzZm3aztaIueCdRVT+JOru7/uPNFY=@vger.kernel.org
X-Received: by 2002:a05:6402:ea9:b0:6bb:57f0:6912 with SMTP id
 4fb4d7f45d1cf-6bb57f06ee9mr7437147a12.41.1795926133205; Sat, 28 Nov 2026
 20:22:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127230128.111933-1-ynorov@nvidia.com> <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury> <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
In-Reply-To: <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 28 Nov 2026 20:21:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
X-Gm-Features: Aa3M54pM1vyMhwS-Ru4hoStPt4tsT8sVqtyni4KzyDf6TMpNajHzoL8nMtDqZ44
Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
	Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 20:20, Andrew Morton <akpm@linux-foundation.org> wrote:
>
> otoh, I'm sure our downstream have considered all this and have good
> reasons for these configurations

LOL. No, I think you're giving them much too much credit.

Their configurations and complete random noise. Some of them used to
just set CONFIG_MAXSMP or something like that.

             Linus
