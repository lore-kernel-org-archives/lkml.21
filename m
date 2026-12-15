Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340953;
	b=ZJujzajGQSGKIMLE/n11UWQXkT2WcG6oMmhRR1m+VpCtxhrclkZbaw6TCyDhQ3+wI7XH
	 xlCXPCIDkHxUUWT7DScuF2PDLbu2zcdY3NLE5Lhx9BI/OpxCVzQPyiiTh0IBdbUlra4CE
	 tmo5Xa9zW3tSGgAgbB6xeqLMG1zfpnykO/kZTUOsFqzlx9RZu5gf8TzF7PHrBZbVRXere
	 CurWkrGnb5kjFzsFNRI3BE1gYgfzsOjK1HXZBABsfExe54AIV2AfbXcEiECjZmiGkrKOE
	 0axGDcoAIGUv/5JPvtRKOeZVVEUGw0B6DriIOlI3a3gTNmZiF+QJVRr9c/c/kJ/KoLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+QpD+WEKEXn4+CkMJw8IqFkkE4kVOpx7TytwCJU7L+0=;
	b=Z7T0kT3LHY0aCUHmy4AcWr7qjaGmBUtAJ2ieKByepFWd7ULCip8cKBFQ5qCBFht2BfM+
	 niYB6disFpHcsR6fH2CzByWzS5dn0HCyo4RR0fw7f/cH5V3sPxcX8LY0G1X08DQQkiOhZ
	 OmQEiDHHzu/9+VIqv6jZhhqCzY9TjTkIJFUBoKZ4l7GUFRWfXCJNWKT6KfHleNQRUONMk
	 iESkzu4YgLQlohTNbv6cjz/7kDcMVFA6sRxpwZF2Xsp2hmSLGCTxKQl5caniv/KaKtsQI
	 SK/Ic3tcB1kesIl4OJ4JNG1HzUWTq3vBHUHFmBK2rP0oqmc7Bk0vgAeAD0Z5QkWuIPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gA9ID73u;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607CD606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gA9ID73u
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so164994eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797340952; x=1797945752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QpD+WEKEXn4+CkMJw8IqFkkE4kVOpx7TytwCJU7L+0=;
        b=gA9ID73uP0Qgw9PLXsLNb8RHcBxmQfssFWU5c8Ftm8/QlAYAkP6SpTWD4U9yitJnOw
         53Ts0EwyY8ADakDYDCp0wx7jrWV2jIDQCUAEuap96uGPUiNAx0FHJ/Tv0HUEYKhMGgtp
         5r+9BJiZGpw/oL0QiaZZFdAhB/EujkBo00Efm6JsOKkHMY3xBnNrxaw7VCA1fhkmWr8M
         eheb1RjqoqMC7Nf3J6EBGXBvDhQ5vNpSiW41JIZYP6wAHZhCr0P08RkYuJVnjjkDEMd/
         2Ed+CEhrOC6nzdXJ0TKqK06wl8X1nWylzqbkBehJjdYr8lwvu6SQaNlBkHy3wU/e1Ac8
         gJLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340952; x=1797945752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QpD+WEKEXn4+CkMJw8IqFkkE4kVOpx7TytwCJU7L+0=;
        b=J/GJ/2v2NpeTxK/mpzqG4nJh7VHCiJIiq1WpiKGXA6IPI0g1qORAoKHQ+LAd3EsjmY
         8RyCPsexnFzjzoBeU/ft1x9zByufSoy7JJuuVuVDJ85h+BxrltR0CZqJSI3jdb+ufjVd
         rLOFt0r2I2S+0H8BuhJiwrHy1gumcr0gQCogKa+G0IvEUq8cbnZx9wMejNdnT297svji
         3y8ugW/ePgyz19a0h+6xtx3YkyJjuV9SICPbe/3Tkou1oTyx5aE4TKJE9Cknu4QxJOjy
         PJWZ+fqd8rgDr1I0db0QOPiXgt7MWwaiB4ThaTUDRPieBvG74gcR3xPlVTINn72y6kc6
         QIhA==
