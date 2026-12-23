Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045325;
	b=mMNOqTO8P9heBg/z3YXU0t3K10589OdGoLfB89HHTx5QwzX3KhKJdglKyCdHjMFz6Cuc
	 rWgKD3AvXqgHY5OE0hkDjQNbzl/vDVq5cxjaoc4ZXhEQjW+zuiT6VytrVNTtuy65Njkgr
	 F7aZCnZDdU9DuZPx95NKrRjyF/TQwd9p3vcS4SG8pWbiXONhu8oLYSfaDNBi0ix41jtVI
	 ztaCYdLrgdI9fGX5DU959OZ1Kp0yd3fDOgftcsTEoJtxo1Nu62D4/Degcm314MlMbNlVt
	 1MKGtwwOHD45BnvSPZdaEMidJZiUju859sXX4Ts50TzJXfsFlGAdnSenswuzdWnOG4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
	b=nLokDk5GElzvY3ZfQESOTLcRV669lQg0Xg63kpWM06pvznLzg5+h5c+hPGH9YDcfF350
	 qyHqHWdVX77snango8aA1GFausCgXVDPqQ6mFqJOv8wZQa2rsTaQR0Oo0wKaqbfWgfMc6
	 e0kE/SCNHszCs26yJgbookDSXh55AjOsh065armhglNYc01Vu9KfRDozrZ9D0wqBwgRVY
	 MlG41JI4SbIfE50C3quqA3hr4j8vDBYIXT3lkRiU1AlaQ+QC0HHpy4okT0G39g/9S9vhD
	 z6hjYasdXW76vLGVnRlcUMhPC4xyfOC2ktJvMRf/1gNKci81GwILP0sH6GuI8bJxQ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GupZ5pEC;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B647F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B647F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GupZ5pEC
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d60183f9so1963227c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045324; x=1798650124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
        b=GupZ5pECPzz6wTYFkAKi5CeHuFhMmOhCUMvYmLby1JETo6xENacF4jWDQIomOdFE4H
         Xk4qa4WnrEPziSeIc0XhtKNHQmd75bUgst8Krb4UtNYe8tsIZ/F3mvIjN1Nt2M9T2OOl
         4iqvFCq9wERV7yBbKmwn8Iv9HNchsHXVPIuhoDOhO4fUYblCk2sOAvu7zCGBZXk6yQ90
         cXOaza+DOtb2dKpmLYqyAz3xG9Csd3PhBDGiu1WXq1gYQGnJM4rTHIDKX6iy7tbPIIET
         FmhzLmZU/4uwUspm317JPNlCt6yZsnsUKU2UzpK+205gnIfS2r1vl+dVUN0p7bChaQ91
         bSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045324; x=1798650124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
        b=li2EqJpOHDvRd5PwsdZisP5CvcDurkkwGoWe4dG6kdZ0MvhxbW59++TLCsdxzdFJoZ
         NqXOyRRt+C/yluMwAcDoPj9RSQILfunDBUUbIWexSKnPwWUMJedHYBXmPnOK10KyCsYc
         VTYyz2XQ32YdV/6AM+BJVNEBYyxIU/OX2McTQ8v/SFb3inUVXDgqcw9gnGn0KIhLZ0o+
         UHdPgA59kwUTt9pFxI8OVbmHtw8qMGN8OW4/85GWdqXcShA2AZXPlN49iqv5XixEECGU
         +nekY2c1lfFGzD5kHDFpQJ3FSsbY+VV7sFiRN+Gi0804Mx8iifmwfXIVe+MyKp2eZNmm
         py4A==
X-Forwarded-Encrypted: i=1; AL+hErEn1+2p0D82TnAWTYwYRD9eemMjwOOP5dHUzi+Ap4+wHFU0f/ew34qWx0uKBqlJfs7aPalgX35jpe/7/94=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMM4xTn59yohThdjshEzFlaj2SxeV5yqWdaeU9y3fiBu1gm9tN
	uhBGm45r+FhZy9+j8tTydvKot571V9kJlVMtaT/i0sIxPlLqRugfdDrm
