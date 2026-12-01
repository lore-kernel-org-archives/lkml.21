Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160870;
	b=3axlpzPHHtaHnHF0xSgiOapPQrI1RBw3X+lch7HASlsTBD5FOzTkhPQ7jDMLSNZbEC0T
	 HwQ7VMsMIJj80X+irEdBnUa1AQP8wFqYzXwgJK0DGeoDXIqfWOuu5OHznQLT+v/EhPuRA
	 4xis7MJCsUyHFzypiAUvutlpDSop5eMGxP49Lp1jXb1CqpQCKPCHD4p/74+lS9S/dnUny
	 uN0jUEQyubLYAMxH76Wtgl7He/pq9MNip86Xy6xJYdqbjFoiWba14FeJI2796IZcgKz7q
	 icnj1W9D6ISO44soBp/WLsOliYBVhwPgvj3Vx181tCiLDtXM8dH5pFi0+10nK1UD/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vv8Jb8FNN1vY7UDr8OKDK2Pszq9WbuPJ+zhBjXrSVRM=;
	b=h+2ygRJTGom4j01i2VsEjesOE7Igy09KFVBmFSa3SitZx13DMZKDz5SN2DkGE4Pt7X92
	 9KZ28xtFn/8HPCS9lj/WaAvvlJfcig5m5Xl0ly82BSvp2nzKYpjW8m69AmT0AMUQFEvX7
	 WRs2vPUZ26eUGIX0AF87lpcreZ7FQswwsTIsim8wz+oOoMA9AEKrEikgvI14LxxAtllSz
	 qyLahgcl7s3RqM1bBIGBkBRMQGHlXFawj9mjhl3GFoO7qqdNPhy6tB2VMXC2Z6x+ZOHEd
	 WRwKjNtXdoOxpCnuWhAjgvF+bS+DE0FDtKaG1pZqlt+41wz04LBRLm2ZB3jS4QI0GOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xe8qmkeJ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629EB606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629EB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xe8qmkeJ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so7839168f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160869; x=1796765669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vv8Jb8FNN1vY7UDr8OKDK2Pszq9WbuPJ+zhBjXrSVRM=;
        b=xe8qmkeJeY5Jh0IzPUwaDxFzGwzsd5hLoi7uMz3er9yoqPvlf67I3xq8wi0xZ10tiQ
         x+FJS9nWmzHijOrEH+WF8Jk5rZoT7C+I5FB2m54Ie+LHh1zIhuRMDkv/j3qipyvqBYHk
         x13G7y5E/Jai0c4lrz1sQnzzmDYYAJyvZvQT1y091ZwoHXTstPUwoVDf9TUDJvkEiUAH
         BJLzgCifG8WsTvQOx5B31kLhHDUwJnz1mXoYU6ZrnlwC4F1Fe39uLUQWTb62VQbSD+kC
         hy1JTZ4y/d9Y16LxsCpqqjeZuZ16OCP6EevR+f/3adsdiwgQrNyGdP93Q4V/zOzmP/tk
         zyUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160869; x=1796765669;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vv8Jb8FNN1vY7UDr8OKDK2Pszq9WbuPJ+zhBjXrSVRM=;
        b=Z7Nb0W+7crqEIFkTCfM9aHRyZPAdyl3gin6g9WDvmm4nO2vFxOO7typKfHpEIVZ7y4
         OFBcbeBiBgSapwsN7FsYT1v9fpoVNsTU3YKsDV205Uf1H1AFj4lLILY/YzVLkDosBzB1
         Amn3MybHH/d1k7NeP5v30Dpb5bQEx6tJNyJsCJpToU97DworxTW/htZpVv3m0fU4OZPp
         33jWtN3J8MEOzrvYNNu0rXYxSYP/0HYGgkpbdcn4My9II72hkN2ZQZHjUez2V/t6Ncs4
         IDZmjKh0/TvOwfjcOi2OeH96fAxIBTaU15aCs3B2IhQlwcPoJ3JiUxLv1xIt31aLnyUA
         Z3aw==
