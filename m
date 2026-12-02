Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181437;
	b=YeTq7b0qz84bZ/j2QYdbeQgPj2hLG/8rFD7DtizA7ThaFW1dhO2SpSqXmyW/FuzJrJ2n
	 h1mCLu6ZG2JnwBnfQbvFkdz06kB9Fs2xBHM6sMtizh4TdK58HjzOwJD3c1CoUbL19gIRP
	 SWXCYDIZO1Jno6v0HNGdYJtNg5mbJjZKRWMXrcFe9wxNVdHaNNH4xhN48xeha8eYNejjo
	 KrY12OduRv+tHkTjr40Qekf1nrAV46ppwradw3kUBkowF5NUEMe2E0t0krefEdtcIRTSC
	 ad0dkLVC8t4esi936FG/+pft6KkpSF0b7qLuCi3WqRCGFH56qCGyyWo//zpNDneX1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uRKVFexIHbeOvAJX+/xV62ZC0/ShH6eFI+m0GfOc2zY=;
	b=fRqiSAPPZgd/D8sCME7uBSJvv5B+BuYfJwq+iaPbtwq/RuWDwYRG7ABy9KoEjU0hDrwd
	 PMgcTb4cdPkokeXR5FSVMfiUgi/lD1X5jIJIm/ciKmbugOC9wNhSjLsToGD5x6eonlocx
	 Je1XIuuajx/HjrTdMBnn4F7d0x/vCntCG46la7x2olKrwIx7gPiRog7EIox2DNIAsF6iz
	 SHHgOG7E8T1aiIdnzexlWhQ+aOYDfQM5hBpkZNiqNfMzHk9eTxgdEfGYDy0+QiBq1D1j7
	 D6dv0qtwPxP+KOZ+aT4UTfkrxguHKKIcaaUzI0tdZqvXzIkjxmbtzHetTLDhnM6ttxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwBq6RQF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A523860A2622
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A523860A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwBq6RQF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so7949271f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181435; x=1796786235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uRKVFexIHbeOvAJX+/xV62ZC0/ShH6eFI+m0GfOc2zY=;
        b=mwBq6RQFWRhaGLu8evhSt6VKT4Wi+240EqJfDm13ApRFepdzM0zSPLsX/NSSe1BAFK
         mxvtrsYnk8kVFU2HUviWlml44CBScWg5CAtFF+pdeYEYdB8BmvpN3laNBgAZk0CtIPst
         AVtKvsT5wwu3+sHGkcp+MgE2ds967U1FgGtbcPbIz4mu4UI8rN6UIrXe4bZ8kKMT/iWq
         H4T+Lgh/5Jr0fwaW/IUfcHXI6P5lbfXC9KR41B7nDs7yqNQMLGZCKK4x+5Y6ClVmVDnl
         9wI9T9RQnrDcsvRinNU24tqsZqHPmPHihAt1QwjwWGBj4YnG6hDKHr32zTS8/2sN6Z8I
         8fZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181435; x=1796786235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uRKVFexIHbeOvAJX+/xV62ZC0/ShH6eFI+m0GfOc2zY=;
        b=t+W5tZnMj8Kjcwj7SZG5gqF/gsA5/0ZyS49zTgNkGMJxQ/9W1BiBWKxoBFMPcvWZ5A
         ruNmrGXeQ4s4FN5CmX5qtuRLq1bP4kRJnqyejTgQywdOC9EhxqybfAdb9U9esbNsMyRy
         K1paZi3AkSYcXKGwsPWXtPQJiP629bPahZ2Kyina+D07NmlVuHOo+Tmrinkq7bV0yy/Z
         J6G8YrxQ0iDb524wrs1q9ewifB6KKwYCGe3S/snw2GswjVlm4tN6YrS0cYrjyStmIiW1
         nOcPSYFeuPgBzWd/BPFhNetucC5UBFWVzX8wpm+0SA90bVSBLFaih2fYS7Hveqa9vTy5
         60wg==
X-Gm-Message-State: APuU4Z+HukT83Bh01cicX4s7CHJt+/RwIZ+nw1OmwOYCAxE4Y9ip4Pzf
	8wwTklLnjq4gPG/Yu9jQtcWgNQeDHyKPgs0escrVhSZ9f1SB3lHyuyE4rcKhiD8wqeLzZUVH
