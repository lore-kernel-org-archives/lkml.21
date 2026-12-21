Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850764;
	b=fgvMop6hfCyWVjP/6tY+Wqf1a5KsD0RQ7Bd5qZpASrHk6T1ud6MQPrQyz0FYj8nkbgAN
	 6ywv3lvEHky6ZZ3J/Jb0T0airSvbwsOMOWQ2KSDdKQ9HXBvwitNb6N6hL2KYuV4AGej0b
	 o0ee1K5UfZV66odrwYzsLzmaBphdj8eghkfOlHv53huemXF5KBuJRnaQ5Ys9IHotQXVhe
	 wDXpQ49d8ARFKyErOIgWpvQeAzsMmRKCUWjhOxQFeK/CLCP5vDFHbKW+SXTGdw4nFrMeT
	 j3Pd5cSLDZqc6JNXfIvORcFqR1uM/SZr038Vs1GZz8XaY2Xx6eCrxLlFv3JmPiqtSmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lbvvj9fU3Y9TRLkDD4DJu+vNZ/xsq+JzYLxo2xgtIVo=;
	b=44GpNYMKls66FPqO9H0QwAWh4V4Q1b2W+xDGY01Rvp6KPICLIwB+lEczsswOHhBFbvVX
	 LF3zhOIe6BzsC68a1YUx01OQoWUJg6Tu7t1iNolaAxU2rhFTm3XnNxDMUYWuWHyUzHDPc
	 0femC0qxEbYzSbqhNtZZpTDVFtInH2Glhp4GDXCzgL3tmcVKOSmjiv24HxE0lst3o6EAS
	 DGVtjkxj6Y7SxUMrfEzyE0zpm6nliO0VYqBZDpVVDRTK3QVKHYhwcvdqN3OH25HWNFuSC
	 PjsYqt35HPer3/9WBDQI/LSGjsdWe6mvGoEphrmKaUSFrhrns6vEQb9KgM8QAwAfnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--glider.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZuOFktDW;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C356F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C356F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--glider.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZuOFktDW
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5991f6bd78so179550966b.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797850762; x=1798455562; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbvvj9fU3Y9TRLkDD4DJu+vNZ/xsq+JzYLxo2xgtIVo=;
        b=ZuOFktDW9eoRnTPSk7CwJ70QzQbDbD1pKEuFq4Xdou4THXU3o8Ai3+ZgQXpQhEcxwt
         1xJI9wDNdtaYwXs1cgbkiccoiq2DDRcPG/E+0Aw02943yZmUTnKvE2vZLbBPej4p3blf
         iPD6DaHJ2eOpcWZPY7mPIF0DotUzTDS8lGyphe55Rj1KvhmFB2aNIrBgRMm6DwOTlVw+
         vvYro4VeKwkwuBrD3eg2qmKaEmFKGDXK8o19Fm+6KztT1HUSdqL9NIEQOLk/uEB9KNWy
         /KP+2YSzx0gJcE1Jik/NGfdS3usX7dyKV7Cz9213DuI2gpU/GeEFwLNajKWcL8F9QX4+
         yh9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850762; x=1798455562;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lbvvj9fU3Y9TRLkDD4DJu+vNZ/xsq+JzYLxo2xgtIVo=;
        b=Tvct3Ec9py3mYAhOSX/m/+DcEkL1gGzUbrf7bgg5A1bWyp5fdoA1MQgK1lhw3WcE5w
         hjYAr56I6swt98L1q6w6F5ElGcUBlFetXX/Pr/4RBgZDyaX63KJiv0cjLsCUv5scsDS0
         MuAUqA7lSUoBUNbpIKDN1EmI4Roa9ebe8ZdHh8UWH2fPwCWfAf59DjxvBokSdtUXiwCN
         pUBTRok+uH/GVkIKdtJkyJ+6cG6UcIzeAWX5U+uYxjJBj8bYaScdbcRPkfgx1hwbgqQg
         T3BLqd96EBBhR6zRQM++PFlmlnDcO/2JSyUGZlU+OGqHvtwopQLNPJPRCWHbqrj3A+lw
         UOwg==
