Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652054;
	b=MXhgmI53Z56YSUgHyT/5gUUwRz1eBDvSf6gqWZZfw703uAK8C08Y0YjdqWmW3VL1vGLT
	 FjEs1VZSVsSpIIbL7y4d8Fq8MlM89CW57yySFrpjkxqG3s8zU++tCs/8CAfkFjYJtzWZ1
	 OHxoX4wKUQIap2uzTsi1fqw+szejCMPBkGvfrhV6l4KRgX8+dQ2iEBPVXhjdN2az/TeP9
	 xSGVkm5ihSmAU3qsNFrhFC61cjKLMhdVNwiIbB/q5V9Y2ByCXkOrwJdPdR+3coy3xMwVi
	 r6ZHKioEg7SxxqqwALBBdkxV0lR5hzMWAg42i1L1AAD6HqaBMk8lqdtqkULIr10F0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+wL8SIoslQuXc4sCN6F13469gJ/oZ49PHJ2OLV+lKLw=;
	b=c31w3/XXqBcMlbkGQM7u96uhIDzhuo3GNTUg57AnZnhDwvzJ7o2P6dw2W1q/KkR0LuVN
	 mzuAMHZez2W/xcsldpaCq+OfjuZG4oKHildza8bYPAHubXHa9SwUjd/fP2dQVeU3KhTBH
	 BJfJguqMefPkXrnP3lD++4Roy6Ut4vOVaBGitEtuuBNhc17hXIo8L+DQBxjKWwnjEw6x4
	 nb9g63yisXoFR5a0p9KT+E1YljAt9vNfUC84BJ87VZhBGiinykM4ggnhWq3H9JJqCcbiC
	 lKtqhybf7jSeaqxPNb9tw96IERZV2qlFzRbdb8vv65QSTxrlwGcay1Ys5dFCZYhMFyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RNAxAWk/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B206B606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNAxAWk/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A09011F000C2;
	Wed, 30 Dec 2026 17:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652054;
	bh=+wL8SIoslQuXc4sCN6F13469gJ/oZ49PHJ2OLV+lKLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RNAxAWk/i5npokRhe/0sa8OSrQ7ZQKUB/xRTadw0vz8QW2pFd//16g+A/mrYccMg1
	 pUBdG8ueW9WaiU7XJZyF5KcUzhHqZgjs+us/iLWt+j+dPIFtkikVlBgDFIyopQz9pr
	 9PoOVFNknJ58XJPAi3L9xtaH8jSZdVftdBZMWA8L0/w/C7A93aNMyFvNPQ536BkjSr
	 Z30VvfkOmYo1Sk4YG2b6nnstHVXevnNUFau/kQe0TyJIEuEsi8NarVuO063sBMMRaG
	 mF30A8Zj9TFk6CGlaU8Jv3PiEwMyvwKesVlpD7VTMDUC5sXIHTrNsy1odgPdPFYccQ
	 kivlWwbvwd+sA==
From: Pasha Tatashin <tatashin@kernel.org>
To: bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] x86/boot: Reject out-of-range memory regions before KASLR alignment
Date: Wed, 30 Dec 2026 12:34:09 -0500
Message-ID: <20261230173409.3140822-3-tatashin@kernel.org>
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

The x86 decompressor clips the end of each memory region to mem_limit
but aligns the start before checking whether the region is empty. If
the start is close to U64_MAX, ALIGN() can wrap it to zero. Physical
KASLR can then select a slot outside the supplied region and overwrite
memory that was never available for kernel placement.

Reject an empty range before rounding up the start. Check on every
iteration because skipping an overlap can also advance the start past
the clipped end. Keep the check after alignment as rounding up can
still move an otherwise valid start past the end.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/boot/compressed/kaslr.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index aa778e4f48d2..0c3cbfa21a18 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -567,6 +567,10 @@ static void __process_mem_region(struct mem_vector *entry,
 
 	/* Give up if slot area array is full. */
 	while (slot_area_index < MAX_SLOT_AREA) {
+		/* ALIGN() can wrap an out-of-range start to zero. */
+		if (region.start >= region_end)
+			return;
+
 		/* Potentially raise address to meet alignment needs. */
 		region.start = ALIGN(region.start, CONFIG_PHYSICAL_ALIGN);
 
