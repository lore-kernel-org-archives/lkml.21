Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446725;
	b=s3rPZvsjyTQq1L+IRPXKBo/2iQJRaT+M90gVbcEX5z7lwc8I00WXkDvur7hUzgL+/OZD
	 RnF8KApKSyTGK4mBBIvN8IZlyifEPKJqzJ3OxUyw4EQV5EBDpR8F5CJY3pxX0pA9IDkfw
	 7qNZhfOD+6TTSvCbiY+jARXCzWFuXUjvhZuQtTZh8dRApACOhUJb8HUL1aCI//cflBHnR
	 LKr2SgaBZ38deQWVMgtBScYGtHbf9i/E6atY19V4B0lZqaJurJLov1ACQ2SO6507awUJd
	 GhMCO0ePVRrCL3NXneoTL+rbmciHETxtZ8cYLSKxUjt7zL/ptTgi5pdQuVmL22G+mqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446725;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gH3tHqgBDI080yTNhJCEcxZArioz1jLQuE5UuGa+4tY=;
	b=pduWM3mltiYBMAfvpUK1aNu8d2s6lHTOIz0kmVOxh529AlYE7K9r08PIRuc+gL+XMBBC
	 tERhD9WCtbtANSGFivU77Nx7qh+1wQCXr2GQonKEjBLNtrY6GeenZKtP8kOyXB1VJvIXJ
	 5QMMOGgKsWySiGuI7JtqZ9D4t4XE5s5cghc8f1M4mNob6+2g/ywsOP8Mty8turLa0PWCj
	 xeSGFptMAWCDR16VqzNxaGxmGmO4ugEBW+xQkLJ7TYsunKtG9gEI+mIq/UF+DEFExKHfi
	 bz0EY/0xwmAMDQhyfrdVcHLREwN/KVaehs9OmmldubqTEA+gm4zYUS3vgriMQesbOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="igmGi/b/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FCC606A334;
	Wed, 16 Dec 2026 18:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igmGi/b/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499A51F01570;
	Wed, 16 Dec 2026 18:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446724;
	bh=gH3tHqgBDI080yTNhJCEcxZArioz1jLQuE5UuGa+4tY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=igmGi/b/C81ur6USPQrqlb/RxW1eBUN3nvBLsvkKbNCiF1XVXxvJ1dxR+ujGElFMy
	 bhYK6hqVQSy6HBTj3LezNa3mrDfjfTSxth5Dcnx3k5WwGcDEqfAY+DBwT215qclBpR
	 JyFTW8kUlFyVgjIvLHOu+kRtLozGtgxx5bQ829/D4xSmriXlWrwuavJrIHz3mCxidQ
	 Q81FhLAoxAcSuP7T2onK4ZUe+O1C5GJQIPctp2WKqIVlF+Td9XMIMOXMHbLzXhMWBl
	 GrVxhIq5+FmboNGQxQByN6E0pzyNCEsoqqSgeKLce0BJjRzfOJGdh66l4JGmAn0NIv
	 +ENGcEwPX7cjA==
Subject:
 Re: [PATCH net-next] net: stop exposing device base address to userspace
From: netdev-bot+sashiko@kernel.org
To: zcliangcn@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 18:45:23 +0000
Message-ID: <179744672380.3136.2417575681620277201@kernel.org>
In-Reply-To: <20261213224242.1492582-1-zcliangcn@gmail.com>
References: <20261213224242.1492582-1-zcliangcn@gmail.com>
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

- [High] The fix is incomplete: kernel pointers still leak through
  mem_start/mem_end.

--

net: stop exposing device base address to userspace

This patch stops reporting net_device::base_addr to userspace through
IFLA_MAP in RTM_GETLINK replies and through SIOCGIFMAP. Some drivers store
a kernel virtual address in that field. The UAPI layouts and the other map
fields are left unchanged.

> diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
> index c32612840ad3e..9ce85498763f6 100644
> --- a/net/core/rtnetlink.c
> +++ b/net/core/rtnetlink.c
> @@ -1764,10 +1764,10 @@ static int rtnl_fill_link_ifmap(struct sk_buff *skb,
>  {
>  	struct rtnl_link_ifmap map;
>  
> +	/* Do not expose base_addr because drivers may store a kernel pointer. */
>  	memset(&map, 0, sizeof(map));
>  	map.mem_start = READ_ONCE(dev->mem_start);
>  	map.mem_end   = READ_ONCE(dev->mem_end);

[Severity: High]
Does the same kind of kernel pointer leak remain through mem_start and
mem_end?

The commit message gives the reason as "the generic code cannot
distinguish an I/O address from a kernel pointer". That also applies to
dev->mem_start and dev->mem_end. Both are still copied unchanged into the
__u64 fields of IFLA_MAP here, and into the ifmap in dev_getifmap(). The
native SIOCGIFMAP path returns the full unsigned long. The compat path
returns the low 32 bits.

Some in-tree drivers store kernel virtual addresses in these fields. For
example, pcidev_init() in drivers/net/ethernet/micrel/ksz884x.c does:

	hw->io = ioremap(reg_base, reg_len);
	...
		dev->mem_start = (unsigned long) hw->io;
		dev->mem_end = dev->mem_start + reg_len - 1;

and drivers/net/ethernet/8390/pcnet_cs.c does:

    dev->mem_start = (u_long)ei_status.mem;

Other drivers do something similar. sun3_82586.c stores a
dvma_malloc_align() address. a2065.c and ariadne.c store ZTWO_VADDR()
addresses, and 82596.c stores a __get_free_pages() address.

Neither rtnl_fill_ifinfo()->rtnl_fill_link_ifmap() nor
dev_ioctl()->dev_getifmap() checks capabilities. An unprivileged user
could run "ip -d link" or call ioctl(SIOCGIFMAP) on one of these devices
and still read a full kernel ioremap or linear-map address. For ksz884x
that is a 64-bit address, which is wider than the 16-bit base_addr value
SIOCGIFMAP returned before.

Should mem_start and mem_end be handled the same way as base_addr? The
alternative would be to fix the affected drivers so they stop storing
kernel pointers in these fields.

> -	map.base_addr = READ_ONCE(dev->base_addr);
>  	map.irq       = READ_ONCE(dev->irq);
>  	map.dma       = READ_ONCE(dev->dma);
>  	map.port      = READ_ONCE(dev->if_port);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213224242.1492582-1-zcliangcn%40gmail.com
