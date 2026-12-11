Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983125;
	b=DQDjIBbes1jIbtbxY4w5bhHjpTp45/85kX6L3vHgDXJruwv5nkLS78xB6tyIDeuJGO5D
	 BvWKN7AhGos3LvjlhB3w1XuNsv6Q+eBojjXoECrGIKjoCOcYUC/sKNN75/++JQNkqCRTS
	 3SgnXZCY0qVbjPR2Bfjzo88BpuRS0KzeznYsz2l8TswWDFRXNfApnOgkndGqYQKxjm/dM
	 dJprUfEgLULCpN3TCY3PbF91B5ZPmc4e4Ulo2BrVKOAPLCIXRO9vq+P/GF/dE8Rr6VX8e
	 7c5NyH/N7f0azI1vPQH1tda/Y1sdeJlA2ZHWrpttSjyED+wQ357c7xdjd6ctZ2Hxb5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NgBFhXtNfHr+1t5Q1FI6KRtM5/Whytv2qyiXd50INps=;
	b=CiDW/cYhHcVjtfOPb//5AoaQoM8b2z8EBJXO6OBdkQU7kglMfT2Cmq+hV88k/nIwLda2
	 1dJLzPmNwEu9sbVFUlHNVYz+8/0UdU75wFO1kUt+B8150DjoclAnf6QHlCOcvvQxsbEEv
	 lqaXezoKyFqYCN2fHIy5vb0f6fwrjvTBzR9VL8l90Ztf9AuIJ5Yr9UyKcmDv7XC+gIeJ1
	 QzWDbGkr+rTyztLElneRCMDGxI8X8BIcmz1nYqDzDZYMtB56cotOwzL1syTm8nUQNGkE+
	 O+0KGi3i9OK9/fdIVCH+JsUkwBr/I7YBRPTsEUY8EIv1vcFZoM70ty25gP7Vc/ccPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ovi1m8Rk;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB9B606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB9B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ovi1m8Rk
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so288948b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796983123; x=1797587923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NgBFhXtNfHr+1t5Q1FI6KRtM5/Whytv2qyiXd50INps=;
        b=ovi1m8Rk02lfuMszO6gcy+bOS2/RIA53jgBiAQICsSIAdQO0ggnv+rqXzYQLgt0ZJv
         6hz++1dJax6X/C/iAb/u7Ahti0WCphj3LYXH3U5ObSqp+JH1QjUCq227YkiSy4QFUsYy
         /DymuFzuGhBTZrLGX4hZm5dW2iXHQkiFfXKGOKbwl5SdhHDHfQ9jriJ5b5B2pePCxG/A
         e0R5+1vWE4B3JffoeWja04aLJQMmpl5l8ngL0HTOyMlwTn9Zh0KLTSFvHa5XUWLz3eJA
         /HO7uhD5UxjMPE4CSr+zBbRN/2eMGQVPmGFzhw32KI9S8aPPVNgJe3nuOLDSKJtVmghl
         BVEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983123; x=1797587923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgBFhXtNfHr+1t5Q1FI6KRtM5/Whytv2qyiXd50INps=;
        b=DgDzV6hjHrXUVxF8HX0DZvFVl3WXKCzmRejQQmYmvnLYJknU50sMn6ZLheQ3KnWXaB
         aqrimqRRZOrTLSgQjjdxmwRwMZWjHRM9P/WwR2ogRP8LtMpDWSefdTCEFtFkzyaTeRRs
         0fAjrHGyx6gR8SlOjw/gU7VtwmRyRcz7XHrCqsp9nCr6iG2RnOOvFBmjOWGXQ7+g6s7w
         B49PgY0KS14YlraMGyy6SYtYMYUvdhLOssNgKoPKXrHiYbSYiwPMrF/0czctfy8JqLBl
         56eigAJ3EgOV5D7fpjg0Sp1oNOeWDwqqfjf5X/2RwT7fd/AJ3Qi7FYb6hfgWp3HY5cR9
         Wxtg==
X-Forwarded-Encrypted: i=1; AL+hErE27wTFBWWle19bpAO51QY2q8Kcup9ssxFsALkyvxzg3FjI0r30UtdtXecTrcW7TLgjt5Ri4l/F1avKOKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM43z3gFAdxvgH0v0UNK90xC1ruzncUazlPGoU44m9N7ssHDHo
	8u52VjpYrJnecGXqPUY3bXpiDbBMthOKlTpDxQrwooCqGoQkNkatV5J8
