Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176545;
	b=tdrA8D7PBOzoU0nUtPzUsUmVr9ZBLbsh3b8++L9reF4KUPMz/U4OfLibJoa2z4IXNNjY
	 RPusQ6HC8kqhjRXXs7CP5pMr6WyVUmKdLYhrgIzYF7e9NA7Cz/TG9Zo1DeBXZAa5GcjMQ
	 uFeGswdnCTSixq+ttRGQYualPenRhbH+WtXrisNogThaER2lqGBfhBfWl4tlF+iZSceZE
	 regrvsJxfKiew2Br3j+ipIK9ma/LUOC90LVoaO7FT5fXcFYu61lPeiGXIj8X7orv/pNCK
	 jKjen5C5YxO6IjjNlu5IrGC7LIWkPS8Ec/vqeknZAMQDr/A2EYUjBIdYSnL0WRutPHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
	b=dcRh8nCfv71Fhj3HqHT5fW/PdHtOrof/2yUBB9pjxm3+RGUxHiKrq9VublBXUFPD/TBI
	 9sGIbbvUz4XspwYHD1Bj4/DB9lIcAxJ7+wKK/GHur4n2X7Hj1ic7g1QHpiE2+MRzh4ok4
	 KMzLHCJC71kdFwPZ5N9Tgh6qx2zpf3xDbs+SUpmzgrMaGo/vfpqodLMOp5YwEbOzxK/gR
	 bIYgeb+PwvVDQIor8RfK6lIINLK2AS3AU2jazEanJlyv+F5zf3qGy8NmTckJusGnQ0AYo
	 FciJPHG4LlQ8C0iL1Lh2/yQmSNJAHNEAQbuipIImX6/0uENhVmgIlXpk+fToOa3I2Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyH+izMY;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B552B606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B552B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyH+izMY
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso820859a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176544; x=1797781344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
        b=QyH+izMYDSF0DHDSlv5g4uJukGVrqc3sdBfyixvakaxmhHej2JwFFkgInv9iH0KDou
         SpjvtFgqFrzwsU96M6HTJy3msoK8f9gpOABl2+dCan2MqZsw9aMJZLacOdukd9AF8UTk
         c1T2ZZeMsFhwPI/blAyVHj96pEBEfl8moj6kght5y0wCpzFuRq7YJTj3ZmMRGIL5Jei4
         35yWLGNOavV0yohngT+m3watzdNth/FZ8hZ8G4y8PMfXh9XUBdHi9S5Y/cSjAtGvL0M7
         daOadywDV4T4QkcsmZmHX0poqlmmhe9tTl/3uNvLl+HQsAicYAcJmTwTPLgSAxTQwjy/
         yIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176544; x=1797781344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
        b=HkgPe0BEFvvzlDhXAPyQlDUieiI+t2FeuaPEswZbquE7F7ktwhi//XhZvj0bhyBr9B
         JnbuiTKxpjOvNWqVRmJTWwfcylc6iFIRmwbVGso3ckjc8J+TV9pN22P3lqjX0mBLjFot
         UiYgWVxnJIPP8rJDcp8e5JIC+kUJP82+1+qXgFRWKNQdbP5OfkQuK8ArCCdpFW9E01Cy
         5+jCwGnVamw7BC1rwJA/tpnJ9lBGjqL6IbuJFQgIfvyE/c36YeMYU96cSXYOutSaw1gg
         veeBP5YQundtb+OnUy8m1rU7cSEK9iyJwseqhtxv5nJ87ZBFKlI8bvCtXdhm9z0ABE54
         mGkA==
X-Forwarded-Encrypted: i=1; AL+hErFrKsWwgycB9VFIpF37EysnM4UWs7XFGYIh2o6T+Occ3CITfQw37gRpxCvVPzGIbY/7HWO6YSHd9Il4Zso=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdWr65vuOLWUjpMkwvlHxM0iyN6wG2u0pPr62ed0ck+iviiq3a
	AGFuDZpoS5l/LQsWX4JONCDwBjbNdRizJtDuX3Fphor5sFJJeF7FhdCl
