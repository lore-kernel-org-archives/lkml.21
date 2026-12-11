Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021681;
	b=pIPHaG+Sp7+h16TZjgdbPuEGp2/cm1B8cBMToXH4Z9d+gNR/mzl5ayvVUzHa/+RHKAZh
	 f3dU0xC7TxYMrcRDpHWD3GDMivXMsA9GO45oZkd0rl/NBeQZlEIZzjFuhUMS44S2oCvXE
	 ELs0HlB3n/uLfCmy8eM7teCYOXvJStLil55FohlFhWCiN0IBciIGmnlREc63BifqM3//O
	 kKilpSonUz/NNh+J1CpuyJQ1bsZKoT9TqAA22diW0I1hOCD31btWerC9Pn7YXehTMixm+
	 Zfyz5II0XP5B7hkUXOCCo4V0Z5hcgTZkT88IXYHwSMviS+50yHS5XaNF32RI/b2+Kvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
	b=u8A6TD4j2hOcCvbLrpBSbyu69aeMCMdXWRS433qgFQVqy6Ov1JZqWj9/YDQbL3o0AsxZ
	 Xu8bQpW8z/wbhyo3UiOBB23edAImsQso4T20S3s07XjVW8+MNNW9Z8ptbFi9JXAZ0+dd0
	 hZKs13d6d5zZ8q263i8B+M+6SRGm71l0xTdwf0NDFi5yztpNdnNE6N7iBgl4QYNiC1rVs
	 jHhRj+HcohhfHOPzN3VQ2vw/T/8xGsLgK1ImF3g9zZWXXjjbGObj6owChs38sUJVEJk+S
	 d9txwd/WLcpiiR7HCtOraaSxRX0MPrg6wR1pktWbB6HBszeq0Ql0mpes2TR2QxsZgaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYWPXxfI;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07AD606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07AD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYWPXxfI
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9851592ada1so332536241.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021679; x=1797626479; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
        b=rYWPXxfIMO0VYz8mLJSB34/qFEXyvUs6+W3Z8Z21B4GlE3pu50N4WUppJtpdIQHo07
         lwJHckL84tIk9VYD89Hrq4IKJIbZWuoC+ioGdZlbjfjM6M3+VA9rTyttm8AmofKxoS4C
         t8Eb2/xhs1F45P2hsKSxEZ7lpZBz+t0i9HJIYxRwQkkeXg731PrYJVy2FFDI5lrzPzCr
         Lyg/WfKeLt4W9FBgiOaPf1xmbjTuAKSJEGJB6tRclxultt37r+LmUYR1woBdHLKYz10R
         emgxV0yxbC6uidrC598VxjsY/V1V35ME5YSyhp8jftzn56slkdvZ6cFph0AtEye3jWdn
         0+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021679; x=1797626479;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
        b=2Y71/j3ounHYd8/XGvoKx8Vp+JKBM3d+8NZ0M4A07C7XkRu+9Rha+EmcID+D1W/FCm
         q5reWM0GNSNUUJWclHWaOENX5S9FHhHOOyNuN6Z0zQpG1EATDy+mQdbUBG5LSP8pYgwS
         MMht5dZ/7eRV1kEdC1ARIZqeE0+wMwa4wuAFSG+HlsXIILV3+MNbcFMb3tDEBr3nsf1v
         cb1Gb3vBwRsKF6OdwlSDK+Y12B3Rg0DP1m1v8xtlmKugQiSuOA9GtF+7eM3/cgMe3cCk
         a4BpL44/d0bYEN/yRg96G/F5wJiuiPhPz3OyAzYg/VltCYbVd/kGGBEyoOVof7zoz0D1
         bcoA==
X-Forwarded-Encrypted: i=1; AL+hErFr0/cBxMQed2nx2+aHFPgI8G+obGx+hJ1uo5gXDxWqA8ylocGQrqauHKdK5q18rc5kfQhFcJjIAqfgdOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYnFbGUP+Ge6vMg8EO7xUl/9eJbW2gWLhAsYP5otRE2w+f1tdI
	oyeBGyJzp+sdUg7cZBW2RRpsmBEOM7hX2AtKe3wdu6epDUogusc/QOHq
