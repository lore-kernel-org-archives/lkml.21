Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749339;
	b=NTaMwwSyzADFV+gnvYwdGMm9+HsvWE/SIwvwWV6DHLRx5YEGZxKLGsseJGhGOEgVoUam
	 ysbZRzt7j52+Mo+x0scBuJCCDP6sQLnjzwDrrIOBwjFsZrxTSfEc6S5b+isprd/YaSlY2
	 FbpvqsVlKEqjUo51W8wbPAsjITJS04JpgJAZHHQZGXIDJ8Z6EcRsZZ1iSqAGKzVznUPw/
	 wJiFuzwMzmFsGL3jGykzNtrsfgUmohTTGcAp1nJH0eBINy6xlvt6gHmg5hNuYMdDsTZS9
	 m9QMP3FqhWYI+8jbjoP58kPSkSipicXCyTLrSY3tLR5h1ksvgO0Vk7Db7UyDkuHJp1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ewlv6ya/jHGuVUoiduGeB7cfxzS10dl0rsh2M60bOtk=;
	b=GW74fCUCXGlxe5S/HFOJY5qRsESt8k7cPudMyodh3HMoouhphlN8NbwTkWTFuULlHc1I
	 xgI6qj7+u0knM/+AgYpt/3yXavnrgw2Pvm+q6sE08VlGDpTtqmnpJ3T/9hdY3JuaLq95M
	 0WkfZiDwNulmUXorQtjhK8lqcof0SBzx2WQZA1j8J1dT1RV+NYhNFq2FtLnH4WyO8HkL4
	 DNFaaOTzxdUwd8mGCx8kFDsUZ7AUOth+2h9aMvEYso8gnFpL2hdpfW1GcdiY3JQfv/RzZ
	 2J0Hjr20rjlhOzBly+Fz9m+lXzr2oEqXHmocyPgjfLk5+5Cn3rkQz7YoRArdcE6wK4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZdBpQQP;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B2E606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B2E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZdBpQQP
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so6881654c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749338; x=1797354138; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewlv6ya/jHGuVUoiduGeB7cfxzS10dl0rsh2M60bOtk=;
        b=SZdBpQQPdohmNbfzcUM4Iics9FfDn20M4Pp/RzhI4FLvWZTWCAiOYFjtd45hS4FpPs
         0+MGbqSL34aOjopWNPUuLyZ5bJgWECBalb2RU28KMb+/bZ9hu9hZGW60BgCVfBM3dANE
         /tC8fPpdV6WCLURKjsl9zRDPoLG18POoqRJRGz6TQJIwOs6J/1WeXVg9wTpEQNCK8FKJ
         faToH1HzwI6X1FGaQveuWEbVtElnyxfoLlYIQGzAdm3WiqTLkidb52DEgxlGyd+mGVLC
         0yKC6s2y19QFQ+fF7WPmoehomsJcQXOPd4OywafAU3PJcnqNf0UmX0DdPcxdhJjIVORi
         1pkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749338; x=1797354138;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ewlv6ya/jHGuVUoiduGeB7cfxzS10dl0rsh2M60bOtk=;
        b=kxfLi5u/VgAk6GG7LHhTc8EHZQ501REWEyotKkTT32LnAn0hoQ74fX348sVAxY3GFE
         1PSqMHVUV9YCV6eX8nGNruev6/H/0fC1yRT8I9TT3SNpGnO4l4HRmjQ9wJo4wpL/wJ+g
         upRgUUqh0IupxYKxu7uplbNhbJHpHzAPx5o2aFUVX8bqkgPSsZzHUXjaoaqRit9byaDh
         6JVQHlaex7q1VYeb55is+V4lm7yIKMk/ij9gyRyXjMTadfdiNLl3z0qP6zEH9Ul7mGmj
         tE4apjsW0Skui/f2tnPsnQ/gtR/Lf7eG9qbwAQwxdQXeh92MR4bTjluJKRYw8ELrQ5Q0
         ogyg==
