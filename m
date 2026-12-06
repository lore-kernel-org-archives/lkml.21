Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577678;
	b=XUp7dxuBR2nM3ALce6OMva7vWgxlqN6LKHcXGkexU31nBiKhyzPz+UpBVRDiriT3eFpk
	 eISBKoHEKj80MS7pqwi3d6yNa2QIq/NpLRAOu9FP43bCzjU7VxHi7NmwwrX/rXKf1mBmv
	 yxJzMR4N9RaEerP8LyxeV8Hn26n/BrVQl7c2sbXHtfNA2u+dy+s4PI6le8ukqVb/S2oXQ
	 A2AvPwmjcYxkdDQInhllZ27GbjTcnpR9ZwvuoW51LJWH+LHdUExYXCHy9c5Y9X1RPvbws
	 Ig+d4+p/sm7cOTgIzBTGNKLXJMZSyKY/x6VUTXsbvhUE1Nn57xngGzN59V0TvxLPIcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ooyUJNSVf7ifZRPDtRqf/dnGsg9/sKDStCoCxcrq410=;
	b=dIkhVGFV5rytitRxreSBGNOSNZmcgwups7i38Up7FuFgYqBR3Y5lhFyVWhsYKFaXJMWF
	 kw4p6ub5p3VW7DfaGo2SLQDTPzMeYRm0fdndN7IkuHtKCDJ5B/2KqXiIzmC6CcdPPA/pr
	 Q/CbjByAbpvHR6V9I2BkMuckcOGFzjZNc0IHByHdSn8UKxaXazcfCFhhO1ynicLLJcDkM
	 HSVlWCQXXBJe8juGu1DAeKktg4Z4qNSGLF4+osBwdoV3iBtubpkVHBs7F4uzQNe0h9nKh
	 stYjAC1KYZXwkyqCAiQa6GoVA9rrJVwdc3qCADWGdMxoUq0tF/3HJBKAp8Ng0Ynjs0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wkq7oFt5;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2F9606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wkq7oFt5
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387504b29bfso8013863eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577677; x=1797182477; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ooyUJNSVf7ifZRPDtRqf/dnGsg9/sKDStCoCxcrq410=;
        b=Wkq7oFt5DNrO1hKoEfCmt/8Bt8yFEVgD1fkpLVuISv4jRsMUAMIx+y5VnJyx9PrARL
         ZfgbttffWz44i/7qOYb+TqHxX2c4J29GsmOQOlQBYIJg/jq5G7/mBICOQ2chKOQrmTdS
         3FS+vP+2py8FQgrkhZHN+jIrlo9Anh0PL9j7Gj8KDPH0NGY3dx1bod548DBmI9oTemcS
         2tOKJ4Mg1fLx6O+D4IOlOBCc+OrngSIRvsUyVYzFC5f4F1gauAe/jy/TKnyz58zQ9WyF
         JZqOTZqegHzJxbCleOermRCKMaMwL/gdMx5oZUdMnrSUOLZXV5ttzFKLPJnKD3vmRZJH
         MeYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577677; x=1797182477;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooyUJNSVf7ifZRPDtRqf/dnGsg9/sKDStCoCxcrq410=;
        b=Ew1Lm92P0D2+S5rTQa3DV40w0k2fQknNfCFwiWri+YQxnZovj7a1MrVhymd6SfSA3n
         kXcmD7aLZ5UQ5HPSNvKbPWDetdr2PnwwaihUBSN8M7QrLG2EhdP2UrQMmaKPOjjLB7dQ
         bLnvruoJdqDOcio5S4ylIZnO6uogUz+SccDgeY1h0zGi5D+y8sDA+4vftJJ1OQNz/liq
         CETXUBqNJfXAaB66v0gmcCRfJxNIeIqT+ItsgkdQib1hqf9v5pbfWkKZ1In4+JcULtie
         V5CIlYS178wHRcx563FvX3BJTHQZkm/VvAQ0sI7PpB9gdo6esfvuw/ArOSWx5WuZvGKq
         3NFg==
X-Forwarded-Encrypted: i=1; AL+hErFYqM1EfEGhOcliEsWeD2/B+narD2sDmDkr3N+p3Pt7K1qulqRqnth5XSrOGM7eXVE13mYoY08wvPaVEeE=@vger.kernel.org
X-Gm-Message-State: AB4q+uElMYx7x6261R2g9HGLPm8oKkKOAxeEW7uWXrq/meVbt6Bsu4Kp
	w4TDZ42UlRMLPUj+Na2kCGE7nlgwRW78aVJacwdBle9RwRjeQMtQ3e8Wh9fBGNgD/+1sYEt8ieN
	Iz3T3nhmPrQ==
X-Received: from dyx20.prod.google.com ([2002:a05:693c:8214:b0:379:1aaf:7a27])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:41d6:10b0:387:4fda:8134
 with SMTP id 5a478bee46e88-387521b1308mr8175815eec.39.1796577676645; Sun, 06
 Dec 2026 09:21:16 -0800 (PST)
Date: Sun,  6 Dec 2026 09:21:04 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172104.3907535-1-irogers@google.com>
Subject: [PATCH] checkpatch: Recognize __must_init as a type attribute
From: Ian Rogers <irogers@google.com>
To: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>
Cc: Kees Cook <kees@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit b8a53320a885 ("Compiler Attributes: Add __must_init macro")
taught scripts/checkpatch.pl to prefer __must_init over raw
__attribute__((require_explicit_initialization)), but did not add
__must_init to the $Attribute regex.

Without __must_init in $Attribute, checkpatch.pl --strict misparses
__must_init on function-pointer struct members such as:

  int (*start)(struct watchdog_device *) __must_init;
  void (* const handler)(u8) __must_init;
  const char * const help_msg __must_init;

emitting false-positive diagnostics:

  CHECK: No space is necessary after a cast
  WARNING: Missing a blank line after declarations

Add __must_init to $Attribute so follow-up __must_init annotations on
callback struct members pass checkpatch.pl cleanly.

Fixes: b8a53320a885 ("Compiler Attributes: Add __must_init macro")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], commit
  b8a53320a885 ("Compiler Attributes: Add __must_init macro") and its
  initial user on struct kobj_type::release were queued in
  driver-core-next for v7.5-rc1.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  Verified with scripts/checkpatch.pl --strict against follow-up
  __must_init patches on struct watchdog_ops::start,
  struct sysrq_key_op::handler, struct lsm_info::init, and
  struct dma_buf_ops::release (eliminating all false-positive cast and
  declaration warnings).

  An AI coding assistant helped diagnose the $Attribute omission, verify
  reproducers, and draft the changelog.

 scripts/checkpatch.pl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 6a091c45b1a1..67b0e3c98854 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -556,6 +556,7 @@ our $Attribute	= qr{
 			____cacheline_aligned_in_smp|
 			____cacheline_internodealigned_in_smp|
 			__weak|
+			__must_init|
 			__alloc_size\s*\(\s*\d+\s*(?:,\s*\d+\s*)?\)
 		  }x;
 our $Modifier;

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
-- 
2.56.1.915.g69d5ec7298-goog

