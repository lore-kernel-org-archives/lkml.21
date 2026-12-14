Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260565;
	b=DYxj0dTiRsALc6/qFsmqBY5zyJ52K9cZ4W08e2LDNbK12HvgU/ajh2VJtawrAu7U3hBJ
	 4Y9a+6jocQ2JyYUyr1+wLGOYJnxbzD+RwgkUG449eRirPej0yvWSlnOO+oWWL2TYs2IZi
	 J5QymIc4S+S7gKGYeAjyb3KyrrUkxOCJCoDK1IRRd/eZumj6XYUJM9IZlDhrXCk6Y+v/j
	 8v7LeDjGnJQMI3I0v3hBPxEM2u2QbQE+/VBxcKAkMjNxE/QF2/mIMtJAuH15XO6/kGEoL
	 /nW//b2ppp9wPhCXhFdtLxfyeY3Kla7Bugue/B+Sy7w+TVvWjkLSW1q7zGPmBU+NERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YjTBI/ebppku5H2b4/Ho9p508enb7kK61Z8u7SCy4i0=;
	b=ntpf0N789sdgvmVZRRChuIWk+v8rYGDiOjLlW91+gx0WvivTokOeJs33zwPNAF764LPW
	 qTFeT6BqDfUlRfIy7z5DdyPdUkvdiRz34TsBt9IkL+chYv3lV3B7m1TqZtG7MC0BP4ewC
	 co2/uElQHesoJ/KK/Pa7y7WU4kN+ijIecrENHNArzShwSfowSRAQnrnhGcjFYVW27L+3C
	 ky863brLsydSp4BNZuPNFQMTHFnOnT9U1d55Z51886RD99C41IK1uuZX/f/JYpfbZ5GKA
	 Aq0Lk+PSfGhIQ7xkVFvY/9jHO3rLLeumr072LlDaKxDwCD5drC/o1EfTKSAIZAyRsGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cM0R3tQV;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D42760A2622
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D42760A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cM0R3tQV
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso5363695e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260564; x=1797865364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjTBI/ebppku5H2b4/Ho9p508enb7kK61Z8u7SCy4i0=;
        b=cM0R3tQVJMKErEcKJsafi0D32fdV2QlctsOSsT5zbuB0jAEOqq3zQmf3geolEF0uBx
         XBuOb5NAcieKbBiYsUFa1+rD9nPOyL2J1ezwNLKvC/xtKJ5Pai+hKFt/cUUQHgr22GrL
         USSBRd2KncKpNof8djIeji3QGt96aYEAZzKBmeXCf4WPukwLfFPgahHqEu+zy9M81CVS
         /XYqrjfdNXLmlFf/FXpN7ELd5XOzFRfc8GLDe4gkOdBlnaVlPk02fJ561ErrplfDTzjo
         AnQC23989YphrUJVTYtEeUlnfZP/2hCO5e3zLtCLOUIzI7ax5cqFNKOEZi919VN7Qv0E
         AHBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260564; x=1797865364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjTBI/ebppku5H2b4/Ho9p508enb7kK61Z8u7SCy4i0=;
        b=yxeVuL2x69VSExnps33wmFpMgFZP1VQDNKT+tjE5Lt3j4xuQUTQN8ug/2j9BdPYTRt
         0OxCHDUJbCPcJ/OkVds0GniAnQcc8gLqLFHkJr+SVbF8gWXiptH2NKQHLHpghS6uv8yW
         QTtseyVWe5LVfn3mJ1VC26euNdzoZJLTur6+JAiMyzgdwduelk07Rw4BQva5YnSikdTp
         r4OMPBF2c/ELtPk++nT8g2G0UGWckwNki2f3FS3zKX2PLvx8Y1XK4lRy+xt2Re6jJ7oQ
         fuokGBv2U6v9e2HvDR71rwKmaqY0pJiHs4GafGl9fg3fcCjnuNWtjEtpGQoBmtfSKHaa
         2EHQ==
X-Forwarded-Encrypted: i=1; AL+hErEEAs50o4QNqBpZNvk26ptZxRnY9RhsDNlX53+R3ZzZahxoaiYNgbCtHkWU0UQbbDp/v3uPNKvltJEmQLQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vBzO8WIHLaJ44+kEy6X5R4KmjP5zUruOarkGblrLAl7kV+tqV
	fhwy0OxCByTSfoDqz41ghgfMWmfze7c01MDcjBFtB8/oINHQXkHHak0c8cftlcrdb58=
