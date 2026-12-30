Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658198;
	b=tUgUaRQNKd64vxIXzlXLzc2rPUTep5fQejifViXEDJLZaj+JJTVaMpZiZwZ/pKrpAOa8
	 mNvPfCvsonzR3cGqFm+XGsQBUA5xtqjXb3sLZpO+0PNlqzAucgTh6nv+RExgnvYGMkxiF
	 PqVQS0sj3rCk8lU7G4eakMCjkhjHT8S0/Vfsr0p/xjf1ml3cWjniahrVhgQDF6QaCG771
	 BIyfsAy+mOsjbc9qs+4i/taow5zVNESt9h3lVdidTNuuOdZhCm9LQxKAvxJYrbguEttI3
	 2XfrTcyNH5k8wNLiqifgz3qAnNsI5NDU4imYBdL770EerLKLKOZR859amSeT02TVoIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=qYxcYrisjmIhVzjVnKNQUcNA+FdcpIqF8OEcDhvgLs0=;
	b=y92XJpLnxIeIs/RD4Tp95tY/6Bad1FsLTEsT50COnpwdubG+5vd13mHqvHRG+YzmpfH0
	 iE8qzmbvkL7Cg1aAfooi4le5DYyzz2BCQrT/PKXBG1xBal6m41M7wvVW7uWVHIWuvrDGk
	 8hQQtQslVH6UgVcnmLAVyv50JZ3Wg+4Y7FyJ0OmEVHkTSSjYHkzIZHhcZCCzQhQyyPfP6
	 05Aq6hgNv2d6L+H+pG/y6TTcOEMJ8CHntnjw3DfN3IEkKjjd8XdltXujv3U4JiYfG8L8r
	 Ezu6huXkVaELfgyxtAHMxeWpMKkMrpJLK3scfo2KMD9Cp5CWrTcvJvAImbhws0l7KOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIon61uG;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5191606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5191606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rientjes.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIon61uG
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8687237fdbdso1646463a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798658197; x=1799262997; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qYxcYrisjmIhVzjVnKNQUcNA+FdcpIqF8OEcDhvgLs0=;
        b=UIon61uGks+ARz9lyevjb+mwo+ZlbD7CPlIzRW5xtu/KLhnB51ndDaBM7PQi+fkJ0y
         lxIaqfUH7S5nIGtu9DPmypa/Ce2+NYb1DlSrz+gMmMz+XQ1C8cXexcr4D3EFvdDOz5WW
         P05IA361+a+mxrnXAT3B0ysNvS1NCZDdC3gjgcDUcaIA7ijBSWzgoqKl+oUsN75tDUhO
         OAffB1HEeYeo8IbcdfAh0EmAgurc069TZEdSlStRGQm4T2e73TNLnm//+G5nuZ0x5oQZ
         l69bGMZM7MIZVA+OWbjYb1FDS8323EMXH2M16+ln4yuHvgjqu1eWfI9mMtoCrn4QTcQT
         YNKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658197; x=1799262997;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYxcYrisjmIhVzjVnKNQUcNA+FdcpIqF8OEcDhvgLs0=;
        b=MslK9Gf80FvdjKe4zxGRla3j01wViI0vQWdsatQJR8bfbRzgdpC39WiVEwOkZ8djBu
         3j7IG13EObrwCNqtAotH2JXI3LJTys4PGqwtqEoEfwgeaJDJXlq57IsQ3VDuSdKubIGt
         dWwUvJMnaUsscjDZRETWq5XXQ+ArtDx8QYuPnk2fa/m0NLwpQMdlf7T7zreb9ovweEP/
         awjz4IxtdEgeyvFUl5vbL/c2HDITvHZa2iZu2PyD+u0rtdZ8BljtBwKzqI+SgD5jc/zh
         TIMJH8I33uOiiPj8n0AEPb2MGnOkigEnFJgwYc5S2xYu/CXOVu+SWOxvHyItLqp7Qw1x
         Er5w==
X-Forwarded-Encrypted: i=1; AL+hErG5L5EJ4DmJ8mSjUvOqlBT3BUAOtS08wg5I8ksk+kTTS/w5417A8SGczbvjYn+MWdALcDJKkZ/cVkbVXPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEKbDKapw536nCKgqvxj8tWsntp4Epxk+nFGHmTryqMpem9dSd
	arrMBv5N8zUCprAYnv4SMC2lkbfzFCCvPiU6tNBlDtRCC1ZFhLBcANhaoSminRDv5uKIRUu64k9
	L0fNsuWyUuB9KuA==
X-Received: from jaqy20.prod.google.com ([2002:a02:ce94:0:b0:624:3efa:b1f9])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3c4c:b0:583:50ec:bb21 with SMTP id 5614622812f47-5899c4c01e1mr27004274b6e.22.1798658196463;
 Wed, 30 Dec 2026 11:16:36 -0800 (PST)
Date: Wed, 30 Dec 2026 11:16:31 -0800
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
Message-ID: <20261230191633.796421-1-rientjes@google.com>
Subject: [patch v6 0/2] mm: kunit: complete the 2009 mm test suite trifecta
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <christoph.lameter@sifive.com>, Sarthak Sharma <sarthak.sharma@arm.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Follow-up to the vmstat kunit test landed in Linus's tree:

commit 1b07018f09a2b666bd74b69dffbf87fed7c97327
Author: Christoph Lameter <cl@gentwo.org>
Date:   Wed Nov 4 17:53:29 2026 -0800

    mm: vmstat_kunit: add synthetic benchmark for mm stats

These are two additional tests from 2009 that we've been carrying
internally since then.  They were converted to use KUnit just like the
vmstat variant.

Christoph Lameter (2):
  mm: page_alloc_bench: add synthetic benchmark for the page allocator
  mm: slab_bench: add synthetic benchmark for the slab allocator

 MAINTAINERS                 |   4 +
 mm/Kconfig                  |  31 +++
 mm/Makefile                 |   2 +
 mm/tests/bench.h            | 239 ++++++++++++++++++++
 mm/tests/page_alloc_bench.c | 310 +++++++++++++++++++++++++
 mm/tests/slab_bench.c       | 438 ++++++++++++++++++++++++++++++++++++
 6 files changed, 1024 insertions(+)
 create mode 100644 mm/tests/bench.h
 create mode 100644 mm/tests/page_alloc_bench.c
 create mode 100644 mm/tests/slab_bench.c

