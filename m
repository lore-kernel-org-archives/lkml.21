Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852989;
	b=lu0qGnmHx26BffOhzvIjsrjzYiV/dHwbWP3QMdejcGJC9Z1sSdWYuUfNBl+O+YXtxlcV
	 MsvZU8Pl/gX/iSdcwF00B41MuIGuWvGYdwDn1EoOqV74NG5BP9vmbt4Tw2i5jSOgpWfe9
	 Rp3/UOEyhrnwoRg+ZJNBjZHbSWSR1n099s4QprXeRZuthlIErDjOZobA/ZrqIOhq7LdRl
	 GIy8jvhIv80spSYrbYwIveC5/J/Fpru7/5MuhDtrmQ0Qlm768zp3wNzdBupBFKon4YPlU
	 bKHMl8EBCKsryHeHyaJQt/u5/VVJiESQl3XEKV7sjwfVDP6RWEhZjjFu+S/kYEF734w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
	b=ZUuDZ4nN7vrwyukTKPHziGV2/GtDtdcZ88JGRqFmjcw7eZMOowCuIZ45o9SCK7zLjBcK
	 dUT9mK++od0yI1aJI0JDJGwdZTw60WY/3A/bDcY7XD3gh5H26sVOnBkF0asP7Xg/YOQuU
	 h+IXtC2izPzhUS4VrCkJzIBPnatYSaW512Q1qfJf/qZOSslsbnNHgttoZj6qKWiYKHUVX
	 FY4GpMF49Y5tHiyX3YJuhm/y7X8wGhBmqnw2s1HZcZhQxVj8MdeUPsw95mudFRvMRmYCp
	 EgGqGBUNvAYy3jA1iv63KBs6XAYIAR274cUxcEsrnFMMDSsmA5jzucBAYp6N5NovYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEDKz3bA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEC2606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEC2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEDKz3bA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1203850f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852987; x=1798457787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
        b=IEDKz3bAayr8KtNmpMcbmk4jq8eju3uPOffT/u3zXSLk475Qn1gzmYXYxrk9lXR454
         NymJT7J0T64gjqajmrJ14zIZmQ3wnxJVuZ+HmLuVyC9dolm0ba3YJMF9ixVbgegNuWYN
         y/Sv3im+NDzvKvep956Q8YLQVq9lIuHyCKbcxWof/Wyv7cBqa8E1jlcV74DDauTSJOrG
         2MSsrZAze3MPSPyAhr1luOPfS3HNwPg/FtuukcI6iXppQD28yebQKotOJKbeMOkczuTN
         UC9qFstfA2BoHrzDoqVOW2CrUx0YnkU0znZaPjNW6LJSTCxsvjuZeAcS3I/21KBBtv3j
         oEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852987; x=1798457787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
        b=w7TWEhVYakUi99Sf/nv/kiW6viuBxAmCAiVmpwsdczo5BnPaIToMneALRJi64mp4/S
         62ez0ud67jN7uH4xZgmae6Bae8bMNgTQq5LxFiaBz1VzSPZKodBl4Q+kaxDSlVizk2lT
         tCYN23zn1f9gailJC9G6EYmb+e4MyIjwz4SQ93BopuyEUeq+WdDTh/AtyILIj7oTIctF
         Q0AOAvupQEeMRPpp/rfAAWSwwMzQ892Rd9qK3ktcHXrh35W/SlzhYI75/1tTovSZ7d5v
         Lag5fQjJx7d/RDjwfXCCyBU3+kF9NZU2EJAkxrZqknV9H1mqPmWuwa997TBKOxyOwO+P
         BblQ==
X-Forwarded-Encrypted: i=1; AL+hErGTDJMEjtcWSk8VwY0vWYn5I6dSOVGsuMRSxRmsL/q+IDitkhJEc8pRFNYaZKCa/tYt5O+7D54KcuUMLcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0T9xrKGvrVRmQE3puVrtZhXFGAsLolzEWll95b/XE4xpDgmVM
	g+2is1KOyz4gJBbXzw/a2gXig5MEsUqxe/FxayaLrMs2+uAVQ/fso1+R
