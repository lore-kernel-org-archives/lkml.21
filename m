Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802899;
	b=pwtDgQ+LFgUmkZDIFnloWkMUdbkdIFa2FDXpEkhVLHwj47n1m6SC2YfBOOpPgyW8BQaI
	 lrEMG3Ov48GSyDeLPRmy9LtedZjXhaXx4AU9epmnuh3uwe+jgy3el5LckzE/owetQ0vKH
	 VFrELWe3z0fpWIqAZ8ynb7Lvv3NBdSXVsT15c0rRilBUWyWW6Zcxmh05TOvhNRSqKedQ4
	 +G8MZA16m0stBpAlLmsue7S7QGki38OKtid4Lfvi9hY0SGJXT2OCASp6/tn5MY4fhbgiw
	 ybkg4MxMc2NC9TcEgc1fmF9xrrwO/J7Bysh+kGCDazBk2A5U2jLSW7X2XS3F4Fh+IGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AZg/BIlyUyRDQJMZB+yaZrXH4HLWdzCnllHwYCPkosc=;
	b=gYPnFcz28q7oHhQ1QYG7j8OnkE6hUoRGte/V65qgOlHiukVlE1dXPZ/sl0RtZZ5sNISe
	 4YvXXWw99dI5UJUrvuBZxVDSZ/1pHgy2FU4QYxksWrsaBqHWhPtWgvgR2PshfkwLgCYRy
	 pH703USp/WBXjBEjH9Zg3RF2W45/TE4WXIiLn+NA2eLazTkL6MA9tuYLP3gl3+P2BNE43
	 95Th7Ns9nDY7RiJa2PEQladTtuMvJtd+jj2IopYL+u670gcuSlIi68C2prt8VamDA4TUO
	 GZwqAjfEEr6+ti775S1w+Ldt3Rp0mjczRpChRcWW1BvJfi9hqSLqqZU95z6rrlrxYCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXbW7AcC;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA40606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA40606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXbW7AcC
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso2090025ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802898; x=1797407698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AZg/BIlyUyRDQJMZB+yaZrXH4HLWdzCnllHwYCPkosc=;
        b=MXbW7AcCvos9JsjY4PmLNjGsOwgLQAgtx5xcyW7NBSDjfdTF8LEADkcHwkbIfPlcyZ
         FuQn11MvwkRg+6W+5jYwzQ8Y1/6yr6WcmT+2usd8zxGarcyvXVsIyl1gpStsq7B73Sby
         5lRXICTIxX7EBI/3Z/yuqmoJIKKwov4df0PkS9T0LZK4ytcfgP+xy0jalGeMBXE4D4N3
         KwbIEixaOc9YECGAFmV8Qi/MGwAa7sq4kVSaAy1/JXAoau6MBD78++vr3hnAJiItrZ/O
         H93wWwOAp3hdvA1AUPbwUm7tXwmbg8QTMX23lVPI2fkQNXO5d1j22+EnKId+RBwV5Hmk
         vCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802898; x=1797407698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZg/BIlyUyRDQJMZB+yaZrXH4HLWdzCnllHwYCPkosc=;
        b=ldG4Xv2JLZ+7kPkiMbASdjd1TQsCfFBRGMCOH742Oyhbd7OJI8cQxDJxZYGBjDqNCy
         P/jUeg3nz05N8kL47shdIEySCpDmqIhsF3AJl8XWBdusKgtnHFw7jREQlPyyGP8LnG72
         YBuv+3RuycMrTaiJG6PHeVStKGuPHjnOt0oHRumhoFwe6ZdQLIdSGB2TOJWZ+2GPV1qM
         veaC9YLG9RZ6zzHFse/UokMmLYbG9zV5i9w7sjmSIF2QVxV+AL1NhXqScm4Bvc7wTIXv
         8KuTvFFskoslX+4e93N0jAC9hcz/bac652zuqkUitMAmZClqOR4NNwEopmIY+B9/k5PP
         04zA==
