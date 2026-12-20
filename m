Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785780;
	b=TOTsUUZYB5xgY6NfPfYg42GWQRnwG1n8ciALCfcfchxJI1odiv6VyFywqWf1sOlyDh/8
	 WkjQCXmy64h8zxFYHc1NO6X2gCqyZaPm1pgfR6RHrUe9OnaaQNDrk31lnp84PXJbCMcps
	 S4ZYH5CaS1Yw60TBu1nXl94qkzd6Nk4zvYM4xu7TGyOAMbKiGHLc4DMmACBCnB3QTh6Cf
	 oxZS4bA8Wr/UCgBmfdCifOfmGXKVli9g4w97JFcwwFh17UjscBAtHrF5YuPcVjJ6+PHIC
	 L1kRQ6dyTgutB+AcVrlGNJClfjLI8G4MvOmWd6T08p6zLKxHFuDzPHhANONU6XDBx3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+vHXSf45pQ/n2rvKzQwmcoGwKcbqHLeYEJBaDJHjck=;
	b=TTETHrf/WP6goIO0QE/LOY2sZnhJjvzXFt+TJhsPAA0g/u4EUrteaVpBGq4KwgixjfIE
	 iPhcLF3NarqH1Devt+sw1CMO7EIi9+wKfxkEsDAwDilt7a3m+4LEPgp9ICFOk3AGP7q9p
	 twSJzirmAAHlO0zJAbL3QMtYUOuSjt0svBu/Or7er9TLR9jmKhiLNE2K5n+O5q01oP9EN
	 ZI+Ihdp6pPJSpGIVrfWMwcIgNekBcbwiDxqF0AbYGIGSqBv2WI+5Gn8/5AXrs2mPDAwvB
	 w2zeRZWENsqsMGz9yU2Dg07GFUtne0fDc3lNUMiGdPX0LzDZq4aAw3UQKFHYFDNysLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrArU9LT;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68D0606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrArU9LT
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1562853eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785779; x=1798390579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+vHXSf45pQ/n2rvKzQwmcoGwKcbqHLeYEJBaDJHjck=;
        b=PrArU9LT+cuJyKvGd/CC0qoUt62cmywY+0uSOJmIU7Devdz+xic6Vb3vwsqiwri3Ih
         NI1KpsVegNnb04RzVmfggOr6nFugj7UY3RH9ZqfslBfs+TTFSGovZiiHnPMK61yNyCOF
         31ObRMauvnnZzhvN64CjTHl1hr0RCKNImqrIlpr81AzL0/Nx6+zn+XUFvkwQQEPPeE7h
         YECOTaSQys1Ow6rr9BZasZhDcOK9BzM4RQ4WFSJbsZU1VTBOatyTHNzuLhuRSU6nxK9u
         C25rOdSaZ/cDJqbJW5UvWypdswTTHNNHyZWwuG06Mrm4bOFuj3qx6D4sa2q4mS0JdC/v
         LlYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785779; x=1798390579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+vHXSf45pQ/n2rvKzQwmcoGwKcbqHLeYEJBaDJHjck=;
        b=D+mGnciwSaaa6slwuKmX5AvH5ok+Mji/VNEq8uiieHeNkbQ6Smx1AGdxjJVucZxmrR
         Idd4fDzkVdDqFmTGNJrPw04ZnWNJy6DU+sZarFzh94UqsMNEBDC5oc/TOleC7LYxJ2TL
         xdkatyaD2Rh8L11WYFJn7bG4qpa6rbIAroUe5OMCc6+JZLdOuABtb9MJygePBPaNzTJR
         lmPLSgnRTj5hgwycgFPU9UFzennXlhMk5PPDC7ZlLcuhiw8mjlktSNzWrK89sM0+zsSb
         xw3JzAOCEUqNatq39xTawBgZNEFll8gyayG9vpIgowZK9oMGcDuNZ3bHfiZTJmn8weYK
         fpvg==
X-Forwarded-Encrypted: i=1; AL+hErHmx8R+KOEZXy0hBft8bXr6gTSR/f+ksYnrXT9lnyOuwQdrBfGp82wW2IB8rVsRVtyEl407X/tVc0BUpz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvpabJ5fB7CYrOWuMD0gENf/TJvh/Bcj7lkX0DCR8SKjO+gCLP
	WZTRLzb8tN92b9BER/84xYe9qTZkO+CKpaWxtawxC7c3EHIIhEoEiVay4M9lNw==
