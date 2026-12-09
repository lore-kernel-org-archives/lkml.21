Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821592;
	b=sq6Vbbel+tx+rgAFXBQJx9j9Tu+3L2KRVpEQ7HG/o1JJb5G8cwPjGihXSijcGAMJZjAT
	 oxy6dXU1uDJdDXi1yRt9MskvlZBR0Soayo/HdsmEGLjGeVWjZqQZ6F+Qju1P2mk80hpWT
	 NcTG94P6G/Ubh3AcpPVJkWTFZig+ypMmFBteLWBx2u3Xuts0kNgq+ljAwLIDXmfbEM6QJ
	 CDaoWFYTEYVunptkaBydCypviBiT7FPQZD7doSFQbH8GoR0/1YFQZ/TLviLgn8+hya0l9
	 XXo1pOpx11k2AIXNRkuX8F/5lYRXc0A3nJm/2MOl5L4d5KsVzzm4r1RcoPIBLh9Ow2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821592;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QYN3J3w97KRX4qVrcHn85Rr9g0a/HDmmLd/oP4apyRo=;
	b=hv4zfrVsiTE818Iedqu7FRDrmyXz3th7/T17VyYyF2v5pdKg9Q65V2AY1E2vsWvRuFF8
	 GXAJSLx9hfqdH5ULfLmbVCJLQEsLKymNB9ETNSotEsMp2EXyXWYZhhYmN2e9p0nhj/5+/
	 ZV+xp0oNG+r/NvUoVpjcyEkPCso9rnlBQ8lc8k3xroTDGINfuVMzo2F05guruUbI1M4ou
	 NkFcdN62BljCCAFfl4/kqvfJe5Ndfj6dI5ln5XNLA4shBX+Nr/+a8vuN7rgyu+kQvLGQg
	 9v5yqjOQmVQYz/x4AhQkx7ZPaUhOAouaqNXWgszx0/9aS5MfV8A2k6WLzme4pq5OQqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRtBPnFC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C91606A32D;
	Wed,  9 Dec 2026 13:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRtBPnFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3751F0092B;
	Wed,  9 Dec 2026 13:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821592;
	bh=QYN3J3w97KRX4qVrcHn85Rr9g0a/HDmmLd/oP4apyRo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XRtBPnFC/XVwBwK/DDeExVTb42iz+uDyQiFGU/9t3X6cSQfXaS4nbN2oxkuZ+kwhl
	 AD2lEMJOTKaQKKJSpICruKP+NUc4Wj+yyaCJfIeAKBkv5gE89U0eFE2kG9ZXCFFv9F
	 tz94Kh5XMdxPdfzwh0LULYCXkiEf4txRA+pJVZFIy8713JNxpOeam1LuQAqi1iwrVb
	 4W7gKtByz7PvxDuTV1rjAQQOP4sU1OCYd4+t0FyztVWAhpSIlmuIyNZV8LDquhrSVa
	 ltGbz0o2bn0DFf1OhRKZtfR89FC9n86cJx78nBmwP0VJ2qTYhRCXGYVXiOh/lmquuT
	 DUTIlsv0bqd/g==
Subject: Re: [PATCH net] net: dsa: sja1105: Limit the bridge ageing time to
 the MAXAGE range
From: netdev-bot+sashiko@kernel.org
To: weidongw@illinois.edu
Cc: olteanv@gmail.com, andrew@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 13:06:31 +0000
Message-ID: <179682159107.3148.17789623330508537543@kernel.org>
In-Reply-To: <20261206-kbug-l1930-v1-1-5b2ee501f02c@illinois.edu>
References: <20261206-kbug-l1930-v1-1-5b2ee501f02c@illinois.edu>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new limit `ds->ageing_time_max = 0x7fff * 10` in
  sja1105_setup() can be bypassed.

--

net: dsa: sja1105: Limit the bridge ageing time to the MAXAGE range

This patch sets ds->ageing_time_max in sja1105_setup() to the largest
value the 15-bit MAXAGE field can hold (in units of 10 ms). The goal is
for the DSA core to reject ageing times that don't fit with -ERANGE,
instead of truncating them silently.

> diff --git a/drivers/net/dsa/sja1105/sja1105_main.c b/drivers/net/dsa/sja1105/sja1105_main.c
> index 06be555b08351..a99a43fc57fbd 100644
> --- a/drivers/net/dsa/sja1105/sja1105_main.c
> +++ b/drivers/net/dsa/sja1105/sja1105_main.c
> @@ -3100,6 +3100,9 @@ static int sja1105_setup(struct dsa_switch *ds)
>  	ds->mtu_enforcement_ingress = true;
>  	ds->assisted_learning_on_cpu_port = true;
>  
> +	/* MAXAGE is a 15-bit field in units of 10 ms */
> +	ds->ageing_time_max = 0x7fff * 10;
> +

[Severity: High]
Can very large ageing times get past this limit? The commit message
says "the core rejects values that do not fit with -ERANGE". However,
dsa_port_ageing_time() in net/dsa/port.c converts the value into an
unsigned int before dsa_switch_ageing_time() compares it:

net/dsa/port.c:dsa_port_ageing_time() {
	unsigned long ageing_jiffies = clock_t_to_jiffies(ageing_clock);
	unsigned int ageing_time = jiffies_to_msecs(ageing_jiffies);
    ...
}

The inline jiffies_to_msecs() returns unsigned int, so any millisecond
value of 2^32 or more wraps.

The bridge accepts IFLA_BR_AGEING_TIME as an unbounded u32 in
centiseconds. Take this command on a 64-bit kernel with HZ=1000:

  ip link set br0 type bridge ageing_time 429496830

This reaches DSA as 4294968300 ms, which wraps to 1004 ms. A value of
429496730 wraps to 4 ms.

Both wrapped values then pass the new check:

net/dsa/switch.c:dsa_switch_ageing_time() {
    ...
	if (ds->ageing_time_max && ageing_time > ds->ageing_time_max)
		return -ERANGE;
    ...
}

sja1105_set_ageing_time() then programs MAXAGE as 100 (1 s) or 0,
reloads the static config, and returns success. Meanwhile br->ageing_time
holds the ~50 day value. Isn't that the "truncated to a much shorter one,
or to zero, while the request succeeds" behaviour the commit message
says is removed?

This is not limited to 64-bit. On 32-bit with HZ=100 or HZ=250, the
(MSEC_PER_SEC / HZ) * j multiplication in jiffies_to_msecs() also
overflows before clock_t_to_jiffies() saturates. For example, with
HZ=250 and c=429496830, j is 1073742075, and 4 * j wraps to 1004.

The bridge join path hits the same wrap:

dsa_port_switchdev_sync_attrs()
  dsa_port_ageing_time(dp, br_get_ageing_time(br))

So a sja1105 port can join a bridge that already has such an ageing
time, and the shortened value gets programmed.

The wraparound itself is in net/dsa/port.c and predates this patch. Still,
the guarantee this patch claims depends on it. Could the clock_t to ms
conversion in dsa_port_ageing_time() be done in u64, returning -ERANGE
when the result exceeds UINT_MAX, before the min/max comparison? Or
should the commit message be adjusted to describe what the limit
actually covers?

>  	return 0;
>  
>  out_devlink_teardown:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-kbug-l1930-v1-1-5b2ee501f02c%40illinois.edu
