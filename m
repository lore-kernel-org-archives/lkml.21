Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738456;
	b=M+oDEfb/EFIrS5OENMbxAu5+tmantSBuCfPZpUFOWr0xze3wepb2xZoykriFlvxzfDbY
	 S3FOKSI3zWYSs4B+f1e9JQWA+/cBX1vWDCyFDGxdQWRuj/4BCdK4urXZi0vh6ss30gCa8
	 YVDXgk89mEDqSIsFMA/pfLMKffkVn76cgLi/6sfWGQ0DXy16exda2YIMzKFmNbZ4gsj0e
	 E/lrw/w2hPFhPd4NNFA9TuasZxWUt+gCamhnjgKpOon9D23YpDaaTMBLuWcpbiujvcHCk
	 ZTXR+Cl76OXwGtdpsqWO7fS0tncOvT0jzpqXPslIqODdP3oTBpxshDLJifXt+VEGltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
	b=qDggghz6L1qoUBoAle3Jw/xhNYoeKQHldrMBic1zOzNpEKXI8LCnMHsMcK5k9MDjzS1G
	 /gTFyeUMp9/2pXxl+726mE/NJL5oqvelKwOppMjphAheXEncZyvnL2bMfr/9ux04oCzh1
	 fbFZ+aKKIx0IYoSonvLlXkWpRnIw1BUZ4E5u0N7UgSQuzKFkuryYkY034iIw1PRMidlp9
	 w5LcEJXyevlu9Jg1mYZn+OuwE44cjuGbg+Zg885nc7389wt8Cm165wfEtDFRM8t/RbEn8
	 9ZTjzpLUR4QdCqrmM7gHwUXxkWICB8amRuuqg23cGrJho/CJ0fpYDWOn0/IE1st6mkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRkZNqEh;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C557A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C557A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRkZNqEh
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so2234076fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738455; x=1797343255; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
        b=uRkZNqEhVRo/pOau9zGeEBmiMTTVCD72vjQ0P6pKMa2fqs1+IEZ8NbeHwK7XX7VGUS
         GPYxbL5e380VslIOpWdeI/BLudVOtw/3Knl2HoNYDHeM9Os62ltdlj9/pUpF2I53r1Iq
         UP6iVG4phDnrI5JiYM3S+tMWFVPO5gURDwjkA0cMVzLntsG1WpHpzXCCnXbSB+ubxTvQ
         EbtCt5bWLD+VbFS5dZWVM2PdcgxuprSDGkMTFKlrBIDkq0X2ScNMQzqkIqQ7fHaCr5od
         zsBT+Un6oOz6Ih2PWQlW82FMfKkauwm89RVrp3cQnaJs3I0Cx77IoG99lxAZZr4gwHvN
         RMHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738455; x=1797343255;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
        b=ktmSmBaq4UZI4YuNCa6XxbMfQZb837/AAAafJtQpDe779nV/Miof0VpUMTBQHW+UCC
         /O3FnFfYuDkr7I3VEjm9KAru4sPKzM9zbbWL2rpaINiExG7hik0A+ONtw1a5+UVUkHYZ
         umwbHWXDbhQDVOuBXeaXpF2uLBbD8gGyNqJhTRd3LhZkEfzBmEAF8lYPluz1jP+r7cyJ
         IsTgffpBE/qpgq8nbKX2RY4ciBFVC/hNURhBxIVU1EbWYlfhUnN6vqGgeSqDE+8s5OhW
         FnuKaYsHvLSmaK77YE8nHzwR1QI2/5gVPS56shvyj4lLQ0eRUy4Yk0fmMyPVQkVQug3r
         kd1w==
X-Forwarded-Encrypted: i=1; AL+hErGJmZMkP8Qn6tWguF1+Hig19agTSRB0Kg6b5RLCl7AI6BqKC06HG7LhAYGFTjjFg1DhFXu2L2Pm7MLtJqw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rl/E3hDrtxS5JTTpPJaiQ7AsTctGVGUFpUfa8R4H0l60mvEVR
	aTLkf2IEBc9F3Kn+gcn/luPzQ4WOj6BSeIstZN6O+VF0Dozqv6OZJ/g3
X-Gm-Gg: AZFdTZed7YontHziEFqcDJ7gB+tcV9WlV45K8SYBgFAV7XkYaFRPQvbiqNHPcKM8wjo
	G2aZVu+Wk/U2Uy6psSwIRcKM8edfJqgqmTI6npP1oDgBu6KgPuOl7P531HDfKq95DXyUklMqj4J
	z3LG9AVIkzq+zWsUoGCnWNZr/omsJKWRyXWZ/yxvpeEWQcxmIRPo/REufvMrnD0RYzMSonUg246
	xVUItt9ou7K5LdsbnXV6riRuqQuR93ZtI+9LuM8/3fu3Lk2v7gCDZn3uu0f0DWlC0YP1vKvNh0G
	QIg4zakyUgXQ+jwjCPVndBe/gjoSVsNQ3enpfIhTl50gLdyY2H0AEATu7Gs0r96oIC/y4uzoI8Y
	x7VBdfuyzExiN5wOS+eHVBG/xhSFz9VxEvKjv0S2tYNb11FPa50lURAjODf+6c65LpzM2d9Rwjk
	b9a6jBvS6UgRzYKXE0XawZO3rexZTtPEdLrw9dVTWCTmifpGMNcEuYQolPlLp6wgWknLyN+Rkrb
	LFw1ULaLKhqDJQI59ylOHJ0EVcOYKZRb02WgXy7yfXWRMyY3hFuIvzh8tfTDIcrvhkNghIgATfs
	gFdePEItC1rHx3IE17clcjJIjqQ4AIqmjA==