X-Forwarded-Encrypted: i=1; AL+hErE5yOu5UiZOh64y+q9h/NgmhMaWaQPGpI7hQv1vt1SlDe34l7YROeIY2lv3oOW2cJFkiS4NB0VxNnxl5V4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFikMZelfHwKSD+wyv55bhAiD42zreQBu0rEehmC/LFuaGj5iNu
	2f4L8xme0He6mUBhaeMQd5Gpx7X0rOOgVJDKZn+pguHZXKfQzsTwELqIhssc4jfde8Egj7JErFc
	PRLctNg==
X-Received: from ejbuo24.prod.google.com ([2002:a17:906:c3f8:b0:c59:894b:ba8d])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:2083:b0:c59:b28a:6240
 with SMTP id a640c23a62f3a-c59b28ae422mr182591466b.24.1797850762086; Mon, 21
 Dec 2026 02:59:22 -0800 (PST)
Date: Mon, 21 Dec 2026 10:59:17 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221105919.2322182-1-glider@google.com>
Subject: [PATCH 0/2] entry: Fix KMSAN false positives on interrupt exit
From: Alexander Potapenko <glider@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Andy Lutomirski <luto@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, Sven Schnelle <svens@linux.ibm.com>, 
	Jinjie Ruan <ruanjinjie@huawei.com>, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, kasan-dev@googlegroups.com, 
	Alexander Potapenko <glider@google.com>
Content-Type: text/plain; charset="UTF-8"

Upstream syzbot KMSAN fuzzing has been broken for over 3 months due to
false positives on the interrupt exit path (KMSAN: kernel-infoleak in
irqentry_exit and KMSAN: uninit-value in
irqentry_exit_to_kernel_mode_preempt), caused by code crossing the
noinstr / instrumented boundary.

An LLVM RFC for re-enabling sanitizer instrumentation inside
instrumentation_begin()/instrumentation_end() regions is currently
stalled:
https://discourse.llvm.org/t/rfc-sanitizer-instrumentation-regions-re-enabling-instrumentation-inside-noinstr-functions/92623

Rather than keeping KMSAN down indefinitely, this series fixes the two
immediate entry-path bugs so KMSAN can boot and fuzz again:

1. Mark exit_to_user_mode_loop() noinline instead of __always_inline,
   so irqentry_exit() calls it out of line like every other translation
   unit instead of inlining the rseq unsafe_put_user() path into
   .noinstr.text.
2. Mark irqentry_exit_to_kernel_mode_preempt() static __always_inline
   to match its siblings in include/linux/irq-entry-common.h, so Clang
   does not emit an out-of-line instrumented copy that reads stale
   param_tls shadow for the by-value irqentry_state_t argument.

Both changes are small annotation cleanups independent of KMSAN.
Tested with Clang 21.1.8 on x86_64 under both PREEMPT(lazy) and
preempt=full (0 KMSAN reports on boot, down from 96 on baseline).

Longer term, rather than relying on compiler support for re-enabling
instrumentation inside noinstr functions, we'll be looking into
addressing this class of false positives on the kernel side: isolating
KMSAN contexts across nested interrupts and exceptions, keeping
instrumented slow paths out of .noinstr.text where practical, and
clearing stale caller metadata at the noinstr boundary
(instrumentation_begin()).
Any follow-ups will be sent separately once KMSAN fuzzing is back up.

Alexander Potapenko (2):
  entry: Do not force-inline exit_to_user_mode_loop()
  entry: Always inline irqentry_exit_to_kernel_mode_preempt()

 include/linux/irq-entry-common.h | 4 ++--
 kernel/entry/common.c            | 6 ++++--
 2 files changed, 6 insertions(+), 4 deletions(-)


base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
