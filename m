Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773413;
	b=N0gQdJqTSoB0/NDvDP89ItC9sNWzyG7U3Zevcop/Hif/B6hdd7DH/4dUX8x+XvsEvrTp
	 vQWVPytrM1UYb5+PFOfaEMrivzG+alRaolp66AFr3beZbLvKKLyNLK8eeXNhNbGcRT1aL
	 YNj0q2OahCvmc25PzPL/aiddFpS2N2jPYu6YNlFEMiWQNhd2FZHYBnS2wjP/O9oKINtle
	 NrlwL5xwoj9k/g9CTEI2G4RZFM8H20zCfT544xpcd4h2RLxuvHkC/iEnLZu6ZK6dfkJAC
	 3/UTKB5W8gWGJw10ONoCly8WwaxbyuzYtEd245SqPHvbY55yIpzVDFd/xAKixHjE6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
	b=V3D3q6jq2OeuZYBV8pFbeM4PuXj6PnF14DNhglYr8ZJ8kdO4uEjwGTh9XGR2S6GOloSp
	 mZy+2inZ5qsSWVJXE0EJ2tXtahI/bG3UY3Cef8WgkTw9J8sAULuE2/IrQ6Oqv1YM4z0ja
	 cXfo9ZHY7o0dufNUX8eFF4JQFM4IGP4IouMpwpSARgWeicOPPLOnquUbyGztlI2KCn4vM
	 y+rmwqvpN+e8LXDloVw8RTnQbctG2qeyHQkzl+X29uTpgeVg7pRxSmFVNHLy6FtDFH51q
	 fRvQpHgrKiY/slan6jeQpKZv2JXuZi7bwsfz9kxcUXID1DxRMYug5TLfFYKCTn+Zh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="pvpcl4I/";
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430E8606A692
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430E8606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pvpcl4I/
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4ad5e0ddc90so279569fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773412; x=1797378212; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=pvpcl4I/KDhRJ1iUOd1j0AFsar09+TGbLk+99Im/vzCM5SJNjaz5QZtVaakkEWmr55
         m3TQz5+hHmForjOC9UBhABUFyBqmH0UYUUDT0CIrnmg6G/U2M6wt20OMRH9qiEtvZP6S
         3SsIzcLIv5NKoIugHst5nuXYhrC9RvPfL+xfw2XcvUKhDki9X1ZI4d1fFwJFfZq8hcWc
         UbbiY+0ZUy91eAp3lLWPhzn+UhPmKBl+LbgRRGLDs66lxBTgf9jw39LTTkIvvRpmCGNR
         lX05c4ng6VQpvEoWfWycJ3C6jQfchfM4r6zpQRD09b7Li86PSYTyczSsomCoFPZsg1Bl
         XHiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773412; x=1797378212;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I/Pi1HWdMU0esAcclI54i3UYjuC/ZDbL+DnqafG2Lyk=;
        b=Lz6yvRQwBb0FeloPHr5k7BrW0QGOseiS176DlXsnT7nrMVOLGheHv70mN8zHiz13wa
         BjragbwTXcrvjid3cgXDxAsVD9uLjBDtW+GTIZ+SEuFV/m8Wf/DOQJi+ebpCV5Sc1sL6
         MrO/xPZ5XZ4XEoiRTM+2e/6WHWJ0s+MwxUujzqCPczegAwxL+To0yki0oNumtEugsOEf
         bTxog2UggcWTNB5QIVpO/E1FVjYEDc280sMAov5qNWcot0A6aGcKQ1Udzqq5rLqDVGga
         yJZkn0g3Tu8NiQE1uM5fkoCHqRR+2nhAo4RLbs+PmzQfJ2wS5lyO0pPzDaCJ2BISyXN7
         lLMA==
X-Gm-Message-State: APuU4Z8f0kR/SIp67QuVf3oQVPv1PxCj4dBAfiOoPD8enGi0OVjmTRrE
	6croq78ILALOvKMwH7RRG1lHbm/O8HXE9HuL8CfKnZF5L82MGitrZ4/g9VeOTEqUAgYKxcCCwjL
	8g2CLfg==
X-Received: from iocou8-n2.prod.google.com ([2002:a05:6602:c308:20b0:9e3:4b87:936d])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c121:b0:577:2888:47b3
 with SMTP id 5614622812f47-57f93eff606mr638011b6e.44.1796773411979; Tue, 08
 Dec 2026 15:43:31 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:22 +0000
In-Reply-To: <20261208234322.886919-1-avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208234322.886919-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-4-avagin@google.com>
Subject: [PATCH 3/3] selftests/mm: disable THP in madv_populate test_softdirty()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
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

