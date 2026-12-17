Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470603;
	b=5nsI92P69vIcehfuvInRwfIi5DLkCAbFalmzxBOgaTTEmZ0iZw6CfgHeuGNrUL9O2Kop
	 kjliplI3WNBaLRI1uiZXwJHLbXRUkbJFXA9NgI1ZEeTvuUFvMBx8EpjBztNDDYLJpzvDP
	 NrHPchtyDWnJCUnnlogAqQ1wtQ3yt8brzTTsDYXGUZaXZLBvP02uzxy04tzqdIdLu17zJ
	 isWn1K0GhF28KPzSC7wYF4lju1to+uBAY25vDMpXYwudKO3XwREhGBhlXcHjIaE9ukPcG
	 nC8nwwTJO95P+BCmaCttdoHbx2lZl1wO1qUN2YZUNNefWAx815uyrGwtRH2kSHYuSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=dY5COxn7SMbBLxY/xfjjZ3UrplRH0/k8QX4INgKYpNI=;
	b=2H1zc8zlFZFMWpaNUOO79tJWLket6S0RU+UXvBFpYvXGKJusjzomWviTLa5MKU7VOD5w
	 sCjv+/YVPjbt+AqQUjj5ve9I9hXTWPriJjiL8zjs6kQUU1iSm8qIE7637oMF/sjvA/396
	 VejTtrxWlowFd4fXI+JuWeDzNxtNUgriE3U7BkeG/tcFTDYw1oOyCoRSxkE55CvQO9N8t
	 7+9tk7ZM3UYhR3CfMBAyGTttXXneQTrfiGvr0qHfGW6sTA3NiWdFT4TSYTnSZSLUsNDPX
	 4sToYiRfLmzy+iLFdgzRzn4yH2mfnjciA0+1gqx9LkfH2Wf6TVXRgrIV9XxjM1cqB3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TqIwC5zD;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51306606A681
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51306606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TqIwC5zD
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57eb946e261so301626b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470602; x=1798075402; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dY5COxn7SMbBLxY/xfjjZ3UrplRH0/k8QX4INgKYpNI=;
        b=TqIwC5zDo4HxNel7HHJBuQd0yanIZmBQdJVfI+rpWe++/KOFfStXfyKxac1BFh0v94
         wn5oVLobq6pIh79l1lattRbHs2z0CKCcyLsUlLzk8c2xvGN1ttuMa1JMCGbu9139Nf36
         5gM+ckrxaruSr4RDzEZuvlUeqNIPgWKZHHeTuQp3YRoqaNkfRaLvPY1kYcvNfX+YakKj
         TWqOjf68QGIsxrsbDIJ+BeO0PrVKvyQ6vuSCfs+q2J5zk3/gMMS7NkuBj8koWUv5DqJV
         braY1yd4+6y/wyg9ZIWITFm+5W7Yjrn5YnvkP2zULz6bcjQ3k8Ww5jhhfr9d9houxICu
         w10Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470602; x=1798075402;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dY5COxn7SMbBLxY/xfjjZ3UrplRH0/k8QX4INgKYpNI=;
        b=E2fPTbwWZx/SKw7rwFPmqGTxDOIIrdWy/bP2tdTPaVkN1LLKbNfvBnUU4zhNuy4PB6
         /YI5NOzLkKh8fQ9FSht7Yzm/+xN4dCt4sAPTMp28v0UPBF9nJLMC2jdOT0Db/B+VVdFg
         m7Awhxl94iTMeYQbERUCR8aebWeYPFGZQzO/tsWF6aiqZlqpnOuoasxyrT8Ae8EZ+W5b
         344U8ggQ+Y7bIcGlg8qbJW3aExJsICphtJi1/tZ99Nc5HGxNtU1MbBo7EDGf9cozVzWn
         Hf5M6UGUqtczcAq1VMC2IgDfDlkBRU1uX9OwaTXVeGJnI3jqJ+UqNLV9iF+qKaXC/wkR
         yPKg==
X-Gm-Message-State: AB4q+uHh1PcN2aP6PujH70qvEC9k2GYXK3CtBOYpfkoO+F6CZrl+/JtQ
	je/ueogXx+TpqR3nN5XU4NWLiaya4TBO5VYzPzebYRswTUzbJq2e08Sdnb/f0akohtezHdYNr1e
	Oe28CdQ==
X-Received: from jabh5.prod.google.com ([2002:a05:6638:c305:b0:620:5afe:8b1b])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1512:b0:57f:56ad:54ba
 with SMTP id 5614622812f47-5827255b5f3mr174105b6e.25.1797470602162; Wed, 16
 Dec 2026 17:23:22 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:06 +0000
In-Reply-To: <20261217012307.1618576-1-avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217012307.1618576-1-avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-4-avagin@google.com>
Subject: [PATCH 3/3] selftests/mm: disable THP in madv_populate test_softdirty()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

test_softdirty() expects a range to stay clean after MADV_POPULATE_READ.

With THP enabled and transparent_hugepage/use_zero_page set to 0, a read
fault on the range allocates a new PMD THP instead of mapping the huge
zero folio. The new PMD is mapped dirty, and on x86 pmd_mkdirty() also
sets the soft-dirty bit, so the test fails.

Disable THP for the test range with MADV_NOHUGEPAGE, so that
MADV_POPULATE_READ maps the shared zeropage.

Fixes: e5bfac53e310 ("selftests/vm: add test for MADV_POPULATE_(READ|WRITE)")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/madv_populate.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/mm/madv_populate.c b/tools/testing/selftests/mm/madv_populate.c
index 7fce5d0b622b..84b374cab70f 100644
--- a/tools/testing/selftests/mm/madv_populate.c
+++ b/tools/testing/selftests/mm/madv_populate.c
@@ -244,6 +244,13 @@ static void test_softdirty(void)
 	if (addr == MAP_FAILED)
 		ksft_exit_fail_msg("mmap failed\n");
 
+	/*
+	 * Disable THP, so that MADV_POPULATE_READ maps the shared zeropage
+	 * rather than allocating a writable, soft-dirty PMD THP when
+	 * /sys/kernel/mm/transparent_hugepage/use_zero_page is 0.
+	 */
+	madvise(addr, SIZE, MADV_NOHUGEPAGE);
+
 	/* Clear any softdirty bits. */
 	clear_softdirty();
 	ksft_test_result(range_is_not_softdirty(addr, SIZE),
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