X-Forwarded-Encrypted: i=1; AL+hErFJjyoCT4kf7cTrzfDM3dtmlOzz9V5tMB6AdnaVg/BvLbow7kofIbszlXjEk1cI0DkV/NvFtwt6bsLocC0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8F9iEOFMVjucsHQt+PIAzxBVkuIwp5p9z8Os6PzSRxSPNwbUyQ
	fc+t6U0hgZIi8wKajvmWXzg6mFA1PsWC0cK+BoygfyBwbgvfvDkHIwNW
X-Gm-Gg: AZFdTZd1yp4yA4MoT1+gongvEX5PUL3U+d1Vd+OrrxG6Lyjfgt6Bx3zGdkbCcJr9TSy
	yy+iHVGs0PTFKIaHCvdYcHFC1sL0dkPo7xXfL84ILEVmu9xJ4j67LtXrBwa3n0RHczscEGQEdWs
	Zhz3EuFqUpJ09IyhjbNRk+riT5EQXHWgEwgQj1nhTSdTVgxIPV0GJeVjE35XI59eqNstNAj6CdX
	5TxokRHSmV8/Tg2xlUS73VM8t82Ho6c3ERY+mTPfaH7MJcntOjCHElJKGpNNG+BeHhN7N51haV9
	H3oXD8QlZaeAOaSmbs6BET6AVsrcMmRwL/Z786g1tMZS855g8Br9vQEmUSeVojqDIASGiU3xrg3
	FrO5vqoHdiZEXjqaD0rk9xdMBMtVtmbxY+v8dvVEQ6vVZCaEp4p8/as27Mha/Suks9z3WEooXX+
	9g5lTHtbjRo2XG0C/jQE98awP8oSijg/msI42aLGIGZ7VSX1fpmZkXxR3YPSHr/ekKujSWELWYa
	OUMRnSoU5jbmyxLtoVkNzYjB/Ezi8GcOGXE8hHttNc/zqBTO+xlvO1vhQvqqObw2Z4kf3hsACXA
	CzatNEh0C1/B/Q11Grpkxvw5l/8oQuT8J4we
X-Received: by 2002:adf:e013:0:10b0:4a6:c3f:9d22 with SMTP id ffacd0b85a97d-4abb32a41fdmr52117525f8f.39.1796160868728;
        Tue, 01 Dec 2026 13:34:28 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:9511:142f:efae:66ff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm75099624f8f.58.2026.12.01.13.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:34:27 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+5a8667f002726fc59f88@syzkaller.appspotmail.com
Cc: coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@google.com,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [netfilter?] kernel BUG in nf_ip6_checksum
Date: Tue,  1 Dec 2026 22:32:43 +0100
Message-ID: <20261201213251.1072561-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6ab80da4.e548f532.1ca396.0032.GAE@google.com>
References: <6ab80da4.e548f532.1ca396.0032.GAE@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#syz fix: ipv6: do not let ipv6_find_hdr() return an offset past the packet end

The bad thoff passed to nf_ip6_checksum() comes from ipv6_find_hdr(),
which commit ee319bd3a0e9 fixed in v7.3-rc5 (as Pablo noted in the
synproxy patch thread). syzbot has not seen this crash since then.

I checked it with the C reproducer on v7.4-rc5 (CONFIG_DEBUG_NET=y):

- with ee319bd3a0e9 reverted, synproxy_tg6() is reached with thoff=1400
  for a 60-byte skb and skb_checksum() warns at net/core/skbuff.c:3627
  (the former BUG_ON became DEBUG_NET_WARN_ON_ONCE in 20ddd0fd2fcd),
  call trace nf_ip6_checksum <- synproxy_tg6 <- ip6t_do_table;
- with ee319bd3a0e9 applied, 3 of 3 runs are clean.

The synproxy hardening patch ("netfilter: synproxy: check TCP header
before verifying checksum") is unaffected by this; Pablo already
suggested it for nf-next.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn
