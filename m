Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697158;
	b=sv93XM1K3O8905T213dpkiZcvzHKAIBjV9DB57jFqF5/samKuGyr1QU9HXCGoZR3J5dC
	 SiGfxWjwRer+FmAfZAkrJVD0ik+gLu59G9+h0nTgUcQLu5lKgxV+LvY0/EkJ6ny7aebsA
	 AOyneFapZ6uNkoKIPchMiIwksqdSFPP4ZV0mNDP76m/GRc5O+nNLPay5WeY430ygbSYgT
	 1f3X9g9+q5gaU+DsR2U0jOIG/1ymLWKbQ81AOnkU/z5twAxjmpj2b/xrkWzCqN+0NV7xI
	 0wb8+rPw7gvZcprFYUm4x6qCK6g4iToz/mT/1DaLFKTA2cYtB7R5G8FoTJKYd8crF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697158;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=NIq4unWo2Y3W4yTmdlSA1Cy5htBIioxvTOgfwf9f3ec=;
	b=Ise7ATdD6/2N5lDCbXMHy7qxxZmnybpHnPRUjJYwc1nEVmNjkbuEexg7hiUjIFMNOZdI
	 1QR4F85KspM0/Z0o54NREuvDZVYjDN9KpCNm8RV0Fz7C5Lww+VQtWFAzdzz3pKSxQFBa4
	 nG0THOl8KYkPqe8fhYclkgVN1aY4+06HAgwD+lEV12NX/ATdzQUcWZ2bI1z9Q4i2dFkaK
	 Yw0zkbI2pPw8VIPsavRXrL+92ugXsjnOSQJb9m5qdDo65miB7GfYDPORRn5mVogm8W6N2
	 HvygHaYC3+a1KwpjK3j0YCTaFvaIqJw3eBej1nt5Qg+lW9ga2cSBJ1pfC7g6ydA5lzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84824606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84824606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862ad1e3959so344736a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:32:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697156; x=1797301956;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NIq4unWo2Y3W4yTmdlSA1Cy5htBIioxvTOgfwf9f3ec=;
        b=eiHgpCJDY1xYfPbP3Cj9gKINFrevjzmXgQnOnur6irV2HX8nFcI31ZutzdxECcKV6g
         yPkBw8bfvEKOU6zqYuWgRZiboPN8uXs5zWZyDvxwSw2HwkqUkhAMeHGWS9stuxcI1amd
         uBmUNWAdbrJoBqQBxRj+sCDCVtSKeHTk9MpfRkrS1SUdS8W9M7Fw6ALwhMB+jf5hUY2x
         yYqnIJQcBSC0S66JUMon5bEYBtFL9RNph6W7zw+6S0kRM4rxULtg7MmjWxAYSI+otEYl
         Q3L/ptYcAae9wzkioHlNVjftcjzBTr/zC2d2k70WnnETl6rBU2MwlLTAoeaEoCOYxXhx
         uVaA==
X-Forwarded-Encrypted: i=1; AL+hErEvavT7hsx/nB1P5hjm4ck2ZtNj/Lj67RJ2cYTPQlcHu9NSIDhYjtWVJjnC5YCI+rMmMI0xDNYvRQ2fYDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QIIE5J14FEMafnjxWrieqpYVcViXNuXH5Os1ihlYW45mGkZtf
	MPhynAn7VZOnZelJ8HVYI8p1T9vyt9AQ+cB3QkgbIJqkYVPYpZ0E3jSTG9AuLxsIafRWtXb6NbO
	aMp2TUF7NOK8Cf57vNCwLTGhnNPVk9/oUDm/Wmp1wY98HqDQqWxQDbm8EfP0=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:83dc:10b0:71b:5db3:f1ce with SMTP id
 006d021491bc7-71bf21c7e63mr6903275eaf.67.1796697156520; Mon, 07 Dec 2026
 18:32:36 -0800 (PST)
Date: Mon, 07 Dec 2026 18:32:36 -0800
In-Reply-To: <9876d7dd-b48d-4f6d-9655-dcb27a87d545@huaweicloud.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b176c44.7375a9b9.1d867b.150d.GAE@google.com>
Subject: Re: [syzbot] [ext4?] WARNING in ext4_destroy_inode
From: syzbot <syzbot+dff60cf055441c35f817@syzkaller.appspotmail.com>
To: yi.zhang@huaweicloud.com
Cc: adilger.kernel@dilger.ca, jack@suse.cz, libaokun@linux.alibaba.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, syzkaller-bugs@googlegroups.com, 
	tytso@mit.edu, yi.zhang@huaweicloud.com
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..c477ffa6a16cb 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4445,11 +4445,26 @@ static int ext4_iomap_map_writeback_range(struct iomap_writepage_ctx *wpc,
>  	return 0;
>  }
>
> +/*
> + * Clear the disksize-grow-pending state if the discarded part of @folio,
> + * i.e. [@pos, folio_next_pos(folio)), covers the zeroed EOF block which
> + * straddles i_disksize.  The pending block is going away without being
> + * written back, so no ioend can cover it anymore.
> + */
> +static void ext4_iomap_clear_disksize_pending_folio(struct inode *inode,
> +		struct folio *folio, loff_t pos)
> +{
> +	loff_t pstart, plen;
> +
> +	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
> +	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
> +		ext4_iomap_clear_disksize_pending(inode);
> +}
> +
>  static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
>  {
>  	struct inode *inode = folio->mapping->host;
>  	loff_t length = folio_pos(folio) + folio_size(folio) - pos;
> -	loff_t pstart, plen;
>
>  	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
>
> @@ -4457,9 +4472,21 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
>  	 * Clear the disksize-grow-pending state if the zeroed EOF block
>  	 * fails to write back and is discarded.
>  	 */
> -	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
> -	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
> -		ext4_iomap_clear_disksize_pending(inode);
> +	ext4_iomap_clear_disksize_pending_folio(inode, folio, pos);
> +}
> +
> +static int ext4_iomap_error_remove_folio(struct address_space *mapping,
> +					 struct folio *folio)
> +{
> +	/*
> +	 * The zeroed EOF block that straddles i_disksize can also be
> +	 * removed from the page cache without writeback.  Clear the
> +	 * pending i_disksize state here, in case no ioend covering the
> +	 * pending range is ever submitted.
> +	 */
> +	ext4_iomap_clear_disksize_pending_folio(mapping->host, folio,
> +						folio_pos(folio));
> +	return generic_error_remove_folio(mapping, folio);
>  }
>
>  static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
> @@ -4699,7 +4726,7 @@ static const struct address_space_operations ext4_iomap_aops = {
>  	.release_folio		= iomap_release_folio,
>  	.migrate_folio		= filemap_migrate_folio,
>  	.is_partially_uptodate  = iomap_is_partially_uptodate,
> -	.error_remove_folio	= generic_error_remove_folio,
> +	.error_remove_folio	= ext4_iomap_error_remove_folio,
>  	.swap_activate		= ext4_iomap_swap_activate,
>  };
>
