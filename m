Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652053;
	b=5TxhcfZG9nJhEmWo4/fs1JWDWyvz8RoqfCHE0XB1R5S4IDhdqinWAtH13BOxGlYDzVUp
	 IpQOnpyhUc++YKvhooS5VZfH2PY1VeqN7q7ehM/RjpBYSj5vUWfQZPbE14H0aZU4l9Iu5
	 eJNyU858hHAd2MIfGBUXmGBfg+oHOeFzB4m+eRO9DklS+a6WMp3w95WKOMePIsdkDgfhw
	 QxiUlUUkWE+VbXmSWVNMlavjqloDYdFMD9mJm2Ax7w3ZK4CCagNnkWtVJ29K3qaFSoG1u
	 MrfGgPFxm8iJylea6aRXbV78s7oFBmciaz2OcUp1S7jJwFEWa5kgsS25rDMs+onG/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tqFmKMvHPapUe47iHKB73R2+xMJmLMhgaKVUaNXycKA=;
	b=UEYkTPklhIOcw4MP6WrB6daNYjMvRd86leXq8XhmhVf7nVNK9At+Fx9qkNTK7qXVenTm
	 hyuxFYLeqal2+grHJhzMDZUntN2ZzCJXZGizY72X3//VjR8cBCJXz5sR54fSvUibbYTmU
	 p/Ku2vteyESDSdqK3D+hlxW/XP+nZx6IZ+jLLW+ffPP5QkLKWch3BIUv/nJ4LrJFnNzHV
	 5CH7UOSEjvoCWLwQ9G31jaTOQWDuXbFe7zNLRG4sE7DhJ8Lqks92fZ/yjkAi17Pb5qibH
	 LkgQhgtWrVUp9ca20ngJgWtzHDO/Cqay5jfSqV35gdjuDEuGBEolVDQC5yn86ugYUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9F2ZpX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB2D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9F2ZpX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1356E1F000C2;
	Wed, 30 Dec 2026 17:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652052;
	bh=tqFmKMvHPapUe47iHKB73R2+xMJmLMhgaKVUaNXycKA=;
	h=From:To:Cc:Subject:Date;
	b=K9F2ZpX64cWMwLmIEgLQXZpQXITZZ4mcmJczRD9KspIcvOKenrMkXk01mTYKj7mD5
	 hoxQ6kF1I9Zc+rQM9YDs6dm01ktXaTg5IfJUPVmLIhtrPB4KjR/m1DOe7mVXdli1zo
	 OyayJf3ixKIGdR04M+HSN2Kox7ig3ItgVe7KN0rH5cINUQRXdxdx19v0q3hcN9Tjz3
	 QfHKjgWuWorQtCq9lqJDyywsNFwauRCzd13sfGu3MgtebDfL6TnSYHocH92+qmZfkQ
	 r3HVMiDGZvQuMPMN8Q/m6mzvgBPptAzGOxKmpFDHvmVT/50lmIkC8SHj079xDkJ1k9
	 Wnp3pFejscpSQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] x86/boot: Fix physical KASLR command-line and region handling
Date: Wed, 30 Dec 2026 12:34:07 -0500
Message-ID: <20261230173409.3140822-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

The x86 decompressor scans kernel command-line options and candidate
memory regions while choosing a physical KASLR slot, before the main
kernel runs.

This series fixes two latent bugs in that path. First,
handle_mem_options() passes a NULL value pointer to the mem and
hugepages parsers when an option appears without an '=' sign. Second,
__process_mem_region() aligns region.start before checking whether the
clipped region is empty, allowing a start near U64_MAX to wrap to zero.

Patch 1 carries Fixes: tags since a bare option on the command line is
easy to hit by typo. Patch 2 omits Fixes: because wrapping past U64_MAX
only happens with malformed firmware memory maps or a bogus memmap=
range near U64_MAX, so it does not warrant stable backporting. Both
patches are independent of each other and based on v7.4.

Changes in v2:
- Split out as a standalone series for the tip tree.
- Skip bare mem arguments in addition to hugepages/hugepagesz (Chris
  Down) by ignoring any option without a value after "--".
- Capitalize subjects after x86/boot: for the tip tree.
- Drop the Fixes: tag on patch 2.
- Collect Chris Down's Reviewed-by tag on patch 1 and
  Reviewed-by/Tested-by tags on patch 2.

v1: https://lore.kernel.org/all/20261224202839.438231-1-tatashin@kernel.org

Pasha Tatashin (2):
  x86/boot: Skip mem and huge page arguments without a value
  x86/boot: Reject out-of-range memory regions before KASLR alignment

 arch/x86/boot/compressed/kaslr.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
