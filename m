Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369539;
	b=AyuoiQax9gy4cJ176zdaV5M2Mf4ZjUoxrygu4m+46hkIcFJHqRNOY46mj5UJoobry29T
	 Nam4wMO+bK9Z+wpyvRtzRfzqnsXfLnUkIg2pqxj2pe8sxnBSRpXjJ7e5TmXmrXyy+41cR
	 IwMt1TbIOm2FxLLAbwonGF1oZ/7JdbR0qOQb2xfhgUOc2rDt/mK4SBznQG5oz+1HXTkrb
	 ffUN8mpC2icd3ixPX1mLG+sWbE36t25fg2eyFrk2PWh1PIq9V0GbRESSNRYLw7ae9hGtj
	 GJsGTlljKiBnSvjV+ADyKcw/iy4bHABOSCtdT/NH+C5rCnIj7IYX8k6QoWz+zv2RGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vSSXetiA/k3HTaDnGmvXSkfjQhvxU2DZfvx1goE13Do=;
	b=13bujqdVqF87OkIxSVBsKRlAHFy/MMRvsT7/8hLr5bgyYdwP9Y6DL8JN9u/uAZsd1V6s
	 mKmDL8Mi4pjGDLkY9YYkHYwbjugrWmSkx5iNZNu/9cyIqLxsYrW/lyWC6tnDBR9qTZ/nL
	 eER3b8m5DddKEkLuvqomCsz4kIGOknFsHxB6FOjoP27lCDXdVCw7V9gDMAizm7aFuyMci
	 kIXQ+YljrXBYh4E/cQPkDVwsLVxHGu0EwnG96O8htHkhUidXllDFAa+6zXWWbQcBo6IXT
	 JG6xkckCiQPB/IqFokGbeFijfpWVKhmV2zYiDjwFfJf8PxYS6sPPd96/aZSjbtgDRFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/S3yJZn";
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464DE606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464DE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/S3yJZn
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so4990835ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796369539; x=1796974339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vSSXetiA/k3HTaDnGmvXSkfjQhvxU2DZfvx1goE13Do=;
        b=O/S3yJZnVM2FUSrOnzPffnOPvTZsAigACsX/Y13M8tXocZSLX6qBjCGNrFCvH/LHnz
         +O2G/au8/wV+qa8EdDU3THV7HvxtZ469vJw2Z/tkWcmzQwojZLG5fUDfMMRtYwGTwDrD
         FzmR75amD7kQ3hg5Nsbmq9Ls6+LI1dmdDBm3RfhI+usauOx/QpSbb79jxzHiLK5Rvjgq
         ryM+fZ9HBPEBf44T+iwbrcR1GI9hBVHPT1p4IuyohuVOHrhtnsFVx8Xx+ClSxXdQ0uoY
         BfZbNKC+GN51u1/1OnRwTV0kB8OTLCbqkug2C1MEMQ0FYkiRjP8eliRAALjMbwtGsLhY
         R1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369539; x=1796974339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSSXetiA/k3HTaDnGmvXSkfjQhvxU2DZfvx1goE13Do=;
        b=l5A1lisycZvYASi97tGRYYj1wrwF6RmUqCEAPRpqqsRLhCJmGKbvsUp9Y2Hi240R+z
         7gdcsHNVlDwVD+zNZ9669XSFFkaXxwkBBG0LsVaePqYi8ypYbeTVqmA+2HmuhomqCKZX
         ZqI4v8+oMp5whB02PNrB74SispREk2CGEfHOlBc8xBINPZrs4gfYaG5q4TaH7fbpIaep
         C1xEKd1ykCg82JTdi5seMrXitDx42sJ+VaT3CrR0STabiD+A3H/IClnVDW1tcIwt+FKD
         HCVagkBwnhPeA4YKR8XwNyFCIR+q9qAc2R2cAtH7xeaglw/fju1Tou3kJmE5CvStZRjo
         jp6Q==
