Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655679;
	b=QPWVEHGzR+lmBGc1QtxD7msFIBRs0ibB1i1+2liuOfeMIMgK9XInhPE0Fp2G4Gw7fEOt
	 VbryeMO7b+8OWrR0pFOyrIgURmSwP9IHpWWVdcWFLXE+B3DsnYZuSantpKBhPXW/bcNV3
	 ouU/g1EQSciZZhYLRLjVJraRI3DQHzwP5qsEE9B84jm4LGUs0LMm0oNJIgyl14xFP3HGI
	 eQW0DzmSvSSdG44j688CSiiaI9ny2gjoH1NcBYGIRbviYL2suOap9iiaFA66BlT4iNKbf
	 TlzUoyB2BOUQL37kP7GHtKLk6t6ew+limNPQSkCv1tKeUCqwBqxnvlJKUEZW8TBbP/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655679;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A59GN7mZMET7uYQWtMivJURn6jMAXJDFRHkwaeaokYg=;
	b=JIGRLf+UOWRcXkPmKyqrHZYp4/vA+Nv2Tuk1Aok2VRtsFClBAv7LmSgSCxU7QohsfKmC
	 NRRGr/VfzrxpyrOLrsq5d87m2JIdTwTsBjJCe00TO8V53+HG/GeeQNGFDSmp9Qzx55XBo
	 35HiPfd9E9Z9GM8nIdr3lKBLCjVxvJ0ZfiWYkeNjB3aPrOHk4ujNbv8zZ9x0Xw+cBVO9Z
	 Jb8h+99sft0j0hHk3cxwCKtI24m2MZ9wtgAoD9Tgg2ZKpec/TsEBD+b5bxrCvLBbhd1GR
	 MbgxLsOFa26fi1FWd47X3DLsp0TQqYJODUKzJlCBV1om71SlRf6bkJ8uJUavLPL54aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g4aWR/Ts";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4B6606A683;
	Wed, 30 Dec 2026 18:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4aWR/Ts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 335721F000C2;
	Wed, 30 Dec 2026 18:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655678;
	bh=A59GN7mZMET7uYQWtMivJURn6jMAXJDFRHkwaeaokYg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=g4aWR/TseDKiYCtOEeUIFdW+4S30qgrI1G3kkdlIL21yLShs+rKr2qUIRsyH2RpPb
	 rJZaTXtz/Laiq3jhG2VVhTu9VY36RNgvkcAqoFdHji2giCRIy+0u2JLTv4weiL59tQ
	 PwAz2JTz7K/4EulrCkxidHXpXiBiK0g0a9yb78Tm1tP+4jthAmyYucdUjehAHRsAks
	 voc7BaTq4Cpi32A8Zjf7hlxNBuh6NFtvOCE4QOLr4m/70FxxnUydc5FrSJhLAwc+Wm
	 6pQF4m8nVHJWO95aljg5sViD2HWZvbBKkvxv7o9BA5JpiIHPuH6q6iKZW3x5goXro/
	 Rj3kyUjZQReaQ==
Date: Wed, 30 Dec 2026 10:34:37 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston
 <matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: mctp: i3c: separate per-bus device list
 lock from busdevs_lock
Message-ID: <20261230103437.7e8fec36@kernel.org>
In-Reply-To: <179792231619.288180.4602136242679614453@whu.edu.cn>
References: <179787429364.243262.16531032434996920426@whu.edu.cn>
	<9bd2071733d61474a029ac6ce471d6c3aa1a06e6.camel@codeconstruct.com.au>
	<179792231619.288180.4602136242679614453@whu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 14:51:56 +0800 Keqin Zhang wrote:
> mctp_i3c_bus_remove_all() and mctp_i3c_notify_bus_remove() acquire
> busdevs_lock and invoke mctp_i3c_bus_remove() -> mctp_unregister_netdev()
> -> mctp_i3c_ndo_uninit() -> mctp_i3c_bus_free(), which calls  
> kthread_stop(mbus->tx_thread) while busdevs_lock is still held.
> Meanwhile, mctp_i3c_tx_thread() calls mctp_i3c_xmit() ->
> mctp_i3c_lookup(), which also acquires busdevs_lock, causing a deadlock
> during bus removal or module unload if a packet is being transmitted.

Looks like Felix fixed this? Or at the very least this patch does not
apply so please respin and repost if still needed
-- 
pw-bot: cr
