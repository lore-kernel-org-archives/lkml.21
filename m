Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617558;
	b=n5L/CMC6JjJrtjBmmPbWVs2QHzL/om2UYTOuc9Wnc5ZZcigiuRB+9M8O8Vs6cOxPsoBO
	 fYaXVx0Ha42M3e3p8oqv2YvwDCo3c8Gbvd6L5GmTJK8yWDP4I1o5SZBuAf4O+wYCfwRs/
	 pb1VtQnnR91RIbgEHXEOGNMETLTPo3kqAGnyDwlnXKqaYN8Pt8I/9LvHR7a1XBbCZBO0M
	 h0fZIgYhGUDMSmHSmE99FhxEwv0+fWDE4xLjOU0Cwto0HoGvtOUS/i3fqfXSQ3rAZ8KAg
	 Dk2oLF7Kp0AusysGPmErnUbgbh4a8CQ4907lGb47VG9O8hIeoJLw2ThP3vt7hp3+P7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JCVBhmyh4acBRB1A4mbWEtmhqGr0JH5gCOFrUkUTX3c=;
	b=sDo9Q+sv+GEkmuYUmukKh/fRm374NqF74m56TLWioToilfN/VMfigNWvZI0/DlyCqmji
	 CP0la+6XNUhtftKZBbgOYWkuTx/Ef6PHS2YutdOdkJub71o21fhvxbimnDG4zgN3PMlfk
	 f4Iylo9egvfJGJHWVUkuWSKzK1padfi4DGkuoLSBuqPyIzc1iUVmtgplsBOyTtAylB0SN
	 n+oViP+WhB3ulCf/z2TEG5cbfoJsKR56pHLWLF9/2nr1vPsnPYMcFiP9CYXQp+qUcFhOM
	 uocTwKAD/Fi/1/+H+l8WvN5kqrpL7gM2IgGPtZ4D7omX4knYUWvbRJ5DnumkqWe+pyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZS1gHNs5;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F2A606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F2A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZS1gHNs5
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso60176685e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617556; x=1799222356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JCVBhmyh4acBRB1A4mbWEtmhqGr0JH5gCOFrUkUTX3c=;
        b=ZS1gHNs5V3SPfdzdu+iIwgWxhWcTyBzktA0qyuEFMkvgX6UtpZ75/Bi/IlqdyhbNLD
         E9wyw63tuxUfVIhIre0kd1TXpMCS+/5FlpEfWfgC5vfDEwS46JM878dCuk+r31LkUhAf
         XwmEczfzQBvrE/el3Bt8O7TfUpklUQJIKD7luoXWgLGsPeJWc1DOe/ZUF6TM8p1gs9Vw
         lbILqHn/wsuaEvp1/Jr7Bj0vxmuSlxSRMmAJCzspGGYkNaqWd5kw/m9jLB38zGtmc0C8
         mZA3QD6otEKPNnk4vrtTVripV7fPdy7Va4pZ6Ci2MDioYPj9NU7/nd1stbs04nlxrP9m
         bEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617556; x=1799222356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCVBhmyh4acBRB1A4mbWEtmhqGr0JH5gCOFrUkUTX3c=;
        b=kg4sxTf/LjWlAAZvcVSq+6dW3frrEyNE67dUDmHqpdoGv4ssQd6hwebRJwac2PIO8l
         N7LXdK9gEEH1/IQE/uF9db5G9oyNrxSt2tWYqHi+Uq2wJGS0mG5HEDeicozmzEBU7Jon
         gKOY1vFIaahAzjh7SCi3Co20oyoUL3qKOfspuA/7sPwQKwhyKc1VpoRSR8ptAki7KvuQ
         xd4C9ovSG4X2glGUwI16JVx2FsyJ0iO+fnRQI4XkUIDQno9eje4ljOum1w/KCO9FLRLm
         B7RbfJzwyrv3myqBGqjbp2it6t0rtBdgqQ8tLTuGmRu3yOMVHwWJpNYSOsTDdH7VYYYE
         OSXg==
