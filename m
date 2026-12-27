Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370083;
	b=SM4mZd6JOCJtw/wshSYz8b29Hzg7hd9e76MZiIjdNz9s8N/JdDWue8kPeWgfjBvxRSiJ
	 QnylyM1y00BeoTfHMNc+SnPf2dvrnmKTXKnBVUqwD+x0xd4X7K077K6sScwUx2uPfTDRd
	 8e33xiqdB34YRYYolJ8ZXdTfVG58nP5OG4kASefIKncDaOVVaW5th53INjz78+mymHZR2
	 0amwaGzUnQLGUMOF0LOnCKtfmUU3q0F0qOyjFNqq0t/QOSmxB9/Eee/PflTBO2uG3RyG1
	 e/U+CX1tGG9SkIC8YrvUC1zJuIjx1d63ZC9c/iKkegoEzLT/9dUlyLjUgX615Z8NO7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370083;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=T4xI0c5V8/rhJdgUmooccmAiRWjgqh0e7JKCbHQArsI=;
	b=wYe8ryo6+RV1EF88YBINIrInpCaIB5HxZYsDGycuso7lwPUECg/zQuMRqChWkYpB60rd
	 2uPUpurSB9xgEQJo6tXWt93ObC1KGnHzlzEulvRlvaI2asLuMHAOJpo5qTjbV6zRAa78w
	 uNlFLjH4VshPJxJ9aLMQD69kRsXXqmEAea3k9B52tCa1S2nueu3okjE1wvAyI+8XZn/sO
	 RYPxD1fEJBp4OyTy2e+MRmO3CkSrhaoDLDVgApqU+tNKtwAo7f5x9lssKhKXfZ0l/8Glv
	 w4R3XNMJpzwtEV3pdnl9HXETNNyviKrpZl56tbZMc6HL3ybNhK/3XZOPUphQ51y+eqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=REKDnRfG;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=ViBv6RCZ;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148F8606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=REKDnRfG;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=ViBv6RCZ
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id 7D2442118907;
	Sun, 27 Dec 2026 20:14:41 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1798370081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=T4xI0c5V8/rhJdgUmooccmAiRWjgqh0e7JKCbHQArsI=;
	b=REKDnRfGIDVy2surWK7UEEDwaStLRHxLK55kffP1RhdWyV0ZMySydzV8E3iP5+uJ5BHCXW
	WW/2rY2VMUEirez/J0gKqz6SFN8SEsUEJsEP0pV5LLSG1ZSHtVOh5qj324bGyDHuD1gZbN
	ezAZksCL0Wer6dRuNANvyE6g3DdfdHkewqO7S8zlN6BLII+VzeAxGK5ziD1iMxOe1aKtQD
	9komk3wPSvEYLEVjbPCW1S/sjwi6S7oEnlHa47UpozUxrdb1wXHW6t/UsfUhWJlIjFrguU
	+G/dKIUdMr9Ws9Z0CFvz6tXofyeFwpm4dGmvmKG9D5lHj6abDF4DR6noLhNnfQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1798370081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=T4xI0c5V8/rhJdgUmooccmAiRWjgqh0e7JKCbHQArsI=;
	b=ViBv6RCZUZ+akGsBvQOEMm0Xs8N8+YzbhsYy1JSW9187DWkHObczgIBTXjDJuDgxRzWzxZ
	B7gjDzL1ny9OZ6CA==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 0293AE00024;
	Sun, 27 Dec 2026 20:14:41 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id E9FE5220008A; Sun, 27 Dec 2026 20:14:40 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthias Goergens <matthias.goergens@gmail.com>,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH v2] fat: mark the race when copying a FAT block to its
 mirror
In-Reply-To: <20261223075203.1930310-1-matthias.goergens@gmail.com>
References: <20261223075203.1930310-1-matthias.goergens@gmail.com>
Date: Sun, 27 Dec 2026 20:14:40 +0900
Message-ID: <877bgv6km7.fsf@mail.parknet.co.jp>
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

Matthias Goergens <matthias.goergens@gmail.com> writes:

> syzbot reports a data race between fat16_ent_put() and fat_mirror_bhs():
> fat_mirror_bhs() copies a block of the primary FAT to the backup FAT
> while another task updates an entry in that block.
>
> This is only about the KCSAN report; I know of no effect on disk.
> I/O errors aside, every task mirrors the block after its own update, and
> the backup buffer's lock orders the copies, so if a copy catches an
> entry in the middle of an update, a later copy replaces it.
>
> Mark the copy with data_race() and say in a comment why it is harmless.
>
> Reported-by: syzbot+018e6f695ad9bccb182a@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=018e6f695ad9bccb182a
> Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>

Looks good. Thanks

Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

> ---
> Changes since v1:
> - Mark the copy with data_race() instead of taking fat_lock, as you
>   preferred.
> - Say in the commit message that this is only about the KCSAN report,
>   and add my missing Signed-off-by.
>
> Testing: in a VM with KCSAN set to report every race it sees, eight
> tasks allocating and freeing clusters on one FAT16 volume gave thousands
> of these reports in two minutes without the patch, and none with it.
> The two FAT copies matched at unmount either way.
>
> v1: https://lore.kernel.org/all/20261031033232.2490931-1-matthias.goergens@gmail.com/
>
>  fs/fat/fatent.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/fat/fatent.c b/fs/fat/fatent.c
> index acb77bc56ca9..76f5c38cc412 100644
> --- a/fs/fat/fatent.c
> +++ b/fs/fat/fatent.c
> @@ -396,7 +396,13 @@ static int fat_mirror_bhs(struct super_block *sb, struct buffer_head **bhs,
>  			}
>  			/* Avoid race with userspace read via bdev */
>  			lock_buffer(c_bh);
> -			memcpy(c_bh->b_data, bhs[n]->b_data, sb->s_blocksize);
> +			/*
> +			 * This can race with ->ent_put() on the primary block.
> +			 * That is harmless: whoever changes an entry mirrors
> +			 * the block again afterwards, replacing this copy.
> +			 */
> +			data_race(memcpy(c_bh->b_data, bhs[n]->b_data,
> +					 sb->s_blocksize));
>  			set_buffer_uptodate(c_bh);
>  			unlock_buffer(c_bh);
>  			mmb_mark_buffer_dirty(c_bh,
>
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
