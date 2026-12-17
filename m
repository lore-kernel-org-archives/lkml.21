Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521436;
	b=iagoRi913TT/vb8PpBECeBVWxtZF/1Cs5+hOShmyCAOcstP1ZChHwTgg7LBbM4IqAA/F
	 pVT0NfG2JDHGq4uLhT9joQ/7YpZfTaLMncp+1cSE0ymLWUFuLpdb1X9OIZTxmpqlUJPho
	 vyCSB0ss0qQiURU5ryxFS9Wwnuzi8jqSYVpo3TjYS+xz0DMXFDP9gPluoh8t0tvD9gkbo
	 ABF5tp/17dnpCEJ52ZcXuHLaoTU5kpiQ5KDXDUGPAQHW2yJkJQIVZXW1yJVUkwZDLv2VJ
	 SC0JgAnGnru0iXWBXqAyvRUvxei+ugFKaaHfDQAwt+7TGcZfyX7UK4q12Zm1wJFCZjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521436;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zwrtYPCXC7dnCROHkXFCZWdJ0oIKo5y+p1Y1Axglm9k=;
	b=DXSDGMkZmqTo9WQTy/izDxoulUmpWlRJDJmo/njdvsOtKA1xULIW6ZnEhvf122KRUVsX
	 XTBYdWdgEjMTIcXsu+EUYO4cghgQTzdFfjadirRLzeumzflHkMA2jnKzZH9r8NosFKwwS
	 EYJJymRlx2muvuJxRhQa6JgNqkusfhCxgV+EhC5MOcBpNWR2ich3q7obuqLk0MXfdxAHX
	 0kBxh7m1Tvh2R4tpZIDqgFKjeurkOuE9XJXjjtvTW23gXqFwNT6QJO3cKzHKRYuLGVxHs
	 5d7P3xogGyKZjT3pFzaxp7YmaDMbHcIwZXUHvKCvoF7y6ag9Bz4CkOX96nNFzfkeamA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=baIq3qz6;
	arc=none smtp.remote-ip=91.218.175.130
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049BF606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=baIq3qz6
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+O0YwVbLkVyRp+93yovh7RhN9AHTHf7cfAnGA9I2brA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797521434; v=1; x=1798126234;
 b=baIq3qz6jwZkmIUQn/1Grsage0ul3tJAV59dkEHFPuzzWJ1V+FVbLufdWYBP/ed2+TTFZi2M
 JVdsC7wK5K5O7hEnYodV6h8Slp/34hgQl9Gv+GO996D1DW6s8StBABJhN0mMfU2AEHBINXmOZZX
 xqgTwD4EuBdb22coH1lTdf+M=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 20b78f1d42be8988;
	Thu, 17 Dec 2026 15:30:32 +0000
X-Mizu-Trace-ID: 20b78f1d42be8988
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: mbenes@kernel.org
Cc: jpoimboe@kernel.org,
	puranjay@kernel.org,
	peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Thu, 17 Dec 2026 07:30:25 -0800
Message-ID: <20261217153025.64401-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179734894629.110076.168356020395959905.b4-review@b4>
References: <179734894629.110076.168356020395959905.b4-review@b4>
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

Hi Miroslav,

On Tue, Dec 15, 2026 at 04:35:46PM +0100, Miroslav Benes wrote:
> > +	for_each_sec(elf, sec) {
> > +		if (strcmp(sec->name, "__patchable_function_entries") || !sec->rsec)
> > +			continue;
>
> Is there a reason not to use the same approach in code structure as is
> already there for "__mcount_loc" section? That is something like
>
> sec = find_section_by_name(elf, "__patchable_function_entries");
> if (sec && sec->rsec) {
> 	  ...
> }

Yes.  With -ffunction-sections, an object has one
__patchable_function_entries section per function, while __mcount_loc
is a single section.  Each PFE section is SHF_LINK_ORDER and linked to
its function's text section, so the linker can discard the entry along
with the function.

For example, the basic self-test object built for arm64 has:

  [ 3] .text.untouched
  [ 4] __patchable_function_entries   flags WAL, link 3
  [ 6] .text.changed
  [ 7] __patchable_function_entries   flags WAL, link 6

find_section_by_name() would return only one of them, so klp diff
would still reject the other function.  read_pfe_offset() and
create_prefix_symbols() in check.c walk the PFE sections the same way.

> Sashiko has interesting comments...

Yes, I've reproduced both issues and am working on fixes for v2.

Thanks,
George
