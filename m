Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980756;
	b=3fCplIqYYId32VPH5GOU9rq+zdGwYAbQOZ9F1SybhE2gk085cLBTLdFbA6Qc1grP1DUa
	 GEXc180MKcQAsOZGWwxluN0L/Xsr+i7iCVCwAtGQBDFm+B/JZjVQ5hJD6HkloIceqid3K
	 hIKKhQ6ONboCEq1+JCxjawi699q6NByjeJx+8q5fTYwIgCDOKCZoS+K0PeSJivZUbhpqR
	 eTto0oH4WzKLwU014njW7bBXeW2645rLQXOMA2t+aSVyk+qOFoxRDQs3lLq4W/ThGPDgG
	 FCfTBOcgdgzDX0KxUH19IUEujfk8p/5WR1nEiovw8emkOBvGuF49dGhhJuBJ4fJkWGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
	b=AJJ6t0mTFjl7lTWlzN6Xo/fZbYSv647zXI1xU81W0gTxREetyd446n0fEewo2i/1UjgG
	 fDjWCbNhOKur9asxg+wDN/LDJJ7GiqiZyyHwvOHOASu9K1Z3aV0Ou8/T8h8CUPw6kNvnc
	 bh0OuQ05N+AK0MaGkul57/Axx9SrdJpP3GoeJ4cxDeKqm/C14oKNCb9Ht8m8sOLCsWPl5
	 C8qkX1e5yszlZKrhCbnjP2TSg/ngT3r6RSeCsdmtz9AiQea2yKxohBzHYL4rnbFLOpql1
	 egahfByOPETC7/IPXugKeVqkWW0lJ0qU/T2+nNzhfjW4FjIhBJJetzgxQ6rKtSGkFKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzMRGMr0;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFF6606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFF6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzMRGMr0
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so685294a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980754; x=1797585554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
        b=HzMRGMr0PLIPLF4VAGk/VlZnUGAxcDH5PmDai1c3WEh8S9hD2n4K5dF7czpRiROnx0
         ppxwKcldw9M+tiJxYPOLuWNOq/8ktrWAIyxRXbvQJ9CAcOssvihUHR/DjdiO/NooW/S2
         kLU6EGm2UIw+Wj2+FSkZcJQO8iAsyxaaJflUFAz0SfLrxV2YlKUbX0aOwSE0tmatEuqv
         tm8dFAWCuUvcnUpbF4t1DvrrVcIWYxxu02iANZbohAoo3x2WGVu4rOP9Gagz8y54/7pE
         O0T5+0Ye6hfAsaJlJTgCqhEk0Nt4kwpeHS1DyGgRjk0lFtYOOZ0hyBpw//fgkbBk4TUp
         27QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980754; x=1797585554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
        b=b0wDE8NwY5ZeaywHuie/fmJGe0dcK0P2H6WzMh0gnsUSVd9QdyyADBfJQHg7THipRu
         RDFPn55b42XIL49R22U79CypU7g0JcSNMjM13uNnTJJFA8lPczhRbFjTeceKyR9eQiGF
         RJUIYTy6n+yr+yP6KEMWYYireg5+DZe13qFtJR5BqgZTLsOQ906I9u+CilHy6GBvzZdf
         HzyUakeNPiSEZuWCNHHE/GZ399YT//GlTdhcTXftc7ojlrnvaPlZEJxz52h9RCWYWZ5x
         Dc+kIgzkqHqpHWqrVDT3l04/97BHy/+04F+rzMXTB6wlp+0YpKM03OhkRMpZ1teeAmSD
         KaIQ==
X-Forwarded-Encrypted: i=1; AL+hErHBzzcfw0FqEZrvKQ2I/ifY6x49J1P+9FHVOxajP2Ti1uEkG2zjvmu1jhGPr5nQjFZ3c5/z9USezQPwS8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSaBtYL6WzuDn+qf5GQUCgQmhByVg8Pqlievag6o5hOJ4cA9VY
	8p4oK/bWD8UWHOMLm/RPtE8qxLaZ/wGRcXbivQTnWVU4DEg1TSxSw9Rh
X-Gm-Gg: AZFdTZdAJl7eBzde3C5B8r8d9SCXGx92Xtg7FiyVQreN6ZqWamxpShm37+SgtkEDpgh
	TAcIiQvr4/iUvIcniDycnFL+NnqpmkaP2MkyM3Qx/CPDeTkfS8HKs+fk9no6LQLmt02Yqa6GyDU
	V0PhZzW2fsLeeHDcHejyLoSF/P8CGeIvGuV+G3Ih9CB0mlsEvGZlbpbPI6MhWdG640Ne3Ahk8fi
	i+PzRmVZVxpHqOx8lK4G+XRLWbfhnQ5z/u7HNW/REcvru01i33g2TxvOOSb5sKyniNgRDF5fkj8
	j1j97BvmhQukGI7kl8rpBpkb7hBjaFTgJnCoZoOXACPP+hAhDp4zKzHQhWLJEl5U+XaxcjlBBjQ
	wXCLtje2wzWiSH3PM6FAY6eNfOQAD7lHPLksxrHIB1rx/yu5oUP222Jx1pX5QG6VjvRad+CRYFh
	Eclp7afEDXiUAgWSobr8UU/NadWads2sB2l6MTeLlZ+3j1AED5diVkNpEq1c+N3hu3tO/7mxntd
	WLWWNOvQqARZXi+cju3xpNpwo5EvVIq9jjrtzujPfUqvOHhwR7wD377fvQ0R71V9vpL00TcNFyP
	1dttypBfav7m0G7cE8VCLEO4BdsEFlkQx/KkjdqfPjBFclTj
X-Received: by 2002:a05:6402:2b91:b0:6b1:c7d9:b631 with SMTP id 4fb4d7f45d1cf-6c16bf02a41mr1221123a12.23.1796980753911;
        Fri, 11 Dec 2026 01:19:13 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c1609437dfsm523702a12.25.2026.12.11.01.19.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:13 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 1/2] wireguard: peer: free packets left on the receive queue on removal
Date: Fri, 11 Dec 2026 11:19:11 +0200
Message-ID: <20261211091911.20305-1-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179586151692.3135.13303430947283381708@kernel.org>
References: <20261127102243.49405-2-apasichnik9@gmail.com> <179586151692.3135.13303430947283381708@kernel.org>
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

Sashiko AI review wrote:
> [Severity: High]
>
> Do tx_queue entries really keep the peer alive until draining is done?

No, that claim was wrong. They keep it alive until the worker's put for
the last entry, and the worker reads peer->tx_queue once more after
that. If peer_remove_after_dead() has dropped its reference by then,
that put is the final one, and the peek that follows can run on a peer
that rcu_release() has already freed.

> wg_packet_tx_worker() predates this patch, but the new comment relies on
> this lifetime guarantee to skip tx_queue. Does something need to wait for
> transmit_packet_work before the final wg_peer_put() in
> peer_remove_after_dead()?

Yes. v4 adds a patch that calls flush_work(&peer->transmit_packet_work)
after the second flush of packet_crypt_wq. By then no encrypt worker
holds a packet of the peer, so the work cannot be queued again. It is a
separate patch because the window is there without this series too. I
have not reproduced it; the patch follows from reading the code.

The rx_queue patch no longer says anything about tx_queue.

> [Severity: Low]
>
> This isn't a bug in the code, but could the message also mention the
> other effects of the leak?

Yes, v4 mentions the key material that is never zeroed and the
handshake entry that stays in index_hashtable.

> [Severity: Low]
>
> That list does not include a wg_packet_tx_worker() that is still
> running, even though the new comment says one can be. Should these two
> comments be updated to match?

With the flush_work() in place the transmit worker is done at that
point, so the list is right again, and the comment that said otherwise
is gone.

On the selftest patch: v4 says in the comment above the loop that the
leak is only caught reliably with NR_CPUS=1. I have left the Makefile
default alone.

Thanks,
Andrii

pw-bot: cr
