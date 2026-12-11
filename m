Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013109;
	b=jFfgujIHlfDLFhhF9wGZd4ftgaGreccOA+yQgDQqR3T6Cm1+HEVdq61MWS3Ie8ax74eQ
	 Ba47+gwtlpYSGsbVyKJ2khxteVk+/I6r5DAsYiY2Dg0CSENqmR42vZWqb3ZtTYvx3mm//
	 wfMKXQo1KEG4oz3P2a4AVZ+4skig++yk6FvZlhjAVdmCXc/owb33ZS20y7K3Ncqk/cOWm
	 g61RT5ozI7sixCXKruV5flVHowvaUXOfS6s8NuzA9vKlw9EeYt9JK32CHclA10ngMVKv4
	 KmJCmGXnNjbL9MV8PcKt7W8ildl2rhWLZG+LEw75AiUk8fu2IeSX8mu46otF8XrFPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
	b=AgJbcqj6fZR+qSiUg7cFYYwy0A65LkorjiQ/5VRJSwyINuFK/W5VJ/jSjepeTOetIr0U
	 lKE6IpA3HX4SQSB3eYJpu6htzUgl6AQB5uAIYcb2hIz6UNh69xzFjFXjGxr3VCGmj5TPh
	 xekEBnZQDrb8t+MXl9DvsrynQYLyg5pZKFUa7rgV5dZn4YQnXOcYnybZTCaLEPHaaeHHF
	 HInpDzfncIbsZNOclRmcMjNeuBJM3EfWC1lHmVdQhj+Bic7EkrCeGqu6edmbGhJviQ14+
	 6Zccv5ZF3f96RwJnMRU03OBBO7nrgMnYkapAbQrpjAQ0iZl/5/s46dIxUo9dGxSJALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iDvrLfnJ;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDA7606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDA7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iDvrLfnJ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1072522b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797013107; x=1797617907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
        b=iDvrLfnJrokjFSHZexz55/koiMhQAbY92Md/eKYSiy/WlagX1bOAb5IJXQ5cRtlVTI
         hTcM6UONH1BqzENP8qmSiPFpgl0dPvziZ6d1Rweaf9BoYR4JCv32IxdB44jg4ZPXw49C
         azMfEd3D/aWDr1VK7ZEAODtlvZDws2EzCfDT/AzjubRAmspqEGTY4YM/tAqjptCrPZ7F
         HWQk5pjwRl14GeyefkvC/XfjohFXOWgQSfUd27q+f8RCAFeEx892Br0/NlONd1nJH/L+
         sW2ZeNf0ny4lKWt3gx03ZOSXFTJ5t2+pMubdixX+rgon3oWqNFe0Vd7kGjn6X2sOqGEX
         9KIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013107; x=1797617907;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
        b=WRzKBWVOMpabvCe4C0LjlxU1ItNpK+kH8ftrt+YwXYu1Q9NzzwlbGSChKoI1Eghtin
         10YlTe9O+DEV5ZUn4kQ2iz/fjA3PDfQEcTzKRI126+GkHgbNOj/eM9Nhh4sb63HoNDHb
         vkb9gUQYCu8GWX71FPf6F7kv15/N1bq5DCOcT5lScQL0ezk9jfCioC17pO9LaQk0ftl7
         e2HQxLPa55dm7r8i9HkV7DeooLnyGuOOwnY9TDSXA84wxt5eeDo8GS+89SMHYnGglrY7
         qR/6G82nBLc5u65sjmTAwRvtSyONhCIDJnMlcprYUIzq23hUEzxVw4NzSTqu/zBn5EC/
         3bBg==
X-Forwarded-Encrypted: i=1; AL+hErFRTnBEPlm8ri6VrAOE4Eeuqx/naSKLs9hwFVzzNFJO9jQl5SLz+gsov/9D5iuTf+S8cAxF1F/q7hnIK/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaGJ6soDoyTs15Rd169cGpLwY42w4HQ3ToCp87FD2FzgKHmDgp
	aVqy94P3v+aSYEhp2vdDqTDUja9vVSo0UoeJehcQUdSLar+Zzd6aFLdAx0iG1r8+6vc=
X-Gm-Gg: AZFdTZeg0knvvVyFUjC/F4JBMTk/aOdWp1O05B13xmxPPoR9sMrVZiBTEdsxT5FKpDQ
	8z6Y3V7RnnFubQeZOtiJEqqM3DyETIxlZHXUO+lmZAn0hm1qNMC5dcKlRHIroRSejcAJlcxclHY
	8k51ileD1vzF46cNs4U8cjbitJPrpI6wQPpID4uZ2gyFDk+oHuFWxGzN4FBglsQuuB+iaWsaWdx
	cImHzwfaMQWIlSkNkIi9WJTnRI/A9JneT3OYnyvpypeq1Cb94JNtJsskjEUvST2bcmDZqKypM0D
	+plsbINtTeFeqmBdBEQ1d+vllqjySb7ua0cfUHGs5RxPqqzHSFUHZLG7swchPAGkA7zpa0eS7Is
	rgMLRY4OOm/DLPneCLPaW+DqMB+94jrwHLlRKvNR3G6+CGGL84wo3M53F48haHfgH2bCYHeVtbp
	dI1OVyZpQ95PnxM+YBZcwZyWkZW8njSnxScQdzkEZtoRVkLJ1Q2y4qN8ilqWnlRsfX4daw4XT18
	XkXWwOjTRohYL1BdpJ0gpKtihSyYMTwrfSSd6P1y3T8ipkvb6vuSN/JCoVt/Os5Px5evKZ60STc
	1h7rkfYDeHYQfTHH0ITDKzXuor56QqfTb0pq2pnrKhccSIdHtbIHRrMgWCoDPd/fFiNFA4VyFCH
	U6VVI6qlwa1ZhnM9LQ9LFX5kT2oApfmqSXsKdWAAB9gickw96
