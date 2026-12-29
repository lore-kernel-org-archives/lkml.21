Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524075;
	b=ojCfkY+L/pFnBBf8bkscmFL3aeNulNloKM/2yXghgh4odqNfyeFgecboHQ4/bdPotN9O
	 yil0WHYLhxycjWCJ+ub1noZqEt2OdqYmj/GtscWCHOpfhs3orgYmCGj09t6Dwcg/rDBWB
	 sj7/HDmO/VL52Ozci/VqIQuRvu0GzUAEZRJyDLFytnKwVdkzW8JiJDTtycaVAS/+iFQzu
	 d0aSEhA0wX0VEO3vBfCvUmK8ivgjbM632EGPgCxMKHlWSaqvz/Kl32AWtRSilrctgJb9D
	 shObaiwe8CKwM5KWDFMvwZxqOvWJZhO2++S0p4EwGY6C1nOzWsVzg8pRYATtY5lO/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/+H+1MLGEc4MUEpxxBIOMdkJZTxAYIgS+YzQnYadOhw=;
	b=Eauj/EZq0Fuoxwg8NfErh34eE2n+wr+UusbodT3o2zr8K/2aQhwkdaVWegQhLGwGcjCq
	 Blfm+dU8Kz/oMlCJd2VIRX2IaO53S2j2aViAQEGArl/4OjRJ/EgZEKB9Fs1w+z/CgbYwr
	 cfs+uxiqKBJP1qvBkVIF3EnG1Ica/ng7p0wTkD3LfRtCBy2Q3ZVk5T3WSydvVT9SZrS4A
	 Uf0+a54Sw4yc7z9w3pd9VUfe8S5xbxzEvB+sDuJGK+BBvkkad7icxrpWAcihr0OyIjTnv
	 TAQoXl3CIJIxSCD1Zcg5u+jETP7sPW0XoQqp2amg2CHhpweiYtAXVlA9fpnddUy5m6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Od9Tbed3;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8E5606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Od9Tbed3
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4e778acdbc6so6230143b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798524074; x=1799128874; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/+H+1MLGEc4MUEpxxBIOMdkJZTxAYIgS+YzQnYadOhw=;
        b=Od9Tbed30Pn0M7rTNBlvEeT5HF9qTEfaSqWU7PK4/9k9xFl42tiXK74gKUHBMupTMN
         ycSFpv+If+Qc+RfPnfGCbFxU9FxeEqv43QBasTGK+o9iEWirpcXG6HUlvD+NhBvbUf2k
         J5mMMxXooxiqS0E4/oN1K493pZL8MUyHXbV3rmStu5hCW/cLhPsv7IE2jkHHGgfTHOS0
         otov9s9DgaApHAaAe6Pj/S9rat/5ntb6bTwJhtb4I5Gknt0vq0UC8y6XpNkk7i6xAjdb
         7RTK+BSnEudIOhQ9+Fh8FxGF1/rduojWkBlOdVyewfm+xnX+M+EGDYN54wV8lu8wU4IK
         6TxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524074; x=1799128874;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+H+1MLGEc4MUEpxxBIOMdkJZTxAYIgS+YzQnYadOhw=;
        b=hwT+PWPswMk2m99SYody/2hLVNqYTJE6p14KLgRQtaH8xd8oJJDff5RbQx+wt0D8vY
         MvEzDxMuJ88DSrCW1K2p4LjjNzII0Rglhi6BQvPt+I1cgvfBSQhmqn1ehY1WW+Mqr+CM
         9BeyTkZ+kwYtTENpwDGvQKy3Xf24RX2rUaxWaBvM3yaurbA1J1RUU3R2QMeHf7b5w9dr
         l9Y5RkoDHCjHZtfIBYrueoaxTVW9DC21d7u9UHtXMWN1WNNbK2B+Ow+6gH1WEsqKTUGO
         VeHDb7CCcPPQJuOnppxgHfUO61Tfk+RilJq8kP+TZoaQuuCyBmDi1weQ+omOCbFd8jXs
         4RzA==
X-Forwarded-Encrypted: i=1; AL+hErFDDza6e8K2D1oiX9djZmJccWzz41ouisS0yW4lg4Oeafg948S4pbMLs9ssYE5mZJOXATGo+go46RG0WeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVhnZqeYsi4tG7MWmi6lZTgRK7yucjucqGu3RQDDliXklFrj2P
	dr4L2RTmPlMqvJL4py+zk+qoV5n7CY1bwDPT+T7nr4lfIFn0nbo5vporqSO++BgciD8k6Gm/xWL
	pUgX2rMScrNXm5A==
X-Received: from iobhi15.prod.google.com ([2002:a05:6602:1d4f:b0:9ee:2a26:9295])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:17a4:b0:55c:8ed:4db8 with SMTP id 5614622812f47-589a4f9eb93mr20661006b6e.62.1798524073870;
 Mon, 28 Dec 2026 22:01:13 -0800 (PST)
Date: Mon, 28 Dec 2026 22:01:09 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229060111.4114083-1-rientjes@google.com>
Subject: [patch v5 0/2] mm: kunit: complete the 2009 mm test suite trifecta
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <christoph.lameter@sifive.com>, Sarthak Sharma <sarthak.sharma@arm.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
staged in mm-unstable.

These are two additional tests from 2009 that we've been carrying
internally since then.  They were converted to use KUnit just like the
vmstat variant.

Christoph Lameter (2):
  mm: page_alloc_bench: add synthetic benchmark for the page allocator
  mm: slab_bench: add synthetic benchmark for the slab allocator

 MAINTAINERS                 |   2 +
 mm/Kconfig                  |  31 ++
 mm/Makefile                 |   2 +
 mm/tests/page_alloc_bench.c | 503 +++++++++++++++++++++++++++++
 mm/tests/slab_bench.c       | 616 ++++++++++++++++++++++++++++++++++++
 5 files changed, 1154 insertions(+)
 create mode 100644 mm/tests/page_alloc_bench.c
 create mode 100644 mm/tests/slab_bench.c