X-Forwarded-Encrypted: i=1; AL+hErEYZeRAhH3GKm4BoNryXYS1NccwI5H72htbZ4cXpTNgRrYIxZ5GYF/c37Sgq2Jc12fuESuN8noqT+uQ6uE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbb34dB6No2o0XhJigjNGELzyw5jBDPP3w8GlL78ehRzINVEig
	GILbC28Lwhf1R1oCjJiDozH6qa4M22Hf8ZHi45zPGIzxdpWhS2gxT3A0
X-Gm-Gg: AZFdTZchvi3MTyt+awC27LD+sVBIlVRp+8I3YvlWKq2mvkWXCW99SsAd9juOMo2PdUm
	0sHrmMdMnkfkiEVlxfO7zzr7Lr0lQQKrA9ppvkgqsUd7uwnV3Fp6eOroFnhk5wJxzitHM4Ze/tt
	GkXukHnjaae4U+omLId9hsRuuYdfMV+Svn1fUqWbsOhqaKr8r85YK1WJp6+QM56Q/HBCkKr4bSY
	FAIKAirdquhRcGHRMXbRiifYESeZgaz+eRC4A2hzOXdOFThqjtMFxMz0evKksdLTBCTAD0TphcF
	n6ezYV2+J8/4iec4sMTX0z+C9OvYCXHNe6nFdDuX7o9kb3+BI7ZjhCFC4flssIHdv7tAQ+Lsc0D
	NLf1DxR6JTrjAq7KA+8k6nLy3ZUYjGialCvyPfdsjLvvDoISUa4p59PcEG6fquDA7meSEEZRSEy
	Q+gS1LRztVKUf3PdaPDWdn7zg64USuDonxrk2//XLz0FiQSgVhYV1oEstvCpx/kG8XA11rjJtIt
	OT91yYZPJScM3eZCQ5JD/bjYEHR2LRomm+rjz/o/hNlKDXXf0WRwgulTMRjZ0ot8y+2elRunl86
	kJiZQSjRWqp7WMsGEdhYh4Me0OdZn0Z4Ks9ioxzutFy4hd5T3h7b3y3UqdIUlLApfo4FMIPGELo
	wUjuordyMrwCQLpuugeiRqjyLTT6qHrTxjepsoam/yry1KXHuTKyYFVExF8BHecAaSc0JV3mMtB
	zom77+uXvp4RSxQRQHjXzBIX+GjiQIwe7mbn/DkZJrnTp59uK3zvvQsuM8WcgleuEJkHzj6S4kL
	dY=
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr442824535e9.17.1798617556417;
        Tue, 29 Dec 2026 23:59:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:59:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	WANG Rui <wangrui@loongson.cn>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	loongarch@lists.linux.dev,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] LoongArch: Sign extend the compare value in LL/SC loops
Date: Wed, 30 Dec 2026 08:59:12 +0100
Message-ID: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ll.w sign extends the value that it loads. The LL/SC loops compare it with
a 32-bit argument of the inline asm, but the compiler does not have to
sign extend that one. When it does not, a 32-bit cmpxchg() can return the
old value as if it had worked, although the new value was not stored.

Patch 1 fixes __cmpxchg(). Clang 23 generates such code there, for example
in the BPF interpreter. Patch 2 changes the other loops in the same way.
There I saw wrong code only in a small test.

Tested in QEMU. I compared random BPF programs in the interpreter and in
the JIT of a 6.18.68 kernel built with Clang 23. Some programs with a
32-bit BPF_CMPXCHG gave a different result, and with patch 1 none of them
does. The small test calls all the changed functions, with the headers of
6.18.68 and of 7.4. Built with GCC 16 or with Clang 23, it fails without
the patches and passes with them.

Josef Schlehofer (2):
  LoongArch: Sign extend the compare value in 32-bit cmpxchg()
  LoongArch: Sign extend the compare value in the other LL/SC loops

 arch/loongarch/include/asm/atomic.h  |  2 +-
 arch/loongarch/include/asm/cmpxchg.h | 12 ++++++++++--
 arch/loongarch/include/asm/futex.h   |  2 +-
 3 files changed, 12 insertions(+), 4 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

