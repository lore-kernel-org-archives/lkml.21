Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894288;
	b=yaVAeVf3ZB7sdwjhrFErpiL+ahg93yZkgbcqgoVivOxchS9gRQEo1gi5VTnBBkyueO1U
	 XuV0MtDYtHhKM7PPJyN8Lbt43BjeBIxYQZZdlaFhfzaBP2tEIZVFrVIKWBHp39iuyKmrV
	 kU3vjVGl5RW0HyCA7kKgxJadT5rBL0f74THQB6QCL2N7IMsxjgjQBgbf7oOmEmr5xRSCi
	 f7UZmUWK+R7fuCUz2u61fXBYpqK4JFmr/3I6jsHpcQkZpynQBdcS1VBQ7rP4QPfkhugJc
	 YBku/gnWitvt9Fw2ild6M2iwLaT+4o3S2DTxgt3ckrd/fYkBGwbDThDor8R09Ey+cxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=HWwuVSx3omoV1350UJpKxpI3ieY6YpbEavRSswDjPjk=;
	b=BOCTDUjRlHOTGFUIs6p9eLrxOaZsaUCIAAorDN/UeM2GhBYfaFAqFUTKI+ngTW5KcV9I
	 mN7l6AoG3bwbRK/fSXT+nQjeX+bvJDmmEMXca5Qc3D19yUUe8beLE74ldKQ+EyyBlcOBd
	 kN7NT+UJI6oBfn1bgOatEK34lQRE9bjkMAWdvTqcJWxdodQ4hMsO43MmbWVbwQCSGCiob
	 a5KMQvAixZ02M8+N1EVDJ2YEIzucqSfTg81petef7ZAVEQXxLrFhDcBWm3HMBVEtntCIc
	 jJyiBPC8myMX/mMAOsTYijk3zX2VRwueAsrLOYVGxb9cvBIxRnvbnXwbc0xykU0RNJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=odSQzYpz;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA80606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=odSQzYpz
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4d28f75d62so41081366b.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797894286; x=1798499086; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWwuVSx3omoV1350UJpKxpI3ieY6YpbEavRSswDjPjk=;
        b=odSQzYpz+wDaqXlzFKaiXH75k6FmJMYPfci98LM2iHWYNMdk7QTO+oDdXbNZ5n2sBk
         HopwbuzfPwNe+Zzd1/qJb81oN14wvGNKp1VYvgSaEmo2rAliAzCl9eVL8UPAUnum8pUQ
         F0PWQgSLQeY7EdxJXn9ROncL0VLh0+kAkCu3OWruFvM+Sp0uKcyy+M1TI7lwfx8uOXmd
         w0v4YJhfouJPHZZ8lEyO37GTV+BRc27uYNfpv65DzTn3/mPVYUsatd/RbdT/Fd8RY8Ql
         tOZxi++5yhS/HhymlNwGjZLSAQjXm7Xh+9DlGuwGjjX38HL2l4koYd0gcxdnFs/ltqv/
         UdCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894286; x=1798499086;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HWwuVSx3omoV1350UJpKxpI3ieY6YpbEavRSswDjPjk=;
        b=Mc6JuIooxqyQUNYJKbwv1YeVvzXJGCNrCmG/BoKEyotCR35+bHJn/OEQpdU936XzVw
         ZFBCSxrPmgVFxZXw1rc7KUghZBOaYtVIU+FNfSvx6MKXCFwMm/5sryUkyDYf967nQvsJ
         CSI4Ek3gwB74WBUe5PtH0yfM1OJTyKbfZq7u4ifSq1nOtJd4nBaUUht1tdz3P20MRQry
         +UdJcPWD4En04LtmV5IgdKKBmr3apQng9pHYy9c/79YApHAQuDH9KJCV7Kv0S0XAGw8O
         3bwrRsD8irD+h1SWpK3pO8t/kSvYwHpA6pBiRNUAoJh96rcZq9A/7V0NFBD4LRJRcwdb
         uodw==
X-Forwarded-Encrypted: i=1; AL+hErHgZ2chPKHX2hfw3OluLnKulz3IvaJ8cW1i0VIfON3sVtaacP1Y9Q95vnBfAvefgci//QrTFhhWGbPDUio=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqdpKS+axwJTPrxFhGY8j7YHsKkeG4sqcR418jSyzpkuLc/cNs
	dAi//J8oLf6L6UWrouOR7DZVcmo38KPXo3q4aDWIY7mxzV4zBHlmGDfxZUcObRww0A==
