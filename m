Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639071;
	b=XO8QzFjOHXrl1GaN2ILr3iYwGzbhjGuWJHcepNpRfeIMxeShXaYSWsaDBiKPK3oKV5UQ
	 9qgILJKMeO+VbK0X6aPKknRERlCZpbqcqwdj0hO/pdjfPqE8sCJuBW0x4Jxd6dH1JnFMV
	 TLvx5L/3Cx0JfaEnWlJTomE3SwUCpcnPHghDmHwkFtcqcWozJKCj6S6Fwm/cTAXCBonV0
	 Csv4QpwBE0ghsW1Eh2v3HlkXIdKL46MZd6YLFURHlLkcqOO2JMfkWEKJ/I4ahiALYgsyv
	 Hmq8hLkhB40Pmqhxo76Z3zZ64bN4ZH/Bi1luLprXeUDkJ5YEeGvPfi4SzsWdptqelfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WKgxeLg+6oh/v0s4iXFWkPKL3tqflMGRsQi47SAUqRU=;
	b=PGeJpa5JdvBflQ2GmYflhQcWfjr1eGeEwANcBlwrb19X6EOescy0YWzH7m9tqklzQK62
	 52HwHSvgB3pUt3uABdjeTBi0s49c4Z+jW8KEKnFfpx/fwAABB6SaFH+Qni9E1VQvGzOYt
	 1bA4EOtBf7Y5a2d/6bedRgUPF0u6DvPfS7KTOu1cLKNwaL8Pe1t1ZbpAtEHCSoy9vrcsJ
	 9UZkE+R7K7MNi7E7eFESE2hVDuTXROZ3wq7sczn0kN6Lep/UlontBTY/P+e1QgDjGwypX
	 a7pyazcT/NHTbbxpFoYFiFc1gbnV01lJ2od4heBGIhI7WzoR/CDB7ZwBH4BxldmSKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=imHd3ag3;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C5C606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C5C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=imHd3ag3
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6e560e00a86so4303630eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639070; x=1799243870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKgxeLg+6oh/v0s4iXFWkPKL3tqflMGRsQi47SAUqRU=;
        b=imHd3ag3t2DPDqTaA2Q6GQgw4prrcpzq4Qpzc4jvrtpHDT7oLZ/mv+ErqzvlmL2v9W
         SAudFxQvSzELmxSfSHHwjtEk2Nunim469LKpCVM9LW9Yrq1GHgGah99Lm0sBmo9Bx/vo
         1cHTWfIB9zdiP4/xBLW/qCqUs/fwDfAMhz7WqInaoypveRgBNUn6PH6cWHvEKNxr0ymM
         qI0RRVFKntYTmvfaR7z5hHNvg1NzA2W9qHZ58/+tBM5O4jqMm/8KyMSXE2iUHZVsQ+8J
         Onl8rfNPZYIO7UdI3rI4p1sWELV4T+4NzeYMt+vCojwALc3+8wm2D6ig+it5tsiTaqhX
         ZOUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639070; x=1799243870;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WKgxeLg+6oh/v0s4iXFWkPKL3tqflMGRsQi47SAUqRU=;
        b=E21pxeE51WTP2l/1uYAaEljfQgEUDAuS5Jcf3vTeHfeadtF1/pBauJ0mblcIc2eSGh
         Y94qS2IM7c6zdnbr/gxFrCAes7xuyV4CcDlmIvzqaqnDATtc0swfFnKzOepxoft1CP7a
         fcc4fPfoPOuO7OIVUYaxq+rv9uvGKiqjXpbJuaAcBZtxwinQQkGw3/Y/fdCXc/jnIWph
         M5H43un2aahErK23f/PI5hynA1tUTXsRw0V189Hn/bbQJcKEcsq8+LSuelnAWGKFIH0a
         UQkVVDVx8uSkp7HYRM/7aH8jQKLtpfPbEEETMNBUPrqk2RQLfKQbhDF21jWXPs6zM6wR
         sPsA==
