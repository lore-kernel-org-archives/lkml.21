Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096724;
	b=NCrhzLNcKF0p1VKlkgjwk3zmxODcNNW4fllXmEbv83eourI35kZl8Yl+U+UnQV5R9SiF
	 edMEdCAw4UgulEqjIuOo4TgO6vowdOceX4gqxig01T3VGYs84EDXcleMheQcDxcvH2zmM
	 mIVBTQ379R4PCGfsxQMvKofxPe/21od74SeDHHiC6r4flrvAJwlCXjHhhJemxOy+n8zGY
	 bQIovZ+PURb5d31vm9CFa9kXnLKE0DuMieSHrPAZzLo4k8zQoWxGYlSvIF2aBi83Hoxg4
	 TRKWQUvdHxpumTlQ+HF8/KL1lVecXppSm+FvubXRI74CHAAAl6mgPnARdACnuzPdoHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096724;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MtwpdxBF1ExNsba9x4LXsrkH8UFlNRZ7/IqaA9Xkbvw=;
	b=xZzCHPZDIBRbG617ohhkrpnlM1fNLuIPSlIPocRr9dIPbIi4eVJtMyTD5JRoWcyXgQAa
	 BZOfJehfY8bk/qBsuQ2sJF/DyTq/VXOWcMD2rqoTO/ht5Dk9fWWJZ+jfH4iKayRAvbaes
	 NgUWkzQj1up53+V6Lx03/0Ljd/llzz8r6jjba0rfxkr0PbybmEmPpeHqdWzg4v+t+pfZd
	 OC65ALDQ9XgJll8t3znzqWcvJ/AoFPHlgGzEakdzfRerzB+MsAEP/NT3Xcx7ZdW5JFZOA
	 Hkejmwsv+oRRCLEm2cmBmUZUBWLGqahNiWz99qsxB+th6GbVUOkc42QHCQ51szuX4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HIcNaqAV;
	arc=none smtp.remote-ip=95.215.58.153
Received: from mta1.migadu.com (out-153.mta1.migadu.com [95.215.58.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2ED606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C2ED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HIcNaqAV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MFkBsh+4YgAG/m2SsBinS6ZUkDc1nlC9B3csev8MOvk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796096721; v=1; x=1796701521;
 b=HIcNaqAV/2gz3mp7PBbW36xCXcMfD5UPS37Sf+0Lk6P354D4ziVNFRo5vnE+r8mi6/FSqt5U
 CzzAU+CSTOVan3+sxaq0Ob3O14GUPegQXPrPsGPaPsqaxLBD0mfuXABe75jZHHwaQn/xcyCxwtI
 nHtMtM9mKF/Kzwj4G97TXYUw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5f9d44a14c1160c5;
	Tue, 01 Dec 2026 03:45:20 +0000
X-Mizu-Trace-ID: 5f9d44a14c1160c5
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Cc: emil@etsalapatis.com,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Guo <guodongtai@kylinos.cn>
Subject: [PATCH bpf-next v2] selftests/bpf: Use unsigned loop counter in test_buddy_alloc_free
Date: Mon, 30 Nov 2026 19:44:59 -0800
Message-ID: <20261201034459.20785-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

test_buddy_alloc_free() picks an allocation size with
alloc_free_sizes[(i * 5) % 8], where i is a signed int. That is a
signed remainder, and building the BPF selftests with clang 19 fails:

  test_buddy.bpf.c:109:54: error: unsupported signed division, please convert to unsigned div/mod.

i only counts up from zero, so make it a u32, like the loop counter in
test_buddy_alloc_multiple() and the u32 zero it starts from. The
remainder becomes unsigned and the selected sizes are unchanged.

Fixes: b1487dc1b181 ("selftests/bpf: Add selftests for libarena buddy allocator")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
v1 was patch 1/5 of "selftests/bpf: Enable private stack, large stack
and arena tests for LoongArch":
https://lore.kernel.org/bpf/20261126055355.9967-2-dongtai.guo@linux.dev/

Changes in v2:
- Send it on its own. The fix does not depend on LoongArch, while the
  rest of that series waits for the LoongArch JIT changes.
- Fix the line number in the quoted error (109, not 80).
- Reword the commit message.

 .../testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c b/tools/testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c
index 886a09019566..00f1efe931af 100644
--- a/tools/testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c
+++ b/tools/testing/selftests/bpf/libarena/selftests/test_buddy.bpf.c
@@ -99,7 +99,8 @@ __weak int test_buddy_alloc_free(void)
 {
 	const int iters = 800;
 	void __arena *mem;
-	int ret, i;
+	int ret;
+	u32 i;
 
 	ret = buddy_init(&buddy);
 	if (ret)

base-commit: 0dbb0bea76960c41194677d39da65cdfd9f813ad
-- 
2.53.0

