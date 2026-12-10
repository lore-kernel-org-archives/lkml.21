Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926285;
	b=MrJcouHONill5yICySVLK7dwqbg/Ah3nH/9mIvqSzySpl07WflbNo7UYmePQnUyU9wDP
	 O56+qQ7pVdjVFtl76oSsW8hvdpKGoHjQAHxZZwwkdBnfTDa3F7h+ftFOaNpCbxVDiH4B8
	 RWGMkQmde/vJzYN50zWoxlok5QXObskVtqPrzd3MVAq2hrGdRd264r9zOtBDfoQ3+XAse
	 66T9W9iWmxhv58JAjCPZ3bmyN1XBUrkkjKXp3YHtyLcG0zosX+gZU5CmGAgLerGC/9ESN
	 5BOiWqWQO5lxVFHbcWENTcsc+mt105MagOm8gJt5N3KN0LZ0WQZsX7ZBHgeF/IwqcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=go9IGQaVn2iM4xtQhSnkf265RMiB2hV5VeiEiey9pfs=;
	b=DuulZjGvZv3/WLrVpMKa4kzaPodVMOcNBsIYU6AoBvECyoUE6dPKqEXuvL4JsN80S8pb
	 8Ud9vanXoN7jm20lHp/DZv9ddsfjyHFRMyxp5KLUXRV/9LvF07P6eBKNAOvm4/aJyx8jH
	 xz8vC08KTyYaxDJUCcSFjHULd7/J1Z+zwVnM1+MEPdcbPsUgB5LvH+lMEAU77jNxu+r1O
	 zEMJuR3274BqA6Nj+Q/xE1Gk+khc3SQkZd3R5d7JW2sy5+wPjYg+cmxo5sPhqCbj0C+ja
	 Ki3nBZ5p/kZwSchV2AW/xPQTM0TGikOVLJMXtCPopBZ6HCvuGCbMm8YFmLEHgFEjofg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gx83LPuD;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E794E606A6A9
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E794E606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gx83LPuD
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc1194a728so750205e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796926278; x=1797531078; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go9IGQaVn2iM4xtQhSnkf265RMiB2hV5VeiEiey9pfs=;
        b=Gx83LPuDuiqhXac2dLM/F+cI3yIBe6MSbJo6lzk0uGBmvTAYFT/xL7wwXn0JFrQwRH
         wrmojSY1Ryeae8tSukqoR8daPag0dZLo9UfB6Cek0UUoZKSStS6ZmKXpeYvLl6w3n1tr
         Qn6znNjSnErK58Uljv8cAvdcB+E1y5lZMiTteIeQ2a3fSBFBLDGV97QbmgknTLUs9/sJ
         xGrRXd23LkjlE3dAvnnoVSOQm4ikJfX9OBjURHM2qJyum/iAHt8VSwk8umhz+bKOHt4b
         B7L9JhO8GK5Yscom9wU0pKBtNkk7N+K290fiT3YVfPYCH4dlqLK+I17MlLelVq4GC3KO
         24Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926278; x=1797531078;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go9IGQaVn2iM4xtQhSnkf265RMiB2hV5VeiEiey9pfs=;
        b=oh49zKsWP3Kost6KPjVBSjgGdPgHCPzCNjCeCJ/v8KxLkkiaRTcWKbZtcx0k8ZAIQ0
         C7UHu7ySC7hWxktmDM3eoXpKy6isAovEtmx72uUOSB8R5abNhx77ZXs8KB54P5xZe+j1
         7wvvQfUurrypRE88SxqD9yu/8eBHubKvqEyFej97L/D9qXS1GOm5p275Jkvn4d9FTE5d
         VSqUAM3i8p6whdtCrgEl3PU5sjs2kfT3Qb6q2xPB31pPFFdQR1quHT9B8VdwIfudD/hJ
         dnH28Yex0i4CqobkfzKW8N3xSS26js9wGq5F93z7HAIiL9ERibhn4ADtd/KNgUuBz9zW
         kcog==
X-Forwarded-Encrypted: i=1; AL+hErHF2gtnfwDLKAeLcOS2SMw33YvXqQH9vO+5OHYyMZmvvFTlXgVL0kqiGbiO0By4sZkzeKSXKK8leXdqjfc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9d5CwjEtzJKqGBiol6/u/PZBiasofuXjcXClTsBhur+SUxnYQ5
	xeMfywg2JXpp6eTFGg8ABeX2br+e7ypvoVzeUWMOGdpzywqdihOnmGRp+H6EHNUZJ6Hijx4hNai
	3yi2ys1WtrxJ7LSZ5DovLnw==
X-Received: from wmsm10.prod.google.com ([2002:a05:600c:3b0a:b0:4a1:fd11:6e58])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:350c:b0:4bc:2534:2e09 with SMTP id 5b1f17b1804b1-4bc27a2e38bmr2359385e9.19.1796926278156;
 Thu, 10 Dec 2026 10:11:18 -0800 (PST)
Date: Thu, 10 Dec 2026 18:05:40 +0000
In-Reply-To: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210180542.276431-3-vdonnefort@google.com>
Subject: [PATCH v3 2/4] tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>, 
	kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"

TRACE_MAKE_SYSTEM_STR() defines TRACE_SYSTEM_STRING[] whenever
<trace/define_trace.h> includes <trace/trace_events.h>, but only
DECLARE_EVENT_CLASS(), TRACE_DEFINE_ENUM(), and TRACE_DEFINE_SIZEOF()
reference it. Headers with only DECLARE_TRACE() leave it unreferenced
and trigger "defined but not used". Mark TRACE_SYSTEM_STRING[]
__maybe_unused.

Fixes: acd388fd3af3 ("tracing: Give system name a pointer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209140231.8CZpEHiw-lkp@intel.com/
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 include/trace/stages/init.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/trace/stages/init.h b/include/trace/stages/init.h
index 000bcfc8dd2e..13176d7c1954 100644
--- a/include/trace/stages/init.h
+++ b/include/trace/stages/init.h
@@ -4,8 +4,8 @@
 
 #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
 
-#define TRACE_MAKE_SYSTEM_STR()				\
-	static const char TRACE_SYSTEM_STRING[] =	\
+#define TRACE_MAKE_SYSTEM_STR()					\
+	static const char __maybe_unused TRACE_SYSTEM_STRING[] = \
 		__stringify(TRACE_SYSTEM)
 
 TRACE_MAKE_SYSTEM_STR();
-- 
2.56.1.987.g2ec0ab4260-goog