X-Forwarded-Encrypted: i=1; AL+hErFmXjOfG3AbjsPaeTEjBvy/9Yk9H/LUWEcu4xEGAvQyi5gFAIRBHU6OTh17zNJH9aiMKb5EUmEWu3MzSV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHeN9F+VrLLrSGUJjO3XYW5si6CILI3OR0LlMCEtbvof4zXIv/
	Rm8RsexQBgmy4AxRK5PdCX+wxM/rEIgLtPgvnoC8aNkMlZubGhF1le21
X-Gm-Gg: AZFdTZeFw2K81coTsnQw14NMGhF7ZGiI23iFKxOsR4TJPe8Z3ynFcCoK5Z+Y8ykg+fs
	qs5ztow5hJj23wp7oNuiKVyskhYEboUsL8xoYg5zS8DOVDnZN5KXaTqBBkFruG8FTN0SQYt1lB9
	s2Q4WtrUTjmPzAPsF9yvxNDwD+RUfGYUiYs4UZsztkRBSBBLKIb5nOuBClUGRs2hvEK+30l8kTs
	y1wban1LQb2fKuf6jraWmsDk3V45AeOfsvjVu9zDWvFmsM4e8+krebpEla2UkS+yFMyTLRJ1I05
	oLFQAK7rmNyGNjomKeRDCV7piJNRlyUsIW+/BgHg+ZG+Ty3BOoGuVXjmNPNNJw4IcMkmtP68Ruf
	+CmLm38zaxh0lg7BJqNefwz7/MzFKZd1Yz4Etq7f6769b+AVrrevLOohJx9TGy9lCVIlMQgo9Wv
	JqTIEvvQdVFQGWidrNl2H7ulvgHKfn0cNTkdrr1QOz18qoUMcxy5OnIq8WHC7hYdySDACZZrKmT
	GF82O4QVPLuzGUJgapJAHfTWfIiwiND14C1WXWJ0sb6usXxtBGpkSI4DKjxmjsidLxyRyI4Tq/4
	H+xn/FK24J9DBfmOr4nWGlqaW5JGayFP/Lz9LqxXKTnnazhoWaKWC/9mbV6jsXugTW4vWIglMhz
	8AFu/Xw9VQn7YZW3GpQ==
X-Received: by 2002:a05:6820:859c:10b0:715:21d1:b70 with SMTP id 006d021491bc7-73abd9e1060mr14931789eaf.4.1798639070100;
        Wed, 30 Dec 2026 05:57:50 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:49 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 0/5] tools/nolibc: fix strtol() and sscanf() when there is no number
Date: Wed, 30 Dec 2026 07:57:42 -0600
Message-ID: <20261230135747.406694-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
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

If there is no number to convert, strtol() sets endptr wrong, and sscanf()
still counts the conversion and stores a 0.

v2:
- New patch 1 with more tests for octal numbers.
- New patch 2: return directly if the base is invalid, and reject base 1.
- Skip strtol_no_digits on musl, which sets EINVAL there.
- Skip whitespace in sscanf() in a separate patch, with a test (patch 4).
- Drop the uintptr_t cast. It was only needed because I used uval for the
  pointer.
- Fewer sscanf() tests.

v1: https://lore.kernel.org/all/20261224072826.255416-1-danishkhateeb03@gmail.com/

Thomas: your pending overflow fix still merges cleanly with this, but the
SET_ERRNO() rename has a small conflict in stdlib.h.

Tested with nolibc-test under qemu-user on x86_64, i386, arm64, arm, ppc64,
s390x, riscv32, riscv64, sparc64 and m68k with GCC, and on x86_64 and arm64
with clang. Each patch also passes on its own on x86_64 and i386. The new
tests pass with glibc and musl.

Danish Khateeb (5):
  selftests/nolibc: add more tests for octal numbers in strtol()
  tools/nolibc: reject base 1 in strtol()
  tools/nolibc: fix strtol() endptr when there are no digits
  tools/nolibc: skip whitespace before %% in sscanf()
  tools/nolibc: fix sscanf() when the input doesn't match

 tools/include/nolibc/stdio.h                 | 21 +++++++++++++----
 tools/include/nolibc/stdlib.h                | 12 ++++++----
 tools/testing/selftests/nolibc/nolibc-test.c | 24 ++++++++++++++++++--
 3 files changed, 46 insertions(+), 11 deletions(-)


base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
-- 
2.56.1

