Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146914;
	b=gly4hWJSObeznwWDn3xXnlfDL6Oz7R6j5L7EoRmSjf40VjmHmRmyFPMPi+iVD0l9Qws8
	 9WSsZQBCo83/jbVDCbC9OPa6pYQ0+i1+kp0gFbJhNIqkH1gEzsRSJGCaDPffXD9/UH5C8
	 K1rgdDqfc834zlHzcWRaNb3FACJWkvkf/6tUmSb0RFZqgZ9jhdH0TCf9HhcjFDXnIrerB
	 gmkkftMmJoDUl4OgjKa4aCUrt90MWpAymnzqIxzLNAagIHoLzSeZ0sC0fpGikVUy4cyoD
	 UFf5S2LxscSSA1GSCk9bAaXZNfr5i8iglw3jexV0c8+Fgv3TC5/Ip/nxfEVYqg94ivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5/ut7xaOdDPpfL7l/gjdXrl5N3CAyUJeB+n6QU+Dcjw=;
	b=KIDUS1wExSQi4jLRjbWPuGuJLSUuBJOXsg66oehlQoGZ/g330pWG6XzKnpacnG3BiZng
	 atFuECpPvGaGc2V+VTSYp8A/0jfgWa7pP6b8yjPUVie0aaahltCMxa6spYnSLRUQxbyMB
	 tvIBnksJubZg8mdy474+IWzTsZOedRF/oDq0U8putNBs2hIFZvsJ/M1zrcRrZXj7NdRH3
	 UddL4LSyyBvU7gJNBkqeu/qyaCemPk0KXA/HqGy/mBn0xOPRYEwXwZuYFK/WT7vt7EHpt
	 ofqeQGekLLWchPZfXDiN0woW9XSdtolS4Fb4+Oen/1NNdFzRbdL1WfGoLjFxj1RynVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b54tesow;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF79606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF79606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b54tesow
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04e3bf46dso19320685ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797146913; x=1797751713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5/ut7xaOdDPpfL7l/gjdXrl5N3CAyUJeB+n6QU+Dcjw=;
        b=b54tesowFJhnz04jLqbcKgdRmrcfS7YEpcguN6SUhp0AetlkzIB8sU26qpTS6gKw+n
         kpReSySZ6Z8RnEPLFKFpiLFcPvggQGlUtqvWilhKlqNr8E+FIOv38qAwHfwuOs/JCeDQ
         fcnFjshptG8cwRknClxBo+iRvOA7l3t21ogUPr3wvHHEoNXSZHef/DD//T/N9U0GMHWu
         JX7zHeET2+ckhGB4v4+nZ+W8ZACtlzdbncg/TsXjC6/ezWK6MlNkYrr3bbuEuKKpARV1
         rz8NTNVyS2E6SnPTgqrTWO+jHR+GaMXLoi+CVZqDSxDRDExMEx/Mrby2tEF6az4arHkE
         SQlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797146913; x=1797751713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/ut7xaOdDPpfL7l/gjdXrl5N3CAyUJeB+n6QU+Dcjw=;
        b=XYNS165/oXU8UfV/19BqSbG5RR5in2yCcpmVn189uO46KBk9i3g6d9zO2TEPkqYvZx
         LrSSNggyb3hwlzzwcU8gRtle+r/nVzPYKcrGsgF28lOgCqSxdbARGHMszYs4O2C5Low8
         IjOPwFatbh7G/1thigNMjy5vs5b9ZbgM+2cY4Z8HrNd/JNsQOB46viKvWSSYE4UXsuH+
         cj4toPCAXHETMkIKr5NlJauGdpLb0HoHyN1S7eddq9KfShR2YZnARMxKWPJXmbF361rj
         D3Jp1q8H8+VBwCxtlxBhTmc8jceI6FFcGEGKusnp6GKH8DObEbplAjad/49bnQMKrHTf
         /vHg==
