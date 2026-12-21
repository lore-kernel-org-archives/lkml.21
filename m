Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828657;
	b=Z9TRRcbgZlz8W4snaSrCXBak9QG/pcyNO1rwDSaQgs8YaA4/yLw2QQuQtct9s3JzQCAL
	 Ru54/pgPgf6y169PGm4Ao4AJuWGaMh/7MzbWl+NfKqNaVRlxzELXU1avwfMDyM68IKbUv
	 s+EwESSJP7x2qtcGwyOlKyiNOzKYYmZrz3dpQ71OC2lnH+IEPJJX/Ryn47xyjnIFqyc61
	 Ygkb1d9rRWldX1ucLPzxeyZeVUa9+u1KKs9ZtTMEcQWWOlRW0hDCPFjthTyEGAu31m4ho
	 DuK9Ye2a4NEgvfNmQgDRDThL1y4f5aRafEgZS7AFKA0L1yMPUep8nTJtcIwX6T3YF+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+wzdJLntzwj/igpNAsWiYsrGcxXPP+HpQI6ih9rnAGo=;
	b=aF1T2hBXM7Cqv+S1fVVY7S70E1EhkPzgamgaSpDh/va4PGZ1Pcn1trhChXlEKIIJqB8h
	 IyKks3oqRXbaDOK0g4RW4Nnrb++p8JRGbferzlD4Ri7qudvkS37sfieOC+5BaVkBGOw8N
	 42dxz1WqOwPXzJayJCa1/W6bD/BtKPl3UNFdMX3uj6LJbQ5QiCl64au9C2B8Nh6mMYlOC
	 ZpXVJOho5hVJYP5Y8S7Hb+2sbaR+xtffNV/5yxO4mBDHpFgkSeM7yQWDf7NmMR0czLYMe
	 331YzAw8zrSaGvm7MgcOkRIhJNJloEZpxpNqTnu1SSzF72vokgCEHoFGaeS7yp+qn4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rmKhY/py";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0F6606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0F6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rmKhY/py
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ac0618b8fso874391eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828656; x=1798433456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wzdJLntzwj/igpNAsWiYsrGcxXPP+HpQI6ih9rnAGo=;
        b=rmKhY/pyVgRUqnoCZjfJqscTqVs3S0I2tuoUZ2rd5V0KGqnT6BEyQuJrFqBxjTztNg
         mNOP0fV1eAg8YhX1sjSJWoP7Rq3Ynqs54dyWnwc/ulVbkjTIJL3FhqkyOJFTY9xbNDxU
         htyOalRk9UvVCJhnA7SdN5U779pTwg+xk8pkemqYFWu0XhBsHJjkI7bsk+eoWiWuEaT9
         HaXiypDFxZLLycj69uVJdNmLwfXc4AcTGAsOsw6tgZBLiCHur+fvAGgko1jhOckDdbZV
         uv3kM44rcesJa8tDHxK09IKVPgonNyFy34xBcjFeN5ZNJvtUO2FM6co7JwBqeXm8yIDt
         vIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828656; x=1798433456;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+wzdJLntzwj/igpNAsWiYsrGcxXPP+HpQI6ih9rnAGo=;
        b=TbtI8sccLMHCCU/zwg96D1pdtmfSO7QDjJjbbxiYMia0FBlZzlYY58eMGyjsRt4c06
         Y9Wx5cuyzWVBKM6tDfzwwBzd3K/ZH+ZbpbfgJ/c8OFou24f6leI4JklhVSFPqoldp5Ah
         HiHqXLlGRAVu9UDzEZudO49m+/HpCC1drCCDDH3M7Dgv/nZgqJnpBs1NAwpCM73nPwzA
         0RhdT6OEHtNOY3r6fV+Crdj2MCHOuwE0N5nw4JmXicha1z8/qZL+u+cKPR1p8DGlBfGV
         BAC1/ZojJhnaWfvJfg+DRW8sLYXeUf1wIOmTjglC9qZCrEkC5YOkUkQo5EmD5NcLBygW
         As9g==
X-Forwarded-Encrypted: i=1; AL+hErFfGFWdKGHavYSfL+8fYFWn+Q5RV0fWr9bHxR2BSL+fnFTsxMk0ISOUwFNP4qp497jgRRfMU7tRzbmY0ZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Xp5cWfonfGMeCfyMBweEsmUsGOxrwB8hHu4jJV/IWvAUsZwF
	rRqrwXS0DFsJ0U1alS0oqqwmmWxstvv/mgCzYpyemgQwHGB80fmt+vwOWVaT8fIIo2B3KeH9
