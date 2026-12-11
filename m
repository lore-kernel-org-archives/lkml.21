Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007138;
	b=zj98xy3+SVPQ2l/3gaO9ZuHFQmR638brXPQyNY7a8iCzeNRvF8IMrSsMO8TAWqcsxEtp
	 GeQYkH2XFxdkXjV2YJLHDWBl1a94qtJ/k3dj3nuSNmizDXvnEONgANFrr+cq1XkllNwZF
	 /Ko/tWKXjsQ3rmT1tHU27V3/Kzl18nOsPk6BA/3EtGfL5e7yGGNe8IwHm668N/4nLE964
	 tQS51D+fpNclTOuAx5rzfJqgCUAFwRrs7S/C+UG/3dqR/z22/jFZYtmskKWCCjU/n3lqQ
	 o8IG4SnsoQKmsO6xk9WYyJuHmhLyVif7GJLg07EiY17K+53G7nq4uEzMyubyt4tP1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
	b=bGc5Yn4JqvSt3DMOUwGKGJ5OgF6sUeBvAii51MimgQh0Q+LsAdrzoXhobsA+swQc1jlU
	 xRVOug+yRvUH8dCli3cF3jrJa+nPdkej19AslKjb5qE+xqUrIyhDZzn44v+/ZV54G2xqN
	 z/jRpgZ7otY6E/YWyh9y+Vz+yGe73nkukY37qEeOqdX3wYbyRk1kQFQyw2/8nHScH7cA5
	 IV+YJw1t+6ac0TPPAKDU5t+6ppTyQkd1Y1q3YVzQUwEWbUeIaZ3NY2OF+INnwrl/OFUGU
	 gK5ttXFqXQBcXoqCebTsAI3dNjmrADtpBMD6XrZuh6InB1WaI8eq9l+eKtzZGHmf18w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WoAi+evE;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06189606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06189606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WoAi+evE
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d3563e50eso15114801cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007137; x=1797611937; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
        b=WoAi+evEKrmoLZlxannfMZy1qty7S6d7esaP3K6rAe1OUw/9rwZNKc/KH3f9lrUBjK
         9gFyTdPkgqpYaIw8kJXsKjj5MRm8zkWjDGFhCLi0BL8080fpNrSm2qwCj++ChOAT2e+4
         XHkeSejPKJ1h/V5CWc8qxrQpr/8bYxFgkL8uxa8ndUon01NcA5klxrl65KQrq8W+94p2
         2J/xBSaCocTtCB4NNsyNu/pZUiwYwx+2We64Yi/ZqagmEWlRsuYlurayALbBfzD0mFn0
         F/xWlm+33yxrZ6VJ+MkmuYXtQit0zTNlvOYnRYXYSlrOyTZaoptJGcPGsFQZfcz9qCQQ
         iu8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007137; x=1797611937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
        b=bbJ4Lh4qDxdBqYDbK7yEZRCAxJLYaK18ePw4PlMY0sxGUf2e/ARxLziFLAwuS43t8M
         1Cd3t3oxly8Vu1XI9rfqFUMYBD4oXHQh0HeS4aom4kmGPTaM0YNcjnooFjrevJ6NyqzE
         5oWU0I7EM1hRACOau34Dr9aY7vnbbCCHlcY8fFS0GpQx8AFFnRgMcBlPDoGFaPzg06b2
         y8PzrNCArEilwD8lQrv2qKJJD00auiiYuHgq3b1dxWMjda4mceijMqgHmZDfbA78UMR+
         /3D8LlBGKKQ5sukP/hHjdWhzcct7AIXsS5ug9rXlgQbR+DwBzyThOEBLG1i670LFT+Hb
         SGTQ==
X-Forwarded-Encrypted: i=1; AL+hErHldaUv9cZnicSl4yl8MN2c7t+DZrLqp76wBLM+fUAlTgkDG5eE9eGKxkJuXs+bQvklTTFWCcq+8hOnc84=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vfXGzwyiuszK1rYO8zwNPj0dyy0XnWUjf07jgGxG0ybOuJ91I
	QdRsTpwJYE+n+qRKe3pKpOfi4A+Ge51DVpxoQa07kFgVTg7yYZ0DGJLBi4sEKO50tK4=
X-Gm-Gg: AZFdTZf1I0rrNxKIRZ8EZbXu5NM+YdE4RJ6UIBFvtR/xKszQkK0I7SmTFLQsOFJ7wJz
	9rva4RuqIP2pleigwHJhh8rwv9V+axbmh71XqAJocsvqvD9bz+Wtd8zO8wdZmL/O0Ee9tCWR5Nz
	S9HjPrSy48OxMkRpgjLtgcO+wdecDu8C2e2B2RCZPTwLbEupPK9CTMkzKNaeOvt8m4+Q3Hzif9J
	E0AKnd8NXwzFI5xRQ1nYEMzOHOvZGB/IQLWdP2FSNIUQn3zThxlDjN8J9fe/+2nv6xlS5C6qKMx
	8EvxnpiwRT9W0XrS3P/cesOQ6VKkyrFng6JqWM7UAiSJfuEkN0h82ZbBaF+aJx0f6MNOO4yt1oo
	5wgNVwFFx/kTEG5EEa8uEqRGyx153zVRopPYKmXCinBm6cQGVHO0DwajwGvNZiUXc7ToQ8G/CYb
	rRoVNfiI30SEOquskAC4jMmyPqao81tjxhd9m3tr8/P4m+z2FPor8BF+SbnovYeQi5oGQpx5mvf
	v5tVU+/zwnpq4yaGZ4zhzDac1EzRpFDdomv/AYId7/FKu0nkSS5zyXQKIWw49Lw0tElYSawfYQN
	UcT0KEiu8PNLg/U/6ZT6C8dCgSSRbzb8ge4SOdWhoQnBWMwKpj6NQMqzuLnfXfn/c1yjGItuqLt
	4JFLpDNA=
X-Received: by 2002:a05:622a:a882:b0:536:e29:e774 with SMTP id d75a77b69052e-55e99175967mr55150951cf.77.1797007137075;
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:56 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:37 -0500
Subject: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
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
Message-Id: <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1305;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=mcNydDhZuY+bCw+R8gNBTWWl1rIbv10mit8NuoWPwoQ=;
 b=bheZuX/Dje4IsMPOeDplgmKHdQZfQb0hxqp4Ts0Rhd5L5zEBGzu8Wx4aqR4Jswv6VdheVq7Tc
 u/r5ZuS4XIFBo5xF41o0seFuimZqOOGLh04cY5jVyZu+Dl949rcv9fh
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
padding beyond the requested size. On a 64-bit kernel, a compat call
with a 1056-bit zero mask ending at a guard page returns EFAULT because
it reads four bytes past the mask.

Validate only the significant bits in the last word. Keep the backwards
walk word-aligned so it also checks unsupported bits on small-node-limit
configurations.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 03974f08d3ae..3e751ebe1337 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1697,7 +1697,7 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
 	 * starting at the end.
 	 */
 	while (maxnode > MAX_NUMNODES) {
-		unsigned long bits = min_t(unsigned long, maxnode, BITS_PER_LONG);
+		unsigned long bits = (maxnode - 1) % BITS_PER_LONG + 1;
 		unsigned long t;
 
 		if (get_bitmap(&t, &nmask[(maxnode - 1) / BITS_PER_LONG], bits))

-- 
2.56.1

