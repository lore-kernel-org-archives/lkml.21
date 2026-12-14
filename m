Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291131;
	b=OgGsc3sZ2+14p8W8Z+T3B7769LWsYtnT52+7DP3eOL91s5MCMQiZx7Jl18TWXyRVnizG
	 /I2RA4JnRoTIp8PDxWoIsj1c6pBqTmr3/eNH4iJ/vH793xxDwuQqXz5xBhmpFN1eaEGCf
	 WAWI2lD2MI8HNEG30HzNzPk4iWacE1w7wG4JOTB6Q+DtDbpY0RCHGiz0fXS16ZypZQf/f
	 vscTIaOhGIx4zQJhqZdZhSyUHdrzjHhSFGcgwrJcMzvBLxiEh5fZGEoY/0GbRPj78eUep
	 L7NWl19SOxjUKmGM+If8jw9rsEecoD8FEUFOeKpFvTEXt6N7JDfRrra+xKRcr/YZb+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
	b=bl/24rBJyrm6FtQDcRIwLdQ8U0IX6bgaiwbxnEH217wgkm0MPl00WgI1amT+Xhb0QLJg
	 BvSMdqZ+bm9RYmsUQTYDtWKbRhF9BW6SVTBrMKyoEdrrA96GOckkEhzjfaGyttVLOY9vE
	 OGIa0jRhfQmRWacvIkB2MX3C/wL+WpJC7M7xYCyTMNwM4N86A/8yXou5Qmdl+lG6MmT+z
	 zn7ElAq+L5KOtVIDdO5v5lszTMBpYxZFk9pOaqH2+tE/44guxJbDrjzx9GkIQqznuKN2I
	 Dv8UnkuycVp1xbESph8LRAcQNi337zJE0h+26rflxovhHmzcSdyt345yAeAsn9OApAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LEQMP7S9;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4278F606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4278F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LEQMP7S9
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71d8108f7f2so332310eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291130; x=1797895930; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=LEQMP7S9kGt4UEryASGnK4JvoB81i/8lHN0WWzA59dSizffAfNgd2HnK+0YzUhctzi
         aFYhmDn0bzuNK0aetzctNBIhZTokFgRxAiWcdF6Yb0B4tW3maylYYRfTMog/CjPQ5Omq
         +31kgiRIDnrzisYlVz05wOnqZHQ65WtPfLkOifW0EdPi0iz+nrk2GPSpG6VdyW/SiUnh
         LYyDcyb2eYBd1P6g8Kj0JqumDW5ICrVmW2jz/pEfi/nK8Y2x6C7JDaVgC9pbobvUv+a2
         8vZbQwj6qn5Kmv5JKKnMrdOu4KwW8jDXeCIQ127R43V3MX2z25Dxj3YUAST3BRqjXeza
         aKFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291130; x=1797895930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=aikT8iFmGLYjw0S72T03J/SiGeKDQOi1+l84eqc9Sbnj8LKQhCPbISpS2lphRvWZ8o
         KNWOKDqHr6BrV2txeZnnHqdVC1DY1Ja8BQINaxqbAsSCvh2OxGp8rZ7UjPqcRWwP1rq2
         zdMVGG5bHpd/s/wGWzdKVoh2mY2ZdClKHMZULfEcTxDeLpP8baXcS/tJ/yaxJrXL/UK6
         k1R0ijJFSVGSmFxL8668WMRrJ2x+ePmIxxemO7b5r/KYANEVKZwFdcij03u/Xgl9iIbY
         WAjvftZxBi7dn5CZCGJf8xmCjiZrhPzgP46UCQ/7cboDWrZfvTGfRjjMolX5LyCzLxA2
         lcFA==
X-Gm-Message-State: APuU4Z92cEHX6OIGC+/ntNzrVzGHSmRVkzFBxJJYTjYCF2r5aY1wSk9A
	DYXo1F1j3yAxHBm7ulDuFaO1DHqnms7Bw/GWoaQM21jkxZhKGCOV6HADI804gWVymHgOuthTAzo
	jtTlOhg==
X-Received: from jabcf18.prod.google.com ([2002:a05:6638:15d2:b0:622:c8fe:5dad])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:2918:b0:71c:4c8c:ef0b
 with SMTP id 006d021491bc7-71c621cd7c5mr7589433eaf.1.1797291129985; Mon, 14
 Dec 2026 15:32:09 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:58 +0000
In-Reply-To: <20261214233158.1683994-1-avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233158.1683994-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-4-avagin@google.com>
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
2.56.1.987.g2ec0ab4260-goog