X-Gm-Gg: AZFdTZfoW1yU/lI3SrY6PFZQGzJg5MO7bjYLNCDDuzCQtMElLuWS0Wom2LGFFu59E/u
	It03m3luvCk5jv3PCEbprzF14H2g6opqkFKXK+Cjj+i6bggacBmVBmgB2gDZmuiSvwICOSAz9u+
	DJGVO/q6xDbMZr/szDV8IcFqF20qyZEulkJyTGoKhoA6JRqxDl/8KqIRUjodFsps3Thz1JUWo7H
	AeGGy4GAVLKUBs/SuFDXLzKy0y9K5KLkdmEs3s8uCuZeXP7TRdpXO0X1gkyHjkBxQrsHbItIurj
	c8jiYnRfNcA3oWWm3y23phY0iyHCSIfNIVRnN71QhbIj1nUnvQePLXb+rYGCN/2LmYEEeKtLb0F
	7ctp1bfuwXO+bkCMH82sd9QmqBDvpRBnvwEcjsQHiqCwPh5h3skwWivRjcpdXZdXuJvAwKrj8Rt
	ZxxB1GVIA0v6GcaQhVVKJ48rpXgSuf1ysRxue6Qi/GAbb/DSfnJhwMVPbZbe88EpQlS3+f8htdG
	E8n5Pv05fX2IBEfjfSYfLlurWXrJmSCtGXm0ZlnoCjIyB2QDpXZyDwopEyqFQL9I/65CvQQFTMi
	67+2K59c6iRwyV/QRTceNHZjenifu7cRDSw52FOGDGbZMefEnrWwDUSeUpH/LJ1rpRZMlHh/bHf
	Jt6VSHIB6FFm+nKQ=
X-Received: by 2002:a05:701b:2410:b0:1b7:8093:dd49 with SMTP id a92af1059eb24-1c9b8c277bbmr5388728c88.22.1798045323762;
        Wed, 23 Dec 2026 09:02:03 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43744032c88.5.2026.12.23.09.02.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:03 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring: defer request file release in completion flush
Date: Thu, 24 Dec 2026 01:02:00 +0800
Message-ID: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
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

__io_submit_flush_completions() holds ctx->uring_lock and calls
io_req_put_file(req, true), which can invoke __fput_sync() and block in
a file's ->release while still holding uring_lock.  For FUSE with
writeback cache, fuse_release() waits for writeback and the FUSE daemon
needs uring_lock to process the ring, creating an ABBA deadlock.

Use deferred fput in the completion flush loop so ->release runs after
uring_lock is dropped.  Task work still runs before returning to
userspace.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 io_uring/io_uring.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c869..43e2353 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 	bool drain_done = false;
 
 	/*
-	 * Drop the files before the CQEs are posted, so they're released by
-	 * the time the completions are visible. Not for requests that are
-	 * requeued or still referenced, those aren't freed below.
+	 * Drop the request file references before posting CQEs, but use
+	 * deferred fput here: this runs with uring_lock held and a
+	 * synchronous __fput_sync can block in ->release (e.g. FUSE
+	 * writeback) while the FUSE daemon needs uring_lock to make
+	 * progress.  fput() task work runs before returning to userspace.
+	 * Not for requests that are requeued or still referenced, those
+	 * aren't freed below.
 	 */
 	__wq_list_for_each(node, &state->compl_reqs) {
 		struct io_kiocb *req = container_of(node, struct io_kiocb,
 					    comp_list);
 
 		if (!io_req_shared(req))
-			io_req_put_file(req, true);
+			io_req_put_file(req, false);
 	}
 
 	__io_cq_lock(ctx);
-- 
2.50.1 (Apple Git-155)