X-Gm-Gg: AZFdTZeRtzjXsTR6eRisnEZJq3TBXlynQSg4HtBlvzJI4QKzCqNAkxmS53MxxR18cIX
	OxM89zL8J5oBXgGUJByqHNmg8iW2mEXz5dMGjt6oruqPLJ6ZFGhFBgjr4I/qJB5nKAUkStRkNtf
	J3n5wW5ThgAYLaljt1MgOg/6VLXOvGl6ak9e3onEwE4Hcp+f73jXklgYixtGWKWIcmDuZNYhYuP
	w5EJQpsNshWth692zWxNRiPO2gfXndk/NADia7FrKHNYA+bS+0oDchySkCqxunBD8WvysgW/Lmk
	Nl0mZXVeDjuylifP3zBTPjtkJprKLdHMAmeo6Ut3nu32pjGhMawOT9kSmLBG9Byx61ItyNHEzjL
	kMd8LIu5dvmeU8F51XtSXvhAfP8+YJeu4yRLlq+v54dLt32CwD/SvZG4JfqTv21t+xjri4UzWXU
	A0VEiZuykk/K8J7fpDUllmEBsPdwnsTWM200imCBosY8GApbc8bbMos4XyTe4uB+VzTQKaael3G
	XFDBmL9vkpLDI8xqHUJqNgeKVSBmM5WgZvXHceFXwzLltSpzcdQp4HaItc/PNjrBWiR2OQ7P7LB
	nV2hfHlyrGeHCtR99R98NVqrC7B/ASeSZvNpEVndFCowl2J/BU6oRAkXS724+6wmChPcvgfc852
	TDUnc17KFM7oSDNQ9SuYQ
X-Received: by 2002:a17:907:940f:b0:c29:5d41:dfe8 with SMTP id a640c23a62f3a-c59ea82f1b7mr30366b.43.1797894285733;
        Mon, 21 Dec 2026 15:04:45 -0800 (PST)
Received: from elver.google.com (124.100.205.35.bc.googleusercontent.com. [35.205.100.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33absm193399966b.37.2026.12.21.15.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:04:43 -0800 (PST)
Date: Mon, 21 Dec 2026 23:04:39 +0000
From: Marco Elver <elver@google.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: "Paul E. McKenney" <paulmck@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>, Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>,
	kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: [GIT PULL] KCSAN updates for v7.5
Message-ID: <aymwhz_v_qd5ztHg@elver.google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.1 (2026-07-04)

Linus,

Please pull the below KCSAN updates for v7.5-rc1.

Many thanks,
-- Marco

------ >8 ------

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/melver/linux.git tags/kcsan-20261218-v7.5-rc1

for you to fetch changes up to 88e55a4470381dc32f28fb0a116d7de079a8f748:

  coccinelle: locks: Add must_hold.cocci (2026-12-07 12:50:27 +0000)

----------------------------------------------------------------
Kernel Concurrency Sanitizer (KCSAN) updates for v7.5

- Enable KCSAN instrumentation for Rust code on x86_64. This allows
  detecting data races in kernel Rust code as well as between C and Rust
  code. One of Rust's goals is to avoid data races, but verifying this
  holds true where many primitive abstractions interface with the C side
  requires tooling support.

- Reset per-task KCSAN state on fork to avoid leaking stale weak-memory
  reordering state into child tasks.

Related, but not strictly KCSAN material:

- Add a must_hold.cocci Coccinelle script to find functions asserting a
  lock is held without a Context Analysis __must_hold*() annotation.

----------------------------------------------------------------
Marco Elver (4):
      kcsan: Reset per-task KCSAN state on fork
      kbuild: rust: enable KCSAN support
      rust: kcsan: add KUnit test for data race detection
      coccinelle: locks: Add must_hold.cocci

 Documentation/dev-tools/kcsan.rst        |   7 ++
 MAINTAINERS                              |   1 +
 include/linux/kcsan.h                    |  10 +++
 kernel/fork.c                            |   2 +
 kernel/kcsan/core.c                      |  13 +++
 lib/Kconfig.kcsan                        |   7 ++
 rust/bindings/bindings_helper.h          |   1 +
 rust/kernel/Kconfig.test                 |  11 +++
 rust/kernel/kcsan_test.rs                | 137 ++++++++++++++++++++++++++++
 rust/kernel/lib.rs                       |   2 +
 scripts/Makefile.kcsan                   |  13 +++
 scripts/Makefile.lib                     |   3 +
 scripts/coccinelle/locks/must_hold.cocci | 149 +++++++++++++++++++++++++++++++
 scripts/generate_rust_target.rs          |   2 +-
 14 files changed, 357 insertions(+), 1 deletion(-)
 create mode 100644 rust/kernel/kcsan_test.rs
 create mode 100644 scripts/coccinelle/locks/must_hold.cocci