X-Received: by 2002:a05:6808:198d:b0:55c:844:98ff with SMTP id 5614622812f47-57f207f54b0mr14375942b6e.34.1796738454321;
        Tue, 08 Dec 2026 06:00:54 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm9077427b6e.7.2026.12.08.06.00.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:00:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 09:00:50 -0500
Message-Id: <DNFEMH96QA20.K1JGIG413420@gmail.com>
Cc: <netdev@vger.kernel.org>, <davem@davemloft.net>,
 <andrew+netdev@lunn.ch>, <bjorn@kernel.org>, <borisp@nvidia.com>,
 <cratiu@nvidia.com>, <daniel.zahka@gmail.com>, <dsahern@kernel.org>,
 <dtatulea@nvidia.com>, <edumazet@kernel.org>, <idosch@nvidia.com>,
 <kuba@kernel.org>, <john.fastabend@gmail.com>, <leon@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>, <pabeni@redhat.com>,
 <raeds@nvidia.com>, <rrameshbabu@nvidia.com>, <sd@queasysnail.net>,
 <saeedm@nvidia.com>, <shuah@kernel.org>, <horms@kernel.org>,
 <tariqt@nvidia.com>, <weiwan@google.com>, <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in
 cleartext
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <patchwork-bot+netdevbpf@kernel.org>, "Todd Bert Freed"
 <toddfreed@meta.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261124010601.3995693-1-toddfreed@meta.com>
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
In-Reply-To: <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>

On Mon Dec 7, 2026 at 6:30 PM EST, patchwork-bot+netdevbpf wrote:
> Hello:
>
> This series was applied to netdev/net.git (main)
> by Willem de Bruijn <willemb@google.com>:
>
> On Mon, 23 Nov 2026 17:05:52 -0800 you wrote:
>> While working on adding support for socket-less PSP associations, I
>> noticed the case of IPv6 extension headers was not being handled
>> properly for PSP packets. It will be relevant with that series, because
>> it adds UDP support, for which the inner packet needs to be inspected
>> to set the PSP nexthdr.
>>=20

I fell behind on keeping up with later revisions of this series. How did
we end up with ip6 extension headers should be dropped at the sender for
all transport mode traffic?

The commit message says that psp_dev_encapsulate() doesn't correctly
walk the header chain, but says nothing about whether or not these
headers would make sense on the wire or with the rest of the protocol
implementation.=20

>> That led me to various other ways the encryption offload path could
>> transmit packets unencrypted.
>>=20
>> [...]
>
> Here is the summary with links:
>   - [net,v7,1/9] net/mlx5e: ring the tx doorbell when an accel offload dr=
ops a packet
>     https://git.kernel.org/netdev/net/c/bfc41dd2f61c
>   - [net,v7,2/9] psp: don't encapsulate ipv6 packets with extension heade=
rs
>     https://git.kernel.org/netdev/net/c/ad1ce01d218a
>   - [net,v7,3/9] net: don't fragment decrypted skbs
>     https://git.kernel.org/netdev/net/c/7a4b2f431908
>   - [net,v7,4/9] ipv4: icmp: don't quote decrypted payload in icmp errors
>     https://git.kernel.org/netdev/net/c/098c4ae912cd
>   - [net,v7,5/9] ipv6: icmpv6: don't quote decrypted payload in icmpv6 er=
rors
>     https://git.kernel.org/netdev/net/c/b9fe7a5d3164
>   - [net,v7,6/9] ipv6: don't send redirects for decrypted skbs
>     https://git.kernel.org/netdev/net/c/2cca0ee2bc1f
>   - [net,v7,7/9] selftests: drv-net: psp: test ipv6 tcp socket with exten=
sion headers
>     https://git.kernel.org/netdev/net/c/4eafd2d7241b
>   - [net,v7,8/9] selftests: drv-net: psp: test that ipv4 psp packets aren=
't fragmented
>     https://git.kernel.org/netdev/net/c/63cf85c4aa0b
>   - [net,v7,9/9] net/mlx5e: psp: tso: replace only the length in checksum=
 seed
>     https://git.kernel.org/netdev/net/c/2e45e2a99a7e
>
> You are awesome, thank you!

