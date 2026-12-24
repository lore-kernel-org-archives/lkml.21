Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145758;
	b=cq4nq64r3yGjSC7muNeHstetTKXdlZQRmwiJzH+n8+/XRsXjOgMJ90IfuPOMnPAkN/wN
	 flckjRNiaGN9D11YdCcwkZUyvoBXO1IB2l6Ogpvzd5g6S3BPCpFD1QYoMh+ug3+JiEflr
	 ASWQGn5a64pHQKRq4YDTyHCyLc12S0NnU2+l91483lI5MJJaVLF+00wd6AN8+56wgKFqK
	 +Kyt+63nlKLlrJpq/Ag9vjU0Di5/8KQVbHVLsGcUwAjvxGlIaVG8F7yeUrb+cQCiUYGva
	 raAqZLGSgadCqHI25sbX2ALBpIy/1UNzEhn1DBP78jsd7KgBqWgBZPJ7kDxZAlvC+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
	b=KoAmZOrBx203q6uXdOQub7jLDpzL5IIClIhV6gsRx1NKJz03IDu6l+VQx1R+1in3Dzjx
	 g+oADcU0PSg6hC8wp/GZ6wyH1Mow7Ilwymd7zZ4eFH4vozRLKt8412/rzSq643dgZxf6F
	 GHUWoxYWE0FLRdWNMAKsn5ZegIkbjbRkzdU/k7kVjtDFVcZ/QlvWahHmxFIXCmpDRiXVY
	 6lTZVwEo0q7bNTE3SoSIi00uQLlzkJVX9uVBQlMrQDo4lhxwkBL1JSKqQn0eKvzLMYrHl
	 fo2bmC9afH598/ArdIIEj+bFm5lRugKF827zszpjgELJ9fcCGY1rGVksVRRkAZlcsjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdtFRjXn;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E2F606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E2F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdtFRjXn
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2238154f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145756; x=1798750556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=GdtFRjXnVBz2TKXXzyol6TtNMfhiE9kyjxtzhRzpqmWys4gOL28oGPr/VuS4LxzKWN
         MgIYU6Rvlk95zamVyfZ/vVSfptmpWEtkrIEuGMtSVUqu1H80WJ7AzfsKfCsFc5m6uYzK
         KHxkxnljPpeVfsKVENeTqBkFZP2rcZg7ghFWRfUwpbmexxd+Tb9h4AsoLv68tuzioGPm
         G8ySnLpTXRsXK29CniphSOna8yPHNUb5ln4Lw9u0Y5AzmnMk9CjYCXBm+NwUayZE/B1K
         083BBM6TZJ2v8HJeVN7oDexAfmWL2y/DgpWVsZTq5kvZOX1F8OtqjxNaIGiISHffVfRy
         W7bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145756; x=1798750556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=pkik8B9SUsvP2+fYinF0jpzENXP/3W3IrSS2BmoaNP1J4kKILbABSo8ASslT5ID57R
         mFyBnmk/dAWoEEFEZubgSk0H68M97y2OiiH8P14VpyVgRdgY0RbB/sUeh+FpthBfEkQF
         lUbKFVyQEywcVq68BrxdKFtemK67cgwYlsLHUu1xHjp5tHI0ktf4BOT96U9G/6hopx58
         xURR7YOccEVRYqM03tHvgjkgwB3DbaOUZBANK/NLR1MUHRA+y349eHvdtBR/2R0jQolw
         5wW7AjhwkxBnF4VIcNcQNb7yMcEA2qFVxT2jlk2JENlreMp6qinbIeJUz65BOlnGhotZ
         eDJQ==
X-Forwarded-Encrypted: i=1; AL+hErEg8SW3KoepYec7n1FJfDFfr2at+8eKavukWW6WqwzaAxpjV2agVFFesatC/nv3m8nqWZ4Vj1jYq9D8rOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+AwU1uUkVJs7TtYAWSE4Cqvfe5Tl6Nnj5yljvX0z0mKOucns3
	ffv4EPJlgCQRa6c8Z0V4IovGh/8X0hQhaV3DIzPOphrVF8PvstQ8UoPc