X-Gm-Gg: AZFdTZdpRcFUI3kmjeiRCUmg8tM/mAPo7oJydZ74P25GYAW3c7mo5J9AUB6AiuFbNG/
	4S8igrc6zl+KLelTR4eUXqAW52SkfRvScJmL08vgx43Tvr+6ag3Qelj+LDAEltZJ/9cERhpT0/5
	hpaXYIZh3FC3ySLgGi6mBJv4/8tFYpGlph6rW6xEvtRx5wLgzhWpNLYV4D/cLyZbFh1bGAhXvhK
	wD/snwbJ0ch4XJ/E6OY7sR7IynNTR1LfuO5SVpm2iiVqR2HvZjTh0rDq5W0+/Bwv+VlZotkS0md
	rn/xtHNVBzSzS7p3Ybe1+roPJQs1+bhGgLaEP4qMkyR8SwwOud9VcsbBh71wRBCFco5FEcb3m1q
	kxVlC3kI4tlQqqBf44IRWYVRQopTLBzUOq64mZH1OEHPfh6GnO+pUbAHiK/XcxmABs7eJ/zl/Zz
	hrabAThR6xgPOK30Q2jp3/uaDsPDPxvFQ6SS1BCYqgmdh6/9GB1iE377NDwx+YVn/l8dMeAdxxi
	VO+rtWuJUCPnCyVHa1BtoQTUT4wjP+W14lFQO3DEaLCUbw+WqLOIVpDRk+VTEThU6M6vdFg5iOf
	gUyemxUW+1I37O/Dg9H4XTSpFf8WPhJtwVw+zw==
X-Received: by 2002:a05:6000:4205:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4c0c6c33d55mr30451760f8f.55.1796181435212;
        Tue, 01 Dec 2026 19:17:15 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:14 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Jens Axboe <axboe@kernel.dk>,
	drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 08/13] drbd: Use PAGE_SHIFT_MIN in preprocessor checks
Date: Wed,  2 Dec 2026 03:16:29 +0000
Message-ID: <20261202031647.1690622-9-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SHIFT is not a
compile-time constant and cannot be evaluated by the preprocessor.

Check the AL extent/bitmap block relationship in drbd_actlog.c and the
DRBD_MAX_BIO_SIZE limit in drbd_int.h against PAGE_SHIFT_MIN, so that
the build fails if the assumption could be violated by any supported
page size.

Drop the "ambiguous BITS_PER_PAGE" #error from drbd_bitmap.c. It
compared a macro against an expression of PAGE_SHIFT in #if, which can
no longer be evaluated, and it only guarded against a conflicting
definition of BITS_PER_PAGE in other headers.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/drbd/drbd_actlog.c | 2 +-
 drivers/block/drbd/drbd_bitmap.c | 4 ----
 drivers/block/drbd/drbd_int.h    | 2 +-
 3 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/block/drbd/drbd_actlog.c b/drivers/block/drbd/drbd_actlog.c
index b3dbf6c76e98..086b8efce9ae 100644
--- a/drivers/block/drbd/drbd_actlog.c
+++ b/drivers/block/drbd/drbd_actlog.c
@@ -277,7 +277,7 @@ bool drbd_al_begin_io_prepare(struct drbd_device *device, struct drbd_interval *
 	return need_transaction;
 }
 
-#if (PAGE_SHIFT + 3) < (AL_EXTENT_SHIFT - BM_BLOCK_SHIFT)
+#if (PAGE_SHIFT_MIN + 3) < (AL_EXTENT_SHIFT - BM_BLOCK_SHIFT)
 /* Currently BM_BLOCK_SHIFT, BM_EXT_SHIFT and AL_EXTENT_SHIFT
  * are still coupled, or assume too much about their relation.
  * Code below will not work if this is violated.
diff --git a/drivers/block/drbd/drbd_bitmap.c b/drivers/block/drbd/drbd_bitmap.c
index 65ea6ec66bfd..7d715dcaf982 100644
--- a/drivers/block/drbd/drbd_bitmap.c
+++ b/drivers/block/drbd/drbd_bitmap.c
@@ -473,10 +473,6 @@ void drbd_bm_cleanup(struct drbd_device *device)
 #ifndef BITS_PER_PAGE
 #define BITS_PER_PAGE		(1UL << (PAGE_SHIFT + 3))
 #define BITS_PER_PAGE_MASK	(BITS_PER_PAGE - 1)
-#else
-# if BITS_PER_PAGE != (1UL << (PAGE_SHIFT + 3))
-#  error "ambiguous BITS_PER_PAGE"
-# endif
 #endif
 #define BITS_PER_LONG_MASK	(BITS_PER_LONG - 1)
 static int bm_clear_surplus(struct drbd_bitmap *b)
diff --git a/drivers/block/drbd/drbd_int.h b/drivers/block/drbd/drbd_int.h
index 48b45c3142f7..2db7f596a68d 100644
--- a/drivers/block/drbd/drbd_int.h
+++ b/drivers/block/drbd/drbd_int.h
@@ -1261,7 +1261,7 @@ struct bm_extent {
  * A followup commit may allow even bigger BIO sizes,
  * once we thought that through. */
 #define DRBD_MAX_BIO_SIZE (1U << 20)
-#if DRBD_MAX_BIO_SIZE > (BIO_MAX_VECS << PAGE_SHIFT)
+#if DRBD_MAX_BIO_SIZE > (BIO_MAX_VECS << PAGE_SHIFT_MIN)
 #error Architecture not supported: DRBD_MAX_BIO_SIZE > BIO_MAX_SIZE
 #endif
 #define DRBD_MAX_BIO_SIZE_SAFE (1U << 12)       /* Works always = 4k */
