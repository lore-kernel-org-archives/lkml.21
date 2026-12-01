Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152614;
	b=nDmM0R4s9z3AQMsbF9f6AXFFir+vPWxGq4yV+hnVlxUyw5p62AKqyBgYtn4yC9PTICDr
	 dBn9yzKIbh9yjPU9q3BWd92IKRD/bXzvfBaIHy3xtSG29rI+e1Y+F82+k9HtVgJ2tugOV
	 a6KkN+yYrivfuRiL7e6Xz3jCCQHhAtd+zPG0Xo/hofaZc9v7iUevq0/vNCN4ggoKETQMV
	 z4AYPI7sy8DaCcZ92j79uQSuRt4wKZi7ZPFSqaQA4TKW660o9vXx4OLwLzm7EZ8N0sgvR
	 Mzuj+jXj6NjthYTGywN/GLGnZ41N36UUxIjQhXM0Oy5MFOJsmKjDmDclQf6CX1VFNeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FxnNsZRnKwYb5LCvTbT7dCfg8xswZBBlrIau7337ONQ=;
	b=jeP8vWGSFJGLBU+wyVPGABT6CbKDal0eM+V1PyhCOsesm9sH44JG0GdHG8c6aC+XPEgB
	 kITTE2jsbJIs7Rj6P0qBf3OlgLLNtZ3lti0L+Rdjf7Ktf5lN6QrhFeHEqsE/rV3hpd1gh
	 5XfgEQGY/eybbRLHOSuTGZah/yZ5x1KIOn/onnZdTIJmZjcuNKKJClp52r/8LHjnY0pTW
	 eH+Eel35KSRY30CsoX6DrHwuSqGeU1aq/7Uu/FFZe4i+LFqnFXodmb6XDW8mISu7bEx48
	 uinC1a8XW9PWQSTgRCRS844LgNql/LdONRxaxsxwDxujX6OoG9lsxy9p+r1US/YdiAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYaFaKcr;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FAB606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FAB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYaFaKcr
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921318b2eb8so150568246d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152613; x=1796757413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxnNsZRnKwYb5LCvTbT7dCfg8xswZBBlrIau7337ONQ=;
        b=dYaFaKcrug80jrhU2ghOsKDcmc97uzJ35Wn30rWR5rx8a5B0FjSYl7Jvbbc90DFUKH
         32JvQffF83owx0nK7IdflPIqh+PgSuf17hCi23Zs1kWEb76YQKr8cz7VCK18R9qc8qtv
         dtURwVjx5Li6uF1tJossLjVMd2Q6WBed1cGbgHG9EGMJlgaAoTkRb8qASbZdjnCl1KgV
         23rJaW+gj1ewfGHNlJ1P+6bj1B2AaYAU9BluhwkaUlndJw79aqE5TXvcSnN/jR6UDBOU
         ISDoJZa+aY9QHnQ2sHCZwiB3M7n408chFaQ8HZQ0hbwkwH5MWb+R2VHwYhBihmSbLnY1
         wrvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152613; x=1796757413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxnNsZRnKwYb5LCvTbT7dCfg8xswZBBlrIau7337ONQ=;
        b=eBlaLmfhgnChUMmYmMt09iHh1cv+OspQOS2wdg6V0Zk6RLmgig+6OwUxTD0EopZQJo
         pW2eXjYLtuIvoU366xukMnuAxX1/cUOLgNj+1dyPRmJeExgXAu+Ox+G7xcW/2kVk5QAy
         1bo8miYcAbaqSzuCj9fB06ItuI5J3o3JqrzCge9+ugf2D/qI7m181NpZBsQAqzJbbRkc
         uPVDwjL46VavZuarRFLLyZIDpUb2EZem04zyXCkL/sIryRN4sKpK3IhpEzKMyA5iGFMc
         DQxm8PJolEXW9xqNa8M08mSE72cDC4rSrk2CXSLR1LB7oGPWIqPqHZia/XaZEpYyc2rs
         dc7Q==
X-Forwarded-Encrypted: i=1; AL+hErE9QSIivRnbXxcEi9CylfmhUPzY+L70QhWlPMz7qeUAk17hsAA/Q+uewoHCNq72OpvaaaMYrfzmW6NHhMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NXHz+B1RzuTLFP+wJDqxft8u6mDo+Yx/yb5q/vNzPlvX0tsLo
	IBLtnySjgJIdDh194NcBHbJrq7ywhV7cYGv/yxNOAtKbgLlgNGXKoxVs
X-Gm-Gg: AZFdTZejvTrUBKe1ckqmG49CcNwmyraEYHUb1GVrESYX1L88N9GtPfhcXiqPn5WuGnh
	yenV0h9jec0+eaBKcOL9hxjGycfhC2miQXKweiF/d0dYA0/Cf0Ko6TnHJi833K6woC2/2YvXqxm
	hk7nBSVqHBDqobbooaf1IcDTJ3w0ZAwOCQQsur8loiEqzPN3NeuaWSC45VlARvBV2yMoEgQnmsV
	In2GlBMm1dCc1dLzXpSzig7BtjU7riU3aJhRdYuJknIWPRWX5emcmVij1WyCsNmiENbp1i/HnDq
	jaVRLU348OzaffgxlDVlT1FYyilNjCeDC2HfKTYKUrmvG2S3aeZd/hDQ0V7KsIaVLEUz9Zb+CGJ
	bWe72hnbP8M+45afoxf+vMkL4qVrCfF/13iFcaY0b0BulxqWsrIX3z8jj1YiH73hiK7iKG0MKrk
	5EJAi6TQjJVft0BHpyASmT6Nk2z/LGeSsa5zggO1SDlDH/4HbMiDJjKWCePCRw9P1RIT1ymhVVD
	Zmk6dZ/S8uDpke+ocXZuZGa03lrf9FJvQB6u1Afov0ueh25zwT3OGFR1oB6IX82Ig3WsHoM+sdv
	iFZ5vigvRPIHPT37aCxK8nlkF7iAt37KcuUYVR2Q3DMc+TbAc/kXXbCLGYO2/Tgt8iL5b0h31j1
	cOSs+
X-Received: by 2002:a05:6214:820e:20b0:921:3004:7f46 with SMTP id 6a1803df08f44-92134af9247mr570568626d6.53.1796152613578;
        Tue, 01 Dec 2026 11:16:53 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349ec64csm332498256d6.28.2026.12.01.11.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:53 -0800 (PST)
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
Subject: [PATCH v5 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Tue,  1 Dec 2026 22:16:42 +0300
Message-ID: <20261201191644.44219-3-ndokutovich@gmail.com>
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

Both ptrace write tests fail when the kernel does not allow forced writes:

    not ok 1 write() failed

Check the permission at their entry and skip instead.  The other subtests
do not depend on it and keep running.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/mkdirty.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..f6f50016cf5c 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -91,6 +91,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write not available\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +133,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write not available\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
-- 
2.43.0

