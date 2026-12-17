Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470602;
	b=WXR2rs5PdOd8oc67knQljE5ZP8j1eBRPB6KJ2NW1aVLs83YSdB68ZCtVHUHS/NJL+o1i
	 kl9BbFVAoAbOGZ6oAcehLDezMdevGXs//Owl7NrMlXvhfPFRUs7c4fjHv3pCI5Px6bhhQ
	 Nla0HwnQm535CNQupXW8V+ClQZFqanB+Je5ILeUUWKy95uEBgYRGSv8/V6sBGaDgfqq+H
	 y+j3xwZAlRl0Hd9cOsa2zRNyL7AsLtSseNlLGQVah+mW9F4HikjocSO9xKZbqqT0orBdu
	 +L+yx5AKOF0Vgl3doUoKgFh7X3QpOyjbwUCmz1oOtDvIi25Vl244V0pVw7ipEEyB6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BJ1zu5P/JDsDPc2Y2Hm15uOEHbEi4X1Tdgtetq/AJW8=;
	b=XdwmFoJ/862U2VjczRmIKTeY58CVqXODCOo4KN0jQp5/pVHdeeAJZ/DnuQ98QmUMHOGg
	 nzjYnbWqQwDj8QsIyE5yATcCjZgzc6myNBhRmm8PQ/bOKyadM8GbO25701aUbTvFX8he5
	 d5HYLXeZyTxDlB5Iac03hZEH6uR4vlUbkEFeeWJ49SqdHfYTPw3P0xFopQ168K+ozn7vy
	 xOK23xlTH192JYdik40Ynqxd9mjUYcHRENSEN8elr6MSiVHWN4u5YGjbPu/wZLvfryftb
	 M0FXL2CQJPAdorGmojWsFMbg5ZlbvN/1dsEgzI9h77Dhel6DLvgvC+xJSrZ2KWpYV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KySOHlF/";
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF320606A327
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF320606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KySOHlF/
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8520e83f715so181785a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470601; x=1798075401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJ1zu5P/JDsDPc2Y2Hm15uOEHbEi4X1Tdgtetq/AJW8=;
        b=KySOHlF/yF4SK/LPo05cCsuckpq6T8fjpeOOR3xzfttqWYEu5dzNAjNF5/nX82ebwc
         VQxUyLQchZvYf9Hhtvb0Ivo2MU9o1SN6isWOpog3iPRkTJClIpY28U84xFu3nOL0aKmO
         j1THFJyr03GISIfhWSdRxtAKxfz13jzLtY6nHcUXVgDcPyZWSSVa8EmJVaesWdI7zG12
         np/EPqCEJVEz90EZog9f7W5itHzPf9ROTCyT39zHuwwJC2jcGOOHq/E/bbjafvxHbA6R
         e4N22JKCIN4Zy7kcRmuJ+M/L3xTDTJ+dWtO60kvxGS3FzWPq4HxFFd0NzDxzlj5p8ysI
         CxqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470601; x=1798075401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJ1zu5P/JDsDPc2Y2Hm15uOEHbEi4X1Tdgtetq/AJW8=;
        b=G3WIT1Y79OTypcqDWa0Pg2M9HxAAflmGKuIyhfKOSMP5CIWqtkRwBVOWGDfPNKSHpD
         fI15M8pmYsB54m91d+wbMhTzvk9eQDkbna3GBA+27/Twj93yZOltgxbg3yS58jUvTX2H
         2BXKBb2Gum3oZux2Bf6+vXW7bHIkJRzHe3uIYsoB8rno2vtH5RsNG1DtLSebD8OHdAqf
         +i0P+NzksZB/Lc6HXZ8pUr1/dsWCFfwnQmQTIh4pX1bfD4x83KAkwJRr2lNvumQgMC0H
         Xjc1lPHhYFegYoHqKJlXWxvMnJJCFCPDym667/9g35DxnJ5cNer54RlFiOxTM/6tew4g
         73lw==
