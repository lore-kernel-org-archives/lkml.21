Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785657;
	b=Q2cpHd6wvBbnVzl2J94UBy6ySo0alZCWIEThHRZi/kqi+z5ar0gwSdzHi+7DPQBKSNAM
	 I7/M5R6X2JPiuPaqG+WvMrzIAfP5ENklQ38y7VYgUSC/LSik4W4JVV6wAu8OtJM2mcBVe
	 Q79ZsLob6JfTAW7YXnk8ZZ4RH3VPK3oVugbHjc436Wiuqk3U9hDGSN3aYjqxQZsdeQgmQ
	 PSfHo9f//tpSh0ahWMc9exnHPsFW7d+q49wYKnj99546u8bnW1p/6RWQNYbh6uNRkKgaL
	 AvWbaQn9u8pgs+XcG6tPTG1dvE3g2b/96M/5liaV3QZ1NA3UfyID11ddbI38HjwQYnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785657;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=NDrg6jYUy0nSKvM9RB3cKUNTxRydCh/atWmU8X8XqcQ=;
	b=YSnDI8U9gLprQLOUFXLubKEwpPHKsH/o0Q+AB4k30IZikBnLrdlAl7OgiX0/tk1tU2Ov
	 MC1VeQ0hzDCzgsdXcNZ34GdQz+rqN9Kvp0bqWsxoN9sQMYDe/TIyKa2jIwNQpnf0A3WO3
	 r1hb6DECAHwHGLpZtuypQWtA0NtAW+6tCRqm4Yetu4TVOkclVrbL785fDwMjYAxK5ZgSR
	 02Vbrx7lje/XEz4ofZPCRTgJEgkgrDAfavdJMZ0z4XglgKWcelMhMjsRJB9JVO2fK5/kw
	 h/Ed+gd/q5GbKh2D7IGJtQsLC7GOM7YPoUdgaWJ3vlxVQ8W1Hpr+2AdW1g/kdmuZENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184E7606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 184E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4dab94dc3e7so656539b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:07:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785651; x=1797390451;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NDrg6jYUy0nSKvM9RB3cKUNTxRydCh/atWmU8X8XqcQ=;
        b=wTBWiXGyg7bnlQq1ZNvY/eRM7do4h9Ui3SOc96HFlY9XsXXTTp5T4RFZ1m5/8723nu
         5zC+WHIghVUnYlxumkt1VASLgV5USt4JKrtgj36dKkQR/J9zag4O+YzDQUldrmxU8DzG
         QFFDN5goIsedb0HGEdqa/f0MePhN/lFUaRALMFyfEsE1YXqPcMZGCGBoxwOzq+u80ebh
         hC4L7Ut57rLN2VEzk8wiAIxVsShZYR8B8k0YCFjATeZWNHb+pctZabCTU/CHBVoJfBbg
         qIShP9UziowcSnsg5D5XV36Xh4/g3VlYDxk9KFPaQXy6VD/ev2s9Zxe0QVL4dnGDM4rI
         GevQ==
X-Forwarded-Encrypted: i=1; AL+hErHruh7tzdlrADZXwy0k2TM9U5p3rwEtfN2twByo9AskgQhkbqjPqT/PvOIte4jSw9ow1SvOTirvihzU7xY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FQPBbEzly+TBlJbSDnOjPEL8m2efTcbVO4qGyT3jBfddSYWMG
	Ys4L9k50XMyabpx4zYXB7yucVdtmUcXuA4b668Mcaa3OpK+I3k5UIX5lXutCrUebCqnX/gkoAIl
	6VK1Jib+5nEc7NMEKa6qKc44MNr+NfDaNpoFCgdgPHv1Hr0wAxZx7BKyqp3g=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:190c:b0:4d5:295c:a82c with SMTP id
 5614622812f47-57f93f0366amr1147809b6e.57.1796785651048; Tue, 08 Dec 2026
 19:07:31 -0800 (PST)
Date: Tue, 08 Dec 2026 19:07:31 -0800
In-Reply-To: <56B3AD9568D4CA04+20261209030715.426766-1-wangyu6@uniontech.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b18c5f3.c75655e7.1eba5d.0115.GAE@google.com>
Subject: Re: [PATCH] jfs: fix deadlock when using a discarded metapage
From: syzbot <syzbot+53c28c012d7d8835d4c6@syzkaller.appspotmail.com>
To: wangyu6@uniontech.com
Cc: wangyu6@uniontech.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> From: Wang Yu <wangyu6@uniontech.com>
>
> __get_metapage() keeps the folio locked and then calls discard_metapage()
> on a discarded metapage in the !new case.  discard_metapage() calls
> release_metapage(), which tries to lock the same folio again and deadlocks.
> The folio then stays locked forever, and any other task that needs it, such
> as the transaction manager in txUnlock(), hangs as well.
>
> Fix this by dropping the extra metapage reference and releasing the folio
> directly instead of going through release_metapage().
>
> Reported-by: syzbot+53c28c012d7d8835d4c6@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=53c28c012d7d8835d4c6
> Signed-off-by: Wang Yu <wangyu6@uniontech.com>
>
> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 23cb64fb76257309e396ea4cec8396d4a1dbae68

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> ---
>  fs/jfs/jfs_metapage.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/fs/jfs/jfs_metapage.c b/fs/jfs/jfs_metapage.c
> index 871cf4fb3636..35b82b0d4da1 100644
> --- a/fs/jfs/jfs_metapage.c
> +++ b/fs/jfs/jfs_metapage.c
> @@ -750,8 +750,11 @@ struct metapage *__get_metapage(struct inode *inode, unsigned long lblock,
>  			if (!new) {
>  				jfs_error(inode->i_sb,
>  					  "using a discarded metapage\n");
> -				discard_metapage(mp);
> -				goto unlock;
> +				mp->count--;
> +				unlock_metapage(mp);
> +				folio_unlock(folio);
> +				folio_put(folio);
> +				return NULL;
>  			}
>  			clear_bit(META_discard, &mp->flag);
>  		}
> -- 
> 2.50.1
>
