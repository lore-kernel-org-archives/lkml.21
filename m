Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869044;
	b=39mnx3vq4m9Y3BwWG8F7QPVZUEp0LgHahH2jh1ffA0KTDAS4OVf1SpY9j9FsqH5R7OJz
	 o9fSCHaBXmwA1LHP5V9+svHn86bgOS5agFs/zCyDscJCYwJvlyt65SeSPL6/JSA4hzSOb
	 d+e/6wysS5tOllxHrxtTBJbjXNsGGyrLfBk42Pfwu9EpXF8w8bHooTbGtZ5fXUHXFXYO2
	 eD3yl16bhjcifl45XqxZEhwNIqImBANMgic0FE6awmQubnsqqyLXe1W5e+18kCTfsgJSZ
	 5/vtpVVUPNqiktGWvpYrYkxaLzg5/2LwrOvNzp/VzzW7WyDGi2RSc/BlU5x0fOoPmjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869044;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Yk/3snzscfu7Vm9ifwH3CUsIk8OR4zOpQFjkwqXlhNw=;
	b=YFDN3PzM+LUrayRAd10XSYPA4b4HrqRsFoUejojh3ye6mfbvFZ/scX1APAXdgbeFax4w
	 0dZcxlgC7VEifj2mg+T8m1qVHz0KHag3wml4l3H31wYTqPmSRTvcNWzINVuQIBV1zX0e1
	 Jd3L0MVaAL8Qy1dd70Dr+egHkM9s183LsU0t6/n762pbhXfhPD9gMwMWYZlPvYABDLcj/
	 7agCJuw8wHc1Q+8l+Hjimum8QD5Jv2aEUVPELQN5hMKJ2WMUZS9H6S7JwshWZ1yDe6OqF
	 1Izm1g1wtIzIVgktAhxCtEKtDoVFLjQKoDiMWM8LH7LzF44pP4XqpPEUSmZxqm5Dmtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6498606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6498606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-448d51840c4so4079668fac.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:04:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869042; x=1798473842;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Yk/3snzscfu7Vm9ifwH3CUsIk8OR4zOpQFjkwqXlhNw=;
        b=baQkvchTriVemDuft01yDHX11+i/IclwNBRgP1YY7C4rdIFfS9gSys4QC34P902B54
         Jdg0vQptdf8ZxjyuSGVelkjFeb5NHfIkw35oP+crugJ1S/qMYkCDD6Y53vbpsdwl6ugk
         vKU6kCzKIEL2St6M4HF0PFXdE+Iq/NaPW4qbPjsklEIgYPfV1cSxVQQrxS90AIyaYL6i
         4KVwifEwmKjNZrPi5s0SL7fNmV6sCkqVUwkq1AbYdInP0XIjf3imq80ykZSo8Wr2b22q
         5tpOlfDEzEMmN9ChftKqMuT0O1fK3v0pafdTm7w9d6EkkuOKxgoJMwW7nP7txitYZqGB
         67dg==
X-Forwarded-Encrypted: i=1; AL+hErGZ7xO6CgbVQWU08U2KG6EnO1mD6e/FFUJwpqA1GvU4Ur4DC6TYOy2zffoirnu4RUufwx49TmhYrp8ttjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoGbi2kOJNGkSf+GSFh+JIKdivh2xEUcxnHBQNKd433Yw5SC+N
	ld7WqYZ7ogksse3RuZj7WEKpubvrPkX5Le9rE5onWN4cAtx0n9lbRV9iMCm5bBJrgJQT/QHZnab
	cTy5zIDICqluP7hdJrqFjo8j1cACEig+RRe4o4pef1FztfYnYe3KU0XD/UUM=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:130d:b0:573:1dfa:f0cc with SMTP id
 5614622812f47-5856bb2e325mr6583646b6e.41.1797869042656; Mon, 21 Dec 2026
 08:04:02 -0800 (PST)
Date: Mon, 21 Dec 2026 08:04:02 -0800
In-Reply-To: <CAP8_fBc+b_XKgJGR+MJ4OBpHMwbazLj6oX1L0bp4nZENS5mUOg@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b294df2.730ae3bf.1c51ce.001a.GAE@google.com>
Subject: Re: general protection fault in dbDiscardAG (2)
From: syzbot <syzbot+29eda1328acf6cf2dbfb@syzkaller.appspotmail.com>
To: kimmins2003@gmail.com
Cc: kimmins2003@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

> master
