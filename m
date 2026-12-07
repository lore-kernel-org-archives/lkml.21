Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663048;
	b=pJwrzLmI1dv3jXRsXxv7CstjDvpraRRZPJPe8scN7UD30qk8aLoQklGKvfqs4/0wuRzG
	 Ga3AXWJvPpLsCRDmDwt1ouRdZaVSZGlN1W3gR8iYTcL34eOWNGI6zynVb0zb30mqDmPKo
	 4X5k/fpmllFpydwnZIun+54Y1afHc5vnU/fAxOevKVulHkmDCFTok93FxiXKuypzOo5Yx
	 RWkvSe6kUqLj8Yt5gX7BfANyYlYIrQRLigbiaBeLq+qtqifn0aCO27EijEEHf/9xUAeTw
	 Ft5v9FJChP9ZzJZCXnTtHbVKgoW8TQaUBvkkhSVzxFjSCs4aNwOv7HOQWa5inRYPngQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WX9iKjMXdYsfMvQCCZxlwstAYdN49FXMBZP/WmTQzZc=;
	b=YrsXIdcSXz3obAvMUEK81N9ydEEeOx44ZBXGTzbKhvD3sp78/CvnOhYMH2gV18f8SezF
	 T7SZxqQYIAjD6y8BYZFP/tHVxjtPZitm8AgMfaqjwm2iJCbPj2j388kxUoCyYaHOqIdsY
	 M992UabSSMpq+fF0k1N+ki9y39DvGT4rFvRh2Hx+iMu+zdlzHsi7enlSD9jaVuOYjxCOg
	 qDXRvDimdwDHaq4xAFiH0+5QELCppHYgS+DY0dcGiuKPIfduiraDoyVoowQJupFvZIERU
	 cNFECW0y9OOMzGRw+/sfXsRr+Z1/kg0NmPQEyE5Tq0061MVVLJaZ9fmlnhct/zvaf9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxgb7GNw;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49032606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49032606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxgb7GNw
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so3866925eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663047; x=1797267847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX9iKjMXdYsfMvQCCZxlwstAYdN49FXMBZP/WmTQzZc=;
        b=rxgb7GNwYOl+hljFHY8H2WEyE9kEklAeP/ZDo51fAVx4KkFu6vflCHLp5v0ygRv0EV
         1iaUkvWNMQFCfERK3WpGHmilfrG7YyyDKaUf7qz94rjc5IS4FHnC6RFf6mEq59VyDqRi
         J3VJdcRUbiA8rpXx9hBMfzy8rksTsx82V4ONnhF9SsLrGE6CdRQhz5A5NpsoCXIi5Fv0
         /Z0MCT2TIcgQNNGj9LD+G5pNQaZbEuk+CpaTxelhuch5O518pk9FACXN1k1nqMXspvId
         nIW+zX+voj5mKCQ2cuyxP5wJZbzMooBVbTjrCAaSobXfhGorGmWM9UG97wpWF2ilEQrl
         WyzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663047; x=1797267847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX9iKjMXdYsfMvQCCZxlwstAYdN49FXMBZP/WmTQzZc=;
        b=VquGTBrkrFCD/pTtrNpWfZNUkaREZ6TwwAEQ6i9WxHJ4UL91RrrD9/0TQ22cqraJ1P
         +s47Od5S84h9dGzUdPNxEpPny4VBAVXC/ZKQ89za7+As6wgN2vLFHUBQL8e3r1o29fwh
         0PzgEmGR+5uCJD2dlA0cLw840DNYtiGHmJryz9KkLX1Of+S7wESipvAiymfn+AhXsBI1
         /9A5oim9g24JQk1J93JXEokfxOhDCE2xpY+Eicd07uuKcjKloahLWeNZCfVy2Wg5eIbl
         9KjwQ+TI1gFQJr47wHzdCZ+CWAz4RH40NL70HPVAlzDvCD1MK2nTn/yYEHo6VyYJzTT5
         OtLw==
X-Forwarded-Encrypted: i=1; AL+hErF47qrwSmmH/hP1h9ilLcoFH3j306vRofrZTk7PONld5SB1iQjfvq3efzaWl3Iv6x3bzigNkX2DdVEXEsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w3aJLOccPV8eOTGB9IuQzBFonHnNsjlYEoHilybOUFVsRTZ+7
	y3WKGdIh7anOG8GyMzWO8fZxGe8Q7hkx4/YBB8TfjwrxLrslJwCt6vGO
X-Gm-Gg: AZFdTZf6P086727b5Eyaw5ur8uZraYOs+Ez7pqx1RIviUTbces615Qqqh/YiW5WEz/i
	Et3f823w28tf/TtZpYN6ubAWpbxTRdTkBb6QJa+8lsc6vpwmTZLaEmEqkAH+CwvaSQx0Q/TyvvP
	NEbEIeJugJIinfC50OSWSoq/dk1pV+e09GgH9I8vRFg6NHhUbutd6syPTo8ZNBpmGduLvjSY7I7
	lpnIWIqc1jdSe5viG305rjxZ5ix2WM9ordTYChiIsekMWYFdUSKpDrQic24OO7ue4OYbKEmcDD1
	ft/yMRYtEYe+f3YIfgeCbWocqJPo0j8zO/zcmXe/5tEQRW6FaW/RZRun+TqlrlO/s0fO4Tw6w2r
	iv3Lo9zVAkyPYaAsGdKi8w2Lca30ZYreNPGYTbMQVoaVN8E/IgAenLBrNKofWHbdxprxtRd5lzZ
	h1o80x4+8EIEL0Lz0t7zjOFAvJzrmwHF8VryIuC9rVAHLmf2D7efDkIu3sdtsoZyuiYS2bLDCjL
	CQEUiPPjPfCI2JL2x0/i5TssJ0KVbfzdNWIdR3Gs/ADsmSzjrgueQlZt4NnsxRq/J3n4BXDecRJ
	EFNBUaPJ/OdfQPUYQRMApdBvOT456nchZJmcD5AU7vMwucBBuSUxKnn1lqdzSqpLT0e4oqv/mVY
	=
X-Received: by 2002:a05:7300:d084:b0:369:21a:dcca with SMTP id 5a478bee46e88-387520dbfe2mr10832853eec.10.1796663047014;
        Mon, 07 Dec 2026 09:04:07 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm66347611eec.7.2026.12.07.09.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:04:06 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	"Jose A . Perez de Azpillaga" <azpijr@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH v2 4/4] lib/tests/slub_kunit: add a test case for kvrealloc()
Date: Tue,  8 Dec 2026 02:03:05 +0900
Message-ID: <20261207170310.2766044-5-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207170310.2766044-1-ekffu200098@gmail.com>
References: <20261207170310.2766044-1-ekffu200098@gmail.com>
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

