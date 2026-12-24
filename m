Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122518;
	b=eu8mGr4MAFcxZnJESZbmRK/34dt2IMuwemRhLegSGZuqRqElvt9EeIPqWLlfa4E0h4UJ
	 oMRx8UtzNnHm+ua27L7BtIjWEd7oJ3EiwMg5edNDgc+EnBwtoeyP4zrrweJr/ioygQp8Z
	 rAx/XSyC3YjueQXVyMZnP1UNP05YrLqO5/QgpdQrK1KpU6x8lqfNtTIAL9THKpctCI27Y
	 hA6qH7JaFHcCupkZaJCyIhDZw9C6VePWmmqxPaltGNb5GCa4t4R8+P3X5yWJgo1ifP4GU
	 e/6/7GV/2HoyLBcVvnhq3OVWI/Ovug2gWAawBDHV+xpnGQ9Wb2j94024atnt4O8fmTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ogarR01+KGTKal4+P1e85zYqkrbZ5rm2aOxIUVMHtoI=;
	b=NtuEXOAX4mFOiQz+yOccnAnGqqpmmvIoEvx2eLONvIYtqT9322YDm3G0MmD4Too0pPf+
	 kkeeoHSaxnP5ffUdZdZaT78B2n46frLo9hXu1AB/VCOOHEzOTLUqpC8gNLGmzWJTNDvRG
	 UgvH7qLjDcWNZEva5nZLEEe9Ae6prIsHhuUDOQUo3yvfVUnMtoCUEWUcF/BgO2CiNUlBO
	 Mvg5orgQ9a1HNAqEDbqR/zX0GPGtjyqxUQ5ritkJbrhtT/7OO97AVo+zk3k6bMEv6PmlQ
	 l2T0rU9+Qmw7HgK58a950INQot8vDnmAp4g15Zcp8r56A0mU02gnGsYoQdPQpBIohcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1BYS3Cp;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E31F1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E31F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1BYS3Cp
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so20309295e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122516; x=1798727316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ogarR01+KGTKal4+P1e85zYqkrbZ5rm2aOxIUVMHtoI=;
        b=v1BYS3CpY7s1XM+a0wZ+OYVfK00DdYWXxALJoT4vvSCPjwQStJs0dMAETPRqdbnE64
         wwCx9ynObjy9Q22sgcCzanRkms5+vq2wzuos8JDBSDc60F5lp+l2akPrEC9P/9kIh80m
         e6SBoH2Dhzl8SQ4ziSAXlFNCtoGljOWApPNpwUFjf3MlResRQfftyHmuzmTXW9HUJpot
         6/jQpq6B1vUOddrtjNpOl8UXwhAWcH9WjvAfLzsCqSyuq8dEkFoNNnw2PskokGIEBylj
         CxJDusBGpea17PVKW7fh7ZDIbyGzzB+TznHuq8wwPr38xClXmxKAWDsdIYeKT7uKx24m
         zfmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122516; x=1798727316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ogarR01+KGTKal4+P1e85zYqkrbZ5rm2aOxIUVMHtoI=;
        b=IONyRRtirGKYuMi9Z//gOjwiZNbVFkUXoD4CgdWMaIPDEBZNNIn/zcAx1QS9vLsX5s
         OXlbpbuCePcGgm3fkvIg8r77O+1uixY6YdHHdBIqynNX9Fm3D4zlsPi1PfW2Ips59Xz4
         OHN8jP6wrz8t/w3uQUfZYx5U5bK+MeJITxYn15gSYYkhRYA0i/k/fC5jAyKWb5BZkhXk
         6Si50fMBWWtoK/9smdPk18eEH/AueFsTeBbR/8QRTXE3xu86aY4p6PhdSiQxljFe+4x5
         Xuu2HvCqbQBmhcfkPVLOfpy9yiOnEgxXxOAeoYyieT8wmvYCtqQPhl0O2UGLeJAa8mBu
         g5ng==
X-Forwarded-Encrypted: i=1; AL+hErFu09uUBCrZ28k9HBFN0sDCt2riT7gznsy5c5YszrNpAgNcLUGmhku3ONNaNXwTgskFn1no8LH7FoeTNAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5eng3dkr4E+gjuUw+7kovfTCx9JXl5b3uHBaybzbWgWCybA/O
	W1Qwba1TSdEKMfLXjUbEFVlY7kiFdedlKFPo8eVnKUwkZydu3sRMlPU=
X-Gm-Gg: AZFdTZfLsDvx+f86z/hSehzypf3Qmvq/iHsDRkOfXolrD7BKNX5e3tSx9dlpZQYj6kr
	o4IOy5CsCeoMsPRswy1ehaj864L6AH8IodSov5J2HHe1VR8QYEJmnyonGYCs4LTg/M2c+iFmzpr
	PQsIdiv9FZA4AQX1TwTgIz89b/jLVF4ma6+f5puIy0RhlcEkgJ4ZZCLG3UFFfYEor5luTi0L9Lb
	M6qWqlx4uX5TED6i/8FAWfnm1YmjlW8tzV80Fg7Bmbr9zyeqhO/62KgSz2E2trSQDRLoVZ2H0EA
	yIkj7BmCHJCnQVwkus58g/qY2DpaMs2O44O67OrF5cNp/OaKB2hQaTRB/LozI1ZDmNcFuNQ3U3g
	AX3zVTa7YVy5aGSTi3DlnH8Y3OKgi7+ufRE95XApPnakpR+jTx1ftaaSuGEES4j02kxAgRO6nkr
	dNYNOcaamRt8/b9Tt/25Z1wI2iV7g8XyylC6LsVYRI3abofaEfYSPnu3b8AXrBzZPqyeGz3MYQ9
	phVBCJKoEp5pr4f5omkNhCbsvBAyEFaDMjwTFMLLTS243XvyPJWw/raXoYGkuMYTkt5CJdrorcB
	B/SRrUdI0QA3rboMJ9Wx5WmFAOxRP+Xh3HJ/
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr137255755e9.9.1798122516188;
        Thu, 24 Dec 2026 06:28:36 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6314309f8f.2.2026.12.24.06.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:35 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH 0/2] perf: Fix ctx->task use-after-free in two callers of task_function_call()
Date: Thu, 24 Dec 2026 14:28:25 +0000
Message-ID: <20261224142827.762700-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

Commit 6f85bca6e8f03 ("perf: Fix use-after-free read of ctx->task in
event_function_call()") fixed the stale ctx->task dereference in
event_function_call() but did not touch two other callers of
task_function_call() that have the same pattern: loading ctx->task
without a reference and passing it to task_function_call(), which reads
task_cpu() in a retry loop.

perf_event_context_sched_out() can swap ctx->task to another task
without taking ctx::mutex when both contexts are clones.  The original
task can then exit and be freed while the pointer is still in use.

Patch 1 fixes perf_install_in_context(), which is reachable from
unprivileged perf_event_open() with PERF_TYPE_SOFTWARE events.

Patch 2 fixes perf_event_addr_filters_apply(), which is reachable
when a PMU provides address range filters (Intel PT, ARM CoreSight).

Tristan Madani (2):
  perf: Fix use-after-free of ctx->task in perf_install_in_context()
  perf: Fix use-after-free of ctx->task in
    perf_event_addr_filters_apply()

 kernel/events/core.c | 47 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 10 deletions(-)

-- 
2.47.3