X-Gm-Gg: AZFdTZfZL4lsnl1hjMShABCimGqSdJvG6TFoWY17nQjtZB6knQZf+IhthrjQJfcZjoF
	cUa0KVT93EQcwhqOc61tLaYG5PBq4ZIpub70WaTeT22YjBn9mHMLXxkCmUuQKaCf4AqidqgJUM8
	dGjTFqMPhxqMjhFsCovYzhOxfDd+UMpKwqreieZ34myGbIU12NFAsbxhHgjXZUeAYB6wojIPtM6
	ljY8et8/8MKOyOCUvCar9TscEsOpyytDmNP8ps98mkHtaZraipba9dkV6MRApftqBJqKgSHbone
	+R4VTDopO3IEcJOUGEPCfoRFM2FwganP5zglptvuVlXvGjV9DFV0aEhmrbNVTnFqP11k3E1dpUc
	m2fk4nypWAlMtJf5Kfb6jRXn1+LFWLJP5RyoynwWsuWEuJx/Xz/rZGsSum9KLDBtA02V0FRo1t4
	/SCDIfgfNWxt0AkgBiKLwZkF8qHNSE4hLPtEV/pYFLLl97xBJ+uN+sIF8qSZH6Ba6ZxWCnlPG9Y
	csbAMvp3yJ/KZCMJnbpAsvDgOziExOyx91QTWs6Rg5n5nDeTPhUuh3xpUA67mVtHO2GTlap8mNN
	rBm4ejJ62ob/paD2GZvB7RrLwkzVGBorvEKt3BooTHacS7AZp1s5PLjOLlQT1w6U6VhI+LIw3nq
	ab93330TuB+2p1RlISWv52df1mek1GBLOcuAZ+QGmRJiJpkZcCPvriMJ+oETnZg==
X-Received: by 2002:a17:90b:3910:b0:3a4:967c:6947 with SMTP id 98e67ed59e1d1-3b8ba7f30a0mr1464910a91.21.1796983122895;
        Fri, 11 Dec 2026 01:58:42 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm2858669a91.0.2026.12.11.01.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:58:42 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com,
	broonie@kernel.org
Cc: perex@perex.cz,
	shuah@kernel.org,
	ivan.orlov0322@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] selftests: ALSA: Count utimer ticks without an async handler
Date: Fri, 11 Dec 2026 18:58:36 +0900
Message-ID: <20261211095836.3214937-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The utimer test fails with alsa-lib 1.2.13 to 1.2.16.1:

  global-timer: async.c:167: snd_async_del_handler: Assertion `0' failed.

The global-timer helper counts the ticks in an async handler. Since
alsa-lib 1.2.13, snd_async_del_handler() reaches a switch that has no
case for a timer handler, and it hits assert(0). The helper calls it
through snd_timer_close(), so it aborts before it prints the tick count,
and the test sees 0 ticks. The alsa-lib fix came from a report of this
test failing on Ubuntu 26.04, which has 1.2.15.3. It is in alsa-lib git
but not in any release yet.

Read the ticks with poll() and snd_timer_read() instead. The helper then
does not depend on the alsa-lib async code, and it no longer spins on
the CPU while it waits.

Link: https://github.com/alsa-project/alsa-lib/pull/525
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
Seen on arm64 Debian trixie kselftest runs since the selftest config
enabled CONFIG_SND_UTIMER.

Tested in QEMU on x86_64 (sound/for-next, CONFIG_SND_UTIMER=y) with
alsa-lib 1.2.11, 1.2.14 and 1.2.16.1. Before this patch, 1.2.11 passes
and the other two fail as above. With it, all three pass, and 20 runs
in a row pass on 1.2.14. A kernel that drops every other trigger still
fails the test (5 of 10 ticks).

Prepared with Claude Code (Claude Opus 5.5).

 tools/testing/selftests/alsa/global-timer.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/alsa/global-timer.c b/tools/testing/selftests/alsa/global-timer.c
index c15ec0ba851ac..6bd453ba905e7 100644
--- a/tools/testing/selftests/alsa/global-timer.c
+++ b/tools/testing/selftests/alsa/global-timer.c
@@ -9,20 +9,18 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <alsa/asoundlib.h>
+#include <poll.h>
 #include <time.h>
 
 static int ticked;
-static void async_callback(snd_async_handler_t *ahandler)
-{
-	ticked++;
-}
 
 static char timer_name[64];
 static void bind_to_timer(int device, int subdevice, int timeout)
 {
 	snd_timer_t *handle;
 	snd_timer_params_t *params;
-	snd_async_handler_t *ahandler;
+	snd_timer_read_t tr;
+	struct pollfd pfd;
 
 	time_t end;
 
@@ -44,8 +42,8 @@ static void bind_to_timer(int device, int subdevice, int timeout)
 		exit(EXIT_FAILURE);
 	}
 
-	if (snd_async_add_timer_handler(&ahandler, handle, async_callback, NULL) < 0) {
-		perror("Can't create a handler");
+	if (snd_timer_poll_descriptors(handle, &pfd, 1) != 1) {
+		perror("Can't get the poll descriptor");
 		exit(EXIT_FAILURE);
 	}
 	end = time(NULL) + timeout;
@@ -55,10 +53,10 @@ static void bind_to_timer(int device, int subdevice, int timeout)
 	}
 	printf("Timer has started\n");
 	while (time(NULL) <= end) {
-		/*
-		 * Waiting for the timeout to elapse. Can't use sleep here, as it gets
-		 * constantly interrupted by the signal from the timer (SIGIO)
-		 */
+		if (poll(&pfd, 1, 100) <= 0)
+			continue;
+		while (snd_timer_read(handle, &tr, sizeof(tr)) == sizeof(tr))
+			ticked += tr.ticks;
 	}
 	snd_timer_stop(handle);
 	snd_timer_close(handle);
-- 
2.43.0

