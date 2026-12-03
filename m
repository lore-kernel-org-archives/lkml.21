Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299967;
	b=pqdFTrSEOe/kw26r+DZ3sykj1xfF9OCXWIBlEGYn944vNDEvp6Pki55jvqdoqQDVbNiq
	 etGLGRnDto4U+Z5+uuO051KyO9PjHB9fS71jyr9qfxhRCOYWI5cjR2tcpZaOBJdKsA5Aj
	 pCu66SMWriK7uFsO5fEOX54NbAGslS/be1EPVdX6wnkKsHKBf2P5Ea4sskSn2bL10iHW0
	 2jm7etkhWvsDuUBBxWLtyCDr0g0Nt+XqmeXa7T8U9VoqC8uJStKgdzakCKiKZWOI/T9f9
	 nXJx5WTWADTs0WlFAAy/JRWvB9vj51sqETtXYSAyB80EXnAk36n0dju5fSLKhRPWYqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qmqsn7ICgCtIjoH6pI5FmeC1iGDlFJhb6+eX+bbe2Do=;
	b=o7M9hpL3mtzp0/KOJbMgb8E/U/CXwmb3wceo3QJtp3NXPMH0WcEvbW0+R3XfOwpCu9yO
	 2+645Abplc0DQjo0vMDJnAcorZtb/BiLx7DSa0XTA70qF53fSkBe8ERga+uHmTnrhRIMI
	 2bcjEL8shnF9f5XBIvIx76BdhLq5DI4GTRekhQr+oOzqIgDBQiFouwvC8OIOTCjaZ7ioz
	 I92dYh2v6khwq5tE+ef5xghp7QriC45CcBS8EXfiBq+F0tI6vuylRqZgead5deu5doyDd
	 Otb/VJyuf8lTmBmNwEDNk/vUSKst9s+eJ4G5HsC2cZWC+ep1aegRBwXDq5gXhr7ITUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eI8Oycm+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758C4606AC27
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758C4606AC27
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eI8Oycm+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so5549645e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796299966; x=1796904766; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmqsn7ICgCtIjoH6pI5FmeC1iGDlFJhb6+eX+bbe2Do=;
        b=eI8Oycm+4bj1fE/KhP5BQpKoHo2ykAupoWLEvuP7kkc+zdWV8nLVsdYfWbEODh8gvK
         HTDmDAjkLP0VNNYdeTTC4NqfI+XLDUu42jePfek9J8AqxG+0KTS7IBQCp4Hx7Lb9d/C0
         MqSadwb0Aww+BEQWYYn+nZOw9NtBGCZmw+bQnPlWgnafwGQt5yYfIdXV0jtbJSaoXmdH
         Q6MrtzABCFp3cSunAdyv03X88IkzhYJxCOQRQpKOkyaoZ11/B7wy3+BFJHB4JczfmTFU
         MtRfWcQ4kLZYvv6ZxEDkiHLp7N7QULZtzWpAKDXNL4bCuOV98n8GvlRVP4fTiruyythv
         XoMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299966; x=1796904766;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmqsn7ICgCtIjoH6pI5FmeC1iGDlFJhb6+eX+bbe2Do=;
        b=enR9UsIj0mnq5nrsvbHnNWkc82Hxde9yLFzvb8eQy2vx7fQIgqG4dU0KC9+cNWvz4Y
         waeTayjkiLaNXSpZXn9AQT+WlmRFF2SBc9xmDUQw7SSUjZKycvnQVdptJ+h/+L37wyB4
         DSlLVr/lIAr+Fma3RbycR2WGvLxbHgRcv4pMg2yqM0SXCQQVPZmDe/TPv8c/rd7v/+yO
         k+N+ivRz+o65aCMtqeanihO0ZbYo+WUbku+Efmba04CqwsfE2EyiKXcgHMY5PbVtGpF9
         rtkWbmI+ckbrAYmYiO9k51Tn8kv8Tkktbn/uHfS0tilHcfJ8ryV0HtoNbngHpehB0mHo
         p6Pg==
