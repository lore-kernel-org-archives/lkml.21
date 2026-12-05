Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469558;
	b=SuhjPb6TjQZzVqAslTgElVW1fOHa0SOuZdcdVg4MNCZ3ScwBm4ZA7OxtUntOhgkVKvIS
	 WvCuYC3KJUXIOJHiZ3IO7W5pXbShRcJYm3Q2KoCjzC9/RaTHnwpVl2UNqk5BeqmO8yZ6j
	 66Nw6emrgZCN5QzVEfLyEEmYWt3oj1MYDoqUWU2QrqGMli4q+tsIqo5yWE9A8h3dX+Uuw
	 Dkj4Sq+7iZCu/ztzDUgDYImJf2K7vDjlHMiGWyzlD/2slrrhJxixxUQAHj6scr2u1Clcb
	 rN8gRZMDgXxtDqpMVkVegz6Psi2GR/nk1kBC/A/i9rjX3n3wl2Gs2Q2++J/CpmrWgwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469558;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=YAl8HQ/4GsCiz9UXbgRWHRB8dL88KqrfzrtJQOlbaz4=;
	b=I/jMlZZkW/+OOWo5NFgN1uvwHR3Zs7MhLCSTGvwjWWC5GZUjfLPoPAy6k66l2xa17eds
	 GCW6mF9FCL3q5zMCUJCOy6hSGkSheMdOM3eVbqLvkTlZuDgGNXESDpFJucIDjrNPgxiF0
	 6sqPRVNrHTy0j/Q8/9GJaVOC1QleCnDkv/tXVfqb+gS8ZwAf+pInjQn9aDskt+TgCc3Fc
	 rph8pGAukw6Ota4cwS5MxJqIJR6B9O0XwNFfujqEjTcDZO8HNVGQHodZjqOBI3uZkP9Lj
	 kj2pDbYZ/V5P72E8zuiyC4Qe7VDQM1eNReR0COEChffApW6lsLQmM8sZOyRhzv//8nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=TZsPL4zN;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E966D606A322;
	Sat,  5 Dec 2026 11:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E966D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=TZsPL4zN
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5BE53A1630;
	Sat, 05 Dec 2026 12:19:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796469554; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YAl8HQ/4GsCiz9UXbgRWHRB8dL88KqrfzrtJQOlbaz4=;
	b=TZsPL4zNhvTrFA3EnvoarT4hMvUy9G5uV6KES9zaCluR+LdgsKrnN6mLBxYZZrypbR2GyD
	21JFSR5q6NR1ktHlzm6Nfm65aDFm/Aa7zpwJnb9UAX76MPiUKNHMyYnKxTaPx3I4sGo17g
	K7/fcKSWW8hgkJ/iCpMuqSc8JvP2IXb6mQGZBMVGPQb3aCSRTtG1I05L5ONYIQfp5wmmGA
	UL/7j85xfUBlij1iCnd6k1Q4mqxwviT5mESExcs49okTdDHuvLGnD+3FOui4GKS66Jedx5
	h4Jc413rjLKErgWkLhbGzKsWA4EwyUL2QifE/gNMXIDH4ApTG8t6nkkD8WaMGg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 12:19:11 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: javen <javen_xu@realsil.com.cn>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Subject: Re: [PATCH net-next v6 3/4] net: phy: realtek: add PTP clock support
 for RTL8127a
In-Reply-To: <20261204021116.66-4-javen_xu@realsil.com.cn>
References: <20261204021116.66-1-javen_xu@realsil.com.cn>
 <20261204021116.66-4-javen_xu@realsil.com.cn>
Message-ID: <a0a4ff999369d36b980988e6ec9b7dd4@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Javen

On 4.12.2026 03:11, javen wrote:

> [...]

> +static int rtl8127a_ptp_adjfine(struct ptp_clock_info *info, long 
> scaled_ppm)
> +{
> +	struct rtl8127a_ptp *ptp = container_of(info, struct rtl8127a_ptp, 
> info);
> +	int pm, ret;
> +	u64 diff;
> +	u32 rate;
> +
> +	if (diff_by_scaled_ppm(1ULL << 32, scaled_ppm, &diff))
> +		rate = -(u32)diff;
> +	else
> +		rate = diff;

Looks like my suggestion broke an edge case here, sorry!
scaled_ppm = 32000000 passes the max_adj check but gives 0x200000,
which sets the sign bit. max_adj = 488280 should fix it.

> [...]

Thanks
Nicolai
