Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374465;
	b=v43Ps7+Be/ND4j2oPKUNJb+lzYN4zksh1++qNERFR2gsgH2910FDeH0BtFSG0XHyAgYJ
	 /jmeLX1rvyba92PQ90PosKatMKLeLg/WGuEeqQ1BxrSyFORtcyYliiC8KWqs5xgLSDEIN
	 6Ywxbkpr0RYoj8bxNoRh8Sd599lmtYDmA+YQ2PjjnL+EHS/r/edv27HLE8gb1Q2aGPYeq
	 DiBqmJdkaDIB8i4TEaaUHbeLRgExbG44+nQoGqCKlS9gTO/2OGv1kZ9wh3fI7ExCbJbBD
	 dTMM2lErh44BePWtg2W23+n2gbWMGsz8RfsBFCWpkarcJgmXhqmwdVFuh2nzjMeqhgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gnhgh3yBqAshZa/ou/eKGjzZopXiqsyXib9q28hXoXc=;
	b=N3pzr6tL3+Ann7TvD1kySM/0isk5O91T5mcTLNMVCd/sOx9gevyfTcwrGHmpg1J2c0UN
	 5WJh4q/Rnuyp5dgokPr2zm/fpK2MebdRptLcpFRRTzAN2t0nGWd9WvKjDvtX2sVQxNmZ+
	 /YOKwdz2Tee2uAAqAfhUitTk/VwDe5paHlocCWlvd8fKk/WEB1QPBTHbXsrTzejUL+04a
	 IeiHg8yS9TECWVQ4UXh3ETIvU4z1yawYujoTN62LM71Ud2crZQNhEtp6ygreciVXlUN9I
	 eLcicgoOT2IKUDiIsfuM7+p/HHYR7Hb9A/NQkNic95NLMCfgiMnF0oax1PR7EaLDSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NwQAvwTc;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43C7606A6B6
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43C7606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NwQAvwTc
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8643c9b5b74so1088337a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374464; x=1797979264; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gnhgh3yBqAshZa/ou/eKGjzZopXiqsyXib9q28hXoXc=;
        b=NwQAvwTcE5OMuAEURUqOhSM/SZij57osVrt5wpTLzkLfYnYDl0m+W5VsHTuLnJvOnT
         hxK+TbU+M5olILL3MbEQgg6PCcod0f366Kdme1/pCdxzGjkTbuRx3O0Ons4ES9cF+b5H
         7/uYVqKQpg5kC8i42pm4LHth8zUigZOyk35BL45SOUqohgi+3/quukZVdVnczVGDYpUj
         cgFjKGHL+QrKYZDaXjxQHeNfAnNzNOPTb0iTDoXwBgAXiscqp1GVB2NL3n/srmcBxIQk
         hFlCfxmsatwqrwotGEnZziq4CtTkKeXnAb3VyFAiAntvHuWG8m7kU896D6WXuRr1j5pN
         yO2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374464; x=1797979264;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnhgh3yBqAshZa/ou/eKGjzZopXiqsyXib9q28hXoXc=;
        b=y9iYsDkosE9XCLBHEYc3WlFAvDV6+heAkOCVAQqjhr+rMRs5LXSf7NpSehvExmiMUO
         MznhmTXkrZtC05n60/DcTSvvhfSPQ86+exGq/zAxN9gEhriErXY+0NuJNx/kT+C+Pb85
         96WnslvLOXnduA5o5PNMH8Y7x9b8gyYHN4eMJsWtVN/8ajZ8qa15+ZLP/b8A8tv6U37j
         yv1Sa+eW1XVeIbqd5Jet76m+rETDsdLtxuXfpLGsSVGdTGeq5GlDUYQos9qSGggYff3e
         UIzSXb0E6DDiKQr6oWxoOpoTNLWD4F/7OAY90aNUwiSUINEaFWxm1IdNzxy9n+hdcyUe
         HwHA==
X-Forwarded-Encrypted: i=1; AL+hErGZXbICPDGrCLCrfJWBCeckG3rQXduTBhEOtBlGolVtCam8jjo2+HUQGi0UlKhKptD/HUhMWKsZAWY7X6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi2J7Q5g/szxIJ31CXAhuTQKdPGAsoBhIp83hmaqGPbHb8tx/D
	9IH8qxztJlbALkrSYGV5miQ9X9N7NOrK8CoY4q7cu4i6+qIPYKXN8Y4BuXfmZXYjIPzwRLz3kcO
	a3JooDrw4yg==
X-Received: from oous23.prod.google.com ([2002:a4a:db97:0:b0:6fe:4373:3c39])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3d7:b0:716:cf08:d22c
 with SMTP id 006d021491bc7-71f6b754925mr313970eaf.69.1797374463514; Tue, 15
 Dec 2026 14:41:03 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:54 -0800
In-Reply-To: <20261215224055.2181602-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215224055.2181602-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224055.2181602-2-irogers@google.com>
Subject: [PATCH 1/2] tools/compiler.h: Add __must_init
From: Ian Rogers <irogers@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-perf-users@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Define __must_init in tools/include/linux/compiler.h (matching the
__must_init attribute macro queued for include/linux/compiler_attributes.h
using Clang's require_explicit_initialization attribute) so userspace
kernel tools such as perf can enforce explicit initialization of
mandatory struct fields at compile time.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/compiler.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/include/linux/compiler.h b/tools/include/linux/compiler.h
index 505fbb0080d0..cf404e2211be 100644
--- a/tools/include/linux/compiler.h
+++ b/tools/include/linux/compiler.h
@@ -112,6 +112,14 @@
 # define __weak			__attribute__((weak))
 #endif
 
+#ifndef __must_init
+# if __has_attribute(__require_explicit_initialization__)
+#  define __must_init __attribute__((__require_explicit_initialization__))
+# else
+#  define __must_init
+# endif
+#endif
+
 #ifndef likely
 # define likely(x)		__builtin_expect(!!(x), 1)
 #endif
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