X-Gm-Message-State: AB4q+uF8ClSD+KiA0ACRNAbIap8IV7AbZHv7cwIKw7UgiGseQrO/n+sZ
	1PDOEa8i+mbB5cF4VT8CdQZ8DSDMf95cdi8BrOMZianl/PfSJ9Bf8uhvqLv9vRu7tDQ2M2VF61i
	VyVxcnw==
X-Received: from iofr14.prod.google.com ([2002:a05:6602:434e:b0:9eb:7456:2e0d])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:3195:b0:56a:608:c445
 with SMTP id 5614622812f47-58271c202b4mr171038b6e.51.1797470600408; Wed, 16
 Dec 2026 17:23:20 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:04 +0000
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
Message-ID: <20261217012307.1618576-2-avagin@google.com>
Subject: [PATCH 1/3] selftests/mm: find the VMA containing an address in __get_smap_entry()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

softdirty_supported() maps a test page and looks up its VmFlags in
/proc/self/smaps.

The test page can be merged with an adjacent compatible VMA.
__get_smap_entry() only matches VMAs that start at the given address, so
it fails to find the entry for a merged VMA and the test aborts with
"No VmFlags for ADDR".

Rework __get_smap_entry() to parse the range of each VMA and to look up
the field in the VMA that contains the given address. While at it,
stop the search at the end of that VMA, so that a field of the next VMA
is never returned.

Fixes: 0389c305ef56 ("selftests/mm: skip soft-dirty tests when CONFIG_MEM_SOFT_DIRTY is disabled")
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/vm_util.c | 53 ++++++++++++++++++----------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..0c9bfad487f8 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -316,37 +316,52 @@ int gather_folio_orders(char *vaddr_start, size_t len,
 	return 0;
 }
 
+/*
+ * Look up the value of the @pattern field of the VMA that contains @addr in
+ * /proc/self/smaps. @addr doesn't have to be the start of the VMA.
+ */
 char *__get_smap_entry(void *addr, const char *pattern, char *buf, size_t len)
 {
-	int ret;
-	FILE *fp;
+	unsigned long start, end;
+	bool skip_rest = false;
+	bool in_vma = false;
 	char *entry = NULL;
-	char addr_pattern[MAX_LINE_LENGTH];
-
-	ret = snprintf(addr_pattern, MAX_LINE_LENGTH, "%08lx-",
-		       (unsigned long) addr);
-	if (ret >= MAX_LINE_LENGTH)
-		ksft_exit_fail_msg("%s: Pattern is too long\n", __func__);
+	char perms[5];
+	FILE *fp;
 
 	fp = fopen(SMAP_FILE_PATH, "r");
 	if (!fp)
 		ksft_exit_fail_msg("%s: Failed to open file %s\n", __func__, SMAP_FILE_PATH);
 
-	if (!check_for_pattern(fp, addr_pattern, buf, len))
-		goto err_out;
+	while (fgets(buf, len, fp)) {
+		char *nl = strchr(buf, '\n');
 
-	/* Fetch the pattern in the same block */
-	if (!check_for_pattern(fp, pattern, buf, len))
-		goto err_out;
+		if (skip_rest) {
+			skip_rest = !nl;
+			continue;
+		}
+		skip_rest = !nl;
 
-	/* Trim trailing newline */
-	entry = strchr(buf, '\n');
-	if (entry)
-		*entry = '\0';
+		/* Each VMA block starts with a "start-end perms ..." line. */
+		if (sscanf(buf, "%lx-%lx %4s", &start, &end, perms) == 3) {
+			if (in_vma)
+				break;
+			in_vma = (unsigned long)addr >= start &&
+				 (unsigned long)addr < end;
+			continue;
+		}
 
-	entry = buf + strlen(pattern);
+		if (!in_vma || strncmp(buf, pattern, strlen(pattern)))
+			continue;
+
+		/* Trim trailing newline */
+		if (nl)
+			*nl = '\0';
+
+		entry = buf + strlen(pattern);
+		break;
+	}
 
-err_out:
 	fclose(fp);
 	return entry;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

