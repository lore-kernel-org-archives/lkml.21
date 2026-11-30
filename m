Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028081;
	b=s4eHfiuJwOHB/a+vWgAfIQQ1HMJIwEVpIsGI97wsWL0idqxXprAQMKI3fTrSqG3queYC
	 tj8HvcrCdM2Ypfm36veZIUAUHJMFR2xbu1Wf8NZqjMYFEH8Wij1I+l6zBMb8zhb1x2xRG
	 RmnR7Q1dlMsAEij5fGCZsoWFsWl9BgZmaYpi5Fcy6ERT+lpgTcR57wnOtZxys15NKLqMS
	 6v/F4EA43JUxbfnXV7UGdPsl+RgmsmWlS+jwCmZb+wCxZddlP/DLi65hMxODLyh2nTKm1
	 gTT3yf3W7J+cukqLEnkPBfdLffRkh4nAzkAerK1Gh/ZdnTaSxNr0bz+lBhWX7Zqju6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028081;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=R2xF6MaNOfLVAxSy2rr+fNbhaY5xPPB1PVmSl0iY5oM=;
	b=uVbJRCloNDArWj51Wc54J3nfd3sU58UyOI3ilotTAHOgAbkzwIhXY87XhuIzFy8aA7d2
	 fOEdsAchtuY3KXQYlbNcjHk3+j6DwJjvTczk/+ipceQcgfvsSBUbaNJWVDUguzarh73g1
	 dozEJSCP2z9lvDM/uyUvM19Ov1rWAMsno81KevWuQk55025xVxEiH9JuiqdTkGlJ/dfVz
	 PnZW4eDOovyLFITvagvTzyW3goBz5Zm74pEWEMU9lWHQSp71JLoqjiKrTwSuOpdnK6gTZ
	 FM3aNC3ov70bVWLdWiqj3VK+H764/CIYVZzOHGKlB3mI86BPREqwkR4Wy8u5cIX5B7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AD4606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79AD4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4a7de733fa9so10246172b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:41:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028080; x=1796632880;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R2xF6MaNOfLVAxSy2rr+fNbhaY5xPPB1PVmSl0iY5oM=;
        b=AspYSSiGXrMseL6knkCZjc/jeyRo2WSe+zmbm6HhUlnu7XlOwsudmJLU9y39WVRy6H
         02T9PHgdXiv0pe+TlK+1N37NwPpArHrXO7KL5+pen9bMJGc/Lteut9WK/xp9Dek7TG/q
         LEr/KW7FTq6zy2AnAeg0FPB1tAeT5YsgilRIowJL1IJoVDKVWr0+kBlgsMqW9qt4F1v3
         Bvm90EDmlgBVfK/XeCdY4Y8c/bIZTX5NKZQFGEx1rLBabtbs6Oc4mKXZSGgRmx0ZyRaH
         ufEaeqtERL2qaLpN4EwSN/CniepjwvrruxjY2znUO4se+qfVIrL1+FbX2Xd3Ae6pskFa
         LsYw==
X-Forwarded-Encrypted: i=1; AL+hErFoXN2HK8AFlzDgtP3sMtFKZMbuROxnt+2HNusLB/b+TnQvfi7UCAO1pQppCio136DgK+9AO+HXAMJjCEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NWxNYv2EJY4uDKIv1KelimoVJH/Hu4AUnYboqAjx0CnnR3Zd8
	w672JJwV2NGmaABdIGtT4lmlAeTZnlqaA+iy6PgfHtMvX8+QpxHzfjmau5Gf1shbXeKZ+2LUs3y
	30vqh5HBgpxG27CL3z0wRnbx+grsenS8jK1B/SOeZCp20ZvgkZwbcoPLH9xw=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fcc:b0:4f7:d324:bc3a with SMTP id
 5614622812f47-57a0a9343d5mr38744992b6e.18.1796028080514; Mon, 30 Nov 2026
 00:41:20 -0800 (PST)
Date: Mon, 30 Nov 2026 00:41:20 -0800
In-Reply-To: <CAFWAxQ8_B0icHB9Y65b36x7qji+1x9-75BYEirHjW-uriQNM2w@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0d36b0.449a30c8.3a672f.00e0.GAE@google.com>
Subject: Re: [syzbot] [rds?] memory leak in rds_sendmsg
From: syzbot <syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com>
To: m9.akhlaghpoor@gmail.com
Cc: m9.akhlaghpoor@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://github.com/torvalds/linux.git

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

> 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
