Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709580;
	b=ucr0pKiq9GRyVym60/NbesYiQeuFbEo+1L5WRAwTHpFNos9Zsr/5HVnVRC/m3BLfSGkF
	 j8XEVPbFqvA3HPuP7ghQd03XMLuuRUb9xYrVS4nGopKnTPVIwKa7eDG3ymy7rDdjfkOvu
	 4P2CjcH55NOc+oJVah4+9wPg/kwN7OT9lucf9s9eOvQ0/rAKEytwx6Lh/nOk8jVBbqU+v
	 xmmCeLE7px+KdNBtYJo88MLQuCw6EmjG9rCYgnOEYXhe+thU0yekFl6Sr9ocQzg9p9+zq
	 pf3IUKxA5A7PmgGkzXs9yqTKxk2bL/CCq0Km4cov38T+zjLMT/CVZ2KWrLEz1oZrfzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709580;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B28dZ+uU374hi0ynZaKyNbOiEOfc0ttoDHUM2Jf2R3c=;
	b=S+j3PBJCdxA7e1+1IdoO8pqLDPj/v4JicEvjuoVmx9nC9+D3OHHGY3FufaRKtYxrf79o
	 wjDqjEfD06PIGNZ0Do2NOtlsh7FNSmiHBf0kRUynLOsuzDniyuVGl/Fz4Aljxen4EORNX
	 x48oOjbT5zDdwRP3FFFbuNscuhL/6qGbOnfbCLDJxjaBF+ob7eVW+5KkiNV+wcNV1DE2p
	 xriwUklaxWniyZ499t1/0HPL1xpmVsWYXuJE55JOKACLwslvDv29ZiNZKbGRtqZeBv6rL
	 hygXihRKnuZWZUOHvnvYFG2j3sXij0kjNkiZHjipx+S5TPX7gHIe639gx/Wt1Gf1OOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VK3vLATh;
	arc=none smtp.remote-ip=95.215.58.247
Received: from out-247.mta1.migadu.com (out-247.mta1.migadu.com [95.215.58.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18BA606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VK3vLATh
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=B7CmvsJ4+ujW4tTC8GbbI8wnheQu/0Lmgceafl8hXN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798709576; v=1; x=1799314376;
 b=VK3vLAThDROjaP7dK19HGVppbwduQyVv7/v8ng4CwZK1j/pDocycLTkHY0u7fes4eMwqfq4m
 h0HRdl99LL9riVsm2+XDIWLKK6jdJXK/AHeEAuIEvFWuYK9sKjGBCfeMUGJNU+fzQ6NPvnw/J87
 05/pyUY9k51MC+iGo0dD4zBg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1256188b96d0adcb;
	Thu, 31 Dec 2026 09:32:56 +0000
X-Mizu-Trace-ID: 1256188b96d0adcb
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: noiroao@gmail.com
Cc: chao@kernel.org,
	cui.tao@linux.dev,
	dhavale@google.com,
	guochunhai@vivo.com,
	hongbohbli@tencent.com,
	jefflexu@163.com,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	xiang@kernel.org,
	zbestahu@gmail.com,
	Tao Cui <cuitao@kylinos.cn>
Subject: Re: [PATCH v2] erofs: tell 4-byte extent records by their size
Date: Thu, 31 Dec 2026 17:32:44 +0800
Message-ID: <20261231093245.1488336-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231070400.1549757-1-noiroao@gmail.com>
References: <20261231070400.1549757-1-noiroao@gmail.com>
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

On Wed, Dec 31, 2026 at 03:04:00PM +0800, Chih-Chun Tsai wrote:
> z_erofs_map_blocks_ext() walks 4-byte and 8-byte extent records in the
> same loop and takes pa == EROFS_NULL_ADDR to mean 8-byte ones.  For
> 4-byte records, however, pa comes from the disk, so a corrupted image
> can hold that very value.  ext->pstart_lo is then read from its 4-byte
> records too, and for a record at the end of a metadata page that field
> lies in the page after it:
>
>   BUG: KASAN: use-after-free in z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
>   Read of size 4 by task dd/67
>   Call Trace:
>    z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
>    z_erofs_pcluster_readmore (fs/erofs/zdata.c:1822)
>    z_erofs_readahead (fs/erofs/zdata.c:1902)
>    read_pages (mm/readahead.c:174)
>    page_cache_ra_unbounded (mm/readahead.c:315)
>    filemap_read (mm/filemap.c:2874)
>    erofs_file_read_iter (fs/erofs/data.c:469)
>
> Go by the record size instead, as the code above the loop does, and drop
> the marker, which nothing reads any more.
>
> Found with a coverage-guided fuzzer that mounts generated images in a
> virtual machine.  An AI coding assistant (Claude) traced the cause and
> wrote the patch and this text.

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao
