Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462277;
	b=aPblfgGzPRM4eer8ZA97kXM6VmYLExLGFlYdckfai4hwRUVWh08vIATP10Eo+3IbP48S
	 cPojB2g6F0i78QagoX1raWT+qHp5IDjOSwL0pdTWBAH7IlAO9OQZuR4SpTI4AySg2u9Hq
	 KCuGVHjtMrcZxcXB8+VXgYcnJhQfYycGMl3Ca88abFy0DQb0C7e4XyDJKZiIJbHEEgCe2
	 b3GZw1x9PNuN2BrGhwTIgWgbKXD/PeV5u928/iLNBk7REMVHU2AGqI1VJAYuY5IRMYKRe
	 1lce9f5UlYlxAjJbYgFTUu1UZ3iog7ze6Oyw0WPV/PNOMc+IZ/WsBrKDgCndY4UbMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462277;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=btuaTt+aJ1DKR0stDUdav/Ln0pTfG+IgnxLhmJtDnQo=;
	b=HUwBGDCWyLTjkKR28wCDakzYkHCAsAJozUCOPY7PQP7cITWE2p6/IpxkRq9FzbieoGiV
	 4nfQNx0Vsqqrjx5qdm5wIphkRdej3Gp4/kRIKgvaVuW/bK/G7bxekQerC00L15jHJkoJt
	 fCWEUv8wJ2oRdME7YGcD/wicLP8sDtYeiI6WfWN7wcZWNx0EAZPBzxfLIP9hkZIBwzzaS
	 1CCe/MnEMDx3G0P0FZ1Tx5dX3aKqD6BYimNAeRbTXYKAemAQi54gBeoc2yBAqUF39lKiV
	 VR97Nry5fhHLTSjIEYsIx1UqqqwJuPkt+efJf7sMddPLZnq8c2ddGzt/5AT5dKGu00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="r/4Aa3Ag";
	arc=none smtp.remote-ip=91.218.175.103
Received: from out-103.mta0.migadu.com (out-103.mta0.migadu.com [91.218.175.103])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF364606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF364606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r/4Aa3Ag
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ULIQuUFEqvHwRz0fyNoqmmIp6covrm8zjvuEzENs0s4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462275; v=1; x=1799067075;
 b=r/4Aa3AgNDoXvGpkFSg3zReEwexxYHnbh0kCbg7QvY42TYxd6Fjp/3fWkKqsbebmp0SCrppu
 2DjkDS7fBn5a7nYnbGC1aIaYWYlPFe0gDNRX6vi7kWOrMQpJlRw52BobgDq9YgYFasyGjnlaorC
 ABGABSDm+apSOvmm2g2F5k3Y=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 49971e5f83d671b1;
	Mon, 28 Dec 2026 12:51:14 +0000
X-Mizu-Trace-ID: 49971e5f83d671b1
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org,
	puranjay@kernel.org
Cc: peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/9] objtool/klp: Ignore R_NONE when inferring special section entry size
Date: Mon, 28 Dec 2026 04:50:37 -0800
Message-ID: <20261228125043.92863-4-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228125043.92863-1-dongtai.guo@linux.dev>
References: <20261228125043.92863-1-dongtai.guo@linux.dev>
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

For a special section without sh_entsize, create_fake_symbols() infers
the entry size from the first relocation.  The linker can turn a
relocation to a discarded section into R_NONE.

On arm64, arch_reloc_size() returns 4 for R_NONE, while each
__patchable_function_entries (PFE) entry is 8 bytes.  If the first
relocation is R_NONE, klp diff rejects a valid patch:

  error: objtool: __patchable_function_entries: missing special section entsize or annotations

Use the first non-R_NONE relocation to infer the entry size.  If all
relocations are R_NONE, skip the section as it has no entries to keep.

This was only reproduced with hand-written PFE entries.

Fixes: dd590d4d57eb ("objtool/klp: Introduce klp diff subcommand for diffing object files")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/klp-diff.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 50667d906aae..167bfbc2acc2 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -2016,7 +2016,17 @@ static int create_fake_symbols(struct elf *elf)
 
 		entry_size = sec->sh.sh_entsize;
 		if (!entry_size) {
-			entry_size = arch_reloc_size(sec->rsec->relocs);
+			for_each_reloc(sec->rsec, reloc) {
+				if (reloc_type(reloc) != R_NONE) {
+					entry_size = arch_reloc_size(reloc);
+					break;
+				}
+			}
+
+			/* Nothing but R_NONE: no entry to keep */
+			if (!entry_size)
+				continue;
+
 			if (sec_size(sec) != entry_size * sec_num_entries(sec->rsec)) {
 				ERROR("%s: missing special section entsize or annotations", sec->name);
 				return -1;
-- 
2.53.0

