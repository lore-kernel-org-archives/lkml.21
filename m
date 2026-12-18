Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593932;
	b=GBFUJ639BxsuSsF1TtrPYJbmltQW8Qzd+971UjirvnvbaHUwi12wY7S4N3LhH8DOkVkZ
	 D0Cchor9bE2H50B+leJg9P1asFYcTm/SVZLmzhNqtcIuKW4lpZsL5Xrl4iIlu9NJGdBoQ
	 ubTTTPv8BwHDNInl3K0i+2PQUuSlxeuUpaOSNnOJvxEFg6zGrUj8rrX9yrxZ4+e3HWSYQ
	 ac2RKqpx1FlC17ulB7Yl3reiNfjA+OyXejHk59OkUnKX0TUlHtjPoZkwEED1wMX5w1Smr
	 lAaWyxWCcxXXhmPASV5AbtX80Q/5Nm/CjAi3KZSxiXpkyJVMfEt9bu8016PrS3/xMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593932;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OXbBNqr3MjcooBB+f9ldGv14kmtATkxU0a1S4jXbvqs=;
	b=2nKiHbBtVyZIKyJL09a/WjS5XoSzdGbfyow9EuTHYZsJ54tOT8FwUFY8/vq0NJyBmj0o
	 PrFv5yjE4mxkX+ynHzZ/TkGo4EgbkX5QZfWMbNrsgpp+HQQgwpXP0fzekYi9d+Zeg2uQ3
	 Mfr8wG70IoB3O+q/FazQxcZ0LRNffeIsusswAHdcC/d5jEqq0XLqmdP30iBpl3K+ZKLBG
	 6ApH+bagWYpLgDhKEfOCEjzF7wPFYFb65jYP8twe++Mf76vvu3qt2k/7T6XiDCiupVNAT
	 7nKJ56bJvw+o1gec0CYcMpbYqfdBD2hIk5iov4KUDhVoEcCmsEBjbagim0Egth6bGSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAKfgPfe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E9D606A32D;
	Fri, 18 Dec 2026 11:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAKfgPfe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8101F000D9;
	Fri, 18 Dec 2026 11:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593932;
	bh=OXbBNqr3MjcooBB+f9ldGv14kmtATkxU0a1S4jXbvqs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kAKfgPfenrpW5+NPKPItuNffqCsgXefTaup92+ikjkRmRWFLaDvYkbhM7QYLbITr9
	 1GJH8LEdZ3x68W5JMl0RfnX8oVQICdSU5601+Z/eK7QzQfW5sMHVhxD6q6oPpiCmkI
	 RqucMkjMYpANt14i1CL/l7dWnAGWmv35UDPIn2u9WfdVGSRDZndHyOSTAn/411QrbP
	 1v8ivvGVaikFajnqhwYHgIPdXpRVqe/f0gBZlFMskCwDLAw/dH1KAFkIBQyBQTTTVI
	 rX7htyqCgY/rkzlshLGgblW3j0apNOqoCEE2unMvrrNdAyZntaiSbKCbFyNSGhgxwE
	 Qe1zvQX+F+5sw==
Subject: Re: [PATCH net-next v14 02/15] Documentation: networking: Add
 timestamp related APIs to OA TC6 framework
From: netdev-bot+sashiko@kernel.org
To: Selvamani.Rajagopal@onsemi.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 parthiban.veerasooran@microchip.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, richardcochran@gmail.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 edumazet@kernel.org, piergiorgio.beruto@gmail.com, willemb@google.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 jerry.ray@microchip.com, ciprian.regus@analog.com
Date: Fri, 18 Dec 2026 11:38:49 +0000
Message-ID: <179759392999.3147.17284785564974662200@kernel.org>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-2-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-2-75475944266b@onsemi.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] At this commit, Documentation/networking/oa-tc6-framework.rst
  documents six OA TC6 exports that do not yet exist:…

--

Documentation: networking: Add timestamp related APIs to OA TC6 framework

This commit documents new OA TC6 framework APIs for the hardware
timestamp feature from the OPEN Alliance 10BASE-T1x MAC-PHY serial
interface specification. It also documents the existing
oa_tc6_read_register_mms() and oa_tc6_write_register_mms() helpers.

> diff --git a/Documentation/networking/oa-tc6-framework.rst b/Documentation/networking/oa-tc6-framework.rst
> index 2545ef694016f..12d87cfc285bd 100644
> --- a/Documentation/networking/oa-tc6-framework.rst
> +++ b/Documentation/networking/oa-tc6-framework.rst
> @@ -153,6 +153,13 @@ OPEN Alliance TC6 Framework
>  - Forwards the received Ethernet frame from 10Base-T1x MAC-PHY to n/w
>    subsystem.
>  
> +- If supported and enabled, timestamps are stored in the skb. Transmit
> +  timestamps are requested via the TSC header field and read from
> +  timestamp capture register A, B or C. If the next capture register is busy,
> +  the frame is transmitted without requesting a timestamp and the TX
> +  timestamp error counter is incremented. Receive timestamps are
> +  prepended to the frame when the RTSA footer bit is set.
> +

[ ... ]

> @@ -496,3 +503,74 @@ the MAC-PHY.
>  Zero align receive frame feature can be enabled to align all receive ethernet
>  frames data to start at the beginning of any receive data chunk payload with a
>  start word offset (SWO) of zero.
> +
> +.. c:function:: int oa_tc6_ptp_register(struct oa_tc6 *tc6, \
> +                                        struct ptp_clock_info *info)

[Severity: Low]
This isn't a bug, but should this patch come after the implementation in
the series rather than before it?

At this commit, none of these documented functions exist yet:

  oa_tc6_ptp_register()
  oa_tc6_ptp_unregister()
  oa_tc6_get_ts_info()
  oa_tc6_hwtstamp_get()
  oa_tc6_get_ts_stats()
  oa_tc6_hwtstamp_set()

include/linux/oa_tc6.h has no prototypes for them, and oa_tc6.c has no
TX/RX timestamp path. That path would be the TSC header request, capture
registers A/B/C, RTSA footer handling and the TX timestamp error counter
described in the hunk above.

They are added later in the series by "net: ethernet: oa_tc6: Support
for hardware timestamp", and the final code matches what is documented
here. For example, oa_tc6_hwtstamp_set() returns -EOPNOTSUPP when there
is no PTP clock and -EIO when the interface is down.

The documentation build doesn't need the symbols to exist, so nothing
breaks. The docs and the code are only out of sync between this patch
and the one that adds the implementation.

Would it make sense to move this patch after the implementation patch,
or to fold it into that patch?

> +
> +Registers the PTP hardware clock (PHC) with the kernel. Returns 0 immediately
> +when the MAC-PHY does not support hardware timestamp. Otherwise it sets the

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-s2500-mac-phy-support-v14-0-75475944266b%40onsemi.com
