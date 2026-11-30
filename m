Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060404;
	b=ccNY5xZjsH9Uz3TydUM6u5hgcGKSmn2sYAYbFXKAjQ53B2ce1UgKSuXS36aanRDkzQqW
	 wDzt+uqJnwg4Pv7G9fnJb/+cauP/gEsVZLVwNJ/9UiN2CWn2j5iS9Z/xPEmLPXZRzNmgq
	 ql7k1Qf7gf/0uK8NooPndhFQbmEvcqt/EDBktYXeXpnaOLnmdYiMlGBSX8KvFbutzPFBX
	 C0aOO1LjoFuEjjWt2eovCJTa40D9N2tGUAY2gWWsTBAOinOxp3igeC+BDf01actbo3N+L
	 bCOFIefuTGmDejid/1sj/vziNIzeh74zC5qSaBoCQ3MRRYYgcvRnLrEqsSptVEvg1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h8L4jR1TJz5C3sqUScklV8VY/z0LvNlBnaN7cCh6T6g=;
	b=GADQHN7/eH2D4VHJZLn2rFh3BmbMqRfAQzEP/iSYuoESkmnbG2AVw15BdY3TxtMn6cr8
	 pILnWdwH946kafm/+O3dB+E0thlZnH4Uw44x50zDCFTMnAYxU/MD2EEB/cO7JT6iXHxi1
	 R8qpCmuZvnyCCFJi4BjBFOrGSBpjZGhz1aC4Mrdowz5vfYNd75pMIiiUWFnKIMLbD9e8K
	 gQEKFn7Nfm8oyd3F1FeJ9TZyko/9ycBQ0H9iKjC5bkkLbpbKFavE0LJTJK7p9Iv+MWhMm
	 G2Uung+I+2H0t4WXlqZd2iKA7eUwEChfEhWVMb9gPeJoSnc9AQPLZlO8zmiCpTHOMnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDnSVLku;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B4E606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B4E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDnSVLku
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9497a167a6aso1355686185a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060403; x=1796665203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8L4jR1TJz5C3sqUScklV8VY/z0LvNlBnaN7cCh6T6g=;
        b=uDnSVLkuc8If232M1qMk5xo57cNxsveeE9BnwiKKPywIpDmsFk4w1pfJ61x+CNIZ3N
         QnkRwVWDuFQtyldJr5h623WBAsC5gU+UW4UBysMNfbhSubAO04mFsKr/bpMhuJn10AMq
         rstHlxkwt6+99TeUcC3AG2KTuvc7HtkkUDcZ1xwyPoR9/u4wcKf+iXdTub2m75MdBm8N
         qtjkwiCakITkJpLaPrigExuI1X3nQBPbxHTnV6bcRTOgL5lAuFPVh5fKG8gk7xkTm71p
         egasr62EQkfXFsmJ4eFFOyCPrBzJu3blGLAxfggGUSWOmN9ioeeE/J1tzECsWl64hvbm
         NiAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060403; x=1796665203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h8L4jR1TJz5C3sqUScklV8VY/z0LvNlBnaN7cCh6T6g=;
        b=A1ntgN0/zu/Gv4HR52QLCfrJu/M0VqkYGcr3Bcga7AdX/huaM9/NYpf7QDtmH296b8
         KEuK8s6ITdlGM89tBpWvj/EUSRxRUs9CoBt4FT3cls34eqtRDewF6XaW4RB5Pmt3f+/p
         wHflJZhlcLG9suxTobenfEZNmj9mcKETv5aN1uIHy/kDz7YXZOrly7cWwW/VqaWj1gke
         gsco09rU2M7RH6G35Aw3UCV1XsM0I+ky6cuG0WRGCcLjFwbjCQilTo1FxbbS4kUIFS5Y
         biIUh19sM0/iUAnF5iBtQNzYhyeRXFi1X1UOJtoHYGcS0kxMO8PnPlXpAttY6yIyfgXJ
         e8Cg==
X-Forwarded-Encrypted: i=1; AL+hErGtfFAex0m8UOzUlf7p3lLJang5H/i3fjcIwGWCQHYjZnVwbqGeeKfIgNrLRVliVr81njuOyTUt0uGkxeM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tlM6kb32HA8WRQmlv6DKQZ8m7m3XjB821F3OpEdz3U0p5HviC
	aAw/UMNlxrh66XgwquwzXGt2Yo5U5mwKSeD2R7ZJW7OT7fFpkyV9Px6K
X-Gm-Gg: AZFdTZe8Pykzg7p6ah7CP14HkPtXAeIfDNKbeU/k4GARmkRFMsPhYEWVcd0145mljiC
	CoPkOpi6fdRuUdtVEvVJ7z1jnqmea0NWg7aBvkENy7ds65YqhGbJ2UwzptyA7BFsGz4mQFqmBvJ
	CrtaFmPd38uAH9pDQcFRBa+wk3c9+2POEZc3wSrXhmXyqzUznRuDfpSnq6CdsLQ5RbOBo2cNHGj
	GS7CTVHJYLrT7QjelTOgidcAWWNbX2OPqyVvbfdzlssOadA+8ej+rdmqxKkh5+BCNhmkF9QZJUR
	CFmQenMmmSLuVK+dUyHppaSoys9cUAidrb09yTAJg/VkriYs+ugr5XYRSz5oaWm9kmQRDqTtxYH
	uag6Xr8ddD7R2Dab7+pxmsxTgGRS8uUlTdOeY70Ljkx/VVmAYiQhkh+St7HJ5kIQnTzhJ55ASzD
	RQFEtvIR1vyWxFuBM+tXLSp8Ie3eOTBTuEYeD4Ta+9qLWoYTvNdbabvBP9Yf8bZVuZNEjFSXDBq
	xkbRr8ylrLULggG0QHbM49g6kLYI8Z6vpHBHakEZjtVwe1Bp6FR12zyflPFwsoAPhXHi5Tty6XB
	j8UCsACSzDd8fdFVrUH0suwy4p+qTeUdeGn2t/EsmwCjuUs8K1/uyDtospyff+AhG9Pf5mP4Y1H
	66YDT
X-Received: by 2002:a05:620a:199d:b0:93e:7ddb:4ee1 with SMTP id af79cd13be357-949baa03cf9mr5857862085a.31.1796060402934;
        Mon, 30 Nov 2026 09:40:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1551811485a.13.2026.11.30.09.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:02 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Mon, 30 Nov 2026 20:39:50 +0300
Message-ID: <20261130173950.41003-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130173950.41003-1-ndokutovich@gmail.com>
References: <20261130173950.41003-1-ndokutovich@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

test_prot_none() stores a unique value in every page of a PROT_NONE mapping
through /proc/self/mem, which is a forced write.  With the default
CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports

    not ok 5 ptrace write failed

instead of skipping.  Check the permission at the start of the test and
skip when it is denied.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..ffb25b250d2f 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0

