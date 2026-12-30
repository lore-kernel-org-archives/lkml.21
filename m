Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648325;
	b=MCP9dt0NMKReA6HzuVyHZRS3hrMKyUIjG7spyrL8FXirD2nwkvgrv3LgsCB6bypi7eXo
	 flcT/qECWKibkiqNJmFprZHTAjqAXeKkoHjGfAYAyf6/fTb1VJsL7h4/JHz1wPfpxlvPb
	 RTF9UCdol7kGwAo7wEuBnE8nbuGP87jjhJmYVx8Rh3r4BH2Jf+1H4uTh2JaQHnz6D+Lk1
	 HDJ0zfEEWlL19TS3eeE8XA41ACXQBm2v+GEy9YaI4vRseIFzNvnwsKzn5BJDEVFfACejb
	 NIKTr/9pBH21nFY9jeLgIRXWzsaDG/6qQ1t2I74szMiR+CVQf/9lRPMTKZnC1QlyLcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648325;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UHOBQcV/PMi/9gC9eZDcCk5wm5SzZC/bpky5zkim5J8=;
	b=kuMByLbshwHXXLjoTkkMDvuwyPgRfLQ7KD05JqRX70DdFeUHMGh9iZRlhT2drkY6FzWx
	 yeg5+IQJPiVBZ02QwGauw1Jv1HhM7KAhwzuh4ve8ppD9sDPhOFfAf244Kg18yQAu+cr9M
	 59VVhY1PWBkPKfHrbWFliMGRt2qHLG1TqKo/Ory3B5L9eTRXjUGFts5QQxRFpb05J3AhJ
	 nMI0uZ+TEIQLYnegIzju7kQL5S70pjLAhSiK1dGcfjWvlQeDtFLNDcEP5emsknz99IRXk
	 USH9wMBdGOPDI1I+hSSQc1EOHaWeuLEIeA8XjgJxJ57QmdTSxqS86TiALsPdVpwvxDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZTRksPm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0554D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZTRksPm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA8C1F000DA;
	Wed, 30 Dec 2026 16:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648324;
	bh=UHOBQcV/PMi/9gC9eZDcCk5wm5SzZC/bpky5zkim5J8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZZTRksPm/7+MFgq03fDckKWpDjemhUr6t+eti8U9GXwouKpv1vIizdQ4qAWHqyln9
	 mrem0BKdt6fiGURlveBA+Gd3ETLQC9adC7nWEUdJtscwDoHpWgvx4lSG2su1FST+5v
	 0ZIYdZJhdBPzNR5fdrTuMCNCY0Kz8VuSIef4rv8uITN4Dhx4mWUL2l9jK4AYebKGul
	 2ghZTlp52jXbztNY8oFCtFRvKeZphpMkElGWV8P+VIiICkOmACKqvxYjUXBp39D8K0
	 XXQmbR3X4hGM3h194JUVQoLsr12wwDmN1Rj4qtPqgOp3rB4FuKuia453OegsVRBaKW
	 ff6Oy8YpUfHwQ==
Date: Wed, 30 Dec 2026 17:31:57 +0100
From: Gao Xiang <xiang@kernel.org>
To: Chih-Chun Tsai <noiroao@gmail.com>
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] erofs: tell 4-byte extent records by their size
Message-ID: <azUx_TaqPZRp7R99@MacBookPro.fritz.box>
Mail-Followup-To: Chih-Chun Tsai <noiroao@gmail.com>,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
References: <20261230083850.696126-1-noiroao@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230083850.696126-1-noiroao@gmail.com>

Hi Chih-Chun,

On Wed, Dec 30, 2026 at 04:38:50PM +0800, Chih-Chun Tsai wrote:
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
> Go by the record size instead, as the code above the loop does.
> 
> Found with a coverage-guided fuzzer that mounts generated images in a
> virtual machine.  An AI coding assistant (Claude) traced the cause and
> wrote the patch and this text.
> 
> Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
> Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>

As sashiko suggested, could you drop "pa = EROFS_NULL_ADDR;"?
https://sashiko.dev/#/patchset/20261230083850.696126-1-noiroao%40gmail.com

Thanks,
Gao Xiang

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index e0d5987b742b..419752048037 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -538,7 +538,6 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 		} else {
 			lstart = round_down(map->m_la, 1 << vi->z_lclusterbits);
 			pos += (lstart >> vi->z_lclusterbits) * recsz;
-			pa = EROFS_NULL_ADDR;
 		}

 		for (; lstart <= map->m_la; lstart += 1 << vi->z_lclusterbits) {
@@ -546,7 +545,7 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 			if (IS_ERR(ext))
 				return PTR_ERR(ext);
 			map->m_plen = le32_to_cpu(ext->plen);
-			if (pa != EROFS_NULL_ADDR) {
+			if (recsz <= offsetof(struct z_erofs_extent, pstart_lo)) {
 				map->m_pa = pa;
 				pa += map->m_plen & Z_EROFS_EXTENT_PLEN_MASK;
 			} else {
--
2.50.1 (Apple Git-155)
