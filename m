Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919994;
	b=BZY92YQYeHwzW0qhEv67yqWNmoWPz64oYPzlcIhP412PWpkgFTtULl75jhUTohWD3szJ
	 lTrdpKg9+L6kq4csGhWOOFFNOvJtcHqcpGUOpL0G+RNSNPIUD5sus3H1ACnEQK8vGithT
	 OaCWjP85OmuS/49quhArK9hAKNCajaiJA3nd1WfosHHScoqaU3ORPclyFI0Djo4w2ZMG8
	 6UX2XxovaZ3LA5dBJZIsFy5dFVeYUl8JIscxoz/TnQutEHCTcH0sCkqvD6JFjyXEQlc+7
	 XA/sC9FoK9S4NtF5ML2MRicoQ58Wm84fyFLiOzTM6r8uqAdz/gWc7T7StwK7JGaLa7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rTvXpEQ89nznZPWxi0xSOEtJetC4t1T0N57WoEYU+Xo=;
	b=TgGarSxSRKshv0wYDUQVs1Mhd1sRm+59c1x4K++lZXHbgOAqX8gbLN4bqF92Udt/7nU5
	 LnpZ1mxRiSPeGrTePvcfqe4VxeoIRF9H1fPQjlFqu0f81SCFFyJrNS0dy9vEXTwQj87x9
	 uqgDMGxTySKWaV25cl6XOXukY5oQUNfygQG5DKzlWarAOc3T0CAW2Mg0TnSqgvbBaoXYN
	 LkLIadakxaLid+Rafb1gO7HaCsYB17Nyb/0k/pPRDn0s1mzo9MA1LFLW5+mYpK/cFnriv
	 xP+khyuAupUL0pMUUj7VZnbufocnSmciEyJSB/lMOeDzV2Cj4xXR8fXtKSl4GVPaZow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LnQvBOPF;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A5C606A6A0
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A5C606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LnQvBOPF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1889740f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919992; x=1797524792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTvXpEQ89nznZPWxi0xSOEtJetC4t1T0N57WoEYU+Xo=;
        b=LnQvBOPFjMwisEAEyiydrrAJPylkMM1jLjpb5gcRuZ6KODS9sZXdcH5/cfSWKNWmk8
         ODaaaYQkYbToxZYkE8Xn/Oo2Yh696yFAjeJIaKg8k3viTFPKYKfpTUZyTFX9yL0N1+wV
         pCXVxCCdxSmhRe1tKuP58I9kEoOFDCXGu3sEmXRIZUS8EBH60bueS0pbWc8+t6Q6DjxS
         NAVjY7yOUyW9lVpi/UCXZpQo8uuixDt7WCdrEpdT3m4c10v0Lara7aScN3a3BAlwk50P
         xKneWXWFe8nrRt7EQxGys23OFNT383hjuzW8a6Z3EPTme51fD5UWPfs4lhKZLIQOfMgt
         BQKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919992; x=1797524792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rTvXpEQ89nznZPWxi0xSOEtJetC4t1T0N57WoEYU+Xo=;
        b=itkfayugfg1FDSs6k9wie5IdtX4vcqzLc2yenJMsya5vT2DDz9S9Q6PvKMBgrc4TDA
         Ow/Eoi+SerIOdVvVo4gfI8suX1rG0+ZSOyR5g8SjJnD60J6L3a/N3zJ8xjbrvRFVFik3
         d7t4CJ5RAs5YdqqQ1G15WRnJ0q3fSIJk7OGrgZS8A1W1cuU1shFmwQEsFDUsZQPxH69o
         o+0iFEb2ARhIAGT2KjAXg+UvPZs9IvZfh2f4qJYvF4jXzQDsbbk0OyeiT463UuNWYpmn
         k5h5yph24BDAuAzQUfT/OvV5Hh2tMdO1yTDlXE5pOQzvi+3ZXdUMff9e0HYDC/2Iiyh7
         4Y9w==
X-Forwarded-Encrypted: i=1; AL+hErHUGrjYVXSRGgfRs1Fg6pqATQ2BXdCcO8P9y9Jn/p6IzozEHiIoXCCc/oIkVRhtpuRiOjK3oYJgoIc/ZlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdXRXiiLFkW5yO1cWw718x95g9DVbRmOvW2T69y9EnXIoTLDCT
	Pv5B05L9ToPVSTzVIPY4PFOnJtBGtVdaCV9I3YJ76evkx5Qnm73yGBJSkNFx0N5pmuQ=
X-Gm-Gg: AZFdTZdz07AVKh1lSObz3OVlz0J5RN69QlMuZwrFpjRNbni4+GpSUQCN5TkXBvj56qj
	oU5dpyO41Kvv5v05Wv0bNTZk1ykddEaicg90No33e8OqHlX7LWNg7kJX+nCHU3R4q+gk4g2Rq4B
	oBBPYECBuI8J5rpkneZrvYq4EoHZtKM09ZqtV1MTTPqbh2+WeUw9BoYj6cKBPE7vA7znpqQ/bIi
	nhLlrMZhk7mXdNBqGMoalRNOf6NPeqE+jvBtKbC5c5hKDt6toQTOdE9z0dwkCttBVcyjjE9amZb
	dnvFPIFpIlhQANi821T2k4v9tTZ+k/tmdVciTBW8frTAA4OI28aqbyGEqIh1Yaapjixzf003rCq
	bWuWi+7penjEEywmic/olqOonYAOFxaCiENOjRRBHVEq2unsgy8V8CpiplrpOocI3QBTqDP104H
	xVZ/01EHHUwgxkA8i3rNJLkXON8AMIGbXTe0/k9/HNXOKdnwOfnSUcqBWHrl2eV34xDhaORRydT
	jtzK6GJ7SD7GFCbi8X9gNIUd70i7Glh25VhnIif9wALHl8pxPyS2zY5bJ6goIVncVvWJtHQpmVV
	KqqO+Yv7dqXLbDJHs4cXGy+K35dNFUJf
X-Received: by 2002:a05:6000:2601:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4e0496eaa47mr11281560f8f.23.1796919992452;
        Thu, 10 Dec 2026 08:26:32 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:31 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:52 +0000
Subject: [PATCH v2 32/35] perf test cs-etm: Test trace is ordered with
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
Message-Id: <20261210-james-coresight-jit-v2-32-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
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
 .../tests/shell/coresight/context_switch_thread.sh   | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/coresight/context_switch_thread.sh b/tools/perf/tests/shell/coresight/context_switch_thread.sh
index 2b9c44b86c59..584661cf47b0 100755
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
 
@@ -65,5 +65,23 @@ check_samples
 perf script -i "$tmpdir/data" --itrace=b -F comm,pid,tid,ip,sym > "$tmpdir/script" 2>/dev/null
 check_samples
 
+# Decoded trace should be output in time order with the context switch records.
+# Allow 1ms for estimated trace timestamps.
+perf script -i "$tmpdir/data" --itrace=b --show-switch-events -F time,event > \
+	"$tmpdir/script" 2>/dev/null
+if ! awk 'match($0, /[0-9]+\.[0-9]+:/) {
+		t = substr($0, RSTART, RLENGTH - 1) + 0
+		if (t < last - 0.001) {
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

