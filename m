Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624779;
	b=G5qOZ8bXL9GQTymLqGEKWYzE8+5syaSttIJv0yLM7XZqDTvm2PJHWIuoCJ28r5CJ41XT
	 N13kbXhyjn17TNLJo7ar0nTgVmSBopkRzp0Ylo0zqhG0X1HOsBavy0qL+plvJjodaH1YA
	 yTTvDhscWqeBCphYNWN2PY0lRFRB4dvQ/ypsGk8j897wE7jLMhKZaitVp2UVVOy0FZXKk
	 95GQ7+4lx8r/AzR5JicrcTOUD7LN0pM2HY1EzwzIMbWE5VN5dQMnoBlTmtqh9xd+eIjro
	 b/EOlrz/OmtlZ0bKT3f0ELMruVEEg0jRmoNIKUQRkcUKDSuiJSjAf2zXnRZj0Os9O9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624779;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lwx62ARdA9oH3DcgX0h6GtAkRDexpfTZDL2nO13v+GI=;
	b=pqpw220URkX5ioyNUhvKNpdhHWLS32mLcMv7c+LA/Y3naeoF1gR/DcJXcke2T+BbGHpW
	 pZrkGStBEIAfhLcMZq6860fmcknzEDGhbg0NnL2Ho2TygYDxXwNRwp6Z50bC2yID74fzk
	 xQz04SwFNlaeUYVBrLDnfiAD/5nPCBcJWS+KaVbBH00cbS/KkUQnC8YZctV7mQRM+LAlj
	 LQ3ZORUywfCoeAcNQN2QoHu+B5SJ1t2Da95BK+mjtf0xWOm8psbgnCWLONA6uK4ya7vha
	 UYDvJJZ7LEnhOS1EVf7MD2EvMQRtVhNURxEyCnty1mms/ZVoPhWcLt5855MDObm0jvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FEE606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FEE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so50955655e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:59:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624777; x=1799229577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lwx62ARdA9oH3DcgX0h6GtAkRDexpfTZDL2nO13v+GI=;
        b=zgHZzq5LvhG2//WdJ1oRAbc8mHi73SQ79K5iAX4BlRJBDRNBQ7YZgtcrVsXC9BRVXR
         vWJkr0z+0+FRohUEjPLMYqp7DxAe8AfZntB0kDU0zzZ2v/C/hRpMXRTMRldGsr8ge0xI
         FU0oavYOwxGKLEGQRdA4FSWD7s4REtAnIexzZ1zVrSr3qt0MCPITczoeHjXVab/OIOCC
         Paa5LbwCDqNUEMRNW6sXdqJljgYZ7tH4rLPXZxuXmcImXFAvu8cVUWfjzIJnwDzYdr84
         m5/6V931MKFKBWQowfDUwqVYz1ykp9b8gQkt/g5Faqiq55NYJDzGKx6zMZHuTol3qEuM
         Z/Ag==
X-Forwarded-Encrypted: i=1; AL+hErG01ZFPi7Z45LQCT49xDGbkAumxvIVgO4TTNFqVB1bbb/09Pn7U5jLWp73D0dfDrll190tDAsVEcWXWk6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQWJbKu64jz3SsYIyTXC9EDFQyxCmU5P60xzC5WtMY6Yq9pypy
	+q/te/lhtUBVOSl5E7vIxym2pERGPBVrcdG4Vn6UwIUZQ1ojtsDHVWtN
X-Gm-Gg: AZFdTZfb0ubAR0GNH6qPjXMc6/myy2kb9VerPKLZ/DqzVXb4FBLAcqSYkQiXlrOHbMj
	bISfmIdRJiMcYsLTTSrK0ZZakBK91piVW+LhN93YPhRQtI4lqh5mDVrqd4Pk4nx2nq+MjgLUuKq
	9U7nVHx3FOkOVxRY24RYy49DkMZEDyBbZLs4c9B55gjr8tAvPli8z0yP+2AN2oqqnbT380qz1Iu
	JXXvz2genEabKXvOiW1g+C/LJThJ1eoThfcyfGEVyB9HpOMRYixmE+muYdOmshIGfZV00XV1mID
	MStnr6+lh8VhyN8kNpW+QQ/cNnx4BXrH7dEr0Cj93O0C/Hkhgmu6oGnrpaqJKdoLFIEbzmH3iYM
	0v7AvvPorFWCqjM87jo/ShNcs50ggmUL/1ZN7rF4J+vWZOEkutb/GAeUStZsT5K2fcLPfVB4dkP
	f7FE28EA41CxyoqeoaoTsp7L8Ukb7xNzGGNfc/l7S9RGGyJCJRnWbSFxqTJtmtry+/ILjnoBk7i
	O5RtDYpaPPeOLNmqcuoSIp2m9cn3K8ziKBV6wAKTo5dhrfrGicTQeGq9Lg1Q25mud9CNVqpq1ns
	F816R09jGQJ2TnMD+ggapaHr8+1rBwOWAbIMa5+a5dy3nEe3EqFcYUNCqv8CaX6L
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr397622335e9.26.1798624777263;
        Wed, 30 Dec 2026 01:59:37 -0800 (PST)
Received: from tiehlicka (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm502784865e9.4.2026.12.30.01.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:59:36 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: <linux-mm@kvack.org>,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Date: Wed, 30 Dec 2026 10:59:25 +0100
Message-ID: <20261230095927.237372-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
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

From: Michal Hocko <mhocko@suse.com>

Robert has noticed that their arm64 systems with many cpus cache
excessively and this is especially noticeable with smaller memcgs. This
causes a bigger discrepancies between memory.current and memory.stat as
well as cause early OOMs.

There is no specific reason to cache 64 pages. This turned out to work
quite well on typical 4kB page size systems. With 64kB pages this is 4MB
which is a lot even for systems with moderate number of CPUs.

Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
current 256kB size so there is no difference on 4kB page size systems.
Long term we likely want to make this more dynamic.

Cc: stable
Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 include/linux/memcontrol.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 932f24f38c86..82c971e5cabd 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -360,7 +360,7 @@ struct mem_cgroup {
  * TODO: maybe necessary to use big numbers in big irons or dynamic based of the
  * workload.
  */
-#define MEMCG_CHARGE_BATCH 64U
+#define MEMCG_CHARGE_BATCH (SZ_256K >> PAGE_SHIFT)
 
 extern struct mem_cgroup *root_mem_cgroup;
 
-- 
2.98.0

