Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151830;
	b=0hyBQf1DUXSIC9emMDqwgL0Go0QSCb85mi4Gu9Q81VNPgnl1JAapTkOHfliC5t0Oyny5
	 wRH4RJS44rtFyl0l+heIQMgEW2+5++UTMd1Nn6GTKd3Bw/isYVf+0hRilWixrkhomc7GP
	 gDBcKjR/9UCIlYWX+G8KlqymUIrGHH6/f++RaHydbo+iacgcGwPV4LLqDXZGfcs7A0Dzi
	 Z7Vrrm+dSDkKj7iCEUp+bcCiAibeKI79vhIJarGp94cV+fqV+MFdLgJKjXT+k3kdtwP/a
	 GYGNkEfyfv/BXGPp9GaWmKM5Y4zzbfryoRQo3SGPcibXlP6E5IvwVNiINusknrin/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=91MAPhSR2OcIl1wOQ3odSsszqq2qv/g2y0nZBPIUPWY=;
	b=Q5Q5jim0yomBwA9ooLrAic1aje0aA2aF91w9cvQKOaX/wWMO7jtc8qydQLBsnAx6U/WE
	 m+nxiIUey4FRuuLC/fvnK4Q8gZ62EBmUgJJ37d1q0PbiLM8WUx9/N7LgrNl22rVeK/tJv
	 BCnUgQPdxT/iIXEbLsZfun5WPTZd2uc+fAyYOl8WWr1pNPuJfsXMvP4FkZEPaW0f7UcYn
	 5yO+AB/DIlvZflAgCXfdX5R2FeOK6ePlLrZQ8majNno9kL/jy0rfCI4n/WycomWKL5XLY
	 vNCgYVCuwy68OxwMUxW+YkW6dxAuZVZoFiIc6qaRdBo7saV7BBwKtpU6VbLcCc5n+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ptiu2Rxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05B0606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ptiu2Rxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5721F000DA;
	Thu, 24 Dec 2026 22:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151830;
	bh=91MAPhSR2OcIl1wOQ3odSsszqq2qv/g2y0nZBPIUPWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ptiu2RxdHiBtq1A9yVB/ZgJ1JsvemETbno5UlfCC7mvNxsYWykhsQApkRNzn18niB
	 YLOUsGtY1Kti7PyOJ+A9ByRrl+u6z+P2CA8VEOMnTi6SC9SuvtoHw7mZqNBindpk/S
	 iy8inhdHegeFGsM4og3EkLv3B3w8JxNoLYvDWzQPfVEFltB4NALCPCZ0HBHNFdYWnA
	 v/8dGg3XZ3jFOvA8rqdL1ItRUlYqH8ddweMjmKRx7FLnLSKVpH0Oz6HQjp9T+3a/sf
	 hKhn1e5EGvA+oS3+AxstFOQafsQuK+APGMLtjR/o4EEhM6XVjcaCGKDTuJPyMjZsDS
	 B22rsgfwfYuGw==
From: Pasha Tatashin <tatashin@kernel.org>
To: bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	dave.jiang@intel.com,
	hpa@zytor.com,
	jschoenh@amazon.de,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 1/4] x86/boot: Detect excess memmap exclusions across arguments
Date: Thu, 24 Dec 2026 17:37:03 -0500
Message-ID: <20261224223706.861134-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224223706.861134-1-tatashin@kernel.org>
References: <20261224223706.861134-1-tatashin@kernel.org>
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

The decompressor can track four memmap exclusions. Once the array is
full, a fifth exclusion in a separate memmap= argument is silently
ignored. Physical KASLR can then place the kernel in reserved memory.
Conversely, any remaining item in the same comma-separated list
causes physical KASLR to be disabled, even if it needs no slot.

Keep parsing after the array fills. A usable range such as 1G@4G
needs no exclusion slot, and a size limit such as memmap=2G must
still take effect. Check capacity only when an exclusion is about to
be stored, and disable physical KASLR if it does not fit.

Fixes: d52e7d5a952c ("x86/KASLR: Parse all 'memmap=' boot option entries")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..6f5b645b22c8 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -164,10 +164,7 @@ static void mem_avoid_memmap(char *str)
 {
 	static int i;
 
-	if (i >= MAX_MEMMAP_REGIONS)
-		return;
-
-	while (str && (i < MAX_MEMMAP_REGIONS)) {
+	while (str) {
 		int rc;
 		u64 start, size;
 		char *k = strchr(str, ',');
@@ -179,23 +176,26 @@ static void mem_avoid_memmap(char *str)
 		if (rc < 0)
 			break;
 		str = k;
+		if (!size)
+			continue;
 
 		if (start == 0) {
 			/* Store the specified memory limit if size > 0 */
-			if (size > 0 && size < mem_limit)
+			if (size < mem_limit)
 				mem_limit = size;
 
 			continue;
 		}
 
+		if (i >= MAX_MEMMAP_REGIONS) {
+			memmap_too_large = true;
+			return;
+		}
+
 		mem_avoid[MEM_AVOID_MEMMAP_BEGIN + i].start = start;
 		mem_avoid[MEM_AVOID_MEMMAP_BEGIN + i].size = size;
 		i++;
 	}
-
-	/* More than 4 memmaps, fail kaslr */
-	if ((i >= MAX_MEMMAP_REGIONS) && str)
-		memmap_too_large = true;
 }
 
 /* Store the number of 1GB huge pages which users specified: */