X-Gm-Gg: AZFdTZdCb5aDcb/vSwLTEGoo0skDJeTIj9ds2TOTESVZ0mPdlAUuWtpfW2fzawjz4gk
	XbQdzXSZHhwYFF0+wl5ay9kEWUWkrRpHVJjSIjq5yjycuS8KrEiVK7KSqQOsOuCtJ86ZZrud7S8
	e9yfslcF9VN28/LumY9H/WGp/u0LQLB3J40FbvJCIN+++mpt7M2LKd1uRrJ+2c4/LSA55WY4/n7
	eiiR+OQIarueruqTyYN/u7ykS6UC8frcHV5CN1HJNfFUbJMOYZLuXoeiIBJBhTVOIXXqWWDQz9e
	OBIDzkFEQSCl46Md8oOfTkZwI0pMoe33/nr7BWYIiNOLcqePpXZnUyrCQO7ZgmzlHpXO/mdyUwj
	EwtDAPqsGw83XjndMrHjjzGAjJ0g2jFIxkF+qFW1bvtPlGafmTJ4qsSXesdOlBVaz/gIoUgtxEm
	yVsvpA6I34aQotWHPZc4eJJZP92b3aKAnunqsoT6fSG4Gv3OlJotBAeZl4QbEg2H5LKYrp1aunx
	rJnLnV9rDXPytK9NTHzYeeUVAMC1Mg227h0wnjohJCrWmsY/GjOGlTBXkqYUHKoZExd5h6LWbrn
	OWnR72+W+WVgtwzkVmMbLhAzSjDFe0NJIVFFPN1PaF/YykHWnrh3uTYynqYzobdcpSrv70CN7Mr
	rPcc=
X-Received: by 2002:a05:7300:8193:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a9ce9fb35mr8508563eec.1.1797828656195;
        Sun, 20 Dec 2026 20:50:56 -0800 (PST)
Received: from [192.168.1.1] ([108.210.242.214])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20795134eec.17.2026.12.20.20.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:50:55 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org, Brendan Jackman <brendan.jackman@linux.dev>, Hangbin Liu <hangbin.liu@linux.dev>, linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/run_kselftest.sh: Report failures for missing
 collections
Date: Mon, 21 Dec 2026 12:50:37 +0800
Message-ID: <179782863722.34224.13529767765107963232@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The KTAP plan counts every selected test in kselftest-list.txt. If the
runner cannot enter a collection directory, it skips run_many() without
reporting any results for that collection. The failure count stays at
zero, so a job can succeed without running a single test.

For example, in a temporary kselftest installation, move the
kselftest_harness directory aside and run:

  ./run_kselftest.sh -c kselftest_harness

The runner prints a plan of 1..1, reports zero passes and zero failures
and exits with status 0.

Report a failure for each selected test in the inaccessible collection
and continue with the next one. This keeps the results in sync with the
plan and lets the usual exit status handling honor --no-error-on-fail.

Tested with dash and bash using installed kselftest_harness and size
tests, including partial installations, filtering and dry runs.

OpenAI Codex helped find and reproduce this runner bug, write the fix
and changelog, and test it in response to a request to check selftest
coverage and report a reproducible failure.

Fixes: 2964f6b816c2 ("selftests: Use ktap helpers for runner.sh")
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
 tools/testing/selftests/run_kselftest.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/run_kselftest.sh b/tools/testing/selftests/run_kselftest.sh
index e11b0e93b..c5ec09d05 100755
--- a/tools/testing/selftests/run_kselftest.sh
+++ b/tools/testing/selftests/run_kselftest.sh
@@ -151,7 +151,13 @@ ktap_set_plan "$total"
 for collection in $collections ; do
 	[ -w /dev/kmsg ] && echo "kselftest: Running tests in $collection" >> /dev/kmsg
 	tests=$(echo "$available" | grep "^$collection:" | cut -d: -f2)
-	$dryrun cd "$collection" && $dryrun run_many $tests
+	if ! $dryrun cd "$collection" ; then
+		for test in $tests ; do
+			ktap_test_fail "selftests: $collection: $test"
+		done
+		continue
+	fi
+	$dryrun run_many $tests
 	$dryrun cd "$curdir"
 done
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

