Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711828;
	b=H5RtPe62sZCTw2zzQV516HDj0ywo3eeISRnINFIW913bY5iKStIVDnq/K2B0CAZeG6e/
	 Y8b8/KZxnY0Y9IDlPFJe45oAh9L4iQyuQvLJ/K1RNLyogqSLmE2XscfCNH/xXreD0NsBJ
	 8gfxOrggfYcXYF3GAztBaCoxnexJJdXTG/BQLajPtisnX5HSKM/p/LmDWDzLIEPVWZ5+g
	 slvdcGriNgl5soCtvXIMXlkfN7lpStgCQoJZaqfvWWfGC/labUmXmET0OJI3FLX8XZQvv
	 hp3MtaJZm/AzCuGERQn0mf1zc0a0fu8rl0XFshu2N0wpaYO1aZGyKnczmvIpo1JJHVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711828;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Yp1agSNCMWQs3BhhYuuNaCIGewfUcFwoXI7i25kzjEQ=;
	b=fNIFbY3LfeW732X8T8yBB6N1zPU+WXaT2IW5xvV1CuFK6V3MWzoQIkjPT/5IOGic9+mX
	 K12IkNIQBlQufo6x5W4fFvQ5rd6Hoj8yXuX/7w17IhqRIaGCHbCgi4fkKzV4SlVOtdFno
	 R+evcyfPFxYgSwKgz+gMif5krtwZWYMqMa0lJgzHGqx+t201ClZJQ8okAJkXvXfMu29qr
	 CMkIw86yn/LIFjt37jmdJpjxHyYXBdOeXqKRad9Jpwdm3FzNmKUuqOSrt52lYrksQZpGT
	 o4TBVFXLr26CpFsWJPLhi1pK3we9MnJyASLSPEIsrjGkuqcevAuWdN4Bi16Us4e7DkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccp0LtUt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D173606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccp0LtUt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CF31F000DB;
	Thu, 31 Dec 2026 10:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711827;
	bh=Yp1agSNCMWQs3BhhYuuNaCIGewfUcFwoXI7i25kzjEQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ccp0LtUtXPWwvQb/bb9KV67G3GFrDcryzPy/corb2W9brhoU3eOgc4rvBHe1oU2G7
	 APqrSYth2rzcxcuHu2RJdNS1PIuKqFHXvgvofq5OIJjo4nCFa8taYznDuf38bMl3O8
	 c/bYIEL+85nCg2rQITrcEfIYWvdhoelEVFHP3zQIP/qfIn516d6jmxClMHmnBVH0NS
	 hy4GY+1ryAp5lrICL/gWdrIlx0cgRbuvo+skNS6BG/NYPCqeNhkNQgVw0qEmwlZ7QL
	 p4hiO0Su1ck+wmNmguF9pWU4FndGiXfMAxknbmyYRCoKfbMEHd3UVBsfZQXofqF3lv
	 FVAEsAnic9MbQ==
Date: Thu, 31 Dec 2026 11:10:16 +0100
From: Gao Xiang <xiang@kernel.org>
To: Chih-Chun Tsai <noiroao@gmail.com>
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Tao Cui <cui.tao@linux.dev>, Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] erofs: tell 4-byte extent records by their size
Message-ID: <azYqCNPMZ9LBD887@MacBookPro.fritz.box>
Mail-Followup-To: Chih-Chun Tsai <noiroao@gmail.com>,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Tao Cui <cui.tao@linux.dev>, Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
References: <azUx_TaqPZRp7R99@MacBookPro.fritz.box>
 <20261231070400.1549757-1-noiroao@gmail.com>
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
In-Reply-To: <20261231070400.1549757-1-noiroao@gmail.com>

On Thu, Dec 31, 2026 at 03:04:00PM +0800, Chih-Chun Tsai wrote:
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
> 
> Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
> Reported-by: Tao Cui <cuitao@kylinos.cn>
> Closes: https://lore.kernel.org/r/20261229055945.677287-2-cui.tao@linux.dev
> Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>

Reviewed-by: Gao Xiang <xiang@kernel.org>

Thanks,
Gao Xiang
