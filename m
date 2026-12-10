Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868420;
	b=jE3vqsx8qZaC24ZbRnpteeh1wNnWSGshQpcVb8loQaGygs243rrPVnIaZHJNccYpr/JP
	 ufx2GhYEiBers8YUwnsk7c5tW42toG8jRbg4K9fnb2IJH7QaEnUocq6HFkSuZ/cDxFBYn
	 BdoIRY5+h3A9LVcp/tWwfyOehiRuyzyd2oUjhtTBU4JET5rUz2k6YFZAtw99aD5CE5pWw
	 9JPUUM1aBMjzDRyAGMFgGC9DrgSrKT3bpq7sPapLtcNNBK2lWrJBrkHpyxpWVnoif+76B
	 afvDqz3oAiN2yom8SKrV5n1+6+Up86KCadf0vEGVSVmCOf214yxvIiX5bjQ1EXr9a9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kY5qMM6UlycZ0W5v26fzRwxQfpxHxvqenZW6hWAFHIg=;
	b=Q7cxcDGs0rS4I3XaqBDyqUVi1hYhkmeTXz6zjBZM767iUrfZPf9G8ze0bIJMUfX/1mL1
	 cnE04JNyfBBd3ucxfe2iEUE9Gq/U1Z8yjdYRxc3PdvMArk8jSm9wPI4n5cMCsdqeE9QBG
	 oIDSXUiKcW09GxbuAZ5H1dMrMLaSMWqBi4ihGwDZ7zP5Eifg24I5NkosbbaeKeuRbh9EH
	 FikQoGzwfH7zaWFbv5NMPI+zp3bmV3wv79KIT076gy0ThaqyscHzP849UDF5vQgNvSQy4
	 TvCLSpsfMrYySWdAfyi2xdZ+F8AazrgbHIH/UGN5vxaur7sHGoYSVe9YwLHu0bDf4Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PagUP6Ah;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0818B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0818B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PagUP6Ah
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd642509so34380456d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796868419; x=1797473219; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kY5qMM6UlycZ0W5v26fzRwxQfpxHxvqenZW6hWAFHIg=;
        b=PagUP6Ahryjz6oDhgtDRWREmDJRBxf/oRQ+KG4NK2/UCOP/lKAiVV3sZ5QX5UyTKBY
         IQ9mjsm9rPAkNEynX9qV4gpu2H65uKBZ9ivCUGX6NUhjlWRX3Zcq17X9dQ2I9blCYW1E
         /nCI9Yu9/61BAI+oFvDq1OcsxfUEog/aDTdTygWpzoZFbYdxUo2EDEJF9ywGWv/wGIDs
         mgFJG1hCvKVmhdELKqOj84W00Tl1njbn56DcaLb3dHtv/0kXYBe1NoWSuahP5Ipt5uLE
         MIHvkf9UQWgTGBAf0oN5P++fiqM2XE8FTnCKuEWGX/VKPWBxe0gRkpPzfegkB4AaYUBp
         cbnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868419; x=1797473219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kY5qMM6UlycZ0W5v26fzRwxQfpxHxvqenZW6hWAFHIg=;
        b=krWzT4teLARYR3gjQL0oeje90vh8DtZ92FGt65v01d80cvNSh66BVcEjQnDtJP7QJm
         LUYnJG7zGH7zZNJy5ntZWDztoL2QEMHLAqLAdDdg2FwXQcYV4dRQ+pMjP/y2GAii5cgs
         MdAeIkwzwUj7A91vxIrLfe+MtvsNeGifMYo2izaJfQIAq/P1vkJw1xvI+qz6MnjwRqur
         t1pe/HBPH9Ririd1M44nDGtw4Nduyv744xyZCdrnQLAbtMIEoXbgK/Q2QmrS4mEgwXow
         5WTNkZ6lLGs80pVawUJQAnPku5IruuXT8q9a5361YJNwfaRXwSDTYycAF3iNdPPCnymT
         AmXg==
X-Forwarded-Encrypted: i=1; AL+hErEWoqN6eKzWbw9/h8Kx92TfjxCwQCfKk6eCeKzz6Op1wEa1rGHEV7LRhisV7SIh8Wn259pBYO/izoYsDmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfv3PgVL6XrWMF1Ahq+9+Ki49vSMTcwr29Tz3jbY4hLckBrgez
	Al0j28pz7tHmU8ilhGAnnueomLTbg+IlaUm+L/dJLt61+A2XjzCLyVNV8c3+PG15ZWlOU5gLtOG
	qmMED0MEBTg==
X-Received: from qvbml2.prod.google.com ([2002:a05:6214:5842:b0:921:d55d:e3d3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:500f:b0:921:daed:584c
 with SMTP id 6a1803df08f44-923c37054e8mr73335796d6.42.1796868418580; Wed, 09
 Dec 2026 18:06:58 -0800 (PST)
Date: Wed, 09 Dec 2026 21:06:57 -0500
In-Reply-To: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
Message-ID: <willemb.3a3f136230480@google.com>
Subject: Re: [PATCH net-next v3 0/2] bonding: reseed the ARP monitor when it starts
From: Willem de Bruijn <willemb@google.com>
To: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>, 
	Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jiri Bohac <jbohac@suse.cz>, Eric Dumazet <edumazet@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>, 
	Hangbin Liu <hangbin.liu@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Ramses de Norre <ramses@well-founded.dev>
Content-Type: text/plain; charset="utf-8"

Ramses de Norre via B4 Relay wrote:
> The ARP monitor timestamps are seeded at enslave time. When the monitor
> starts later, those seeds can be stale and the first monitor run takes
> the UP slaves down. This is the follow-up announced in the v5 cover
> letter of the last_rx series. It targets net-next because it builds on
> that series.
> 
> Patch 1 reseeds the slaves when the monitor starts. Patch 2 adds a
> selftest that fails without it.
> 
> Link: https://lore.kernel.org/netdev/20261030-bonding-last-rx-v5-0-0b9b653f2f94@well-founded.dev/
> 
> Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
> ---
> Changes in v3:
> - Patch 1: require netif_running() for a fresh seed (Sashiko).
> - Shorten comments and commit messages.
> - Link to v2: https://patch.msgid.link/20261203-bonding-arp-reseed-v2-0-de49c2a3bb1e@well-founded.dev
> 
> Changes in v2:
> - Patch 1: only give a fresh seed to a slave that is UP and has
>   carrier, only move the others back (Sashiko).
> - Patch 2: use net/lib.sh (Hangbin).
> - Link to v1: https://patch.msgid.link/20261201-bonding-arp-reseed-v1-0-984d4a3991cb@well-founded.dev

This fails to apply cleanly against current net-next in
drivers/net/bonding/bond_main.c:1896. Please rebase onto
latest net-next and repost as v4 (preserving Hangbin's Reviewed-by).

pw-bot: cr
