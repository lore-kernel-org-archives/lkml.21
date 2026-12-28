Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463387;
	b=xYWHsWQVXcrXf4GNz5PcTHHob1S78ukZ0IPt76AUVHtbibgnLcKK/fdAMn8HJOONFAhU
	 lp5tfqqwgfO+kfofaPELI7QuBi3TBEd58ImHtNfIz6sszcpYW9wmhGAaYb3LZSB9pC8m5
	 ptjK/t/BPpvhtTI/xas7dE96NuRKafwn6QBLlvzhG9KnpDB5v3jQ6tW003tSZ+IMAXV42
	 xAobxbMfQnHIGgiV2I4UmOal+UtjKIPI36CVAmqYAtAVBYGjm8Ad7EZn5FHPIk+YfKD0E
	 G3YbQeLgFaJlGMLaL/8g0988awj+w7HnjV4W0PtWB/9DYT/eUYhAkktteO9x0nWjIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463387;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQDWvcc/Ny72/X51C7SmQZo3PXrX8xT3NfqS25noADw=;
	b=4iDLuLpDipi14mxQ38T6pNv5+C29MKcUA6WMcJfMl+9wRq9r4ZI624iET/w7uiwBxjrb
	 Oai8D07gNT/VqJ1hVuXeQuaTSIlqMq+OMZ7FXmHgW84t+AZZMqxTHytCxEiCsF2cY1/dG
	 XyHP4AyGSbBYYRT0zShIKB+xmDYV5iAuJ9zFNi3S3P+KKPXPkfCYD8ASO+RjgxXfDcLDu
	 EDcrOPEw02Wx6mF7Iy3y8HBAKjXRNrq5mxNRm/E3Cl8NyY2C8mKubnBWGz8ikLXSzMB86
	 zrPEzUtKTg7v4hcHJP819PNsZ7bTDalwZFQTFmLE/u2GqUXcCZHqRWZQgHG32m67uKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NqJp1IHL;
	arc=none smtp.remote-ip=95.215.58.133
Received: from out-133.mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92370606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92370606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NqJp1IHL
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fOdlrvSN4+H0GNct24esLziD54yusnleKpUsU4Ew9jk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798463384; v=1; x=1799068184;
 b=NqJp1IHL3nN81RxxpUx5fWz132cMfNIjQe2wR0nepWcgquOijHFu+ZM2KhI/6ONgRkUyKRaM
 DCoATRD+J65l95Pysoq1m81gC6nGDezBrn8Uvvuj7vISTmnXPflSlIpKcZ1Z32QMHQ05uwt5OJW
 Yth3/ygLXe4m5l3vso/OWFR4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d0ba5adba78908be;
	Mon, 28 Dec 2026 13:09:44 +0000
X-Mizu-Trace-ID: d0ba5adba78908be
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	mark.rutland@arm.com,
	nathan@kernel.org,
	nsc@kernel.org,
	herbert@gondor.apana.org.au,
	mbenes@suse.cz,
	pmladek@suse.com
Subject: Re: [PATCH v5 16/22] objtool/klp: Add arm64 support for prefix/PFE detection
Date: Mon, 28 Dec 2026 05:09:33 -0800
Message-ID: <20261228130933.93874-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ce2b335e152b37fe79f5d48cb65e00e363736141.1797232818.git.jpoimboe@kernel.org>
References: <ce2b335e152b37fe79f5d48cb65e00e363736141.1797232818.git.jpoimboe@kernel.org>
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

Hi Josh,

On Sun, Dec 13, 2026 at 11:28:31PM -0800, Josh Poimboeuf wrote:
> Add arm64 support for detecting prefixed areas before functions (for
> kCFI or ftrace with call ops), and __patchable_function_entries (for
> ftrace with call ops or args).

While preparing the LoongArch klp-build v5 series [1], I found that klp
diff rejects every changed function on LoongArch, and that arm64 has the
same problem.  It only looks for ftrace call sites in __mcount_loc, but
both architectures record them in __patchable_function_entries.

I've sent the fix separately, now at v4 [2].  It applies on top of this
v5, and also fixes three other issues which Sashiko reported on this
patch:

  - A single PFE offset per object drops PFE entries when some functions
    start with BTI C and others don't (patch 1).

  - R_NONE relocations and null symbols can match an undefined function
    (patch 2).

  - read_pfe_offset() can fail on an object without changed functions
    (patch 4).

Could you take a look when you split and repost the arm64 series?
Patches 1 and 2 fix this patch directly, so feel free to fold them in.
Patch 4 fixes the call site lookup, and is needed because the check is
already in tip objtool/core.  The series also adds arm64 tests for these
cases.

If it's easier for you, I can rebase it on your next version.

[1] https://lore.kernel.org/all/20261215141916.16384-1-dongtai.guo@linux.dev/
[2] https://lore.kernel.org/all/20261228125043.92863-1-dongtai.guo@linux.dev/

Thanks,
George
