Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654628;
	b=I9P3LudbdsZdbiiz+PXQOUGK8mvZi/U52cOeH+rxVRdmBV0aP9lnKi/eQE3tKZ7yxb32
	 x95lXONBYu8RMkBb+oYDVLxq2PBd4ACWsLQuy0K+C++siv8tSySFdY+v71tWozVOA7h0r
	 dnLlFUxFLQg7RjpSK3N6aKVerGawF7/xbxJbpFkbd4QsZbcoQwG1uydaUJUO+Lzbtf6LQ
	 FcmX0mCcI2jtCDkmsOKg3aA44LoDpMkZe9lREza92AImgotgiErsLlhtxwOIdRjsl3Y/k
	 SvmEyzFq4VEDYJuEv2jsMfdW7VtF9B0FOWqgVIXW6Qu0I2ruhXU5m4+T8fHVApGg1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iEh6upw8C1sKOdbk26ot3WcUNJIgXD1M/VxXRXn+M30=;
	b=deCDyy0qtEGrzZ7mbFYtqQgJbz4L/5HiBgnnhLKMR8R5TH+WOsmd7jvBu5210vP3HFt5
	 dME67QtV8bhsx5KrLqjPqGlgjH0nT28muzAEUOCC5WORCs4UmcAtzJ4wml3ovuBK1IWx3
	 KD4Nb96fxmRzyZeP3TLFi2fbJP9U/hoSnI2XwDYGlZ4EEoCO3CpQQQljj6PoKJx+IIs5W
	 JSR4q2GvPzb78aGUm/GgUJDkw4H5D60GzrdYzhUap9GvejmXoRz7OFvFJX+MMK9s6c/uO
	 dAuL7JEDVTMdwoffFKHx+x3RhjIG/mxdDU2dkqYQoY0FjdH06J9lWXYAuJPdhedJceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gtcRlaf3;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54175606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54175606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gtcRlaf3
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so3448539a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654627; x=1797259427; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEh6upw8C1sKOdbk26ot3WcUNJIgXD1M/VxXRXn+M30=;
        b=gtcRlaf3UKkgNFJuamBP6EZHxp031S5XU/h1BTtvR235f23GYMZKjky37nMeae0ocY
         hREOfDnb09Xqswe5gNKu3cUsighZ9iXu9UbdMNRQS03UASUJUyQYHRCUWBZtXEDSEt8z
         3zrWnidM0ixsCnlrcDImuH6yv/ZOjNaW2Hjf4nx6D+mXn3fUXSOk7veo5nixj+1L4n+Y
         7+p8jgjrefUeFe8gi5GlApFBx0OxkJs+9HN4s9gRYquxjNMMMJptYjwYE5BBrNonNfS5
         Yy06luPCPD56UubfrNFW7ZT/c9DxXQe7vILuxuPme/UO+pGPRfKCKe0rOaLo9Zd3Bu3N
         olVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654627; x=1797259427;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEh6upw8C1sKOdbk26ot3WcUNJIgXD1M/VxXRXn+M30=;
        b=bjnM0OjtdwejxuIO3Zbak6XLvnkJL4Kar9hdcN5uYxFvxra3YrGt+EwPS7iWGTd6sP
         fKhnEfUXZcghaJxFy1/GFkUxlI6V2kx2D+obFOxQK+Kv+OCAt3qORL4aRrGJMyu5k9tT
         W+02Fdct7ao0FvQCO6c0nf0Xog4+y05mG+ZhW+jGchzyoq/JH/eyc/QTlsMv1c9Mwo4v
         YuSzvbHhl9ZW4SgwAoXHoRFaAxUiAOlWvmLHVCxr33SnMH+apzlDDPd2oT5TwjCe6V2i
         rW+JcsLsXJOf4GMm2zE3mMbSHWRPNVR+lyi7Co7w8ITrWkl7wwMzuC8FD6AkedCV4peR
         y0Mg==
X-Forwarded-Encrypted: i=1; AL+hErG8w9c/V5zaly/+w3rJP0dTw8Jfx1EVGQVzKNgakFCywLW/9EptmlapznWNgVuT0YHiyFNX+SzpkMfXGDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB1qM6jjHrBNuzsf/FqHz3EXjFJz2dDjs2RxT+voCTM5ZnHEJJ
	dXtj7+UnCUZl0aq7MCPwIHEg7A72BRjfNsyxWZg30V1nlOe8UDQLAG/9g0DsPiPqHvdH9z6vv/z
	rqK7NCrCy5grIdOVtA642NxoFng==
X-Received: from pjbdj16.prod.google.com ([2002:a17:90a:d2d0:b0:3b4:1549:36a6])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1e42:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b5e06538b0mr9493334a91.32.1796654627340;
 Mon, 07 Dec 2026 06:43:47 -0800 (PST)
Date: Mon,  7 Dec 2026 14:43:40 +0000
In-Reply-To: <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796592593.git.chris@chrisdown.name> <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207144342.2088734-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 1/3] mm/cma: honour memblock flags in multi-range search
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Frank van der Linden <fvdl@google.com>, 
	David Rientjes <rientjes@google.com>, Tarun Sahu <tarunsahu@google.com>, 
	Samiullah Khawaja <skhawaja@google.com>, Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com, 
	linux-mm@kvack.org, kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Chris,

Thank you for picking this up and keeping the authorship credit.
The change matches what I had after addressing your comments. Happy for
you to carry it in this series.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>

Thanks,
Suseendran
