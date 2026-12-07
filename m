Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612335;
	b=mSDPfHH6Q8aICvo0MzkqrqOT8G+YRTScdpmkHzKHOGBdMrNpa8x29WIVJrpAl40uMszN
	 awoS/yY62V5wIUC6hROmsb2ZZvV7cw+Hs0AV4c7S4gDZnxm/ooaG0PayCd/Dhzc31r2vM
	 CDF9P84vKawevPx9qa3mE8hF52bOvIUH5E4mChv2QHX3WVNBJYqoRO+fzZMm0hLIHwKmb
	 op8gFp3yE6tYiOlHhXFSXRMoPULwQS7BkZZllqIuGttAVFEZVSca2g6m6jCU9xG+pQ7O4
	 Blhx1EDj7tSQKDAmcxJPDfZkqhoZ8D9/cbUAs+DtW2pEi7IrD0TtlDwPGpwat4TW56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
	b=fFLh3wFH+LVTtOEuEpyqMUI9PUQtrc+BI+7XdWgAXlgiiU8ITvQReptiBq2ribUOlTKt
	 vmL81Udvs67dsfMstY3EJvdkMSTP5g+OakLRCBnY7e/VccEny6izMuugDXN5jRgCT6OPw
	 /N5OzKcJnFfZCIB3z27JW7X5+RRWjlP9QP+m7Ylf5JND6OQnNYtQgNpyrpXS0hZH7jcJw
	 zDuvvTiIbTLpTlqGe990LCNu8xXbZYcr81tYk4ffaoqMj9bo/65AtuU/5d20zMFPgdnek
	 LKMoUM7TasaZ2YmwHnnbiLjrS0V+7MXzYoxobLvvUbuhJgzSjGYMxAEfLnUBly8Keww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sn+OqeXT;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE3E606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE3E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sn+OqeXT
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-49dd26d6f07so2431441fac.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612334; x=1797217134; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
        b=Sn+OqeXTwXPSS8kTt/LVMfDBJ4fZExTRBnPL35GwJlpsr97TKTGp1AwsZ56ESfDOid
         EML8+vLAD2YcSRzlJFRY71pth45tW3gxeyh9RxiZ1wJPI9a453lXrQ7QTuLD8Eb9Yfkc
         odDgRZpWM/B+GQ1T/USG0EZD892YsYEEoxwRWgpa5hVJpM3JoMFFxSE8WJprB61gNkPD
         D0wdpnECg2Zxy8m8RPwj83H3vOn0eFX4i2ZRcWse4tyJVwOs1ZxxCPhP87fMQpDMOWad
         1nn0ubvzkGOx2Xtd8GHdl1/p0fcK1fM7lzxVju1pI5uVgbe2f9Ztj46vgmHFH6a4TfrM
         SA6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612334; x=1797217134;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
        b=mjWK9dWhIt9K4iOJTbh7nyjIb6ZoUmJH44yCoY1uz6AT4y1uY4V/6zNt0LYDYImSa/
         dp+IrgA3+44sXYRsU1Ha91eJQR60/8y896ZHo8JKXmUXMedk3m7Iae7t8kLXxaUIsr1Y
         +ncGBmy9AnRMUHN1+FNJxj3GRxVudc7kosi+ol40kjAnCWw7FCM4/M3I2fWvjAnormtq
         NzuaAn2zY29ajkpL/QKNZ/FG2tfoanuV2bxvuA4F0t8GMomzdIoGDrOfYFe/f0dwhzzv
         AwEyIr4Amd2tt/l03/MQIv5o9FRSSJzhZ5LIiWfbO31DdQXW9rVHGW03lD5G2/QCCuhv
         TvlA==
X-Forwarded-Encrypted: i=1; AL+hErEyFEl1REgwGtT8Ye+pKSJzCAfv8AeHYbDDm13pEVexwJCUI9rQThckTMoLgJ5bCUpqCSYrtNkyhpsQCR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG90FqHD1x+6/v0MfnXba44QEDPofAnKJCc0DNWMz577chw3Da8
	3nqOP4i++yNw70PLZvpMwim/27LDZaxsDjn4RIzmKb2kMOTMg3SrdCgZj03ilx3WLFfgpIAvQjY
	/MK7F8z5g5g==
X-Received: from oatk25-n1.prod.google.com ([2002:a05:687c:4399:10b0:4ad:6687:8fcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:7587:b0:442:175:cea7
 with SMTP id 586e51a60fabf-4e3d18349b3mr7184322fac.1.1796612333507; Sun, 06
 Dec 2026 18:58:53 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:01 -0800
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025812.925633-6-irogers@google.com>
Subject: [PATCH v2 05/16] perf test: Narrow test filter in test_test_junit_output.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

test_test_junit_output.sh is marked (no_mlock) because its nested
"perf test -v -j$result util" run is intended to select only fast
in-process unit tests ("time utils" and "util": "String replacement"
and "BLAKE2s hash") that do not map perf ring buffers.

Because perf test matches arguments with case-insensitive substring
search across both suite and subtest descriptions, the bare "util"
filter accidentally matches any test whose description contains "util"
(such as "Show CPU utilization" in base_report). Matching a recording
test violates the (no_mlock) contract and runs perf record in parallel
with the rest of the test suite.

Specify the intended unit test names ("time utils", "String replacement",
and "BLAKE2s hash") explicitly so test_test_junit_output.sh continues to
exercise both single-case and multi-case suites in JUnit XML without
picking up unrelated tests.

Fixes: 1938d59c05e1 ("perf tests: Mark the shell tests not mapping perf ring buffers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/test_test_junit_output.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/test_test_junit_output.sh b/tools/perf/tests/shell/test_test_junit_output.sh
index 8fc92e083c34..ea888a91586d 100755
--- a/tools/perf/tests/shell/test_test_junit_output.sh
+++ b/tools/perf/tests/shell/test_test_junit_output.sh
@@ -31,7 +31,8 @@ trap trap_cleanup exit term int
 test_junit_output()
 {
 	echo "Testing perf test JUnit XML output command"
-	perf test -v -j"$result" util || true
+	perf test -v -j"$result" \
+		"time utils" "String replacement" "BLAKE2s hash" || true
 	if [ -s "$result" ] ; then
 		echo "perf test JUnit XML output command [SUCCESS]"
 	else
-- 
2.56.1.915.g69d5ec7298-goog

