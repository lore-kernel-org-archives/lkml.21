Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795906332;
	b=ihTVXziTbq/lPIIYuSCifpq27hU5rM5j8O1vkdQqebE5bLhupvEPZ2I4OvrtQrX2c/iu
	 CeEd74z9ufvOZ9CHIQcgHHuePZcPt33wGwn6ssIClXqpTajGtNokEZx1AGXjEuocX/LR8
	 /BQx56qZiVsvMCjlcoGTiA7ulTbKF5GzMgIOtKVcvsnWkv92k5GIomOH+8Z4wueftJIaW
	 licJm9+hpVYChQfYbhs6AScXlkVjKk4vHDEXZ2QUih4e88lFrr+4+MOubRO7ftj8OhkGU
	 Khc98rV0E0YQqILbbJZilvKJ6W0yz7Fvs3jzElUjFutG6NGaIHGiTm2buGXJANeAYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795906332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type;
	bh=OIiqSWEANx1pSE+AhZGIp11aaFKV2Uwywb7AafyW+xg=;
	b=etfzLynn9j1phyWGLhMIimug+V9OU7aNrk+UfeMXkoxKxX5GzcvCyq2ULeezsW3Vm48x
	 WbpYMmTNjT9Hycg/oU+ijeb615YQYoNyKVJJTr3Qd8OwnttkvzRLpgwq42thvW3JqyOeH
	 P8/ZU5c1WUgl4LGGXbZrlTFwySPdA2BZQqEFwGGPF2gA9KIQf/0Sazlu838eSpIwoqHyM
	 iLR9TYxr/FWUyQxYCYAuCBlZUVZLbBV/pUgz3s+9y0mO/cZGjN4jHaXLmiq+KZW92y2pk
	 jyL0a/avMbgkRKsdQZaS8Ensk+nmS8WkuL0B/85MZnD0rkQ/bBLcsAJqH6ZOA1elfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gCs5Pk18;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43E0606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43E0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gCs5Pk18
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so180625ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 14:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795906331; x=1796511131; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIiqSWEANx1pSE+AhZGIp11aaFKV2Uwywb7AafyW+xg=;
        b=gCs5Pk18IZJ427vyv5KvUTxLNOdSHcVSl8zZv/X4PupVv32FmOfM9N59OBv2taVpN5
         WWEhshWKAAMHrwDJRLlftksBWgELlHTB6iBkRK69a/a8VYlXptT3IGRYrZr/0D5B4qix
         6S37vFZEWCNL97G6bf+H6f0cciYMKxf+pa+2GWpiY8oYimPfqONh/0J7QWTJT79II0xj
         p8MTBAFiVBBwsYnDhV7CgxjWjN25dfsPC7L4VgpECnb+6z75jga+y3Vbq1nFJOC5/Foh
         lEQvjDLduqDH16GbJTNNiWb13ytHIiaP7Xa/sGzWJZoTGAnJffMvHsZeTtvuhFywiubL
         3fxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795906331; x=1796511131;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIiqSWEANx1pSE+AhZGIp11aaFKV2Uwywb7AafyW+xg=;
        b=1bl8GZfIusqpnSNetD65lOdFbqU/FUz1deS0VbXUSScPBLY/M3+ojhfCJsSoFDT8DF
         4c3f03/YQBROPGNkVFRBp0Kq0BuXhVRBnbiVvUeWPHq4ejYR3RamC01YTDWEukANw+L0
         JEtIkNZMOmbvoVjBU/n9MsID7VPq6wm4xEFhQiS3uF+N6qO/UWHZ5pR9bS6Ijl+Rz1VD
         F7F9/bSKHALKOgcql40zF0U5rvU/uSDo3At4ACJyXVbWSIpfefDqAVbAr7uEJEcmrDsK
         GmPSH4IWQAn6o+DKJro+xETKh90tjav9RQ9Ht2NMNebcdgY6XGJn6npjQSqIIfT/SYLG
         /+rQ==
X-Forwarded-Encrypted: i=1; AL+hErEpzeNJUDoNCF4H0jLcybvL6v6oGEbQ50PlmVlhCV58acya+cO7ucpKctMhfPvgViAUafoKO1Kb+dB83wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kp26XHJK0W+4jVbjK9mOHP1WMJmmetW0yzLovgvdHdK960jOt
	o9Wa3SJ7nRtAC8ZVPyF9vMSU43wnLRNtKFinlQHO7RtnT8J3OBk45n+UA/w4StGtGQ==