X-Forwarded-Encrypted: i=1; AL+hErENFugidoARwJ3PBmJny2FRbvgPr5t8Zfdgse0tTnOYZzaNriZbyGInDXuaRbb4X6IUHmJlunu7ZM2NRWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE8ehRsb4UzZ5HsklU5ZHXdYJZue839r7sh4nPdhkNypVwHLyX
	ihtuAPVnefnIvr5tHrdxDr5o5ukuSMYaqhMWLetoa//B9TPzS4Ep9Wr6
X-Gm-Gg: AZFdTZedIi9BxyWjh1LxgVkQQ74JaJpexo+1yPVhB0fEyuXxIRv5fxLKONUD72BHM0H
	GuuPGYPGUhb35wYlAzaIM24hYxndxqXji5KyXAvo660i3oEcg9pwr/BW0CuWPi/Wyiaux5vLVYt
	S8HySlAsnKsi5JvZQfNfy14NF2WKPN6kPmxwMZ/U3eS/TkEpgIWhtZXM+ZbACStrpsBHd8GnQ2N
	fZe7SwN5aBdiitGUHqJNISo00RaSypWn5AIXDQ4RYug+saBayR9KBmqc2evJz2/QBbRC1WEbO7g
	RS2Oy8A+VdSKHtNPCF7xH5Sad049KzqVKGmYJzDwFAECzl7+BDPqBfNSOvmQszLxnt2Ip37ymT9
	o8M4V6ZBgX6cImwjnF0U9sQbs91Lo3Bnfqzt9vZ2Gtw2rJ44G0Ae2Bl89DvKokU8ctdy5fMwGfv
	8+Opv8O11FqwAM8r+s34BpGo6isRDYQOO4W7u/A6YYBcp2/9DSdwCvMqItRybmZdw8mgT3x6bzO
	0stzUp9wi7L+x7Xs1SWvxIY2brsYMFiPNGYQnFIxDhfPnN306ZNQyeRKq41aELSIRVq7V1xsnsS
	kZMDA5ErEWCOFC5iSvcTAxu/CyYO3ptu8tT7t6GwfawCEDCuhbU7+ZvH
X-Received: by 2002:a17:90b:384c:b0:3b5:7782:10fe with SMTP id 98e67ed59e1d1-3b86f7471e7mr2359507a91.48.1796802897806;
        Tue, 08 Dec 2026 23:54:57 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c40cf91sm10747835ad.70.2026.12.08.23.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:54:57 -0800 (PST)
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
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qing Wang <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Preserve parent lost counts in inherited group reads
Date: Wed,  9 Dec 2026 15:54:48 +0800
Message-Id: <20261209075448.3467363-1-wangqing7171@gmail.com>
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

perf_read_group() first reads the parent group's lost counts, then
reads the inherited child group's lost counts to the same slots in
the read buffer, overwriting the parent group's values.

Match perf_read_one(), which reads only the parent event's lost count.
In group reads, fill the lost fields only from the parent group's events

Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of lost samples")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
 kernel/events/core.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..5a64d4c18826 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6172,15 +6172,21 @@ static int __perf_read_group_add(struct perf_event *leader,
 	values[n++] += perf_event_count(leader, false);
 	if (read_format & PERF_FORMAT_ID)
 		values[n++] = primary_event_id(leader);
-	if (read_format & PERF_FORMAT_LOST)
-		values[n++] = atomic64_read(&leader->lost_samples);
+	if (read_format & PERF_FORMAT_LOST) {
+		if (!parent)
+			values[n] = atomic64_read(&leader->lost_samples);
+		n++;
+	}
 
 	for_each_sibling_event(sub, leader) {
 		values[n++] += perf_event_count(sub, false);
 		if (read_format & PERF_FORMAT_ID)
 			values[n++] = primary_event_id(sub);
-		if (read_format & PERF_FORMAT_LOST)
-			values[n++] = atomic64_read(&sub->lost_samples);
+		if (read_format & PERF_FORMAT_LOST) {
+			if (!parent)
+				values[n] = atomic64_read(&sub->lost_samples);
+			n++;
+		}
 	}
 
 unlock:
-- 
2.34.1

