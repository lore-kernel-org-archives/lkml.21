Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652053;
	b=FfFrQJ1ZLMkzWb1+9/Eh25RqsBkZyn7AWPNqjHEWd1QuXDFauqPxMMGi08MFqimLvcPp
	 Ok8MECi2joNXxkNy61VIKDXnD7aiJTLub18S6H4LqTYH2HE4IivN5Im6Fn/otxl2zftMo
	 TvLc0hM1lDyZZEbOPL33DO9LEmRMJLAidlJeB3DYLAJwAHcR3d11um7LhGYu+Y50MWDvK
	 GxHcWflYVca+CKJNvvOXvlCKehcvThCsALYi4I6AEfEvpQjeMJBeDYjS8dQ7aJMLs3t7U
	 YQVvTMIMcwGidw/1j4WPWaOHyqULzjVeMMeQ4Ju1c3mNgJpmkhXlPPQWrhnx8+5A1+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Jz9DwMgn/pD+nWhY0pdcL6qdW4sTLUyXSMgm6A4fAUU=;
	b=OK30CGncANmz0wrpuDyT/lhccGDfRPYb2Q3zd8x3fGz4qUlq/pYxh2QsVj7tQ/CTSBUd
	 v5qIXMbxZ1nCRfhhlY5yM145eA7c424YS5JS0c1UdwvjkqRea6PnF218w/7K/TxRz5Mhs
	 Bpa+M59T8enHphzQdHAmV0yFJhrDVOiwS6qCkNjMcYekAyxGP8hjUUcj5QpQitt31TS1A
	 yoRwskESUSl/8bFW74lg3eRego37uFZ6OheHB0KX6cUqrq8zEr4nF7Bm0o31LbbMezOC0
	 CpTZkoNtpegIZczcmffSmfWQQddR46OBqQKg9FjJhsH/ciyS5FnP13xnWkERqBMmIWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzwIJ4jC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9485606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzwIJ4jC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40CD1F00934;
	Wed, 30 Dec 2026 17:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652053;
	bh=Jz9DwMgn/pD+nWhY0pdcL6qdW4sTLUyXSMgm6A4fAUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fzwIJ4jCIpGOxuTgypnyL+iGruOUocpz4tRpwqdtjmrCo/PNH4dQWwFq5nnEusXE2
	 1wT5oOtTV0DolfQrOOIC0tMQzo6xcpcJtI7G+UpQtx1GnVX0a/N9OmpdJmdfw/8StR
	 Q/GhoRmr97QfbwCU9rwG2NipCx0e77daIUNgoIF4fXv5iHjPL5ObYBAGMo4Yg7SPcH
	 AQVuVDfOeQx9dAj38RL38CyZkLtxtzD8bfANzWgVIhkUH2nOyjedvu9MR0YeKbspcP
	 wCk4bTkMi48QkD1aNrXX5LiCZ4U4xJ2XVO6k4Wy+Rs/hUmYTQZvS3+S+Z4A+cd507o
	 l9/3ot969oj2A==
From: Pasha Tatashin <tatashin@kernel.org>
To: bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] x86/boot: Skip mem and huge page arguments without a value
Date: Wed, 30 Dec 2026 12:34:08 -0500
Message-ID: <20261230173409.3140822-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230173409.3140822-1-tatashin@kernel.org>
References: <20261230173409.3140822-1-tatashin@kernel.org>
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

A bare mem argument on x86, or a bare hugepagesz or hugepages after
hugepagesz=1G on x86-64, causes a NULL pointer dereference in the
decompressor when KASLR is enabled.

Without an '=' sign, next_arg() sets val to NULL. handle_mem_options()
then passes it to strcmp() for mem, and parse_gb_huge_pages() passes it
to memparse() or boot_kstrtoul(). Since the decompressor can
identity-map address zero, the parser may read unrelated memory as the
option value instead of faulting.

None of the options parsed in handle_mem_options() take a bare keyword
(mem_avoid_memmap() already ignores NULL), so skip any argument without
a value right after checking for "--" and continue scanning for memory
limits.

Fixes: 4cdba14f84c9 ("x86/KASLR: Handle the memory limit specified by the 'memmap=' and 'mem=' boot options")
Fixes: 747ff6265db4 ("x86/boot/KASLR: Skip specified number of 1GB huge pages when doing physical randomization (KASLR)")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/boot/compressed/kaslr.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..aa778e4f48d2 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -252,9 +252,12 @@ static void handle_mem_options(void)
 
 	while (*args) {
 		args = next_arg(args, &param, &val);
-		/* Stop at -- */
-		if (!val && strcmp(param, "--") == 0)
-			break;
+		if (!val) {
+			/* Stop at -- */
+			if (strcmp(param, "--") == 0)
+				break;
+			continue;
+		}
 
 		if (!strcmp(param, "memmap")) {
 			mem_avoid_memmap(val);