X-Gm-Gg: AZFdTZdDuD/91Zc8Xg2PWHu1bDlDYZl4cjpulrH5a2r9dVZ47z5FzeMLiU+fa0OlbOv
	X9wdWPPF4dU4DZudO27+oP9/0JJWHl0EVSbK1nnkz2NyZfrAnu4KKlNb3CuFrCM0RGioon5SL9i
	BhEO9qBI/n8M4Aoed+4AT8NfOzcZJyOom+uDq9r44+iG8xda6Lbv/cgoQeXhqgAG983lk7T7GTo
	Qhm7r7zWJPpbJ6lPAzqwGc3CsBKrwXpwHzOmL5rxVJ6K9T5StsbBQsPhNSO8wXeRXwuyP7M79aA
	ZRc2oFXB4HJ2RFfGefKQpOp5iOHBXKadcHj4oq07U9Nwtpakijo5VgRiFinz6Q+Uoara/dMg7CF
	L5RStZ+Afz8RcAuR4sk6BLstl+geM5qKL0QVtTQR3/vE9nXJfbMeAbo/cHU/elKDXc+hakx7Iju
	kHLG9K+4g4sGFJ/arlMbbPKAqzupBFbnNDO9zfWIVQEkXH+t+ngY7XgwnM5m/ZJFbQdtZPS7W0u
	8ldOiPVAs09tszBYl8b0ftaZwcW//Fo5UD5eO+x9enGh12hkbvvqJ1nCp/wbtuJfInqITTDVK2i
	sea+eLn574ikrK/ahFZ+0oaqg/TZHfpPOtM5GYzbCQxdWwDDFgse4bwjpVxElCfUtYFR5COldih
	8xeYyony9fpxC0OdVNkmWoi2UyiBhf6KnDX7jUWl918hIFKOsAAVxE3fEZ1aOLJZ/YsivZbcw5x
	Jv0eIgk2M37zEPKByPu9ta56ANEwf2sWbjOugbqvTTcTSBycSf+nbQ1tLbmimx+KQfeYA=
X-Received: by 2002:a17:903:19c5:b0:2cf:9ec1:ea6e with SMTP id d9443c01a7336-2f0665697e2mr25175015ad.8.1795906330266;
        Sat, 28 Nov 2026 14:52:10 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705] ([2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0742996aesm111551935ad.11.2026.11.28.14.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:52:09 -0800 (PST)
Date: Sat, 28 Nov 2026 14:52:07 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
cc: Andrew Morton <akpm@linux-foundation.org>, 
    "David Hildenbrand (Arm)" <david@kernel.org>, 
    Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
In-Reply-To: <c7a2b0d5-352f-4106-bb86-f1629bf2a264@kernel.org>
Message-ID: <1a21a221-7fc5-d5cb-ad77-afb32faef014@google.com>
References: <0cf294b9-0ce1-dc6f-7cac-b589c9060271@google.com> <c7a2b0d5-352f-4106-bb86-f1629bf2a264@kernel.org>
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

On Sun, 22 Nov 2026, Vlastimil Babka (SUSE) wrote:

> On 11/22/26 01:08, David Rientjes wrote:
> > Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
> > staged in mm-unstable.
> > 
> > These are two additional tests from 2009 that we've been carrying
> > internally since then.  They were converted to use KUnit just like the
> > vmstat variant.
> 
> Please send series in a way that patches have in-reply-to the cover letter
> (git, b4 does it).
> 

Sure, I'll resend with threading.

> Is the slab one current? Christoph indicated in [1] he might have an evolved
> version?
> 

This version has simply been evolved in-house since 2009 and based on the 
upstream feedback for the vmstat kunit variant.  If Christoph has a new 
version, I think that can be proposed as a follow up.

> [1] https://lore.kernel.org/all/2e88a1d0-3a36-cfd5-3e4b-79cf4c8aae0b@gentwo.org/
> 
> > ---
> >  MAINTAINERS                 |    2 
> >  mm/Kconfig                  |   26 ++++++
> >  mm/Makefile                 |    2 
> >  mm/tests/page_alloc_kunit.c |  490 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
> >  mm/tests/slab_kunit.c       |  614 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
> >  5 files changed, 1134 insertions(+)
> 
> 