X-Gm-Gg: AZFdTZewv342mWPKwg7mwdTkgUHf984GRCXko2FSh0+1HRgnm1jYh94TinaxAG3KDtm
	rRKIGCpFdlgCS+pjfEj7uTmgjkJnKDSC9rj0a9fpZuoWPfkeB/CgaZ9eghVv6v3L1kBUTCmuga8
	OjW2g4SS6otAcN6SYve2om24A+OfrITbSlwgsfJR6Q/VArs+2mgaP0Z49OfUfY88LvJhcZ24g9i
	m3tRptAy1Q3TZ5RjWqdpIScpVEyLgLljdBJu6c/BSFSZgzAgC8ECiNKet670JYQlD0XeYSgeoxY
	e2A49cBx78bXz1qqzWWfYctlrlcDd0T5qQ2Vy9ApU8412ZHzdtcDI0yvBeqrXcFbUSOs4ikj5v/
	cpWALtrcHe7uMq36MKX/UV+u6nmCAfldxszgMCb5vJMd1yGXMK2dMx2Z+9nMRmg6hcnwxLVIEgR
	MKVLT01skY0cknIzllBYSDc3B4617SNlmi3h3Yj5gFDKRaijb+vJu/VVEXO5+x0Aejs0vnMviry
	rPJLX/MSU8mJ9pURe3xLqdw8kG+zlpgUiADnQeN6t2B2bcyEgmZ9vnGqI0mpU9ZBWvRqUb10Hud
	mV7iTl53gLxCyyRWEavjxuHJFviyzPw9
X-Received: by 2002:a05:600c:840d:b0:4bd:8802:2e55 with SMTP id 5b1f17b1804b1-4bd88022f24mr27671105e9.32.1797260563487;
        Mon, 14 Dec 2026 07:02:43 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:43 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:38 +0000
Subject: [PATCH v3 33/36] perf test cs-etm: Test trace is ordered with
 context switch records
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
Message-Id: <20261214-james-coresight-jit-v3-33-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Enable timestamps in the context switch attribution test and add an
additional check that decoded samples are output in order with context
switch events.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../tests/shell/coresight/context_switch_thread.sh    | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/coresight/context_switch_thread.sh b/tools/perf/tests/shell/coresight/context_switch_thread.sh
index 2b9c44b86c59..59ea1ed1c315 100755
--- a/tools/perf/tests/shell/coresight/context_switch_thread.sh
+++ b/tools/perf/tests/shell/coresight/context_switch_thread.sh
@@ -55,7 +55,7 @@ mkfifo "$cf" "$af"
 # Pin to one CPU so the two threads alternate running but record into the same
 # trace buffer. Start disabled and use the control FIFO to only record the
 # workload and not startup.
-perf record -o "$tmpdir/data" -e cs_etm/timestamp=0/u -C 0 -D -1 --control fifo:"$cf","$af" -- \
+perf record -o "$tmpdir/data" -e cs_etm//u -C 0 -D -1 --control fifo:"$cf","$af" -- \
 	taskset --cpu-list 0 perf test --record-ctl fifo:"$cf","$af" \
 	-w context_switch_loop > /dev/null 2>&1
 
@@ -65,5 +65,22 @@ check_samples
 perf script -i "$tmpdir/data" --itrace=b -F comm,pid,tid,ip,sym > "$tmpdir/script" 2>/dev/null
 check_samples
 
+# Decoded trace should be output in time order with the context switch records.
+perf script -i "$tmpdir/data" --itrace=b --show-switch-events -F time,event > \
+	"$tmpdir/script" 2>/dev/null
+if ! awk 'match($0, /[0-9]+\.[0-9]+:/) {
+		t = substr($0, RSTART, RLENGTH - 1) + 0
+		if (t < last) {
+			printf "Time went back %.6fs: %s\n", last - t, $0
+			exit 1
+		}
+		if (t > last)
+			last = t
+	}' "$tmpdir/script"; then
+	echo "Trace was output out of order with context switches"
+	cleanup
+	exit 1
+fi
+
 cleanup
 exit 0

-- 
2.43.0