X-Gm-Gg: AZFdTZdj70Eo/9YjM+uCSK1QMF8a3DuffSUNFVEeWyr80W6iHhwPAsUqn7QYPbW1CEO
	btBiQKXtS24vgZmH3TuLdOKQTQqjbBqEuzLwx1oC+pqBfQnEyoLZnVBjKIWzYso36o6giw/4uSB
	/f9KzP3uDVtynFYwzgrD71bXR3FksZ8ZcgAkIYbNoD7dCI8Dcc46FA5zi8ZPnLmquNMEssAaKaK
	5r55WhmN+7fpgdgFhYkkwrZzUZ+amIiuBB/ngDo6uR+WjKfr0LDGVHVNX3xCfxeCmNLARtLWjL1
	wRCLJKZj9rMEzLeMcX7VI3itj7NKUsJhjz6xlPCI3QZtm5rQ7DXQ4el858VZPeBFRJQ3booswzC
	bWshvZQ+F4d0CiZCDG1pgiVak2dDeQ3ucRLbfBmG/aM20SKK0nI36eXhW1eT5+yX26FimOKDIea
	MIobUddvuAhbRY31MK/yOnSJDNiWJAKUFXpd/0Elstd3g2q7FNdsfzlrS5yFmstCHAgWSRZeNYd
	ajjzESEQv0E45sNDMQ5g/Awz8+Mwb3jZdpIZTCF7X6ljiVNbiAVKvNsHO/0GqCmk8gGOGZ10brk
	N6+C5T+XvOMWQ12/Tgu0w8aCpa9NBchwCSF2htViGWm/aS09DE62Kpq9YoJVITcqdpYY0QB0Wlh
	L1l9dAuoh5G2a0uwG
X-Received: by 2002:a05:6000:220c:b0:4ef:d9c8:f7b5 with SMTP id ffacd0b85a97d-4efd9c8f8c5mr4447771f8f.44.1797852986549;
        Mon, 21 Dec 2026 03:36:26 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm10839888f8f.12.2026.12.21.03.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:36:26 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Wadim Mueller <wafgo01@gmail.com>,
	Masahiro Yamada <masahiroy@kernel.org>
Subject: [PATCH] checkstack: Parse RISC-V stack adjustments from llvm-objdump
Date: Mon, 21 Dec 2026 11:35:49 +0000
Message-ID: <20261221113605.3092575-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

With ARCH=riscv LLVM=1, make checkstack can silently miss every stack
frame. For the same instruction, GNU objdump prints "addi sp,sp,-992"
and llvm-objdump 23 prints "addi sp, sp, -0x3e0". The RISC-V pattern
only accepts decimal sizes with no spaces after the commas.

Allow whitespace after each comma and capture the full immediate,
including the 0x prefix, so the existing hex conversion handles it.

For init/main.o and kernel/{exit,panic,reboot,sys}.o built for
RV64, checkstack with llvm-objdump reported zero frames over 100
bytes before the change and 19 afterwards. The output matched GNU
objdump byte for byte and all 19 sizes matched GCC's -fstack-usage
output.

Codex identified the mismatch, drafted the fix and commit message,
and tested the change.

Fixes: 1fd49a0b5c43 ("checkstack: add riscv support for scripts/checkstack.pl")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
On the same RV64 vmlinux built with GCC 14.3 (tinyconfig with KALLSYMS
and compressed instructions enabled), make ARCH=riscv LLVM=1 checkstack
reported 0 entries before this change and 524 afterwards. With
MINSTACKSIZE=512 the count went from 0 to 16. At both thresholds the
patched output matched GNU objdump 2.43.1 byte for byte with both the
default llvm-objdump 23.1.7 output and --no-print-imm-hex.

 scripts/checkstack.pl | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/scripts/checkstack.pl b/scripts/checkstack.pl
index f8011e789..8373bfa14 100755
--- a/scripts/checkstack.pl
+++ b/scripts/checkstack.pl
@@ -102,7 +102,9 @@ my (@stack, $re, $dre, $sub, $x, $xs, $funcre, $min_stack);
 		$re = qr/.*save.*%sp, -([0-9]{1,8}), %sp/o;
 	} elsif ($arch =~ /^riscv(64)?$/) {
 		#ffffffff8036e868:	c2010113          	addi	sp,sp,-992
-		$re = qr/.*addi.*sp,sp,-([0-9]{1,8})/o;
+		# or
+		#       0: c2010113	addi	sp, sp, -0x3e0
+		$re = qr/\baddi\s+sp,\s*sp,\s*-(0x$x+|[0-9]+)/o;
 	} elsif ($arch =~ /^loongarch(32|64)?$/) {
 		#9000000000224708:	02ff4063		addi.d  $sp, $sp, -48(0xfd0)
 		$re = qr/.*addi\..*sp, .*sp, -([0-9]{1,8}).*/o;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.53.0

