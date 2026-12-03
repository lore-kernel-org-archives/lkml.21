Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334958;
	b=Oh0+xn5eGHRA+3MQWEQFZtnvX8HaP8u1IidROJZzx2gnSThcMu5EOk4XcN58QkD1eiy0
	 LiIsd+3TXMx1cDXUjDWpEGoFhTE5aQKu8NQ7lCnf7wpnBEyNdZ5EbLpsZG2Y2ioJgL/Ch
	 GOvUep0bnPWjRpBDxSayp0mC7SDae7kgyIB9dcTXw/IJCOJ1lHWHvRtvgYg6k8m2/UCtF
	 TItXz3RrnHN/BYgkcBBdfS/AZ8OcD3itJLx9TBO3Po/IeWq5C5uxERlCVJIOO2+fo9WP2
	 18DNWANGtkzTGLrqBZ3iYm9qKlHRfFr99eJaw+3sulwk/aV7O2L8Oo8y0jFRYb7m8vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334958;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=HFeHaqZBpQWXfvjbRTSTJQLYMkQntfOQwgZ9nEesw6A=;
	b=0WDWPGlJvhfQZBZwvFZnESfeCzzIyKW2aM4w0lOgTkoaAX7EDaAW9oJveYBsHypTm8S2
	 8wXJgmSL4K/cstN934Vkk67Ti9ZDovtZCRCmul9lMoTQeaF2Xb7P/n1dV5Jh8xtRGREr8
	 6YTQZQ5AEwaOP1uLl1kjnSM1vZ65e8AZhYEfQogikLbXO+eZv6vVV1FKngQOjw0Ffcjsk
	 bvO40XX8vjLfE2O5PRBiqt1DQ1MEtrBI/Cog/OX53mm0DgA2iXXx9Lvk5PhfwaVAx08zo
	 n3R4q/HKBRD6dgThcYt8H1tjCYZYWMrHLzFB814+AwQm46t9YUO3XS9n8Si/lzkpVwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D29606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D29606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71ae9b6983eso289901eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:55:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334956; x=1796939756;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HFeHaqZBpQWXfvjbRTSTJQLYMkQntfOQwgZ9nEesw6A=;
        b=doTvYVZXg1bIKae8mgtzlRJcc/aJtJPiqK68PGnOD2pF3fqWy/b6kVxbffR6PSCuXE
         bXLpM9JAiFRjAKD6R/WRuVInCcZnI0Wnvjz2Gdw9ex3dJpTNF77sP210hbWn17nvR0v6
         KmuS7xRBq4cINjBc6dibqDHpdXYed4ZH0Q6CxmyB5PXlIjn8SKdGRfDRLaDqTh7GqkiX
         Q+aFnTX79+ZI/kVwXwobYXrBXUZXGlH0H7R/hK3PODqDhj7JA9r3dTfBqSUajwMTX0rr
         UxbYyaxiTRDK79J0bwJINNvDbLuX6RZ/vSNwNfABJ4M9O829IV7HruZdaQaEwye2WDMh
         5pEg==
X-Forwarded-Encrypted: i=1; AL+hErEsqMjB7SlJ7r37fq3PYHhZEd5LULYkvYqWuYZmjtv2hkMf5VxI6oRRi4snWPCx9IjzvzcK3m8UvT/VbBA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PqQ2QUXYt1M2tULmEmAX0D3CwMNXeVYv8xgFbyX1TK6HI/JSF
	0mlx1CHkgc/bialheJRWQ3ApEcsQHQGqKKmJXDKXfGfOoJDkmnEzuEIRaDDnx43EL7UWthyZaev
	YlHE82cLLZXrCe7G1M1tjlrCpnVIeQiuI9d0fsYyi27d8OhLCM73/zCV/ci0=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:2384:b0:6dc:99b3:2edc with SMTP id
 006d021491bc7-71b3959c820mr33930355eaf.84.1796334956682; Thu, 03 Dec 2026
 13:55:56 -0800 (PST)
Date: Thu, 03 Dec 2026 13:55:56 -0800
In-Reply-To: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b11e56c.d903dc2f.c40c6.0001.GAE@google.com>
Subject: Re: Re: [syzbot ci] Re: ntfs: trim the sizes after a short write
From: syzbot ci <syzbot@syzkaller.appspotmail.com>
To: linkinjeon@kernel.org
Cc: ernest.borowski.git@proton.me, hyc.lee@gmail.com, linkinjeon@kernel.org, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, syzbot@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com, zhanxusheng1024@gmail.com, 
	zhanxusheng@xiaomi.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git

Patch testing via #syz test is temporarily disabled.
Sorry for the inconvenience.

> ntfs-next
