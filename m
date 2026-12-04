Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410652;
	b=pVM3fhsGX5rcCZHRH668OZ4wrOehC9MLNjZnj8ZgE2QOn2l/uqwVtPGXp4GUGGTn0FPL
	 t9DcgoQRP6PlE3osdXBRpYi2KiXwl8y7hHsMr9S6SFi91qfNgtTJze2EJdFD/nvZYYOQa
	 klA1Xrd6E10H2ECKpE09r2ED9GhERNa/tzB1dAWY5/5JnXDmfSdi5LZErvBJu6zzzrn7F
	 NQRTrKYxWVvgpf1o4122cwgw2U6p+cFFA8ItcnD3iJkPSbLYt4CL/kAZG319abfneMGTr
	 bVwMazJaluXuASWjmbCBENhtmWlkkLo/w1sHBASizDMT+hTyJmdNsoVpbW0XNbPBdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=l+g/Ne0xnTO8zJkJ2rYnw4wP8doPHSHVALcMJndam4w=;
	b=Qmgj9jNQE+nFFGAHGNc8sDauQzoukkt6iJXZBV6lrCfChfqbAvTT3HvgFrBtr2/NDEl2
	 yj06nAZbPWpd1yI7wupbSxM4+tqEEY3zPO2rdRafRji6FXN8ZIqGafXu1KR/PybqeNL8H
	 4yVueRkRvMNMkgvV2zI7DnsR5T00o1FLUF2CUiTB1mZ2WRwCQL8sp8FugcPJdw7Tekyy3
	 Cs7ZwXNnqSUZV8E0T3E6HazIrOx3hfQpK9PBcPWWkrStJiz53t+3YjlosBs/f2opV1x5R
	 P+x4mcaB0SZrMFXwnT3SKvOReDqgEpnh90DM+hTzP3WnO02sIXt0wsXd6OzKmVAVptQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=FJe4xEvW;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551A9606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=FJe4xEvW
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5188e17487so220884666b.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796410650; x=1797015450; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l+g/Ne0xnTO8zJkJ2rYnw4wP8doPHSHVALcMJndam4w=;
        b=FJe4xEvWkamMF7NFmn3++fWQPYzeIKGKl3uTkmmlh0R8CYTmzvUsGgxrVe9CApp9YV
         BHMwXt0hKoyuGDE0wcATf1CGIjgx5n2hSRnKRbeqtow/uSjCyim7QE8Mp6ri7zipflfU
         JArdxhOwOncGDeb9d3X4FETE8X3f2wNP3HrrU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410650; x=1797015450;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l+g/Ne0xnTO8zJkJ2rYnw4wP8doPHSHVALcMJndam4w=;
        b=jNE0g8vQHqWJHOunDLXMP6l4XTnyCLWy12k8fff8s43G9Fe4VXZIOxO/2tevSOf4JC
         78TkVklLCnRhmiG+tUuM1nq/9FfqyXkxja0N0MeLGyDOVdVlaQAUjUYWwuFhqX8nQ7bU
         YUIjJHUKQlzNRlahx1htlz+Y8RA2PZ5LOswDElxkpRf8ryv1ifIAPMezlw2g7GiQn2S3
         kJwrpwjz8XdaqEQN2ND5zU/UKS88p7zMDEzKGUe8v++gBmf8Eca27Mol4SEHWkXLwYDm
         w8SvQbrChu65zpaRvCxsXzzd5qCySouNhYuiJMyNXO65FwK5bwaa80S0n2lwWGLdmdek
         scow==
X-Gm-Message-State: APuU4Z8SV/ww0Ftv2n5/ruZu6+uTH4RCzxuobDJqpF3NEY+0KfZH6iem
	rZxtsUTCJ5/NBk/TIaamEi66EG5vrC+c/ZVEoi/+s9OhZ5rdwspZxes+r+pju4zTfue3oZgRMIy
	Ufez+0sk=
