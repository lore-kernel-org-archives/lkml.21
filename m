Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795906433;
	b=acmLZ5mEf9Wp83mSepxaGs0CH1DGM5k+AHPdiFWmIjWBu6V28QPOJ+kKvULmemZqHDor
	 bO3ms0Q54voUgXyg5WURxGDSwGwBErK3U4kMfP6Ufpd9Lunu3OrbkRHGL/u14uNXCIwjX
	 FWbWAT1jeX/zCcnfbv0UQfixabsbAB9NG9Fvu+agpbVWQMiL9aRj0ReQYS9oTYStXlQrt
	 KUO5tFAIFgk5ROmav0P11p5EeFP6sm166+XdoN/aAhKPHP6tzNZQW9Bw6kc8/rqsvNOzo
	 w7e+IgQ4TY90R1eSiDCVFdq7tWSr0KubXuLO00+K6C/mWRnKSvkffYnMRoqUnfaD3pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795906433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:cc:Subject:Message-ID:MIME-Version:Content-Type;
	bh=QhXunFCg9nMi5sJyXFrJ7QAHA8XTjj0+Bgp9JM1pETY=;
	b=VfR93rQJYOI5cJAMQk8alz2RhStmBtYJHA9Lm2YfX6HBKI1xZkpih6KNZHJe1W79zrbv
	 KsRz/+pgj+XSXMqdORtVTptdzv37orOVFJtdqMi7lLx/qHRZrvq0lcRa6iLpvM/vtdcqA
	 yTHexsuBtvUI7STfkTA5WF1i6EqVRSmB7vnLwVPjPU5h4eQsN3bpQ83fczDXmTpj5R3Wh
	 qJZfrM6pjempU3TeB9nSX3eReZJSRLZKKtroURq/oJLVu0KCBRHTwV9OLJRuO/p8ClZ2f
	 ixkkLSYALDvTHMXy7En0+MouDh5vAyKmvFpyvhIo1fcOSbzCUJDTsUsOeZ5qa8w2+Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JSK2qJ+S;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AE7606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62AE7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JSK2qJ+S
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so180705ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 14:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795906433; x=1796511233; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhXunFCg9nMi5sJyXFrJ7QAHA8XTjj0+Bgp9JM1pETY=;
        b=JSK2qJ+S0x81d6746iPMe8Hgs9XKdVF8CofRq00tFi5CKKQUp/XCt9aVQ/+TLtdbSB
         EB4q+IJ7vSY/uaCbZ7Xn5xZ48wg8uwfaX/hNhv/r3ss71NwAyPafU7mFk0G3gsiIFlG8
         9Ayeao3dgrS7sP1uJ326V/C22NQ1UywYHRYq9ofGvin231wu9umw4Df8u9o/z2Dtyrbk
         IAUPxLhNqE/U570JEspekBGAROt65smjyWobF9dlhzlt9FTfTPXCxwYXrokkBhWcZWyt
         VdQGPnaE1PIMh+kDSMyBzx65c1LeYRWfhyLIPLdizKSRoUeLi0Zqt2ie0eoWZsSXKTJN
         t6SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795906433; x=1796511233;
        h=content-type:mime-version:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QhXunFCg9nMi5sJyXFrJ7QAHA8XTjj0+Bgp9JM1pETY=;
        b=bsfHSaAKBtMz4LipYTpBZogYkmDAL5B+6r9etEIn6z9YELVWgmEtgni7FbETVNHGc9
         wzCEyA6KP3hdJ6jBiiE1iOapN3+2LCRGZJBid+RAGzTuHb8dI2uB+5kY/yRS/ri9CH13
         H+Cinrq2hzsJEqPp2peA04ymUzWBq9K7rbon2p6pMTieZjA26Ee1CYg0pFW6cwOHEI02
         eoo1VqvWGntHKqqVsckjv0molIk65OGRKo/WbxJJPHsR7QsrP4gyBbKictNv/de7TlkH
         fHTJBWqiNkxgoH74pEOA70Nysd/HVDAZgW14rG6DpS87cD0NbVJzmB+PQJvJmm1XGmt7
         zHLg==
X-Forwarded-Encrypted: i=1; AL+hErEA90pV5Q9aOteoo3U2CgAPJ8YjjUmpj5yU4hS/fPWilWNF0iS/puYzrATbrIYGrtUeq4ZMhYuBNb2MObs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ec0FK1fKSAvNAl60SIqmaXS+T9+odDblfREPmu+sYQkLpFm9e
	o7gvLhOIkIi2Q7pd+TpXdzf9ZNHem9hQbNupXkgUjDxq+TBv5c9+xcukry+lAsYmwg==
X-Gm-Gg: AZFdTZepnmjx3a6g1duljr8JlHFQ7+pwBJHg9DaeeooUa79V96+ZvmSxlPAR3TnbmSk
	kqVuoFxwHUGaZiJdmm9hcYBki4VPODuwrfQpDdg9lCUl5YL4TepZ6kxlA7a7gCUExgbwXPY0gqH
	aaHGwTWcZYR7kMaND3jJrGfZDIKVmP8jaACajUWyeLda/E/cRn31tMJE/e0eX4au3srJgRvDB/K
	PBURVTU1TYHjo0zUYvlt5G7XLZaFro53JeN36WlA+N12UgmWfa+tgtfHB6R+mhly1ShDaGzosoC
	Fud0PRgVtos43EuKVsyYuVDaIdVK46/XJy8JLYRZpyr2k4moMjK35RT2oEDn/r1anHpOuH9ozNz
	j3ZmSz31+Txl0qT3X1iQwyiVaLvM5VkFWs4a89Ahr1r1fDXcm//ONRkmJ5sE2fnBz7CYFLosnVw
	XMv4hmnPEWZswR/PeAvaeLoYNzpdyH8tiWz6kce/2/mGJhVgaraCZkG1K8s6tulIY9zS4gOe4h7
	WCAJESBqpHwt686jMffsZ+67ozFCnkIDmUGNP06Nb1orZIqf9nB9DQacbF2HVBDcoABu6UbtmX1
	Db/8b/9QZYPzjui+QoSQhq/nKPD+EHYuZEnIWrcaAjiw+kS1U8hUyquDagwxmPoTqoN4+cblyYB
	lECbjfczDrMmdPlmSxJeoxKGRUTPZe9CNddbIHxsnTjbeWx/84AqgKC4pTepwGtucF1hfTYWjAO
	XucropIJCxJU6gVQyY4yD24haFRjHEyq49PvFZiP1OF/z0PaH+mdWHEabu2vkHbhJNfq4=
X-Received: by 2002:a17:903:ace:b0:2f0:18e:8fe4 with SMTP id d9443c01a7336-2f0666f7f86mr25231115ad.15.1795906432029;
        Sat, 28 Nov 2026 14:53:52 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705] ([2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e457d1sm14495701b3a.30.2026.11.28.14.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:53:51 -0800 (PST)
Date: Sat, 28 Nov 2026 14:53:50 -0800 (PST)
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
Subject: [patch resend 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
Message-ID: <1a4f2c62-5e7d-e8db-792c-94da59486b35@google.com>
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

Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
staged in mm-unstable.

These are two additional tests from 2009 that we've been carrying
internally since then.  They were converted to use KUnit just like the
vmstat variant.
---
Resending with email threading.

 MAINTAINERS                 |    2 
 mm/Kconfig                  |   26 ++++++
 mm/Makefile                 |    2 
 mm/tests/page_alloc_kunit.c |  490 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 mm/tests/slab_kunit.c       |  614 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 1134 insertions(+)
