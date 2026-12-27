Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798353149;
	b=zp3hGW9xuU7q5s1Z1bRW9Mb9Zphz7orBIt2GvjuTbFJ5BgJv1hNrrYpnZmCHZaVdX4Bo
	 H+pJQStQ4jTSa/jjxJ2HVdHFowDVmWH/bO0b7N/lbs7LVt/Y6kwWyjapMSNKZ1I94CWWb
	 O555SxAp7OxlxYtmAmxGEcXZZmLY1K1as2pVOJt6UGFobrPoM3TYSMdKja5sehLJUWlQY
	 yEpuT8rVF5WM8CjrqweMV6czrFxNsYFQgN78DP/GN7wGt4apc2rLt/jExAYagw2qQwU3R
	 vnRpLFWB8RYELwUpxXobrG8UUDhbkc4MvVaV/F5iW2G23ekwRW+N5Dv9vIiKS9Gme9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798353149;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=3vrR40/u7N7GxyUSd9+ntRfv+5YAOMmcdX/Yu4BNYjs=;
	b=O0bY/urQwQdyRoGa8KHSSUh9bLywue4ff6jS8P55Y7B3PLxp3LYj+EZhdha+agaMEdO7
	 0Vct8xOJjlkBfBOSeDNIp4Yw5BvS6dnEDwQ3kejNp8a6OLqTaImlBFjIImCxd8WkLdUj/
	 DbHkqH0wBycud8grJfaT03jv+77JBFpxNoO+AUSjZiso+0frqt7cOBEmXTR6IxGrB6NXu
	 0DJxfuYXzBLBnrpdiOsrkcJkkez708D8QN9oY3yFYmu0s1pRxtSJkXDHVE0NkDzqJHKfN
	 NH6NuAcJ+NBcczObcCWkQRrj51Wg2A2bm+FOhIYNlLA3EQQxym2v4WsqrpJl9P8U+KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB85606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4db3db8687fso4950077b6e.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:32:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798353148; x=1798957948;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3vrR40/u7N7GxyUSd9+ntRfv+5YAOMmcdX/Yu4BNYjs=;
        b=RAeeT3fYj8p4CCA8vMB5evR4CfOA8/aC+qyJsQCWelun+yWAI03DoG/LZp+hxftVNc
         Q63C7Zv8vslO8JOXJgQNZkMYOYYF8VQWkFkuR+R/jOeOR3nMdDNALxh+ePdKZ/ReXjL3
         X9ioBBBwZrGnISmI8WQgOLvAIqraNprNVwhj8fIMa677ugp2L7KtU49IYCsF81O6rJMy
         na6jMeu4bNk/1SQdJDenynMtTGJ2OvvR6E9Ys2bUPiXu+FV7EbnKgSEOZGtMI6ottWwa
         fzlvkmZ0J2m1QBblJoymQxlH7eZbwsvB0MXGMVigA+SLIPG7zZrcX6xBIGGm/EcmHQan
         6GRw==
X-Forwarded-Encrypted: i=1; AL+hErFahexhOC+ixmJFE08dP+z1qVNhltuDabLbSy+7PkiS59X4puRhCVciYF8dCLGcZWYNSNM7HnIOPJ3QjUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzV1D7lZxA15x/930m4B6zyODjoDB7PdgQdDORT7ZIgpDWMTxU
	QqYZJFlGjSV3H56KoVFyUjUfeCLFCfQFbBIvCkyMI78I11Da3rYl21p9CVXKvguUFGdOCHUs+UG
	U37etHSSOhfrrg1O8oDtA/y6nN9nkFeNht8mJcfkHAIOieRZhOdGFQtLKt/k=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:150f:b0:572:86f8:9e73 with SMTP id
 5614622812f47-589a04966bemr13449432b6e.3.1798353148151; Sat, 26 Dec 2026
 22:32:28 -0800 (PST)
Date: Sat, 26 Dec 2026 22:32:28 -0800
In-Reply-To: <CAP9-VDhQBwDGOaW1j6hpdqFHLSm7dwfrWs4JctMncUW59rvebA@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b30b0fc.00b9346b.be1cf.0751.GAE@google.com>
Subject: Re: [syzbot] [media?] KMSAN: uninit-value in dvb_register_frontend
From: syzbot <syzbot+de61d8634de82280b12d@syzkaller.appspotmail.com>
To: industriessnic@gmail.com
Cc: industriessnic@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

