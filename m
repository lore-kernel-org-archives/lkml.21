Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133397;
	b=mmFsmriW1sjicQ6eZrxFmzM3UIz3WFwaobyipFRQPR3w8nikN9FP8OM5PK8qP85Ti+K9
	 WWQzO4VH0euBBYLDsCjL+4QMVoPd9Z60a58vqXDIS2sXrWZiMOrFkBTInkmHW8mQUOYe2
	 kjJwIP/WVhYGx9P/d/pS5Ip0gBHGYthhEyt4uOtCfKgNUkWQ6JGerOfB8T7Vnv2SuNguB
	 JSmevmWPhl0jNg3qBb/FNM/1TPw4klt3yy76T1howTYqBCfWvxlyao/+oOlE+7KDYB7h1
	 f5dT5y32gD4tp/yC2u9SfqMPgrE6bHYdwPijjMAjDPM4/4DRxBX78o59DzsUOjCtdSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133397;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Wta8ne8VjTqsTzBIukFqjxTNHfAH71JF+k4iUTbzydk=;
	b=cwfnHpKInD5S0SGUAuWsR7vKa2ORj4SG2C4S2Rpgz7EJkFcsFwEDplTFi0IT+pT+vGn8
	 r7E+95WLcyLbikjWN5g6OPfhJO3BIHxSXrz8LLXYZ196AIrPwIbsljCNwN73/LmuX7k/8
	 3e+6GMCnmpi/V67Ero1qzi9R2bh3BcPjcLaIListWBLP+f4WQxb9DlXNwi2UxgX+LDfM+
	 5QvSEh8V76dgfykIAVvpI9E+vkMdm65w9vFJ3rkIeuKmHKhZZ+29CjnhbDeSs8SBwwUW7
	 UmVXLGPQ312KInyxd07Pz6kfcy7AEbxrpLw9V7zYXOnJZTDSvOKGE0gSQFyEgKoovYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7F5606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C7F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4cc89e86e9eso14137910b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:56:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133396; x=1796738196;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Wta8ne8VjTqsTzBIukFqjxTNHfAH71JF+k4iUTbzydk=;
        b=xatvXhLHXaiSdnxYEltwVUz3GCAFSWnvSdf39cjGDQZkPeNA98t3oetlHn+o6U+x1F
         7BiruGh6p7m1wRxay5Q+LHQMeiSP5eTEJJRImcaSj4jAvhcvEgdc6QMEirQtfyjxnCX1
         A704VjGU6/HDfntZXn4wh5McBGg59UzAdKonrrxZZf+3PYNEP2HdVWJ98uQx0py1VDcO
         D1Hh/DUcVufk6x1PDUSHeyJYpKmAR6ggVhoqmDGHaAgg4sY5kw93ZU2KtZpYVPO47XHP
         gKHgr+M0A2/imShrNC88ziFLYOfhDm+EVr604SdkcESMi3ie8DaQPzlREvDgzwxNxp8a
         ptXQ==
X-Forwarded-Encrypted: i=1; AL+hErFqWnTk0xMtqEwxdlOPFpBk4XEMTbF02/SpkmK7LPrJnn1APAAiiPEw6K5DkjFxMG3WmTpV+HUI3bAwklY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HcOFh1gnHDQgKIELW9Vq3ks50E98SdT4MJlx9vV21HIwgODz8
	hg/nT4I1kgtK4D+0s8/zzj7MFArirROIwL035oi04u8HxZLuYTrxOhxA/VkVxgGkP3bg7OKunEk
	OKBUJo3BzxhHkoElnQfcZIsns/MQqqmy4fjKFRJ1roZ0Vae2NBWA+bH52cFM=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:508f:b0:576:1161:cfeb with SMTP id
 5614622812f47-57a0d4ed405mr40431268b6e.66.1796133396283; Tue, 01 Dec 2026
 05:56:36 -0800 (PST)
Date: Tue, 01 Dec 2026 05:56:36 -0800
In-Reply-To: <20261201135545.89478-1-muralikrishna2444b@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0ed214.449a30c8.3a672f.00ea.GAE@google.com>
Subject: Re: [syzbot] [net?] [wireless?] INFO: task hung in reg_process_self_managed_hints
From: syzbot <syzbot+1f16507d9ec05f64210a@syzkaller.appspotmail.com>
To: muralikrishna2444b@gmail.com
Cc: muralikrishna2444b@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> No patch attached: this is a baseline run to establish whether the
> reproducer still triggers the hang on the branch the issue was detected
> on, before I ask for a candidate fix to be tested against it.
>
> I could not reproduce this locally -- the C reproducer ran for 25
> minutes in a loop under KASAN and lockdep on x86_64 without the hang
> firing -- so without a baseline a clean result from a later patch test
> would not tell me anything.
