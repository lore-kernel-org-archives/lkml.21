Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151832;
	b=Q1eddH1EfSdakPVocAEVJYlz5h5hGDvDuT7DkVKn4w0a5GGYEGXj1hxHzxV0XipdsB21
	 EH6Uw0uDZBhbMYjD2rI3OqiRdeIvmUnF2Kn9OS5mPTBRWxTGSZ1rQlsz/lQb3yI+uzmUk
	 EdUzsZuEG2shxlI3YytgTYAGsbB491wD67L4cUhh23QT8fgv5v4pH3ZjvhxlOOxDTzs7e
	 xoAGWXenGG4y2a9FDIapK6i2q11vqlitA8ftgwsOaQVd5vpnN7bA11faIX/j95ZXYSRtk
	 q1QOB0wS7Uo+lYmDEd0+KGlVQcc5655xLk9Xj9NpPkPR+j5GYohC+QR8IE9rVvTYupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VmirUul3Cici5Usz/d5tndA1RpWdJxxWk5diGrlnly4=;
	b=Zz9wYmoZIsQHBfKZaib3mDHIkG6Z1IN9PwCyqKxi9NoY9tufQ6yW4QnuJ+Voodm2F4B1
	 pAcNlit+13qnoCJf1dIBElM+ckKc+0FuVDShoIvJwyYD9G6eAqZjK9h4oaRF5/MfGtKp7
	 hsI4JdCJQnN2HUH+hYLcnHSk+cErLXWCxjJvEt3P+A5fnN2D5gUPsLbAHyPgvI31Ts+Cc
	 rsak2mtC8v4zkclNiACTnTLqQHOdjBc2zRNoAkWdAaSg4MDMBZVVK3/U14F/eiZ8KjDF6
	 z+eUhc5e/aWygDBrh/LKU3aNpLaKBFKp6FUY5YgjtcfMYOO1fv2QswGSnszuPMcKzCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONgYj6ao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969E9606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONgYj6ao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E99C1F000DD;
	Thu, 24 Dec 2026 22:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151832;
	bh=VmirUul3Cici5Usz/d5tndA1RpWdJxxWk5diGrlnly4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ONgYj6aozvwKRkY77asHLCoWAtgRZWN8v2GPnoopiXqzSr5cBJbTkLC/xWN0rmCm2
	 ajACr9dbRdivnymKjGLbRjh5Wq2FbHJ2AFufe5/797q6aWR4hUHq3ZmwKXtLEOWbaM
	 yQSvTE3WZz4DTRb7+MWesUs4GZf1jFzdR2rBAUptE5KyHIDt7YBzh1hNje4zas1LeI
	 fSVsN2ghGYRugd/fQzZV2ODH1LmjRUkWYbmlS9ymxvhpn6NXomu6sL+0IYisoefRpl
	 KNE0CqM6LQgE8bE2pCzCeUB8cNLKbHdptqfg8wq8n+aKFiKgDwjKaXMvSsn+mNQW/1
	 zbioKmt8Q2XeQ==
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
Subject: [PATCH v1 3/4] x86/boot: Honor memmap exclusions starting at address zero
Date: Thu, 24 Dec 2026 17:37:05 -0500
Message-ID: <20261224223706.861134-4-tatashin@kernel.org>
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

memmap=1G$0 reserves the first GiB. The decompressor uses a zero start
address to identify a size limit, so it treats this as memmap=1G and
searches for a kernel destination only in the very range it should
avoid.

Distinguish exclusions from size limits while parsing the operator.
Honor even a zero limit: memmap=0 clears RAM before later entries can
add it back. Use zero size for entries that need no exclusion slot.

Fixes: 4cdba14f84c9 ("x86/KASLR: Handle the memory limit specified by the 'memmap=' and 'mem=' boot options")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index ed89b8421732..c12d57143f5b 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -145,19 +145,15 @@ parse_memmap(char *p, u64 *start, u64 *size)
 		 * memmap=nn@ss specifies usable region, should
 		 * be skipped
 		 */
-		*size = 0;
-		fallthrough;
+		break;
 	default:
-		/*
-		 * If w/o offset, only size specified, memmap=nn[KMG] has the
-		 * same behaviour as mem=nn[KMG]. It limits the max address
-		 * system can use. Region above the limit should be avoided.
-		 */
-		*start = 0;
-		return 0;
+		/* Unlike mem=0, memmap=0 removes all RAM. */
+		mem_limit = min(mem_limit, *size);
+		break;
 	}
 
-	return -EINVAL;
+	*size = 0;
+	return 0;
 }
 
 static void mem_avoid_memmap(char *str)
@@ -177,14 +173,6 @@ static void mem_avoid_memmap(char *str)
 		if (rc < 0 || !size)
 			continue;
 
-		if (start == 0) {
-			/* Store the specified memory limit if size > 0 */
-			if (size < mem_limit)
-				mem_limit = size;
-
-			continue;
-		}
-
 		if (i >= MAX_MEMMAP_REGIONS) {
 			memmap_too_large = true;
 			return;