X-Gm-Gg: AZFdTZdug3D6aSrYlmNGTUtL1yK6N+kxXoP1LSEuJf/hML3+FgvNbK8s9OnLtNcq1jD
	CTtWaWM2auKzTktRZgOWUDz4RjVbrH1JJtj30UhAMWASJ6dbsx2rjUwqtXdCkKTpaSFj8ty4d0I
	E9sUd/MaYQUxvlxQ8G6f1F7hIf/l6l3TqJsMrJ0B3h5bo9e8H/7r3dg7eo+oVNjjUGdG3/OnInW
	gBfBdBllQ3sRC0W49DNlINGHmBh+/cA8+6OfcEXH5kFvcrDLOxLkRB4SzD1rFPK8LMZHh+zUbKR
	kNFozBkkLlbBWBpHn3MxoSNjMB9X7nRpVcd1nOPKMd/dhreGhTsISSD1/3Q2Tk2Y424XURvv//t
	VAGjc41VphycxN3XtKHdnsh44/YLWOoI8hciCGVG94TAOn+q2+0rcoumoNketLGsUN7zOEm++5T
	4/qev+ZCbxX20YA5mEM55+lcsMXzLMZ3jpNZcK5U2fFKt5AhxcGrUConaeEpv3QWeU1f881f95J
	sW1BC3IjIDQUiVumais5xDevuzUHc4gfvdUc3ktTL/TuzlRJ599LBuQi1f/iBvWWHZ19jgxjmJ3
	ihjRn1kfFRUP94gPAgaU5l+F5FanXGuygx1CvFfKSC87ZtqHrKpYzUW6r4SSLJqwC/aGE3RuKm9
	f01IyY0+vtjW0Y61nwshR3ZaRj63XKKw3Wx0BnAfM81ZOQUQ0nqjKupaQ6xJivkDM44ptmaX5d8
	PleBLApcya5Hf0kRo7uQHgIIuSNFkXbzfYfiyn3wpHmbdw7UsOmtMY/8K0hAofYqENgtCr8qbGd
	Bw=
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr4457252f8f.41.1798145755965;
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Thu, 24 Dec 2026 21:55:49 +0100
Message-ID: <20261224205552.40369-2-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

Since commit 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig"),
clang stops with an error when it builds a kernel for e500v1 and e500v2
cores, because it does not know the 8540 CPU:

  error: unknown target CPU '8540'

Commit 4b10306e9845 ("powerpc: Disable CPU unknown by CLANG when
CC_IS_CLANG") took care of the other unknown names, but missed this one.

Both compilers know 8548 and clang maps it to its e500 model, so use that
name. The 8540 has an e500v1 core and the 8548 an e500v2 core, which adds
double precision floating point. This does not affect the kernel, which
is built with -msoft-float and does not let the compiler use SPE
instructions. With mpc85xx_smp_defconfig, GCC 8.4 and 16.2 generate the
same code for both names in arch/powerpc, kernel, mm and lib.

Change the prompt too, because the option covers both cores.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ec..0b566f2e9 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -222,7 +222,7 @@ config G4_CPU
 	select ALTIVEC
 
 config E500_CPU
-	bool "e500 (8540)"
+	bool "e500 (e500v1 and e500v2)"
 	depends on PPC_85xx && !PPC_E500MC
 
 config E500MC_CPU
@@ -259,7 +259,7 @@ config TARGET_CPU
 	default "e300c2" if E300C2_CPU
 	default "e300c3" if E300C3_CPU
 	default "G4" if G4_CPU
-	default "8540" if E500_CPU
+	default "8548" if E500_CPU
 	default "e500mc" if E500MC_CPU
 	default "powerpc" if POWERPC_CPU
 
-- 
2.54.0 (Apple Git-157)

