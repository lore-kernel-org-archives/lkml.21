Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545720;
	b=b2sfif24ar31q1sbQyfoivW8lVwwNFIf1l1OipSII7Y3vAZJG857JKcokThrUCZhtFhc
	 1zeODep32dGluRmCfpq/xeCXTMqPIOYVmvw5RWJY9TwsakVOADtaSXJlzVMLqXHnBp9ez
	 fueSPNDBhwyii3Jo/TjZkCK12QrJyNIydTk9WJzruIgiZaEg+LFcPAFb0fz8E7yUNgyHQ
	 yrz5GUblPycGep/Mxw+Kbfg5UXyObUcjZ+AUIuoTD69+lnKobybUaUVx0hqVq+IhP3P5p
	 YLJLrI59/B3DqNfVqRzWjPi2eU0CKfZ9fBwqSlOVsYjyC0tfPr+o7glxhLxYx/Ks3iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545720;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=t5XxYMlT/hqZYBN1ABz2kcH6qEYVXQV3be1f0y5gHmk=;
	b=AfP6VhyujXhDnKbfBKh8zfgCUHF/eYadDfYhCiTVk9c/f2Qi1H94fVm1bzCZub+1uClW
	 JARK2Ph3vmaGae6EVYPtY/L2w73SPFxAwa3hWoEYYvyLkZc24EoasGsMYdlj+vxdolqSn
	 c3kCA9Y1WHvCfpHyYivPadTDTIoP9Xyla0knIQtDA5t0AgyMLPYD98QI8mZdBMbm7I/Ps
	 64pzuE3oBm5N/v5rbtRQCI/Jl89gtIdyEwU4jUO2bN82mf+iCE8JH1EHfqdhM3rJ0WFfF
	 VSJ4XyEkmJBXT4qdVRHVgzzyjlcmfp+g6wYhbWobo54F7jIvuhyUbTC3lfkwca+UhHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRSDaNDY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FE9606A323;
	Thu, 17 Dec 2026 22:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRSDaNDY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 315361F000D9;
	Thu, 17 Dec 2026 22:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545719;
	bh=t5XxYMlT/hqZYBN1ABz2kcH6qEYVXQV3be1f0y5gHmk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BRSDaNDYFR6gVh1yAjL5OqFu/VPa9alxqXMkcXtUyllnYVHOfSykTn/9GecGVQKvP
	 ekJyQ6izY3T4vZz3MWvBIaC7fv0arL9hBHx26H570Hkmun2LokPmJEFgyEaI/rEWYi
	 PDt/n9Hzro4foG9pDVCty2o2BkKbfkyGTpqigbEVITn/OVEzdOmFTZiEI51XkN0/aB
	 JCak7D4Kyte+giHXLZRdd03JpwbvRXBjPRkMJWRTqij7LYKPlnepmLuysYWApomrso
	 d4SeA5OhhPbX9moFN0SKRzAlrpgKC8bUEWpUGsOfGzHxnLSYu+8GZ49rh92X1D86/A
	 JG7TufqmoNJhg==
Subject: Re: [PATCH net] net: avoid 32-bit overflow in cstamp_delta() and
 inet_fill_ifmcaddr()
From: netdev-bot+sashiko@kernel.org
To: 1045704958@qq.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 22:15:18 +0000
Message-ID: <179754571871.3147.420313491501585220@kernel.org>
In-Reply-To: <tencent_2272E0C5D01C5AEC4E9DDC0575392AD48509@qq.com>
References: <tencent_2272E0C5D01C5AEC4E9DDC0575392AD48509@qq.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch replaces the open-coded `(x * 100UL) / HZ`
  centisecond conversion with `jiffies_to_clock_t()`.

--

net: avoid 32-bit overflow in cstamp_delta() and inet_fill_ifmcaddr()

This patch changes how the IFA_CACHEINFO timestamps are computed in
devinet.c, igmp.c and addrconf.c. The open-coded conversion
(x - INITIAL_JIFFIES) * 100UL / HZ is replaced with jiffies_to_clock_t().
The goal is to avoid an intermediate 32-bit overflow in the multiply on
32-bit architectures.

> diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
> index 1e9d988849c9e..13819fa92c83e 100644
> --- a/net/ipv4/devinet.c
> +++ b/net/ipv4/devinet.c
> @@ -1677,7 +1677,7 @@ static size_t inet_nlmsg_size(void)
>  
>  static inline u32 cstamp_delta(unsigned long cstamp)
>  {
> -	return (cstamp - INITIAL_JIFFIES) * 100UL / HZ;
> +	return jiffies_to_clock_t(cstamp - INITIAL_JIFFIES);
>  }

[Severity: Medium]
Does this change the units of the uAPI timestamps on architectures where
USER_HZ is not 100?

jiffies_to_clock_t() returns USER_HZ ticks. The uAPI struct ifa_cacheinfo
documents these fields as hundredths of seconds:

include/uapi/linux/if_addr.h:
	__u32	cstamp; /* created timestamp, hundredths of seconds */
	__u32	tstamp; /* updated timestamp, hundredths of seconds */

On alpha, USER_HZ is 1024:

arch/alpha/include/uapi/asm/param.h:
#define __USER_HZ	1024

Alpha's default HZ is 1024. With that, TICK_NSEC % (NSEC_PER_SEC / USER_HZ)
is non-zero, so jiffies_to_clock_t() takes this branch:

kernel/time/time.c:jiffies_to_clock_t() {
    ...
	return div_u64((u64)x * TICK_NSEC, NSEC_PER_SEC / USER_HZ);
    ...
}

That returns roughly x, which is in 1/1024 second ticks. The old code
returned x * 100 / 1024, which gave correct centiseconds on alpha. Alpha
is 64-bit, so the old code never hit the overflow there.

On alpha, the reported cstamp/tstamp values would grow by about 10.24x.
The u32 fields would also wrap after about 48.5 days of uptime instead of
about 497 days.

The same unit change affects inet_fill_ifmcaddr() in net/ipv4/igmp.c. It
also affects cstamp_delta() in net/ipv6/addrconf.c, which is used by
put_cacheinfo() for IPv6 unicast, multicast and anycast IFA_CACHEINFO, and
by inet6_fill_ifla6_attrs() for the IFLA_INET6_CACHEINFO tstamp.

The commit message also says:

    Use jiffies_to_clock_t(), which converts jiffies to USER_HZ (100 Hz)
    ticks without intermediate 32-bit overflow.

Is "(100 Hz)" accurate for all architectures?

Would something like div_u64((u64)(cstamp - INITIAL_JIFFIES) * 100, HZ)
keep the documented centisecond units and still avoid the overflow?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_2272E0C5D01C5AEC4E9DDC0575392AD48509%40qq.com
