Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036311;
	b=AakhfmeZJFxJ8ZCetWlMqcCdBQkr/P4cQ2YFssI5GZDHsXSjcKIvb3pDTdlzcVZtoKll
	 V1hLkkBjnYk4XEMF1Pbs5nbEJymb7l6Vq0y0zEbnp/E0MhtwrCVeICDeqlnQzwUhWmzdm
	 M5AWiOk9TbgtxTpRgPtP3ssANKDpyi6zgdUfZwrKKnL8fKcvH7Fw1qYqtlAsu8FAoNvZL
	 PM3quOu7VXjm6keG5JWnhPUWHXd4YyytUHEn0KFvL8qlbvVsMFY2s2rtFKPYFPBbuZITu
	 zgtGejIhFQ17//dvdVreDr3ILitAbU01gSg1qPRDNCZvdM9cNnCQ9N9zcg9VcuWwnOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q/nBHRtnIxD/LmoSKiLQ+LB2nCq9u9fyJJdSWrQe/A8=;
	b=VsMPbzwy6BLIjO1Got1dCk0Uc5dn5uE4tf81Kbakeewm9IYAt8snrXlT9QSbDwE03uKB
	 haMvPrvOOL72oDB2KCbZU9gHT16rWZl2yD4w+RHW3iRpjtqK+R1RW6/2jqZdGAjOt0cmc
	 /S5gdsCnSKgXLQ1CCjKQUP5Ind5Bm/rRGkZ2TY0SVqIVhAIBNLFQQhOQeXRNlavJMvnXu
	 pzai+nJ1q2NeO84KIsFClXTF1lx1Lfo//i8/vLDDXSWeUGHNcoz3YQbeH4EU1yE+36tUp
	 Vy9AGq8VRIwUUWZty5QesDv6PgtRZHeoCEq2gAT+u3/Mlp3JEBhZUzub1eAb9Isia+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=illinois.edu;
	spf=pass smtp.mailfrom=illinois.edu;
	dkim=pass header.d=illinois-edu.20260707.gappssmtp.com header.i=@illinois-edu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="OK/TJf+V";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA345606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA345606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=illinois.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=illinois-edu.20260707.gappssmtp.com header.i=@illinois-edu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OK/TJf+V
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b7839816d1so219877c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=illinois-edu.20260707.gappssmtp.com; s=20260707; t=1798036310; x=1798641110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/nBHRtnIxD/LmoSKiLQ+LB2nCq9u9fyJJdSWrQe/A8=;
        b=OK/TJf+VEm1LPY24cTMhn5PDwF8EEKfWNRmWQ9FL2gtU2wi5X/PpxU6E1/rgQ7tfZE
         DJ+FvZVI4b86z0CmUqHQfS8M1H4AJ8MKF/1iAS5ZrJgGJykdeWojL0CrW/Jo8q+TwPhP
         QcBEnpkJUp4lzaB6XPrHST0J5Q/hxAIJJKNAyzCfCYJsZcNIeTQFpyUdro+aVUJ8drbo
         T29H3O1qHBvxNI+//rvEngi6GJ1SrpCVT/2sjqopufSY9ZI9Tzo7xElNtegZGBpEZlk1
         z6FPBzbgSBJ+c8bCHxtZpjQ9QMhBJISWlYdX0R6A+1eCljwDhPdLPOkn8RIiiZhk6qCp
         x3cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036310; x=1798641110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/nBHRtnIxD/LmoSKiLQ+LB2nCq9u9fyJJdSWrQe/A8=;
        b=gbUMo0DV+ZE99rrzbPArF3kmSW3Hiq0UnvTHSgCpIHdfqgSYqA5+CQUXCccTRMvWki
         YkkmY5fCnaEvvybZeer6xCNY1HOg29jqGUqGYmiwoBmAopGLxzYFiihzPnCY0TfPL2T3
         4hKUZrJBmZKt8VvvC9HjZEK6ilx4DBNeWBZsfvpkKQZRGTUzKL6Y7oudb/CRY34Yzgc5
         m7gUlv+OaZ7yWqFIu0MVpj/7L8zz5S3SV9Vz4vAnj3smCtYPLIqU7IJM+eLfBwK1FwAl
         MPVQlrobAUrKS3HMdyYz2q+6WRq8Lx2fBDhv1SatIDRFVBPZTYAJ837DUU9Qb5vnz9cX
         hW5Q==
X-Forwarded-Encrypted: i=1; AL+hErFIvvB5aA2N7daaJJWW80DUKPbcWHJ2jvQMxaUOaIibyd+EkA+W71qQrOQ9u31QItfCdhzy5nCoHXKAzfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlQsjepBFzOzgbOr+8eLITAKKOilH7gH4Ed0t+SrMQijC/pIzo
	HBPSPrMOn3octDWa8IXcSSU/897EMiOlHDnQyUFh9AxxeQQCclwcd4d4aTPfHo1Rqw==