X-Gm-Gg: AZFdTZfxgiLobVvVKfzHXJGrQ1dGmA5vRVlIqpeThCtwj1s8hcNzvqI1hPho1FlR85J
	HoyOCQ0eZPGp9tcG/3n2OKluW7ggKqkJQfsJ025r+Y+8oM4t6AEiBIJDHP7fuGv6EcGQFl4mKkF
	dRv/GTEKtY2WuoX7c/U7JtVXItSKaM9VXRNrL97YWrVNe7mC0MJ8025dfHS43QAe05BUlDEbM6r
	4SRINdQAgVxRpy0unVh4BaFNalLq1NJ866f+cPHJYFjTtuwHHd1NqosGBBMgfv5K64CloAzIlbh
	FpU3RqlfJwxu60FrFMx3IhDU3vonWRmWtnZ+kLYBwjYDRy57QJXf6yhJAWoz6nJnu7usVkzHYPa
	tBFXe7nwjQreodmEfG5fAd6ZLuxsQpSsQJjWCAhYlsqwO+SA1dUCC9peEt6B+vUprr/aRWrCEKe
	tIRm6hmeu/nPtfr5gBZqIQhHXzIw2YUUIcB2F2OsY3XSI/LQtJouXObPOYYh0WfYH3IK8oK7sqj
	cYhn1qQu3Vox338XPfKqsUUFiAIWEYi/6lwWwf7XpNmj/VaIts+ynunSH9WZH2Tf2FOmbOBcLOX
	L75DBX4GktBMFkLxr1YM/ew0LTGCt4s4h6G6jHuHzK7oP1Je1rKUd40+/uv9BVLzi9c6d0UfoC1
	xTYPPBQ4p22lWAZ+xgaZC//3+EUxVBuS09g==
X-Received: by 2002:a05:6102:5cc8:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db73132987mr3048727137.20.1797021679442;
        Fri, 11 Dec 2026 12:41:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d330b63sm1348931241.12.2026.12.11.12.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:41:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 12:41:15 -0800
Message-Id: <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Roman Gushchin"
 <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "JP Kobryn"
 <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Lian
 Wang" <lianux.mm@gmail.com>, <benbwgardon@gmail.com>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>, <cgroups@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, <chris@chrisdown.name>
In-Reply-To: <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com> <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 11:31 AM Ben Gardon <bgardon@google.com> wrote:
> Is ManagedOOMPreference the primary usecase you care about? I ask
> because I want to understand how you envision this being used, given
> that the policy in this series is invoked reactively in response to a
> kernel OOM versus in response to PSI or some other system. (Though
> such triggers could certainly be added in a subsequent series.)

It was an example.
What I sense between the lines in your response that you want to land
infrastructure first and truly useful bpf_oom is a follow up ?
I think we need both from the day one.
Production worthy bpf_oom will give high confidence that kernel side
struct-ops are solid.
I want that bpf_oom to continue being developed in the tree
after it lands.

> I'm somewhat inclined to only handle the ManagedOOMPreference
> initially, and add the pgscan_delta stuff in a later commit running
> proactively off PSI hooks or a timer. WDYT?

I don't quite get why you want to push pgscan_delta to later.
It doesn't sound complicated reading your discussion with Chris...
But I'm ok with delaying it, but, again, bpf_oom needs to production
worthy. Something you're proud of. Something you would recommend
people run in production. Maybe for one specific case,
but it needs to be real and thought through.

> I'm nervous to take on the potential maintenance / compatibility
> overhead of claiming parity with or, similarity to, systemd oomd.  Is
> that valuable or would calling this just managed_oom_preference_policy
> be adequate initially?

Similarity is valuable imo. People already know how systemd-oomd picks
a victim. No need to promise parity.