X-Forwarded-Encrypted: i=1; AL+hErEghxY8XxXtavZGyvpslRvv88+lY+XPY+n9T8qGWpYpyYmEbunwPvVarcImyixar59UM/pDVubxQ0JdoTk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2/tzdGf74DFOsE3J4rOSDnc/K0j3ayecblSRPEG8YbWAbgPih
	QLf7bP+KClirL5BKvJGdOo4+VvYdLOcTB2hEkePjegNLigXt1n+XfMKK
X-Gm-Gg: AZFdTZcYvzboYAwhRtvsLIjp6bcWaeOEDxtBVLLRhfKmrq+EDm6TXlocjWj4sKwX+yh
	tpgGB07n7Kl6vHGL7cyPga8nkKbBEBm9mR6IvGd1DjKYr9P+kQLFYgjmqLm6MgXv1huNQqbzvp2
	0WKZdyPbNZgdpwuDEJNBsGh6n5FIbt6vWS8RBDX6pBEkk6Jkgx3f5V4bGRn+F1uatoqFdowWWli
	egssQ0bne3aMci1IiieX/XHGwuA+aD105YwVbBXMWh34hXW03ossPZz4CIz9dhB3zCk3lLIDtaM
	4o422ghlEDNyN2NMlgvLAM9B7OwibtnC0p0dY4aB3YMMmB/GYUuiU5yVEGytfnvhQcTsA6j0TXG
	zaNECQibcQHr9URb2/p3oxi6qQN1td7RfKse4l2D9sysIg8VbKAr3NIpYsMZyfiYTIXAkDaxxOZ
	yCFrLxZHCZBPW/e6olKRQOYgZuyEFLAerQ85bTNW3ubBkWn4npvWVqccj0Cf9CH2x87m6pJiavE
	WmYQ1iOF7wIJtBrVACi74XN/NeGoW2IKUuYk7RfqsteM0yvWDbkInuN0mYQ/RLXk8QEQPz+MmHO
	0VYq8OyEmdhKnUDC45USTlHRr/S9jQDpOGAlW0y6GIoPkhjW3SC3czzL
X-Received: by 2002:a17:90b:4485:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b5e0653e51mr940107a91.23.1796369538506;
        Thu, 03 Dec 2026 23:32:18 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.212])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm2606200a91.0.2026.12.03.23.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:32:17 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Sean Christopherson <seanjc@google.com>,
	Kan Liang <kan.liang@linux.intel.com>,
	Mingwei Zhang <mizhang@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	wangqing <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Subtract accumulated guest time after guest exit
Date: Fri,  4 Dec 2026 15:32:06 +0800
Message-Id: <20261204073206.3395313-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: wangqing <wangqing7171@gmail.com>

After perf_put_guest_context(), is_guest_mediated_pmu_loaded() returns
false. As a result, __perf_event_time_ctx_now() does not subtract
accumulated guest time even when exclude_guest is set.

Fix this by subtracting accumulated guest time from the total context
time when exclude_guest is set.

Fixes: 4593b4b6e218 ("perf: Add a EVENT_GUEST flag")
Signed-off-by: wangqing <wangqing7171@gmail.com>
---
 kernel/events/core.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..0b5127b10786 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -887,6 +887,8 @@ static inline u64 __perf_event_time_ctx_now(struct perf_event *event,
 					    struct perf_time_ctx *times,
 					    u64 now)
 {
+	u64 time;
+
 	if (is_guest_mediated_pmu_loaded() && event->attr.exclude_guest) {
 		/*
 		 * (now + times[total].offset) - (now + times[guest].offset) :=
@@ -895,7 +897,11 @@ static inline u64 __perf_event_time_ctx_now(struct perf_event *event,
 		return READ_ONCE(times[T_TOTAL].offset) - READ_ONCE(times[T_GUEST].offset);
 	}
 
-	return now + READ_ONCE(times[T_TOTAL].offset);
+	time = now + READ_ONCE(times[T_TOTAL].offset);
+	if (event->attr.exclude_guest)
+		time -= READ_ONCE(times[T_GUEST].time);
+
+	return time;
 }
 
 #ifdef CONFIG_CGROUP_PERF
-- 
2.34.1