X-Forwarded-Encrypted: i=1; AL+hErGoAkhpIKh6QfZX42Ep2YLNQsUhvGKpSdPVPDo6GuWdSvjmv0SnJfFEOncabX3Amm9ikgEe4KW87Dqd62E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6net8ard4ab17EgG88y/Qe5cPEEswetTzyPvqDd8DTu0ASGQO
	H5TVJQkAYXRTQrw1L2nbFJaHNIEW2MUNL6LOXkVwG1sY7IlcMcwZQFPN
X-Gm-Gg: AZFdTZdgFBBiPccjBpLiLgN/iIsNoDCLTK70fhzAqqAMr5CShDkCV14fcyCRO79t2FB
	XUUDJnlixB4Erc3id/wUh3i1WUXgJDrI8LttX8uyGmkU5Ad6u4n9XkAKnqkvaom7ioNQlKyRHV9
	I26HFOJmwmwofl9cIgUDauZd7A6GPV0Te6A3rWYv8Dp+v8SP6bCVQsiuTongQP8X6TC58Q0YoLk
	6CksRbpuOagbCi2D6Zse7ChZvp9ytpK58SwZeDYSfmh2JqWtqroFvACCb+P+L9oi8/3cZjrtZGY
	58Z8E+Wqv64anjeiS0Ipv/olfkhNrCct0Wm+3sZQV6tLzSnlIbNMi4LFFtK8qBPTTXRMsg4JDvd
	Aa/DY2pFRtPuMzs7fGfqkK7QAd6yejqv6ike2tUIIUkfpJ8AUT1RuuZnwa/NIGKglZFNQ0Tm18b
	g7WotrchuQ6uLnXkuwntCY8uyrTPPcOfoudiUMkE9TV44JuClFr+NVlwidinBdO8la09vrTk/UN
	Dz6L3ZFKboi96//3BEknZAIBPVntmifv63JdJs2RwWd2hiDaQFrnmf630IO9YwuGcGqlPBi/lEG
	CFjHK+cwDE82a6UQ/CtXfGvD9p/QroanfYLY9MVpkf5dC1lMcXTmcBYH2Xc=
X-Received: by 2002:a05:7022:b1dd:20b0:1b5:d170:5d3a with SMTP id a92af1059eb24-1b5d70641b7mr13410378c88.3.1796749337845;
        Tue, 08 Dec 2026 09:02:17 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:17 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Wed, 09 Dec 2026 01:58:11 +0900
Subject: [PATCH RESEND v2 4/4] lib/tests/slub_kunit: add a test case for
 kvrealloc()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Sang-Heon Jeon <ekffu200098@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=1728;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=LaFqvwNJZmzjcXq0d9E6FC/L4+CheB8jJw+oM/msu1U=;
 b=PxADPuFM/nfRwTs1qdPfSd7fPUGWS31+gOC2bEMYJ2TySgxmRtu47SfVhQmelFCqr5hQj7N82
 Ncx1KRvAnqBDc/hoW71ybTI4b3vRqAgclofOSMKdtb3/4AgHf5PU4Jg
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=

Add a test case that kvrealloc() zeroes the bytes beyond the requested
size when it falls back to kvmalloc() with __GFP_ZERO.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 lib/tests/slub_kunit.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4c..acbb53e1255b 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -324,6 +324,32 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_kvrealloc_zeroing(struct kunit *test)
+{
+	struct kmem_cache *s = test_kmem_cache_create("TestSlub_kvrealloc", 64,
+				SLAB_KMALLOC|SLAB_STORE_USER);
+	void *pin;
+	u8 *p;
+	int i;
+
+	migrate_disable();
+	pin = kmem_cache_alloc(s, GFP_KERNEL);
+	p = alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL, 64));
+	memset(p, 0xff, 64);
+	kfree(p);
+
+	p = alloc_hooks(__kmalloc_cache_noprof(s, GFP_KERNEL | __GFP_ZERO, 48));
+	migrate_enable();
+
+	p = kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO);
+	for (i = 48; i < 64; i++)
+		KUNIT_EXPECT_EQ(test, p[i], 0);
+
+	kvfree(p);
+	kmem_cache_free(s, pin);
+	kmem_cache_destroy(s);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +543,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_kvrealloc_zeroing),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif

-- 
2.53.0

