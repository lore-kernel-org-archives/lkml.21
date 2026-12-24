Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151831;
	b=SQEFQDLrum/scZjoL6DMkQNFE0ixniDgp1AkH3gbwQwPJ35fKggvJybuwmvE7tVcw3FS
	 E+QLIM7QxnrQkAHc05M/YZpa58+l4YWtq9E8N8SnRTFQMMKKwe9tPRSU0Ny5O6Qwbka87
	 B+WR7N2JZsGEE1F2o/dFRxWvVL5cvlhQ0/LojGLLbegHouyOpibUmIlgdtqKldTvFMi9M
	 1E1UJuEJ2qj19mH8VpcoNjOWez3nc2iO/s0pbMjM5lU5nd/dR+5jsS4QFjMdadn0qZ+n+
	 1uuj60cmM4dy3a8eoMwSjCNwHdyvUhf2NojRSQ5IppYu3MPw/L6DnIT6sHkjfzCp19Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NRmV6n3t8mklRzdIajh+byymwAPJSthUUY2tLlC5JUM=;
	b=Y7vfF87lYekXWTeKxUrBqvkkIkQn3tTdwdVxgnWXGeQHGidLelct14w/pSOlNfTOoVFY
	 6yGNhutup8FhwrVVBimI2ksx/ZPLDSwYUdfSk8dHXCP68ra45T8PLBHorx1ap8bvfQoX2
	 mukh8XvjyG2pzoR6YZ33vPJCQd5baQ66okIekXZLIaD7GfxQb2ZEtHvNz6UN6R6DbflSo
	 LMquGgcRcO05Mi9ke+1BOeq6r+sprs/nhbaV05VwVm+94OLtwnDiI/Iyg2SjMf+DQ1QjB
	 wZhAMa0nz7U/jaFCXPCjEaXq5e42qcOZKyYA4NK9LyoOraee9yRa8kBPnCkM7e3DOFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuUwBCY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BB1606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuUwBCY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54411F000DB;
	Thu, 24 Dec 2026 22:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151831;
	bh=NRmV6n3t8mklRzdIajh+byymwAPJSthUUY2tLlC5JUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fuUwBCY6CLRLuamhiZPdPajK02w8nhWfkztWj906R+6/TE3zLaKMpZUK95Ql21rRx
	 HlLnVa2E3H09JMf8l26nhp73CCw2JXoXNVss+Ee5XTmLru3itiDvxibWoJWZhj0wut
	 ej4i5n9207IU9pXcdTTxAMXVxiiT1MMkU8w4egc7sSkonqzu/TUDZ6ou7UNiOhdX7z
	 TgUEg5IeUsTKF+1m9QMRIcmeA1oMmd6KBt0D3djH2jgXfF6x4lpN+VXBFTx3bJ8lTT
	 sY9YIg/mpNkUF4FmQNAgd5yUiKgtRbYSxbSoyKhDDxRe5jQYiBnBG939wzSkFDBpN9
	 GOQOxQX3Qm/Zg==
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
Subject: [PATCH v1 2/4] x86/boot: Keep parsing memmap after a malformed entry
Date: Thu, 24 Dec 2026 17:37:04 -0500
Message-ID: <20261224223706.861134-3-tatashin@kernel.org>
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

The E820 parser handles each comma-separated item independently, but
the decompressor stops at the first item it cannot parse. For example,
with memmap=invalid,2G$1G the kernel reserves the range from 1 GiB to
3 GiB while physical KASLR can still choose a slot in that range.

Advance to the next item even when parse_memmap() returns an error.

Fixes: f28442497b5c ("x86/boot: Fix KASLR and memmap= collision")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 6f5b645b22c8..ed89b8421732 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -173,10 +173,8 @@ static void mem_avoid_memmap(char *str)
 			*k++ = 0;
 
 		rc = parse_memmap(str, &start, &size);
-		if (rc < 0)
-			break;
 		str = k;
-		if (!size)
+		if (rc < 0 || !size)
 			continue;
 
 		if (start == 0) {