X-Forwarded-Encrypted: i=1; AL+hErHUqyKqqZrBM9PNXHQ9LQTf3tRHa6+IGBy//bhOFSEvyloE366Pl/I3kdDF39O0gFIeKEoKzdG5HlsQy5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa18SLwOPmnrax/2ODjyHHSAc7jZ6tTQSWeLWiMTJit/0syPl9
	MzWTBa6YqrJu498UPpoHKQ6mhXFgbzWnbU90TPQhrn3NNXemf4Hl76Pz
X-Gm-Gg: AZFdTZc57x/8ckSyxslJ/IDHVmy9nYal+jOw4E3RfxoTWWDFtjYhZsPKXwhLn+XtJ5K
	X2RSyZK8F3P4Moz5rLLAs8YLq7/3X2tHhfa3scQzXAsgLcBi8CrRCSUwkZHFz4I3XE8Zwn3xPoP
	t+TeS7wPmMjo0FrSmYZ2J/64k4jd/jut3XFsmvFTMdWgIjcdBofMPBnz4Bthk0t7xP0b7Ru13n0
	vhtxq2vNsoin2PE/7vVDZy9ovW3pKbNrSzz6O8DtlPpVlThRcjGk6l74z4cbm/hpaS7C9dIl/x6
	Fbhk1cukqqYlKw0GVZPfj7Ifu8d7qJOR8TpDhF1M/JxoO3mdBpU16O7ODZmoud05UJCYpbPj3EI
	r+N2KvN8yBWj5dXtkyl/QeCtabOA2PHVgxtD0meVZekT+GAcMTCBF3MdJiamGo/jq+AfVqaDruX
	4zVpRxsDGH4JO0vEevNU88G5tZrkH1gX5rs4vpLfUT3b4U7C5u+wP2GktQqVb/OjFKqbwYl+dvL
	PLa3RCvKKyErKGdzstzEeCpbu6A43lMh/RA0QGNMm95tEu3S6+5Q8j5wKJKMuhDjx/vPdWSjWgK
	u5+Yl4hbQ+aDvrs4BBg7pAVx88puQ0qr3csmHJutD0OS+r3hus2V5GTs6IobM9jtsXd5C4FTeeD
	W1Q==
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr12437213eec.5.1797340952229;
        Tue, 15 Dec 2026 05:22:32 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm5036485eec.27.2026.12.15.05.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:22:31 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Osama Abdelkader <osama.abdelkader@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+0479f67e520e4910d370@syzkaller.appspotmail.com,
	syzbot+2430ce6b487fe0119d03@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] tty: n_tty: hold termios_rwsem in n_tty_lookahead_flow_ctrl()
Date: Tue, 15 Dec 2026 13:22:21 +0000
Message-ID: <20261215132221.3380181-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121421-replica-jailhouse-258e@gregkh>
References: <20261202180854.4154340-1-zhangjiayi1014@gmail.com> <2026121421-replica-jailhouse-258e@gregkh>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 05:54:38PM +0100, Greg Kroah-Hartman wrote:
> Please delete the changelog, as it is unreadable, and write it from
> scratch in your own words.

Sorry about that. As I said on Dec 5, this patch is textually the same as the
one Osama Abdelkader sent in February:

https://lore.kernel.org/all/20260211210838.45127-1-osama.abdelkader@gmail.com/

I only added testing, for the two syzbot reports in the Closes: tags.

1. The first report (the lookahead reads the termios while TCSETS
   changes it) has a reproducer:
   https://syzkaller.appspot.com/bug?extid=0479f67e520e4910d370
   Without the patch, the reproducer triggered the report in 5 of 5
   runs. With the patch, it did not trigger it in any of 5 runs.

2. The second report (the lookahead updates lookahead_count while a
   flush resets it) is the race Osama fixed:
   https://syzkaller.appspot.com/bug?extid=2430ce6b487fe0119d03
   It has no reproducer, so I wrote one: a small program that writes
   to a pty and flushes its input at the same time, with a test-only
   delay in the lookahead to make the race easier to hit. Without the
   patch, it triggered the same KCSAN report, and the flush's reset
   was lost 132 times in 10 minutes. With the patch, neither happened.

With lockdep on, the patched kernel also ran the syzbot reproducer on
5 test machines for 9 minutes each without any warning.

If you want this fix, you can take Osama's patch, or I can send a v2
with a new changelog that credits him.

thanks,
Jiayi
