Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888609;
	b=2KUnQKpJEbYHGFM2qhQwgM6m2tMpQcJzcZwsMHuUQAY3lZfqGsLfIO/ggG6MjT0ItW5K
	 6ha1tzRL54vfYW/OdZ+AHZ128QNVO5i1v/e5UeSCbtOTn0DMDBr9rOjBMfb02wfCIvwVm
	 5gkEwCgKs1ROr88eF0uRvZSSS8xLJi0PG2YrsLd1Zp8EdhQ5NJUCYNksnkB37ae6Yg3g2
	 lNIXO3AYBSZcScQWKIrcNCqDPQxlQaNc/Oazmcbp0QZnhu5znQVedMu+Zjr8yR3WzlVfy
	 4/YksaoVZgMdB65yrAnyJeQCndZuWFJm48qEVlLM5iEq5fI9BR+BkI1goNtAKoTksRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888609;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=v5dp/Bi/5JU0KjqUaapvj9MwSlQGZwm0yaI5ev4mEVs=;
	b=N78s8uvpxHoCKKSl1jyW7rG7S9RD2C4NeRQ6razhcxnn1UV4BKl/m8cPg4P2ae3morsd
	 6EPNA/BguiNetOwD9ABR0dGC/P1X2OvOJvuvIHdToD/9bodLxqrvFWIOSi+kMqW1xch8I
	 W+Li0bmS9hcuY8rLi6JFI4WONYHSNzPW0dindbkRy7OqCQzX5Z9W5JEKVMdqD0DaMAku+
	 kQrYwyP7Z+8nCPBjgm9hwHD3G/W/xZfFyfdz5AWPcNjiZBGld9E2WDmXKziLE+BZtKNwX
	 5hYhpu+GROwLyjs6RzJj5DAjKQBcGJHkYQ+ptpPHNwb6Bi7RR6RBuDYwKcq/Lt7wWOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3291D606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3291D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab4f652f9bso5809410b6e.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 09:56:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888608; x=1796493408;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v5dp/Bi/5JU0KjqUaapvj9MwSlQGZwm0yaI5ev4mEVs=;
        b=Q5ZZN2M90+0uD2pkW6qawPkiMiRmaXJzdp1W0bikACXWQvX320hn36f3BWIJoeWOCy
         7YN3zkWIp5CS1nMfTlWgNPJlFoIFhV6/bnXVHhTjHGhbSlBafuI1V7TNdpxjOP8T61bT
         KyGnnz/N/goTJnrknY0e9xG+gzZxXXnoE1Y8Ga4eNzCuDmLyTkfoWYPHnX+uLZSBGctN
         kO2pl/BnYJ3GfK47Aq0k7yPB3dLpxjVsdySvqPD2oMb2Dy30yMRq9/4SMXsPmlFTugXf
         G8gwcG7nhS+RZBZvT3fuowv8E90zrw2bWXikKuTsO+h6xVRtjkDVjRbn+dum3AjNCDUX
         cOag==
X-Forwarded-Encrypted: i=1; AL+hErFne9ciVH54I+Zh5Mc42FQfgfp8sV3WDo28cwHk8UiuAFp1MrTzio8q68dVZ+ygr6OuY/nKCutZ/sP6XTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YzB/AFRepsO3U7vy1idsbrOvH8sgsvZHlzJB9GzUYv6OaMGIF
	azy2cVMtHXh33d6MdIuUs2f2GRgnprJJGyJ8LUDOH5ar6P82JS1gfERnU1cUdw/dw8O3XOeOUSV
	JDRML7mtR3gN1LG9q2O8CgPJdXG064Bkjz/be3YMRsaWV2Y14rm9BXvAtS74=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50aa:b0:4e5:2f2e:45b4 with SMTP id
 5614622812f47-57a0a30a0eemr31839113b6e.21.1795888608067; Sat, 28 Nov 2026
 09:56:48 -0800 (PST)
Date: Sat, 28 Nov 2026 09:56:48 -0800
In-Reply-To: <20261128175646.4294-1-drifabdelmalekmohamedsaid@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0b15e0.f614c5be.154e7d.008d.GAE@google.com>
Subject: Re: ntfs3: set iomap uptodate bits when zeroing folios beyond i_valid
From: syzbot <syzbot+daa4cd155cd8696efe4f@syzkaller.appspotmail.com>
To: drifabdelmalekmohamedsaid@gmail.com
Cc: drifabdelmalekmohamedsaid@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
> index 45f894d182dd..1096534ffb98 100644
> --- a/fs/ntfs3/inode.c
> +++ b/fs/ntfs3/inode.c
> @@ -849,7 +849,7 @@ static int ntfs_read_folio(struct file *file, struct folio *folio)
>  
>  	if (ni->i_valid <= vbo) {
>  		folio_zero_range(folio, 0, folio_size(folio));
> -		folio_mark_uptodate(folio);
> +		iomap_folio_mark_uptodate(folio);
>  		folio_unlock(folio);
>  		return 0;
>  	}
> -- 
> 2.47.3
>
