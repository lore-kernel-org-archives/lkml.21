Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143043;
	b=5c9q6zLdH7hsYo7y7pzopNC24YpBwdk54W3v6tv1xj0WZs1+Z+z+6jDejXM428VpMkn0
	 nDvuNz8tgS2dw8R4OVRPSiLGOER4K0EmATCnRXMaRgoZjSA6dj2AKLbgvAc0qominagi9
	 nCyHIcJnBebGnwBsvy2i6si5kp1eMvyzg0B8toluB83gyz2eys11KjFg6bxs08mWdv7GY
	 iOdAMF73k6EhyDu/ZtO2TdyR1wRWiOQTNNDWNtsf2Ok1XNw+ne8f6w1y2brTYw5cgWh24
	 IcjU5vnewyLJwwVT1jQ9VLHOAa20zRMnGdb3EII2xqa5VfpDOhGT28PL3xU93vrwuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143043;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=wyVc70ZOVRj8w+k5DgP4Z7g6wqZz6Z9Q3N7KZV4tkbKYHoGSRwglUynAdj6U3yTbSEc/
	 Q0c4PzO2vD2t4WP0HUI9jNbBIZwmkboFMUq3eFtXdg6n8hBnGvNvVyQWuJr4Eq9oPBI5P
	 a5R/M1beUSWcyyEUrdNKyw79OZM9Dy+8Lmcn/9ha3bUDBF0a/eXWk15l9G+aM8wg6Tbfs
	 jrPtR0p8gMWZjrTU/qyyqSfQUrLfNNdIU7YSj2mBd5Uu+aqbVxkpLrm5VWRAbOwqY/xaO
	 VlB1BiALFACmfE8U6DqSm61B24jWT797EsGdxZr0Fi/luQaB12B72Cb+OVrzboCy+Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3191E606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3191E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c7f887ac6bso19975459b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:37:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143042; x=1796747842;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=26wPmg2LHq9e8LPFRoo6QMSGhfivPFgoIBgZKEGDKKg3HP4dt5S34jWmaSSxs9LbyP
         0kKcRjSiejfjMcDxiivmlbpyg/mrGSv3hOr4dgst61JbVwyA0xBW80RcfZzmfHhKwnT+
         ynD9kr9Lguy+kFC/VhIRxWbdDuaCic92C5D0oM6RLNOYAWwddh9yxJFD1BJwyoWHx17X
         8nVegHoYaPkBpe2z6IM3on3fq9XGDr/S+4tEPvXFRD28jbjUgsfzGN9ECpGQJK6CTrs3
         lxHakUbKOCG76Dhw4DucPVoTi10e6pVEVGzBKWQUTAfhvvRRbVcvNRIISPs2gKa45clF
         1ZTw==
X-Forwarded-Encrypted: i=1; AL+hErE4a21dKKu9okY3ARaSdCUM4qLJ0ize4B+7naxyUOeOgUMrx7XGmi5fT45Omx/kxcmAaCOKDqi47BeSLWI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9igTyHjUVzz1ZvYRfh1mNa5W8ZmJMznkxC5uqcKrpgp4NJP9aS
	0Zs/m6fkoavT4OeHpRbSf9Nga8hi8mtPgHGqBzijhEUCMwr2mkTDBYY+8p/nNpEKyDsmmvYV78q
	wVs8TElZo6QjXJUEp9zPM4iGNCy+3K2LO4GIMC2g7COUQS/ksdf0V1jDzEzs=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1645:b0:503:8f9d:f11a with SMTP id
 5614622812f47-57a0a10c7a2mr37916557b6e.29.1796143042277; Tue, 01 Dec 2026
 08:37:22 -0800 (PST)
Date: Tue, 01 Dec 2026 08:37:22 -0800
In-Reply-To: <6ac523cd.353c8d8e.177895.0007.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0ef7c2.8744ccba.1c9cf9.0001.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in vcan_tx / vcan_tx
From: syzbot <syzbot+937a3a1fbfbc99d6fcaf@syzkaller.appspotmail.com>
To: kuba@kernel.org, linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mailhol@kernel.org, mkl@pengutronix.de, netdev-bot@kernel.org, 
	socketcan@hartkopp.net, syzkaller-upstream-moderation@googlegroups.com, 
	yogeshgaur.83@gmail.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
