Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469786;
	b=Vf+1j1Z1ZDg4QYQCDlSIMdLJic+nVob7QG2Xm0vkfORh7pBK1yCRPYMhzqv7cn1pwu2P
	 KDb43opMX95gu1WIfcCYhDi17KGH87oCIH2/IN7ILOtcpS0Lp2my1zyrufUXwIJJFWVT9
	 nw50IclO8kBK4Pk4O+hziOKKGlyqVlRvCgRlL5u6Qvq98JEwNmXd3qmlOFefKLfKh/Qpt
	 9LRq2vZnormwVwK4ZJbfKzrd9vYEBuvq48q5cggYlnIZmvHbgQ2iSQrLfbxD8Nr6/bUA1
	 /2FncBYum4MDSlfw7kipJrKQuJY700sAecRRDB226lOxpurwTt5fpbvUrTJeI8cjYtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469786;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=rtIb5b6cd8rEqU8pmyfhuZWycznA3q/ZGgskh9PXPh4=;
	b=OyEAklU9x46SUx6MmYWcCGPC/zTmGlUYpfkvkLccBVJfJ7pTPTWWBPFVh7Q2qCc5h2Un
	 vhL2NiulkQkVm/N2310537b1552u3byk/N/v80CAsjCNLKK+4MdF2GzsL5dAQFAIk1uQq
	 mLmNgiss698vrKiigZLgL0n+Lvjhu1jjWEo631DG0d8dcIqVjQNcYKe0hufQXFRkCGEZr
	 zx/H+kblnHu6bHfn4wB0DznwkvlMBaYCmdWmCMToJc7IkLfP+rXGJQVe94oZx/0eGDYEK
	 nnx6VnP0SG+smI2Ioc/JK5Lakzb4FKojzjnogDhuBdauiinM7HHpsdxKrUGQPon8QGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603F9606A336
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603F9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8634b4bb1f7so1314272a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 03:23:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469785; x=1797074585;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rtIb5b6cd8rEqU8pmyfhuZWycznA3q/ZGgskh9PXPh4=;
        b=CARxLBZJI+dsb+81KzWGz03DfAgfN/Pb50rc4vrIVTzFeAHJcfF9Ta8w4uX+SXcH63
         f+zzcPvVJHzlqfM8n4kZcpC1eI+Y3GwSVnMyf8CsCvyAWCHmiUCF3Sihe5i583jBQAch
         z/PVL8HHmCE8jz68XvPwS4+7Gkc3e2K9N+0NjmWZ3n1XzqZjTZ5XbRwHJOGD2DuuY7XH
         asa8TkZIk671l//jlc3974UC0SFVTk2Ih2bO+VJLzGkZBUJgznRCAHqrLDZvPOisGWxG
         iIu7IokCmdE13pfz4N5a5befYxNQ2536CuDD71WDLWzNgIWFHABL/fGbvPJRH4Z3O5pL
         D+Yg==
X-Forwarded-Encrypted: i=1; AL+hErHe/FmxIVAd4BHsdlbP0JFyMSx12Tl2k1Ly/0lIzeBH0CHCs1Yo+6lzxICOHS1JTRnaiZsmW92GcvwOBbs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9es9UXcaF/CByUmf/G3VegTxNHUNhav+4zySfXc4s5Px+UQ8Bv
	UeBFyNunZSH0w0JJHxwjhXIpa6LkmXLzfpXHWQWotSoX0zcNyS+MfAZNMewgBfZ3wB1sjwoi/vt
	nBB7IQX3+02MnDvkCQa54+UnvJ6oP7hCW+Xs0jbnA7GizOT2PLz2Krr7nKJg=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1518:b0:71b:ad61:fa56 with SMTP id
 006d021491bc7-71bf22d3401mr4337235eaf.78.1796469785472; Sat, 05 Dec 2026
 03:23:05 -0800 (PST)
Date: Sat, 05 Dec 2026 03:23:05 -0800
In-Reply-To: <CAJR9_XTrzT+2s-jZaBBqh--WUY4mU6xVc8BdBiWgxkdATERGqw@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b13f419.7375a9b9.1d867b.10fc.GAE@google.com>
Subject: Re: [syzbot] [input?] KASAN: slab-use-after-free Read in atkbd_set_repeat_rate
From: syzbot <syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com>
To: ammarnegm2023@gmail.com
Cc: ammarnegm2023@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

> 28a23309c8e4