X-Forwarded-Encrypted: i=1; AL+hErHfylc84vXKBJXpgAvX704zjZ1VA6/bHiMMuT1g1lIsZsPTfjeXnlIdhEkEp9Sp/hQO5fZj/4ZFVXT1Np8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mRaLb+qzqv8ZVmAAj0gMqXIuX2wpoYAgYOJ5irsFPgbM1UC7d
	NGn/qkOGNBTHzgY48JRS3masQfUnUgGU/80lCycKQTXnQnp4x233V6oSupW5s/rhjmQ=
X-Gm-Gg: AZFdTZfQYrtUcm6HgRh9MXhBbyl6OOrqPYbTy/2GVKDaSpGu69Pq50+dZfoZQ+S61oA
	7Q9GI+30fqcCkKTBNW6IL7CM6jaqo0zTi+A0cnKF/w0JwmGxdyJCTaxHK16T0H+oudNzRGaEuCC
	Mz6OJSDxcjB+0vOCMZuf9wLZ7KaeiVf5wNFgVdT2DFJjYB6FtfDUt1VqI9VU9wkcLqG3gg1yC3j
	ujyxoH3+cHO4SeQVjJBby4upvSm65jo1hBhgHVSuHy8aD1y6lEqERJmcgWXUOnh21UzIMdjr9OZ
	chBohqEUI9B14OlO0fKDcBwpt9XLt6E6JpUoIsSCJomI5zqw5HJ/Tz2Ijodie2sLg+d0cfmcQwi
	GRmTImnj8bcI5Uanol/GhCVibpmuqb+yu/CeZVXUalcQtIoXO334/sP/+FyH+FxCsHFmuvryr3/
	B/l3HRDxzg4o+NmNJBwQXESWKI6cpaVjoKLqE2n3xTEiDVe2OWlppllBLWKa0Un9wwxO9ohjLl8
	jcWUtbE3+RMX+JVuyRG3bRb3p8QVsMgI+vwNFLVyI8Htz/wMNmJQkYF5oHbHvuxe55SKJT/W2o0
	X5zic2SUCp0eldcim5IJTZuMfqaTEuw7bEDH1WEHEA==
X-Received: by 2002:a05:600c:46d4:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bbe19926c2mr36572525e9.16.1796299965861;
        Thu, 03 Dec 2026 04:12:45 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm617602415e9.3.2026.12.03.04.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:12:45 -0800 (PST)
Date: Thu, 3 Dec 2026 13:12:44 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: ANNOUNCEMENT: memcg changes will be routed through a dedicated
 git tree after 7.4
Message-ID: <axFcvB3K2D5SSXZb@tiehlicka>
References: <axElxOlX-36DW-nn@tiehlicka>
 <ad76aefd-e24b-44f5-9b08-4981f01fbf1e@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ad76aefd-e24b-44f5-9b08-4981f01fbf1e@kernel.org>

[Let me fix up Shakeel's email because my initial post has apparently
used his old email, sorry about that]

On Thu 03-12-26 09:28:50, David Hildenbrand wrote:
> On 12/3/26 09:18, Michal Hocko wrote:
> > Hi,
> > let me announce that memcg related changes (those that are covered by
> > "CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" MAINTAINERS
> > entries) will be maintained through a dedicated git tree and all the
> > changes later pushed through David's MM git tree.
> > 
> > I will send the following change in a later 7.4 rc phase so that it gets
> > in through in 7.5 merge window. We will start collecting fixes for 7.5
> > and new features for 7.6.
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 056408bc086e..3803c79285d4 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
> >  L:	cgroups@vger.kernel.org
> >  L:	linux-mm@kvack.org
> >  S:	Maintained
> > +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
> >  F:	Documentation/admin-guide/cgroup-v1/memory.rst
> >  F:	include/linux/memcontrol.h
> >  F:	include/linux/page_counter.h
> > 
> > On behalf of memcg maintainers
> 
> Are there plans of routing oomkill things also through that tree?

The fit is not all that great but if it would help you to route oom
patches through a tree I can set up a separate one or a dedicated branch
wherever there is a good place.

Until just recently the patchflow was very calm and dedicated tree seemed
like an overstretch. Hopefully this will calm down and this could be
just a temporary workaround to make your particular workflow less
insane.
-- 
Michal Hocko
SUSE Labs
