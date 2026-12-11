Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964516;
	b=edYiLGxa98cjn552uuIQEviaUuTHPsDqyhvnJJH64KhzTVDmhZuoo8JAkkfszlqkkjPI
	 SzGGFu7i2BLvgMYCUZJ8YkrsxlIr2VttyYlEzDGPDLxlcFoMYu2JzTlRx9LL7a94z8BKn
	 TpcqRXSqyeS+i6jj2AcrZaRM0mjj+c7NEy8MPR/n43MrHvQeSTIjvDQ14w8fTJqUzu+gU
	 gDP0LQ+RmUI1VfT0Tr08mR4ntfkfgsVoQtdb0eCry8GYenZG1isU4ekJ7JH7h5Ry/z+1M
	 PiuA/UdciLRbv07POxA9d+ZNWyAjP1FefxrHMz1AzHzsc4xURZJQ0p/rLMde4eqwdIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964516;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ayCUEp7133IFVrV06s/TbN/pI0+0yg2aoeqYvx7AH60=;
	b=LovjJgucU2AmzDgCtNgyotwp3FjgkfqZFzxHjsY8Q3+ib5fvKOvOuXc0ovSJ365TTNWt
	 ZfF6I32ufOsEq+u4jJMXRAHcBQv4+XSUXZfLN7Nn0qBNA0iYyjwL+JtukGu2c3YaNcA5h
	 Y4BOWQp31TUjqgk6t6GvvOswtZxFFlhHi6EJ99mDHuVkkk5VOeWMrkUeCgYqbl8ifhf3f
	 IZIuHX576U2GWfQ0XIR01YelJq5BkgyusJDvQPjOHKImRtIkdGBHIA/SyyaZnvqukMhkZ
	 x2oB1R/OLMRRco4/62dZmjDoR3ovwnNvO8ursgBmWctgZVUQMG2kJbrrpxw6gUKiVfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=JskYCiFA;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=xdfS7YiE;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E03606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=JskYCiFA;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=xdfS7YiE
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id AB28D20BD28C;
	Fri, 11 Dec 2026 13:48:26 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1796964507;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ayCUEp7133IFVrV06s/TbN/pI0+0yg2aoeqYvx7AH60=;
	b=JskYCiFAjLlwnIH4nSYOSHQBQC2sH4m3RFNJI942fsqy+C86DY8DBcRJRtfeWkhu+Qt1qd
	TUD06iNjOLLe57d/2E+AtzwdCGvVz7WGkpK5vaMGae7pWeStVjohy9UALxqzVv8HaILpCM
	Bc3Z3St1v7yC5Y5pI4BPuenzY23MDcHVc/ttVjrHIxWpe8cBwTF231PG2IyhnCFHu3Uudk
	mXchA5YHRiIDKWz2YZDcl3V1ns9sgZ9rT6Th1vV3oW/OJQQJC+gtZpmdtytet2URIDS1Pq
	0JEjn9rAYEzMwqhp3PfRFfeQdAp4FVkhPz8lMikR/jGF0hGpQikiNCEhDwgCMA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1796964507;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ayCUEp7133IFVrV06s/TbN/pI0+0yg2aoeqYvx7AH60=;
	b=xdfS7YiEQYK78RruKPziwanzGvO9ekvkVLKpO7wNv3SosaeOWLmO/cEl9aDK0J/qs02dLD
	ubk7a5KcPe+rZTBg==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 2DF80E0008B;
	Fri, 11 Dec 2026 13:48:26 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 2519922000A4; Fri, 11 Dec 2026 13:48:26 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fat: zero the unwritten tail after an EOF-crossing write
In-Reply-To: <20261210151312.577309-1-shawnq1@163.com>
References: <20261210151312.577309-1-shawnq1@163.com>
Date: Fri, 11 Dec 2026 13:48:26 +0900
Message-ID: <87v750mnhh.fsf@mail.parknet.co.jp>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Shawn Shao <shawnq1@163.com> writes:

> An EOF-crossing buffered write can leave stale bytes in the rest of its last
> block. A later file-size extension then makes those bytes readable. FAT's
> cont_write_begin() can advance mmu_private to the block boundary, but the
> current fat_write_end() only commits the bytes copied by the write.
>
> Zero and commit the remainder of the partially written block before
> generic_write_end() publishes the new file size. This preserves the
> zero-fill semantics of file extension.
>
> Fixes: d7777a25a07e ("fat: convert to new aops")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Tested on Linux 7.4.0-rc6 commit 07aa4b02beee4a457f4d96b3a26d1a51faa2538f.
> The unpatched positive case returned 300/300 stale bytes; the same-block
> control returned 0/312 nonzero bytes. With this patch, the positive case
> returned 0/300 stale bytes and the control remained zero-filled. The full
> x86-64 bzImage build, checkpatch, git apply --check, and git diff --check
> passed.
>
> The source reproducer and image builder are available for private review.
>
>  fs/fat/inode.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> diff --git a/fs/fat/inode.c b/fs/fat/inode.c
> index 642e690632d83..ac62c21cc860d 100644
> --- a/fs/fat/inode.c
> +++ b/fs/fat/inode.c
> @@ -244,7 +244,24 @@ static int fat_write_end(const struct kiocb *iocb,
>  			 struct folio *folio, void *fsdata)
>  {
>  	struct inode *inode = mapping->host;
> +	loff_t new_size = pos + copied;
>  	int err;
> +
> +	/*
> +	 * cont_write_begin() can round mmu_private up to a block boundary
> +	 * when a write extends the file. Zero the rest of that block so a
> +	 * later truncate extension cannot expose data beyond the write.
> +	 */
> +	if (copied && new_size > i_size_read(inode)) {
> +		size_t tail_start = offset_in_folio(folio, new_size);
> +		size_t tail_end = round_up(tail_start, i_blocksize(inode));
> +
> +		if (tail_end > tail_start) {
> +			folio_zero_range(folio, tail_start, tail_end - tail_start);
> +			block_commit_write(folio, tail_start, tail_end);
> +		}
> +	}

Hm, this zeroing same range repeatedly for each extending 1 byte size?
Anyway, this area doesn't zero by write_begin? How to reproduce the
issue?

Thanks.

>  	err = generic_write_end(iocb, mapping, pos, len, copied, folio, fsdata);
>  	if (err < len)
>  		fat_write_failed(mapping, pos + len);

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
