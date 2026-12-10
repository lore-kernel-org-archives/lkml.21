Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945751;
	b=0nAoAMGOZShTC9YmZElQ9jhfU2CpvBcWIJ21AsRchrpZ9hb+zaXg6L9h7Y7ir0dsbDp6
	 M0lakBwaEnQobfNg+gsO4dgIdjuBgMv4nEruPqBw56R0GOpbkFbRpcr80dQdahKqwu+jz
	 sqHUCdvXOd3mCjtSu4FuThZk7reRgFJuf/HvZ+D96+CKW3258glqZV9X+dXY3ZDmmejgH
	 QJa1ozgVnJhNeDMivLolNtBKR+AxYbLhurTDPFIYlY2Gq4V+eZbG/1NzlZme7T/FXr6EH
	 y12fii9LI9Aj0j3b5DeQZJJqvZa5vbPNfNiKDXwNv+m2+3Ds9nFzwXQe5JjH1BJvXyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dqCx8hXePXP5sZFikKUpUR6+SHGXu6wXp9tO581eMwQ=;
	b=1Ahn/Rbz8e2/sRkXMXs83HLeyXO4xP58vya75sD3Tb0ajgnO9xYIEF63P2GwoERKz/Zg
	 YBMm9qqAcZd7pnpTjHU+8cprUf2uVLrDpw23tWeLLqSNr06aXHE6KV+E+5gyr+lMwQ0eI
	 eFqy570wjC2TkTmie8Vx8xuPB9Na3V7tRdfuUVoEL9HMuY/jJ++Ed+yeEGwFDpRcWw4R8
	 5C6jceTqrGyMqos5Q6EkZc2vLJRbptJpyhmmauTDA5oRSh0XkiFPn/Qp/9EfE0ZGHgNR7
	 /vS2226j8rISJnI2hMrhXSoo3ysTf5kQ4Jx2eGB1EqWJJTnZVKmept7i0DsoJMOsMDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWbZpjkx;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8323606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8323606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWbZpjkx
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so38481eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796945750; x=1797550550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqCx8hXePXP5sZFikKUpUR6+SHGXu6wXp9tO581eMwQ=;
        b=SWbZpjkxbu/bdaEeKQwYs0YMSMRho8zC58KN5IPZjmAIFKGKPYtRtX8T9S0aYG8pZN
         bdycMgr7LXu6udaNXkI4IGmi6d4IiC8dwEmtN4qa907eF6x37BMoYp7gJk+RvmyBcIt5
         xgrDGD08CxG88OBPlbdsS8+TpgnBjrJZ4BWis4vS246AObIcORdx6XN05LGlOpgmFyN2
         ZuEqLQq/ZPiCHWmlCcI5cP/zgRF8j5Q5BQaPGs0HgKApy/sAufiPs6eMhLc90Kqa3LWU
         7ahq3TdE1RqDSbzEG1PKbftoOY88daRW1iejrcYjMBSD6x5NzgFdfa7NAMNYlaPg+epK
         W72A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945750; x=1797550550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqCx8hXePXP5sZFikKUpUR6+SHGXu6wXp9tO581eMwQ=;
        b=M66d5BDGhSCQlGz/mXH2YwDzIPZJHSmhAhgKkqsbzhl7CRV+jx8G+bOgjDwtHlnkxx
         me+6nr7NGWgRwu7HCp1iS6eNM3m3y4gae1ZCqBrNCvpQTc9GVMka2c0T54hxp01UOtvD
         t+K6rgqcfo1CcWXP8Z3qNv2i4Mrq4CZWTjjrFvatkQRpRwl92KHw8aaNGjEqv3Dz83zo
         TaEuKZDvTFFrk7kHG901P9RIBJQS4aDj8Zrs+gqgd/Fg8mxzD8ZGWA2loGmd/HjNxLwR
         T5f3gqz1ckhnqDbxQf32V5hb8kUq1jvrUYexR38x/qpxsJnpykqJnyItbNd3qGaGIYIS
         LJwA==
