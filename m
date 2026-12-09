Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820061;
	b=OgE9weoJHH6IelfwRHlgcyRRSk1tXE3RlwrZ5IEcc8ZCre4wrAYUfuoQGcwHlYGgOLVH
	 0JgQIvFGRtyIemX3OP0bTXLfTU1YhytRa1P9/MgxzEnl7SK3a4Ea97oOYXbZ9B1AVXWga
	 TEaM6pd/q0cB8bbCh8V0Nf8I6AgIDJg/jvlOo+IGUQrib3fTrW7VVh5ZqT81VAIUXuTrQ
	 GTjtBaTt/VOBruzsQ8E+1cdHbLZXPCDqoi0TEO+QuQYG+uV/BT4gZodSRJgnK0yawqxGV
	 vU1xbRU8UUaHWP5bPVHCHhSAc/0gmVifdA04HiLrr8fh1/4108OcuYHEJFjZxOAcHqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zh93GE4D8PdrMX9ja3iBjjI2NugYSfKDY1k48nJDOJs=;
	b=H7FSt4LbcqwuDbha5om1G5wni9DD5sMode/MBvNPhZHaxWxZms5TnwswxjVESN2xVdzO
	 KqK4587xYDlQTkusHapqA/zxLfLKxSbTYWfo3tRAQnXInNcPZackWUS7jxCokMtOSNgHH
	 EHiACqEYpsxaOHOYqRAG9TqIlVpvcRgefBktU6tX4j/AziTyR60m2LXRyt4xPQpFJrpaN
	 mHPauyuCjQMGV2reh3GCFAGxDqzaCQIoALvVTiAMPgYXEcXQgQBCYpFmz7db5Xj6n3kbB
	 lwYDJx30qyIIWvkfXMsufHNbR9k9isugg98oCgNowLUb7sb4VjXN6NY+8WvsRmf0/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b="oa/OYshl";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AF3606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72AF3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=oa/OYshl
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1429972a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796820061; x=1797424861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zh93GE4D8PdrMX9ja3iBjjI2NugYSfKDY1k48nJDOJs=;
        b=oa/OYshlMWRQxR9/9dNP7AydGbOooIDdWq2lqp+97QH3UU7xnCGeiR/3ys3ze8E5Ng
         xymmblJVM9CqVeNsNNE3TK3wez9D7AGOjurrvIOWTB2B1ASaYajzyETw8cjQiLfbKZEt
         FRA/wuuZYRFjPNokitQfN/9w1C/eLZvHQlXKb8icFiAv9glNQXr29Qftt9XXYdbcMHLp
         nbAFE35/qF0OhDvnx+5jvHUOJ7VtOX9S6UmXw+awguh3cUITR1TMh39xnyMzLtrZkfHc
         VH7tGPOQ3lhxfiS7dJi0IRbQr9wNjg15hUZZ23UA/hkL6ZmnTx3EIv2VLpffYvCmuSVM
         j97w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820061; x=1797424861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zh93GE4D8PdrMX9ja3iBjjI2NugYSfKDY1k48nJDOJs=;
        b=MeFvG7NihO/ogKWzvGUos8yAcPPJWsa9t3f+CMNdcz+fAcsEvblGqOunE0r6T7RlEc
         6o0ayzZNQ/TZm4OUYYvPXCsjuT5KE4fL6FXTqxgnnhQ+V86/fGdUBHHBeAFb6QkEDMyS
         omu0NPABOs4lpgqhp9NfZljch5tswpcqG4mFwNpOMTMFBpQ2uOWv+YRkubyo/2yVuJKT
         PWBIVpvlaHW+IWlyu3BCE9KyPezdUvNQtiL9l9JtvL7EVYC0XEO+WXfAipJwEzAmTUDJ
         /zIQdDXEe02PaJAd4IOlMT/CpaHfmgrZ2QqZkbC5PyrX393HIfAhvHfLse1yh7XcvkSo
         hO4w==
X-Forwarded-Encrypted: i=1; AL+hErFhyK25b0EcUr+/GdwWzRiVyYvUo+4gxsHyvTo8eq2qfFNAH3/fEzXZE0AQgzjEaZyn1pPaZnWiRhcKSiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuO0ZPvbqYUzFcr8+S9n2ZM5pXieS5zVWNINxeFN6GU1/PEcnL
	scOxn1Srlwvdp4r+jICP5mBUsKeD5RaEcf3dglJ8m8VOA92MYxqw+f+nZ+GlbFRTc1pHrv7FN7C
	aD8BJcIPVtc6sEGSPKm6EE31/zTvez3vbUk4JkosjK/ZVaiXXCJIP
X-Gm-Gg: AZFdTZdFEk0u5H5FVd2tdLHiCBIAB8/Jgrc2d01niM5Ug6GPYzB6QdClnfVmvUmmtAN
	+RtSLH5YBmJVBNquXsNlC3qwnEp+3Q1lbNFNdE/lYMxHnAR8LyNSeS5X31Vo1mOVQauG3TxRlSF
	Mr3Qlnb5JAVdZrOPTwD/YJSdhQgvWfuDwmGwoutBVPPazNkJfbIuB+81nj/KS6+lkmHhEO0JCrw
	C4R11OOM4qHPkb/+98HYnRGWvV32UsE4PXIC8UwxNtHTfZ9b1TmVjEsATW07NmrAvGSWB7RKMKN
	jaT6+xCiNqCtyTOTsKQjj6GFeY4cD1yabQbsXrA9Rjl8aRQGs/T3c5LuqOXl2uP878MJgjGakbe
	+hT1ATgsRau9QmTU7NlAu6lqaZpg=
X-Received: by 2002:a17:90b:2d8d:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b86f39c54bmr2050616a91.35.1796820060716;
        Wed, 09 Dec 2026 04:41:00 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b87147d00bsm649607a91.1.2026.12.09.04.41.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:41:00 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ipsec 2/2] selftests: net: test the truesize of IP-TFS inner packets
Date: Wed,  9 Dec 2026 04:41:00 -0800
Message-ID: <17b1c02c-77c7-4653-a58e-398dd18ca195@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axkqOPPpBt__wtZ2@gauss4>
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net> <94fca5ab-9c06-4319-8e48-ce3a4f5545ec@mid.andrii.net> <axkqOPPpBt__wtZ2@gauss4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 11:15:20AM +0100, Steffen Klassert wrote:
> Do we really need this just for a truesize check? I don't mind
> having a IPTFS selftest, but it should cover more than this then.

Fair point. Please drop 2/2 and take 1/2 on its own; the fix does not
depend on the test. If you would rather have 1/2 resent alone, I will
do that.

Instead I will work on an IP-TFS selftest for ipsec-next that covers
the subsystem as a whole: SA setup, aggregation and fragmentation of
inner packets on output, reassembly and the reorder window on input,
with the receive-side accounting of 2/2 as one case among the rest.
It would configure the SAs with ip xfrm once the iproute2 IP-TFS
support [1] is in, rather than with a helper of its own.

[1] https://lore.kernel.org/netdev/b5e4c6c6-66cf-40d2-b62f-08806661ba0b@mid.andrii.net/

Andrii Tereshchenko
