Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469782;
	b=BeYtRqaxRpdKiizaZLAtuK+mPDa+xHcaab5Eaq4rmaP+WwxTMnQQlZD+PT7pDaQnDLtd
	 qgU898IMwNkWDDzLAO7+/5lzUDTqdwOvMWAxJYFLn9s4uLp2kKvsf5XeoihWdJL7T/9ix
	 Ih//tar/OqS0WlF6No/1aqrV/1Ohro9vBTEzVj5K4wpdJzVpJx6uYg9kw8DbiZNBkpVBD
	 v28t5xZD+gyYzeoNCDbPF5KwPOEFRDiETu8mEpu6BUQ07jLKXLbVnsL3dEaJ+RGlezHKG
	 9ucVAiGCgk2ym2bKgKvAt5dlxABSFArnEBufGNGxjdIIvATYhsvu+KXcoavMuuFSbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469782;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=rtIb5b6cd8rEqU8pmyfhuZWycznA3q/ZGgskh9PXPh4=;
	b=hAEDa76kbZ8TQxzOKzOBPopMx2UJQUr+sP57s8ckBoUQi3k2SAzhH23L+102eO5GE2tH
	 DbGNAR/w5fL9h+PNZoH2hhW8UsbZmh6luMqoB0heIH/eBShB9vzF4Nj/VbLPvP6fT2qIM
	 Ef+a0skm3JVXW/8Nb6S+3ns4Jvse9a5sDn/eDPTD5EcLvoWqTbKHT8oSYyBTXnIAawVKB
	 tebrP2eUCb//epRaDe/tm7MwHQ5/+rruWYxcCtNeL+/U0FaH/ucI9lR5EdKqPoRXabnZq
	 edDuXl9v8W+TyK0gg+owbsPKD+CQvPS1UdCtK2c4wOfnMpaIlBF4tH/fRQdUm08Yx7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8A9606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-702a9029845so1497768eaf.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 03:23:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469781; x=1797074581;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rtIb5b6cd8rEqU8pmyfhuZWycznA3q/ZGgskh9PXPh4=;
        b=K3qMIJvRBPprW2mAgl1Ea/9ozAfODChMXuHCihz4pdzW9fz0PnKgtWH1DxABmIqh6a
         z555/h72KJ/cU3xrFOszD51hpB9fQgM5YzWiVHV47BRPOxBsv7X5nG91IG2Ruk0xbe+m
         ewXhm3e0m01ytug00zFKNDFKGq1VJ/kMVUAE4nAUJ0KI4a4cPDwHf6e0VOQj7jbRiQv0
         Hr87cdpndJAsOflTqes5UmXQejaC41kfkwVHVnf+JPpSRoDQYntzk48dRMbFZ2nb5MHc
         PgjWWhxwzZmw/pRNbpEEmV1YoH7FQn/9UufFEITNgFjJ4ziyWx/G6Fbp9cRBeIp3QGD+
         KZQQ==
X-Forwarded-Encrypted: i=1; AL+hErFbaZ9KQyWTBy019tNdPsyOFfXX7OQU7qQO+9XBvWH58anTzMEGvxQf5u4FiNPVXFe9A/2m48HSWl+zk6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BLw9IVKsP8khLYQ865EkAKdFj52+6f34F4AvXWd7CPNGL90zS
	Pqi1SfCjvJ/O0J4sVxT8vdfPNnRPc31AvlEs01fhb81maMlTtfXg9T/QIq+kR39oc8KzeKy21s3
	OgkC9ksG2ZyoP88F4LXpBH26S3V9T4KxkfMzSRkel1uECV1wuW/CiGLgbHkw=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:809:b0:71b:3fec:38a6 with SMTP id
 006d021491bc7-71bf1acf690mr4725271eaf.12.1796469781281; Sat, 05 Dec 2026
 03:23:01 -0800 (PST)
Date: Sat, 05 Dec 2026 03:23:01 -0800
In-Reply-To: <CAJR9_XR9VNtmVPMFv0sjrp7TEe0gH4=jYvq-eono-nrXY+exwQ@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b13f415.5bcce40b.3b9993.0082.GAE@google.com>
Subject: Re: [syzbot] [usb?] KASAN: slab-use-after-free Read in atkbd_event_work
From: syzbot <syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com>
To: ammarnegm2023@gmail.com
Cc: ammarnegm2023@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

> 28a23309c8e4
