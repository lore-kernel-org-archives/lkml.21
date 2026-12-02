Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205303;
	b=4FB4vHX/kPkRtmHMHefBKfpLvoIwxJE1jwqUjZg2jqg6z/ZWguzX+jQgf7lw8TMNGoTh
	 mulZHfhXQ9DEDKZ5ClXd/lydSytadGCVuyse2MQsmmOI83jAuriQ3HhvtvekHZffPc4su
	 vqd7bOaeZdelg+gJ1EtYU6ymfzglneZ4FUq39Rp/g7evpqt1dRkYiJg5KJCgPAZv0UOp4
	 f5cf9NMJnJMNT1NUB4eLZc2WRS4h6GcRn3xnSKcwgVg16t9ie05WJvbwsiTHn6JI8cyl4
	 vUntMnJcskZ8XD49M5Gux72GCO/TeWcH+skQXlVIHlBm+WxiS8GI2vU0aYnKdb2DG1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205303;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eIlMLH9shQgSedmW9l/2mS80Zarlcjk8IjNVFBTB3n0=;
	b=IJj+prQNWAKyHO6FeKhBKSxILXkdko3IBkyRqxCPVLSqcW9AgsC2YT91+gFikbgDVTXx
	 K88u/Iz3R5Ncu4jWSMYwFe2Ugil+2xuvxIOQApOH6fu0vlugbAM5CJa4/ZJL9QX2zEfnw
	 Cmr9obQR5qk5El88UTsLGGYWoMPAYTYbUNf5b0JoHYXshluc/bQ4NchJKPwcS7VSzvugz
	 xUE2nw5zMjWtIcyvqI0bPnf5T+6ygwQxyuQ2MdNotTUJMp2IAXd9OqxywDXY8w29ikJ/d
	 lc4UgPe3sdX/nhrD73N6BgzzQGHACvgsfLLp3e5Ml5VT8veOtnMrgFbkBtGOtYcDbMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D693606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D693606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb61185057so80890205e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:55:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205302; x=1796810102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eIlMLH9shQgSedmW9l/2mS80Zarlcjk8IjNVFBTB3n0=;
        b=oRaIjZTV5F1L5v7W4PG58052HAU0uXQPRNRCCdPK44s6uQiQAV3eQ3rZrsUGGEMtrN
         Xc2VleFgpAnWZyK9sFRnjc2c1pO1UvRI4gVO3j/2e+t0ofjNEUtIt+1//eh5umDbABDW
         OuRYHvDdHONqI9KFtyY7MKFI08PeJb4UDtGh6T14i8tmD+Kf0H6r0St8EmwshKbLexqr
         1yTPdoaccyB2jUS3yH7PDoBwe1jNTwhtt8T0zTeD2RwHZc0H4B/BXMUPzediaqCRIEBG
         aFyW1nWfYAsWapjwiaCE0nAennGoQikU4tIxYMLS7Fa9KROhYgPyIJhXeFMNi9js1HUp
         vSmg==
X-Forwarded-Encrypted: i=1; AL+hErGnAb8XftXjXKs7X1uqhuQhv9ELiqjdwS5PZiVjXWU8Gmgpq76CxfNd8SI3esfVxVuqgXsPCtBhtctds88=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aiDNnNJtVLCEgBzsFxmz0bMI5QsOlaAeDZ7yBaqnyq7oKm3Os
	Af1thaRVIwgAPDU8ep4DSGf4LwqUdaNAbeh0zuaspgmmQTUFxE+VzxPc
X-Gm-Gg: AZFdTZe+Zy3x/AM//GGW9gYLF+GfJqawdECrr46CfTyRhfZjcVpmCTopSG1+WRBpkWW
	OArrB1VbZJAn/tBQKBUEY2Fa1TMoLtKecCCGG6YNTp9CIn2LAs+5LqjCv8llM+OMUc+awm3ulYI
	ytJwzinqa+8/1SARPbTdgNFJeHGiKiK9fsKaZ5de86Lixvz7WW9hUFC4e6r0WtkCyFnh20mTKUB
	S9DIW01MLVBTtL7Lrt97ywmafTjsz8ohcFQWx5/YcI9aL4rwJ8wWnmkEah4vwg0Gr7yg6bkXuc7
	MazppDIswD/pDePFZ8fOD3LATOhVMb1arpRZhLo4yfms5gSMljpdve9rCnHTHGS0PV7J32iDNFp
	a0e14I91dPA0hQqKD9NIHuxPWXkEu+KeMAH9IfpUIXZu2oOAA2gew3YjSgaRFDaJwng/M5kQANX
	rNtXP/g0kAvLD7tJ6JY39vCbsiIGb+bwbTpayngdHuGT9A6aat2VZXUZvzlsRdC78e2FdE+ibLM
	qYENYxG6GXLzoqleR2QjsMT5SWZ1zmbQmy6iRx04Yddwcd8x+U4mzoqSZe5aUsg8gPFvFV0D1tR
	CR5KDDGvZ10XHRe0iLkJoGx1wZZQx7p4O7uAxdSY
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr905264965e9.31.1796205301666;
        Wed, 02 Dec 2026 01:55:01 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:55:01 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>
Subject: [PATCH 08/10] mm, oom: wait for rcu_call callbacks before retrying reclaim
Date: Wed,  2 Dec 2026 10:54:01 +0100
Message-ID: <20261202095450.296675-9-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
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

Memory reclaim can miss quite a lot of pages freed through call_rcu
because it itself doen't trigger RCU grace period. cond_resched() is not
sufficient for that. Call rcu_barrier to wait for those callbacks to
execute before retrying the reclaim loop again.

Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/page_alloc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 6624293e4d78..399a7682b2c9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4701,6 +4701,9 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned order,
 		schedule_timeout_uninterruptible(1);
 	else
 		cond_resched();
+
+	/* Wait for any potential call_rcu memory freers */
+	rcu_barrier();
 out:
 	/* Before OOM, exhaust highatomic_reserve */
 	if (!ret)
-- 
2.56.1