X-Received: by 2002:a17:90b:2d07:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b8ba834a49mr3024328a91.40.1797013107081;
        Fri, 11 Dec 2026 10:18:27 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm2983203a91.2.2026.12.11.10.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:18:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
 kernel-tls-handshake@lists.linux.dev, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 Donald Hunter <donald.hunter@gmail.com>
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH v6 00/21] drbd: DRBD 9 rework
Message-Id: <179701310545.224513.4553994912975101578.b4-ty@b4>
Date: Fri, 11 Dec 2026 11:18:25 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 18:51:25 +0100, Christoph Böhmwalder wrote:
> As discussed in [0], this is the DRBD 9 rework series, for
> for-7.x/drbd and linux-next, and later the block tree.
> 
> The in-tree driver is DRBD 8.4. Development has continued out of tree
> as DRBD 9 [1] for more than ten years, and the two have diverged a long
> way. This series brings the in-tree driver up to DRBD 9: multi-peer
> replication, a transport abstraction with a TCP transport, the new
> state machine and meta-data format, and an optional DRBD 8.4
> compatibility layer. The patches are grouped by topic. Some of them are
> large, because they replace most of a file.
> 
> [...]

Applied, thanks!

[01/21] drbd: mark as BROKEN during DRBD 9 rework
        commit: 894be69a45c91af298f126c713b9f61ba8ef3505
[02/21] drbd: extend wire protocol definitions for DRBD 9
        commit: 35ebcc2cdce61b940fb54a178f055fbdfe79a174
[03/21] drbd: introduce DRBD 9 on-disk metadata format
        commit: 6a6d50ffb66833017ba5cf7daad2977b7bb6841a
[04/21] drbd: add transport layer abstraction
        commit: b45a1a6de49aad806dbf91d81f74e89e13677dc1
[05/21] drbd: add TCP transport implementation
        commit: 51f6f616c5e0815adaf80949d063c9c62e63b984
[06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
        commit: a2a3e16f2b4298d2b33aa4ca64e30e3be84d82ca
[07/21] drbd: add DAX/PMEM support for metadata access
        commit: 4a24085dd66565ebdf65887cfb7e2486630eed4a
[08/21] drbd: add optional compatibility layer for DRBD 8.4
        commit: 1004a2b661ad003fadcae1578c3ecd988369043b
[09/21] drbd: add application/resync IO synchronization documentation
        commit: 3bca0312a83ba03c85b0a6e723d9a15047008be7
[10/21] drbd: rework sender for DRBD 9 multi-peer
        commit: 4412307386aeae6fdcc2f8246bad8021e9039a58
[11/21] drbd: replace per-device state model with multi-peer data structures
        commit: cd4fd315fbfa1b3918ab6e8aa4573a1cec9d646a
[12/21] drbd: rewrite state machine for DRBD 9 multi-peer clusters
        commit: 398e6c7c2c0ef7cd3a0afe3400ff43ceeb35e287
[13/21] drbd: rework activity log and bitmap for multi-peer replication
        commit: 466cdf600e8f687250cf0f0839839fa59f4528a3
[14/21] drbd: rework request processing for DRBD 9 multi-peer IO
        commit: 84026f05c0515223f161d20891e8a655e3f223f4
[15/21] drbd: rework module core for DRBD 9 transport and multi-peer
        commit: 0375d719bbc305ec56da236a3673dc6719f1b0a0
[16/21] drbd: rework receiver for DRBD 9 transport and multi-peer protocol
        commit: 51f1a95480b8f08c0f887bf02cef4a4be9d786cc
[17/21] drbd: rework the netlink core for DRBD 9
        commit: 4e54202c982ab38e927d14a2592dff07d364a2c8
[18/21] drbd: serve the "drbd" genl family at version 1 for existing userspace
        commit: d4a205c7379a7da8af6571c5f62a5b6b6e7bbf0b
[19/21] drbd: add the "drbd2" genl family
        commit: 1af33f80c430fa50587dc9bd885a5f8ac49bfea2
[20/21] drbd: update monitoring interfaces for multi-peer topology
        commit: b973b4ece519a2754767d53ffbb288dd1ac30fbc
[21/21] drbd: remove BROKEN for DRBD
        commit: 28528f9c58dca69b99afa308e9e0f5b64693d7a2

Best regards,
-- 
Jens Axboe



