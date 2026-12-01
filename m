Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152618;
	b=inUUpMhUhXoZ4ZqNf4Qj74r4R1BoPEEnAEcRC1AJ2c5nNHRs78LAR0nQ+Ly7x1PAm914
	 /Q1o2CPI4iskZT8quz8k4ECMM7b6hmyATzJPecDydBxI/lxmKMmiI++EcxaaEHmPVqj6b
	 lYnLQi9Umle4uQ5X6KVI/H/xL0hxyRrJmj80XzoxYKJUIfGzUTNBWwRcEkcttL6YDuI4M
	 sY43H28drdSqBOMskK9gNQdaEzbZAkw5P+qsd0YBJtN9KBVrzUT9vuMADqV9WQ6gMda+U
	 0JkR/m59Np4CoGIf4THjYqYpd0l8vMeIigoECD3AdgDwvBPDdFP9IJPtwUtcFuyJMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bL4Erp/mT/KwKOrk7diAIi9HoHRpNzf00D88g6W2fUE=;
	b=4sCwVpRpLp/5dvSXojJWfiqMP92ygFU4VeB+UfYBzcmlll28eTiGxBYcmobZhx6vcgXI
	 q+tFuwGk8pgrVa0SB6O9ANrKkgYi3Bn77cpOgWvKQRXtp29CtjQHcS71Lx8MkSaVcPnWS
	 g5o2eAyN2IUNdHqdhAhZfKsXlnSEmWvyqQpEbShukvZf0hlx7d7FOzlYfri4mBWLAGSEZ
	 CUlkmjegbNCgSKPQSEG0WiRmc5EdqSUFQ6pz4UoMBuFZncVDSAEIM4rHDXUHbBeWe0PqA
	 54VX4dUNDABYsVZAYdrN/BezpG4cQUsvYyHiWwZAcKaO4OI+G1e3fe/A1GGMWLWTBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zyn0wcy9;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8AC606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8AC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zyn0wcy9
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da69e7c31so13848334d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152617; x=1796757417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bL4Erp/mT/KwKOrk7diAIi9HoHRpNzf00D88g6W2fUE=;
        b=Zyn0wcy9JWSQdy1AKnG1bA9VevbKIWTrpcHRQIbSwyk4VbDqZhWGdR3ByJd7juk+7u
         cvL5gijPRzpeuSfAPBuzYZ8ES2aNylduaTky9ICRFz4gUOMCu2QGB8bBuZiEN+zcB2HE
         KVnX+7ihmqkLDXR3Uf+KDfPpytgYep/wpn+4dz/RC5f0pPzSkHbDNKvhp9Ry5YUeUUO9
         eqLCz03B3a5uSIsRso/FheG1kXiWhFH7V7gKYSm4fpUUIxdx/v7hxkYLRl1QHQe6AB23
         y6SWO8lzTg++nA5n6qZcgVev1UtEVvY35YHiyvGOEhvqk0WmsZvcKAHk5SzsLKDV55t3
         k6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152617; x=1796757417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bL4Erp/mT/KwKOrk7diAIi9HoHRpNzf00D88g6W2fUE=;
        b=J9TR6sH6wG/unPObrdA0vIJiJt6uEJZzl52BZeR9GC1QMAXBWb/Lt138hCTdNDRmMI
         6tXrUsMo7HoaDxDY6RMpuT7ATW7TugP6BSbdvK9kXB70/MjdA3iL9SS0MUj0jXhROA4q
         f/EBp1w/p4zZ4sUwW8UTskbRfKo9jbG3ZCjIBzkGWCaDrGIKo5vZw5BFZOcSbrWHDjAX
         GhQ0SmV6OupQXFr4rGE5DQawcDYD2xXfWJgyq+zAZr6nXMAmOROESBYgyIIhaCxIr+nl
         BjxKhm2YMuoFgXhqMU1NvBAQxAlbggWJGHLtlrVrFYEOH8SE+/J5T2XEP/UE/KGJsw1Y
         A6ZA==
X-Forwarded-Encrypted: i=1; AL+hErHuyqggqqqGMJPzvNvfIcjM6yqFquxkaM7OnBFsnZnjoQrrte1ZnrdOfHtjM/aujpU2is5L1uRbKRu7oso=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O+TD3dfRzPSk3cGBFk1ndq5fhbJEWmhFbxvqEXR4EzckWm6c5
	iDY0GPTMFcMW2qw6Wnnf1DUdxrsFOgOpusydO6VOcfjjZAnm1+tU6Sq+
X-Gm-Gg: AZFdTZdJVPD5U4lDKWQqHQzqWyZ/D6CByOPGefA4GBPHwcMiDl/+2e2YIJlVRjodnNk
	UR7nt+PecMvbMlYenvmI4ZFgI2bUzRWOHW1sOJNdrleNgBpWNxUVsn7epFioWVksl0hfyQTZUFV
	aj6A3OFm/I5w2rQ6UHQBz4RRNUPTWuuY3mxgDHBA/kwqXKy02cUiFkLYVWHgklr8XopY1wJFDuK
	AWFbJqr0OvIPr2JFxwvUO9ppB96lK+Rq0MfVKXGFy9f1G9lSPMPVWu9h5mhGL/jwgIjxalEpm1h
	H9WzLlL//iCSn2o1bTqj+QA3rlWYg4ixR3kv8HVNTEzOTTQYrHtT2+RxfF4Wynnu4DFX5Lzr3QZ
	GahoQJAk2iViVA/BO4J/V4NWqCPvfH4baQEsiC6l55s/RjNkm2EsvJe6hlqd6THV7C4OniidTlO
	OBRTMmbTZZzywhiWOElH3ExLt58MwGPnASGE3/pNZ5sTxaIyJPl5hJ4aE7GRUhYdrG15IsIZvHQ
	OLxxY4kUTb2b5JPqEx+wcLq8nbUc6Pxa6fSxwll3bbkp89FdO4XKVXCN2ONyRbo00V37irjiwCJ
	q6ZDkkvxs/MIf34nW39KPi7eYSLqb9CsB4KSis/PrRTKziFlQHWlHvuoyeqWwvA+zg7wcCJE/On
	rerJPU6IcgfPCk8hHhyOfl9xcjA==
X-Received: by 2002:a53:ac90:0:b0:67d:c14c:9f8e with SMTP id 956f58d0204a3-67df4410ca0mr17055238d50.32.1796152616610;
        Tue, 01 Dec 2026 11:16:56 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b3a0csm329728736d6.14.2026.12.01.11.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:56 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v5 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 22:16:43 +0300
Message-ID: <20261201191644.44219-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201191644.44219-1-ndokutovich@gmail.com>
References: <20261201191644.44219-1-ndokutovich@gmail.com>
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

test_prot_none() fails when the kernel does not allow forced writes:

    not ok 5 ptrace write failed

Check the permission at the start of the test and skip instead.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..e21037c9bf24 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write not available\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0

