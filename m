Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400417;
	b=ySJ5yRCPegNPGFH/bob8tHsKa4+O3uRyFaig95HKh7halofACCw+S16uAsNi29/kezJ6
	 eTXBwvcmHIBXulInbLwZl3T/g24LzuZ0fgreH5hZyZnxi2y8/WTHoqUKFVRBIgX+Nr+F+
	 NOpnkerircgEl1rBLWAN/a+LzVCKrHrP89CQl8Io2AGkmT1daKuXuBg3oHB/lydoZ8dD8
	 fxc7Qb0RoIBCK1zxOPMkFiusN5AL3+Y8pN2xVuXklJenbNzgcqS2xezw9PS0LY7WuxT3Y
	 /THjoQoyFDM31Tz4Wo3dEG0t7wEa0f6eFjKLP4SshX2dg4dyFJkdNlgfbw3VV1JqFtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YcppKMJHLzUl7HA/vx4GDZCpE318rgSJNRP5P9FjneU=;
	b=RoGwgbxnIbmJc+kOkmrWZCmNMwn1MbMqQV6PUgkqovM5l92qh67yyGgPVZBsUs/zkT5f
	 GE9Yu8Wc5vsq4IB0Mf1O/ihp0yqhD8K5exkSj586Ggu5l/AH4phlVeRLOP77QvCx7Q+iy
	 ykr2oxJylHCr/rdCVtMPD6zGIDtKdK6muFjnEEb6A9vjQYQSqGY67N9QxN0Fshh5nVSUB
	 6aHw1a1UyNjrdr4VW9iOSYU4joAOb05OpLCldgl0G19et0SXKfTRe+ttvWekWxNLJbDjr
	 eIuJC8uRXSk61v7mB+r3zo/IMlFkJF1nOgxYT88zECpvi9DTnAL2MrbSZDUVQtY5Cfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dPOqMUyI;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C7E606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dPOqMUyI
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cc89e86e4dso2165365b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400416; x=1798005216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcppKMJHLzUl7HA/vx4GDZCpE318rgSJNRP5P9FjneU=;
        b=dPOqMUyIaNy3oW8N/eB9TSDaQnfZdoYvFxOvEG593oYdfiEK8voLeXCy0jDypHzvIo
         J7XWPSzFPbhDxMSgLtfiujuwljVJquZ9rj3O5+EX1ZTY7CMnhPGddPScZHjd6W4iGOwz
         0erYBrgNpPXV2SpQgFi8aRjMUvrQIZDp6wLKUddyXJHJQzEQp/SeK+btdy/JaPO9kVr0
         BvuNxQdf+DXZzw5ixeoN3ArPS57D5c5bsLlLScA6gmILtlFqibzbyZ/kaDN03dcOXjC+
         alRoUjRLwMe2b/8x5Hfg4EQ+pgi2eNR2B9qSy79JyLeQcNzLFMPxI4BcdNcZ87i52Uq/
         P/gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400416; x=1798005216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcppKMJHLzUl7HA/vx4GDZCpE318rgSJNRP5P9FjneU=;
        b=KJ/zar5U7YZvWlCKrtzUMBqZZMJ0PaWgap1Oacg8JYKSwSRmlFGMP7hiSKJU70xYng
         qdxrhnhfO0yMNEWyurl2+lEEayyLq65e+iW0JsxTynVg6oy7aQJz8s+32tOim8fiD+lT
         iMzpfZ7Xd0kfR6BC9gREfs0hMO/LOJG1NxByo59orO8/jiBDDTSEXj03XvOd/03Qx/gF
         Kspp3YIcpYxhX5jm/YY6/Wvq/KqzBqBiTPXNIoGwB9nAx3ENaF/uHjDtG/Qe37OSnemY
         Gtkk47MoVdM4DfgOj0/PWJM2PJJcAuZs38EPZwmOrnWtDVIIPXcVuQyIH5satjA60lnn
         7/sg==
X-Forwarded-Encrypted: i=1; AL+hErFN3vCI9BlLUSudVXqsPMDdLW1m/lnnM0yTe97Eke8jkmVVEnRadqIfPnc4HEjuPP9R0oqNirVXflxYWGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhFGBXK3W+blrR/SNhGfU4c0vijHn+8kTanv69thoAK60NtWlv
	Emf9SRtCuZwszH8FgkQXlN3mBsdJuymGKpWIbbUBxnrVpBH65ha1gczeVEyXDIpH0IcOTuYIjNV
	15YhOOvsK6w==
X-Received: from oapr4-n1.prod.google.com ([2002:a05:6871:eb84:10b0:4bc:4be0:8187])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1992:b0:4b2:8d7b:41b8
 with SMTP id 5614622812f47-581f1ddc7c4mr1896420b6e.18.1797400416165; Tue, 15
 Dec 2026 21:53:36 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:56 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-8-irogers@google.com>
Subject: [PATCH v14 07/24] perf thread: Keep addr_location alive across
 dso__data_read_offset() in thread__memcpy()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

thread__memcpy() called addr_location__exit(&al) before
dso__data_read_offset(dso, machine, offset, buf, len). Dropping the
al.map reference releases the caller's reference on dso, so a concurrent
unmap and DSO eviction or deletion can free dso while
dso__data_read_offset() is still accessing it.

Keep al alive across dso__data_read_offset() and call
addr_location__exit(&al) after the read completes.

Fixes: 0dd5041c9a0e ("perf addr_location: Add init/exit/copy functions")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/thread.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/thread.c b/tools/perf/util/thread.c
index 8fa5fac9a8e7..4e85f6b599e7 100644
--- a/tools/perf/util/thread.c
+++ b/tools/perf/util/thread.c
@@ -673,6 +673,7 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 	struct addr_location al;
 	struct dso *dso;
 	long offset;
+	int ret;
 
 	if (machine__kernel_ip(machine, ip))
 		cpumode = PERF_RECORD_MISC_KERNEL;
@@ -694,9 +695,10 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 	if (is64bit)
 		*is64bit = dso__is_64_bit(dso);
 
+	ret = dso__data_read_offset(dso, machine, offset, buf, len);
 	addr_location__exit(&al);
 
-	return dso__data_read_offset(dso, machine, offset, buf, len);
+	return ret;
 }
 
 void thread__free_stitch_list(struct thread *thread)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