X-Gm-Gg: AZFdTZe+1zJ541LldO6CUSZLM4AxyzL2S3DYVFi12Q70HnjDnsQkjZbJJTNR+pPmHAf
	09VWJ+wquP4bLPc7LCmEKjqbC2/ibXhC8URqVtJ9rq5fXh/TQ1w2m93rDxgXhF52gEAW1GzPSK0
	MUa+7iQFi5wVcQIYCuPoLuUyg39nBHW3hl3yhqPNHYBMNyZDcEYqpJJiSA56l/3RC00wWiLfBKm
	xQonDDfVebmX/W2WpMFrhtJctivKEIAIwOn+qudwQUiMKEYZUhs/qx6na7VIdQXZ825w5eujgYv
	RJhWUrMX/T7LLdCX0anbJxePHLtuAZD6beVMRw5Z/eZhf4NxqdckXH6+4mSZqBN1zN253RvMpPU
	0DieoO8SHn+eGlDOaeDFKyVW8Dw0pmrNHw5zq5rFK4VggsnG49wt9ByQVCdqyhHmtVZ3I+uFdbi
	HHqjp0dMfbXrl2zMt07rZG6fiu2WEF9AhVlXIFCsxIQ4rOzWirFLFxN9AHN3MwdOc2EmeyCRsDR
	OB06D7POil2NylW6TKVDFAFM+YzWvrAr6/gwnD93pXf5YuDWPjm1CdwLhT1IhzmVTO3verw0BPE
	8onm1l/h7EHz7JAMISuKm4ZTu6e1pP44KBpsMwQDRxxY0P/wOLfkGZVPe/nWblCxWyr2IjLma7M
	2GZ6H
X-Received: by 2002:a17:90b:1b12:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b8e069693emr2992465a91.30.1797176544038;
        Sun, 13 Dec 2026 07:42:24 -0800 (PST)
Received: from mac (ec2-54-46-109-165.ap-east-1.compute.amazonaws.com. [54.46.109.165])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm11046614a91.2.2026.12.13.07.42.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:42:23 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: shuah@kernel.org
Cc: corbet@lwn.net,
	rdunlap@infradead.org,
	linux-kselftest@vger.kernel.org,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kselftest: run tests when timeout lacks --foreground
Date: Sun, 13 Dec 2026 23:42:09 +0800
Message-ID: <20261213154209.56642-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The runner uses nested timeouts when /usr/bin/timeout is executable.
BusyBox timeout rejects --foreground and exits before starting the
test. On Alpine, even a test that would exit successfully is reported
as failed.

Probe for --foreground before invoking the nested timeouts. When the
option is unavailable, report that the deadline is disabled and run
the test directly, as with a missing timeout utility. Keep the nested
commands for compatible implementations so their signal handling
continues to work.

Tested with the installed runner on arm64 Alpine and Debian. The
BusyBox path now runs passing, skipped and failing test fixtures and
reports their results. A long-running fixture completes when timeout
is incompatible or missing. The GNU path still reports a timeout
with status 124 and terminates the test's child process.

AI assistance: OpenAI Codex identified the issue, prepared the code,
documentation and changelog, and wrote and ran the regression checks.

Fixes: 651e0d881461 ("kselftest/runner: allow to properly deliver signals to tests")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 Documentation/dev-tools/kselftest.rst       |  4 ++++
 tools/testing/selftests/kselftest/runner.sh | 15 +++++++++------
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/dev-tools/kselftest.rst b/Documentation/dev-tools/kselftest.rst
index 0772525cb..fa718453e 100644
--- a/Documentation/dev-tools/kselftest.rst
+++ b/Documentation/dev-tools/kselftest.rst
@@ -241,6 +241,10 @@ one would use::
 
    $ ./run_kselftest.sh --override-timeout 165
 
+The runner enforces the deadline with ``/usr/bin/timeout`` when it supports
+``--foreground``. Without a compatible utility, the runner executes tests
+directly.
+
 You can look at the TAP output to see if you ran into the timeout. Test
 runners which know a test must run under a specific time can then optionally
 treat these timeouts then as fatal.
diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
index 45fb8ec38..c51fcbecc 100644
--- a/tools/testing/selftests/kselftest/runner.sh
+++ b/tools/testing/selftests/kselftest/runner.sh
@@ -46,14 +46,17 @@ tap_timeout()
 	# nommu doesn't support timeout command (missing fork(2))
 	if is_nommu; then
 		echo "timeout isn't supported for NOMMU"
-		$1
-	# Make sure tests will time out if utility is available.
 	elif [ -x /usr/bin/timeout ]; then
-		/usr/bin/timeout --foreground "$kselftest_timeout" \
-			/usr/bin/timeout "$kselftest_timeout" $1
-	else
-		$1
+		# BusyBox timeout does not support --foreground.
+		if /usr/bin/timeout --foreground --help >/dev/null 2>&1; then
+			/usr/bin/timeout --foreground "$kselftest_timeout" \
+				/usr/bin/timeout "$kselftest_timeout" $1
+			return
+		fi
+		echo "Running without a timeout because --foreground is unsupported"
 	fi
+
+	$1
 }
 
 run_one()

base-commit: 1d31c4e963b8e341d86f218b26c75bcd1107b79a
-- 
2.50.1 (Apple Git-155)