X-Gm-Gg: AZFdTZcRhtRSmtTTHnm6vn8g+GAr6KzFZd6psWQuGH9j1IANCwwNPCnT1GjPoZ3ed6e
	WTBnZudkoKXvTFU+QciYu/XflAxRI7QuirFFc1o3LW9Dr+ws/9esNOy8pQyqWV+rVT/MZSEhjmf
	/mLRdkGo76LJ6K6/pwRcAalIAaQldDxoMYfHkdSZon7X2k0OsIDPBUPvb4VQcJTEngGBRaVXixs
	uUhYycKbMxPgfO/c96hsbvZbFL55Gh9RPicVFqBAOT9rEXAyyXMGTFtGLxfzxkpvqFis7LrZP0R
	1n/gs5oWn28Z/E2WAL783Pb7bTfBtVrD5ty4vfEKljsuzJ8Sq3cAW/3aiqMaVSh7M4KOrflJpT0
	vxat8yu5rggKyEpduAOsden4iIhvaLRUHe03t2rgKfVK0GRhc1Fou/pM0QrPCvSKKyB1TseVZj6
	fd1DIbvYBYjIR7zW55RzBFsuoZcEGRaeOG4J5UaugH3s9q+sVSsqn/9/ob9312TdS5n9da9nd9z
	gkleggLML1NFoGUznH9Lto6U+MTbxcN7KC0SfBLGHfuHbaGW95CjBZoY3riItYOFP0nhJQqRvLQ
	PivFMCXir+gbqNPYj0uLt/mbYSypVvHmq1++BmcyCF8CXIhaHhmQOdFRfYQYM64Yzv58wslUdpD
	XFK7o8lPFGUch+JJBy/F3iOk=
X-Received: by 2002:a17:907:9283:b0:c2e:5efe:f1cb with SMTP id a640c23a62f3a-c52621caafemr232769666b.8.1796410649851;
        Fri, 04 Dec 2026 10:57:29 -0800 (PST)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com. [209.85.218.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7eb6sm153846566b.44.2026.12.04.10.57.28
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:57:29 -0800 (PST)
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50e26763a4so219492566b.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:57:28 -0800 (PST)
X-Received: by 2002:a17:907:3f92:b0:c52:53ea:2383 with SMTP id
 a640c23a62f3a-c52624b8486mr236738066b.42.1796410648768; Fri, 04 Dec 2026
 10:57:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204093507.424049cf@gandalf.local.home> <CAHk-=whBjwnL5VtQHQaS3t9B4=zH0To1S=rG3jwOzz7FVHYwTA@mail.gmail.com>
 <20261204134723.235e373b@gandalf.local.home>
In-Reply-To: <20261204134723.235e373b@gandalf.local.home>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 4 Dec 2026 10:57:12 -0800
X-Gmail-Original-Message-ID: <CAHk-=wigKJ7fnNmt_Ree-6jLN0So6jYNhCra=5igksKo1Vi5LA@mail.gmail.com>
X-Gm-Features: Aa3M54o1CKpj3MnAW5_Izj65W1nYHBCmm-owE_bCWyP0t3BbU56WuV0SlBQDDtM
Message-ID: <CAHk-=wigKJ7fnNmt_Ree-6jLN0So6jYNhCra=5igksKo1Vi5LA@mail.gmail.com>
Subject: Re: [RANT][PATCH] sched_ext: Fix stale fair load weight after renice
 under SCX
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, sched-ext@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Jonathan Corbet <corbet@lwn.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 10:47, Steven Rostedt <rostedt@goodmis.org> wrote:
>
> But isn't that what the Signed-off-by is for?

Yes - both legally and in a "if problems show up". But the first
author is special.

And tools are not authors. Not dumb ones, but not even smart ones.

Coccinelle isn't an author, and the fact that coccinelle is hard to
use is not an argument for why you - and not it - isn't the author.

Yes, claude is easier to use and a lot more powerful. But that doesn't
change a thing.

                   Linus