X-Gm-Gg: AZFdTZcJJ2aofeD4w93IZ6D0I+ditob31fd1tr28C7svw21mAyVdY7sIzx5b7b9j6Qu
	WNFQVGRkVfjIMU+j4sz3aCRxZmciVdRko4GJ4aXm7RJZyfHPJVHe1/YYFM0/D5V5pnGIaDjBtKS
	Pcw3Q3Aw/qdOGYI8e0QAN5cD9rFaKH9mqAo1ZnnAjWSjydgKCIwmqpomGtIO+seo88M7DeAdxNu
	pCC04USz0ZW/Hz4ORx3600cMelc3f3YqsJ7JihWkFXcKt8jDvRjJ4udpPgK7XoyQMX73XIWcCP2
	bOwXeq0LRCtWuPtfXxV2qVcow6z+uwyjNN6mjqnNzQ8e5raSpi8P6KX8xaYw1CqG81fERC8XMIy
	inwH9/GoXtOywIGeJbEKdxsS5VJeihhLnRcHiIyT6Da8BKUX5o4/iAOU+JuWq9V3lJ5Vd53wRYz
	wigaSANIPCjfnTayJTRzmNggAplGyUhHoFnjCtSspE5IGLJfSDr0xJ2fH35y1JuIXl8+Xl/NHHJ
	UWuab6o0ocqiXvHkIRoEdx71NL8U+SHALTaoUGbDprYr2prbTAA4YbwWFruvcBNDltdngpT9hWj
	8iLm5kIVdhnwLpdRhyhebSdpuaMDeQ==
X-Received: by 2002:a05:7300:f692:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38a9a362dc8mr7392292eec.27.1797785778826;
        Sun, 20 Dec 2026 08:56:18 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm16516250c88.14.2026.12.20.08.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:56:17 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: geert@linux-m68k.org,
	kaloz@kernel.org,
	tsbogend@alpha.franken.de,
	Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 1/3] MIPS: Use the generic ELF definitions in asm/module.h
Date: Sun, 20 Dec 2026 08:54:34 -0800
Message-ID: <20261220165444.2601479-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220165444.2601479-1-f.fainelli@gmail.com>
References: <20261220165444.2601479-1-f.fainelli@gmail.com>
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

The ELF type aliases and relocation accessors for 32-bit and 64-bit
MIPS match those in asm-generic/module.h. Include that header and
drop the duplicate definitions.

MIPS already selects HAVE_MOD_ARCH_SPECIFIC, so the generic header
leaves struct mod_arch_specific to the architecture. Keep the MIPS
relocation types and accessors for the special ELF64 layout.

OpenAI Codex assisted with the conversion, testing and commit message.
---
 arch/mips/include/asm/module.h | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/arch/mips/include/asm/module.h b/arch/mips/include/asm/module.h
index 724a0882576b..a6a881d258b2 100644
--- a/arch/mips/include/asm/module.h
+++ b/arch/mips/include/asm/module.h
@@ -5,6 +5,7 @@
 #include <linux/list.h>
 #include <linux/elf.h>
 #include <asm/extable.h>
+#include <asm-generic/module.h>
 
 struct mod_arch_specific {
 	/* Data Bus Error exception tables */
@@ -36,15 +37,6 @@ typedef struct {
 } Elf64_Mips_Rela;
 
 #ifdef CONFIG_32BIT
-#define Elf_Shdr	Elf32_Shdr
-#define Elf_Sym		Elf32_Sym
-#define Elf_Ehdr	Elf32_Ehdr
-#define Elf_Addr	Elf32_Addr
-#define Elf_Rel		Elf32_Rel
-#define Elf_Rela	Elf32_Rela
-#define ELF_R_TYPE(X)	ELF32_R_TYPE(X)
-#define ELF_R_SYM(X)	ELF32_R_SYM(X)
-
 #define Elf_Mips_Rel	Elf32_Rel
 #define Elf_Mips_Rela	Elf32_Rela
 
@@ -54,15 +46,6 @@ typedef struct {
 #endif
 
 #ifdef CONFIG_64BIT
-#define Elf_Shdr	Elf64_Shdr
-#define Elf_Sym		Elf64_Sym
-#define Elf_Ehdr	Elf64_Ehdr
-#define Elf_Addr	Elf64_Addr
-#define Elf_Rel		Elf64_Rel
-#define Elf_Rela	Elf64_Rela
-#define ELF_R_TYPE(X)	ELF64_R_TYPE(X)
-#define ELF_R_SYM(X)	ELF64_R_SYM(X)
-
 #define Elf_Mips_Rel	Elf64_Mips_Rel
 #define Elf_Mips_Rela	Elf64_Mips_Rela
 
-- 
2.53.0