X-Gm-Gg: AZFdTZdEyCYq9jIhytG8gwTuCjwXP03NMFGi84k+Yoe88W+pBq0PG72wp1Eq/6vr/i7
	0Pet+3wJS3crVubUsv4GyYbnojfmEUK8svsM2SltHqvRmZMOoPCm/Qsik3iR/ITt/GMMO3h5Ooi
	qJLNPUt2CrC1QGowtgInYgcmijinjEziTtK4WeMe7B5UTF4G3NUhClF0M0+4YUjHLQtFIsnUzEH
	jEyAwYkEDPgMiLQA5Gx7JNmC0J0hhAA7qH499hd+iBUNCLAGtKCFdZtc/k9HYI0r/c4/XTfhjvV
	qh2ZIYgELm1FqyuNhRodZKt1NXcx/GHA047meb+1f+7TSltB0mYe9yWm8eUCAjJZgiWiiSLFVxD
	U5ffQ9tlPHccOJVgGglaU/FZdUl47a1lBCjX5Q20Dx0ypFtKX8lwQj56isAqnNVlWD86nEPmQ6q
	26o9/QBj0FwLYGmk7UZWyb/jmHfjbsJ5oY02BR9hjDu3gVzg+63IFNSPRIKaUueWHQklRmxz1tD
	na9J33kB3qUBe8XCGfIGYihvA8f6P6Tbp/fLR9CR1iQsKkcbdoWk/NqXpbPmYCH14Vx9hLz48RX
	1ec6bQeZ+5lJx+VXjHsdedrhg3DMrYvxfJmSFrasB35JTLiS8n4HX0vUFzQ9P1jwlLqREQ==
X-Received: by 2002:a05:701a:cbdd:20b0:1c3:b66d:e161 with SMTP id a92af1059eb24-1c9b76f9b86mr5256823c88.11.1798036309677;
        Wed, 23 Dec 2026 06:31:49 -0800 (PST)
Received: from localhost.localdomain ([2602:294:1:a858:e2b4:98dc:5b16:ab9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm40736185c88.9.2026.12.23.06.31.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 06:31:49 -0800 (PST)
From: Wentao Zhang <wentaoz5@illinois.edu>
To: Sasha Levin <sashal@kernel.org>
Cc: Andrey Konovalov <andreyknvl@gmail.com>,
	Chuck Wolber <chuck@wolber.net>,
	Dmitry Vyukov <dvyukov@google.com>,
	Marco Elver <elver@google.com>,
	Alexander Potapenko <glider@google.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Justin Stitt <justinstitt@google.com>,
	kasan-dev@googlegroups.com,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Bill Wendling <morbo@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nicolas Schier <nsc@kernel.org>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Wentao Zhang <wentaoz5@illinois.edu>
Subject: Re: [PATCH v3 15/19] coverage: add MC/DC measurement
Date: Wed, 23 Dec 2026 22:31:40 +0800
Message-ID: <20261223143140.43945-1-wentaoz5@illinois.edu>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261125020603.3934222-16-sashal@kernel.org>
References: <20261125020603.3934222-16-sashal@kernel.org>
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

On 2026-11-25 10:05, Sasha Levin wrote:
> Add CONFIG_COVERAGE_MCDC to measure Modified Condition/Decision
> Coverage (MC/DC) [1], which is required by several automotive and
> aviation standards for certifying safety critical software [2]. Start
> with Clang's source-based code coverage, which supports it since Clang
> 18 [3].
>
[snip]

Hi Sasha,

I appreciate your and Chuck's effort in putting things together!

I tested the Clang source-based code coverage part of the v3 series with
LLVM 23.1.4 and had two assertion failures, both regarding MC/DC, one in
the compiler [1], the other in llvm-cov [2].

[1] https://github.com/llvm/llvm-project/issues/92216#issuecomment-7742882433
[2] https://github.com/llvm/llvm-project/issues/255403

In those bug reports, you can find how to reproduce them either with the
whole Linux + MC/DC workflow, or using just reduced C programs. I also
attach there the bug-triggering expressions I can identify from Linux
codebase.

Even when assertions are off, I believe the toolchain just silently (if not
segfault) drops coverage mapping regions or computes test vectors wrong.

On the other hand, unofficially I have some LLM-generated LLVM fixes that
let the Linux + MC/DC workflow run from end to end. I will work with LLVM
developers on them. Source coverage without MC/DC is unaffected and I could
generate llvm-cov reports using stock LLVM 23.1.4 for defconfig (plus
coverage, virtio/9p guest and debugfs options).

Thanks,
Wentao