X-Forwarded-Encrypted: i=1; AL+hErGPYgxV8icKqN9ld50jUA4k6mzrjaQVHkml07y6F1Dmuan2CC6tbiK3JeMMG+XVFJN9nfhhdOuh/dcUMFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR9C0JMtJu3K+UXQ4wlTT+JBSUCGGNELAt4yws6AVpM5/IGsbP
	TZsP2PdLWC7oP9qb3D1me9cqJ6v5trMKFVdMr1s01JMH2NSn5g4kw8V1
X-Gm-Gg: AZFdTZfB0hcoI+JjHOglPY6ZNvD96BBdkLhVOxP/LdjCe4vBvqYFPuzq8xcXlYSaCvD
	E5hIMkmeW6FR0F3mFbt2tVKi+3BaXNbkNaEJnUXfMhD7V0WVM50l0rqYccYNOJ1PfRGBOJ6PgOO
	78LJ8IbgmVyMxajkvE5QbJkmhiBKeaOMErkWQZdzxWLNCNHRWJVwFbdWUrvLC1nJHWfJG84rK5o
	6pcKNyOUCFPCZjH18eGmI0zMOjD44zKuBPR+EXYqmKDrisqdRAC4iZJY47UKntRp4ZxaqzSHJQJ
	2R8c0HtreUV3k0q2AtDMiFvpGjo8aZ+WYo0wHp74bBrAkc4T3+h8jAwXaTADxgdSwJZ/tEKqcVK
	Zmv8j/svQTFOriIMwfIHwktkEGVDeMgmi6UILundnW+j0ICAJ+l8NdEbGX1N6ZSm1bWdsA/UbE/
	bzOFiOHSVdTa5b+p82rrOq91ud9DR4Ux5QdzhOtlqnPLwOIK0T24/TVqCckL9xEpo7XCWp5Mf5b
	Mh6GPkbhxTCCTOfcHzeAf1YIYyKKXVUFz95bm7IKrPtMjGc/30rkPNeafSCUIUKZzvMIEI0raTr
	zQS77yYzaXcPSZVmEF+4odQzjfkSFtGEMvo/f0rsLX2NgrGt8F/W15aOIrIvsJGM3ru4hXJhxD1
	aOeoYoa1nZZAiUxb38NZeY2VyQKEYy4/C7nO68boXVnFvCKitBazMxmWcqMqO7g==
X-Received: by 2002:a05:7301:380c:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389e3684389mr738178eec.33.1796945749764;
        Thu, 10 Dec 2026 15:35:49 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e471c692sm955180eec.28.2026.12.10.15.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:35:49 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>,
	Alexey Dobriyan <adobriyan@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>,
	Chen Linxuan <me@black-desk.cn>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH 1/2] proc: restrict access to /proc/<pid>/timers
Date: Thu, 10 Dec 2026 23:35:37 +0000
Message-ID: <20261210233538.29552-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210233538.29552-1-dennylin0707@gmail.com>
References: <20261210233538.29552-1-dennylin0707@gmail.com>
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

/proc/<pid>/timers is mode 0444. For each POSIX timer of the task it
prints the sigev_value as a raw pointer.

glibc passes a pointer to a struct it allocated with malloc() as the
sigev_value of a SIGEV_THREAD timer. So any user can read heap addresses
of tasks that belong to other users. The heap is also shown in
/proc/<pid>/maps, but that file can only be read after a ptrace access
check.

Commit ba3edf1f770e ("proc: show si_ptr in /proc/<pid>/timers without
hashing") already asked whether the file should be readable by
everybody.

Make it readable by the owner of the task only.

Fixes: 57b8015e07a7 ("posix-timers: Show sigevent info in proc file")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/proc/base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index dc3c58478116..91cf64730b15 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -3555,7 +3555,7 @@ static const struct pid_entry tgid_base_stuff[] = {
 	REG("setgroups",  S_IRUGO|S_IWUSR, proc_setgroups_operations),
 #endif
 #if defined(CONFIG_CHECKPOINT_RESTORE) && defined(CONFIG_POSIX_TIMERS)
-	REG("timers",	  S_IRUGO, proc_timers_operations),
+	REG("timers",	  S_IRUSR, proc_timers_operations),
 #endif
 	REG("timerslack_ns", S_IRUGO|S_IWUGO, proc_pid_set_timerslack_ns_operations),
 #ifdef CONFIG_LIVEPATCH
-- 
2.43.0