X-Forwarded-Encrypted: i=1; AL+hErFcSQK17X+7+jRScyyjTmnb17Whhc4ynZnhYHlKXp4YNkRUoOlJSIcDrLQUVn6zmmqHBOgQWIhHxYUl9xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF98HgS9yLmJZD4YPzRlhs4OFzEIKBJ1g9fKyb+i5zSKlLZAlvg
	qda/Q6R6eObq7Eud7LoWV5qV142XzxoGKQ1Abs2HxPiP1OoJSPZZbINc
X-Gm-Gg: AZFdTZfpY4cWzLGoSB1IKT+x/JfPnvK0nIZcZ7QH6zXEb2G5P/b8bmvsOmudNVq/jfs
	enLHZzy6ULS0FfFpeVPXHY1jhuJhEUIZ681U2hjGi2TPUeKsumiaZc72PNjYs/WYDZytWi+6wnw
	3PrZLy+4yNMOP5gZctD9DxOde7rAYukLtn4zH28S5MC/RcVGNxpVfkKSRIsPCMqDYvyyp639o6/
	kvYKLclRJnLKBSBK6n9yxepHULY2zcxc1hKcYMSNWtiWeHh8I4sVK3/osMp6Q4DTUD3I31/G9wm
	VPzuMBQBEewSW0ia1oLxZLV0HrBkKaMoHYDm6SjeZLrAVF8+o/I5faveyK3GuzUQpXa7D9DK3Hv
	9Xexol7qn853UeorAnBRkqXAkm4DJxPsUFTlOfL6+S+QMCMFXi02LoRqs1VCnohOUcgZfIPC8Kj
	EogzFMKgtywkSjkmTyN490OcFkZJtXkCpI2ziSiZ/0NvpNa+Igt5aQdZMceJLFEQ9qcAgJkkdlK
	s3GEOn/sVvtKCkLuBRv11kQO1lOsH7BDC++KNfATVml4Q1S3U9J8DlorA/Pn0FfAh1QooY0APFW
	3eZiYXnpymbf8a6LVhBn/vc/BQaM46Uehlcrjn/OpzKDlle+Gmcmj9g=
X-Received: by 2002:a17:903:2b0f:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f4a9516860mr20546245ad.25.1797146913278;
        Sat, 12 Dec 2026 23:28:33 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e23sm13864485ad.42.2026.12.12.23.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:28:31 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Date: Sun, 13 Dec 2026 15:28:19 +0800
Message-Id: <20261213072819.2694518-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On 68020 and later CPUs, __fls() wraps the bfffo asm of fls(), which
GCC cannot evaluate at compile time.

Use the asm-generic builtin __fls() instead. For a run-time argument
GCC emits the same bfffo sequence as before, and a constant argument
is now computed at compile time. The kernel gets up to 3.9K smaller.
ffs(), fls() and __ffs() stay as they are: for them the builtins
generate longer or slower code.

Suggested-by: Arnd Bergmann <arnd@arndb.de>
Link: https://lore.kernel.org/all/affe7da1-41aa-4710-bee0-5e3c2b8a8dfc@app.fastmail.com/
Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
---
One small cost, from a missed optimization in GCC [1]: _find_last_bit()
in lib/find_bit.c executes at most one instruction more per call.

I have no 68020+ hardware. The ffs and bitops KUnit tests pass under
QEMU with GCC 8 to 16. Finn, could you run them and find_bit_benchmark
before and after on one of your Macs?

Against v7.4-rc1. This patch also applies on top of the ColdFire
counterpart in Greg's for-next branch.

[1] https://gcc.gnu.org/PR129143

 arch/m68k/include/asm/bitops.h | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/arch/m68k/include/asm/bitops.h b/arch/m68k/include/asm/bitops.h
index e9639e48c6c3c..861d6878eb929 100644
--- a/arch/m68k/include/asm/bitops.h
+++ b/arch/m68k/include/asm/bitops.h
@@ -549,10 +549,7 @@ static inline __attribute_const__ int fls(unsigned int x)
 	return 32 - cnt;
 }
 
-static inline __attribute_const__ unsigned long __fls(unsigned long x)
-{
-	return fls(x) - 1;
-}
+#include <asm-generic/bitops/builtin-__fls.h>
 
 #endif
 

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.34.1

