Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530610;
	b=JrvpxKTw12ID3F3hALYg9NKkcSIzLGxd6moF9qVCyDYQryfI4qCiy+2ZUNo+ENXO30Ih
	 bWQNHygQGgG2q/INzh5bsxQKBF+hBPUffDb4p5YLY3K63vBzN1dbBF7LzAfybSD6wJEYC
	 eEFH5HZ1nFQDVYZoC0ABTNEI4N4stNxornlOfggFBRQIcyPcre1cf2QILKHmi+0QB2Tp3
	 cGT29zLTdXz25hv3Cm9QyOF6vBuO85t+d7k4oNJKFSYe7fNg3mcsBCeVozwZ7C0qJtSsm
	 igyCaQ5Yk+UumJtjYnsAiXeKTP4uNkIsgrTP7RrWbHWq/wolKGdu5/lxNEgzpp8uu8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530610;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=T3v1RcwDhMVuiDPTTUNnnyOsEzxxzWxeeSg7mYBha80166Rq8alEG7lyPlJkaxjFmC1x
	 guV9SywgYgKcFUvZPiyN3ggBvX/eBjS1gsfaCHc0T4tjK+bGVmlig0JyZI1yS9E8oCJkx
	 ZAfq1jx6qTSSCUEsmdg/YLXDOKjLimjsZqXwCxl+KxhJHyRjMDOUAt9uIsLiIb1AUnPbq
	 qAKQ9sSaJ1ffbi51cJ6nmVNgXoojrl5Xvzc8aB6qFsJtxb26DYQtQkTgPyJ49tMqtqOw4
	 hG9D7SBKuBPoiNvFCF9HoWbB00VXWdvaIELc/TBByKbpSqd2KEuPIqEIdeoJKCTvlbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50452606A693
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50452606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57e3f40cc16so593632b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:03:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530609; x=1798135409;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=K4nnHrsjwJGwtquYADWEjiNDMJaRLIcFOe/8IzLqTjT2y+xq16T9zB0S4p41kBvXXX
         nudlyPhvvP43uUO8m60IjFreOzOpadXy32NqRbuRugI57rIvmC9Laa6zyW/wLLquQiZi
         lQmq+EUvH0XBtmUZWX7j869SMhXN3SveE+gorb/MqvAoXhmjDcYAVo1aQwHcp5uAuQDa
         2wQMsErJnFpieGLAh9b/WLT5/AHTJTZ4d31RGEv9VyH0uMPMgoFIIgmld2+I//bhGqvN
         fbQqu6iIs5TX3tjPIbC5KttGlGIPhy/clZMOm3W374/4XaxDRv/F1qqWT1OSqKgbf4Fi
         I41g==
X-Forwarded-Encrypted: i=1; AL+hErHJcNqGeJxF9/kZryd3MJDxv/5xlBW9UCRrjJFjg/EPRONIHmQtLm4NEf6xww64s39K7J97lIt6IgHgYNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGzLvRrRK84PGhbLmdem1QIy+Jz0OBHMqUnY8+X2YF7agVhMtc
	oI4fV+V5TPCwiOuGghsowPInXLkiZXvZwJceFoKouc5B0zZt+CBfzMKRgZuPp0BDVg+YDOGZxLL
	wcLS18PuWm0UqBNGChKKKSvRdWvAkDDOU/GmAh2amg3gKOP5gxpd7BtXTOBA=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a0:b0:580:3771:bd3e with SMTP id
 5614622812f47-5826e98b69cmr2059004b6e.4.1797530609339; Thu, 17 Dec 2026
 10:03:29 -0800 (PST)
Date: Thu, 17 Dec 2026 10:03:29 -0800
In-Reply-To: <6b21a498.de89c5d3.17db57.000f.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2423f1.85da8077.280ac3.000c.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in dgram_bind / dgram_sendmsg
From: syzbot <syzbot+ea5147c96f50d27d3f96@syzkaller.appspotmail.com>
To: alex.aring@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	horms@kernel.org, kaixuan.li@ntu.edu.sg, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, linux-wpan@vger.kernel.org, 
	miquel.raynal@bootlin.com, netdev@vger.kernel.org, pabeni@redhat.com, 
	stefan@datenfreihafen.org, syzkaller-bugs@googlegroups.com, 
	syzkaller-upstream-moderation@googlegroups.com, willemb@google.com, 
	zhangjiayi1014@gmail.com
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.
