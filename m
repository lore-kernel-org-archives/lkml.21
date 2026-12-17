Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526874;
	b=XyhAvshxZeU/SShExlVtu6LEgDXoO9MFsnbnG5haLJgjGZV0M3uV97pKhZSb+uEK0DTS
	 mSXvxJft+VU9iBLJp8x4pFlvdki6YJrn2clRFWMXFTgAx06m6GYlHynJwvrlXKX3uv0qh
	 15K8wipnN+Fz7FdeELmYvBtD3Ywe8jIjcoWXvYpGhxUjPoT/NGOEZnmfQ0TAJP8Fcpayo
	 LH0vXzo1Tij8WLtwMdHar/uH87zC0eWYqkgX0E4Tby8sN4aWpCUEvYfJkIVIcxfD+XIiS
	 BWVMoz2ivHSbWvy4vWK56MONMZTl3mU9Ox1eJJPocOvSchKyZGuIJQ1oGHtpirbYcDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526874;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=VEjgr2oIzYa/PfrSfUBFDlc+FQWYnEYePmF4v7n8MZY=;
	b=fuvVf+MDEItm0KTs9EUtWmmVEMz7JTKc0dEyO3prcJd5aQyz+f2Ruy5Fm+RK9ykbgNF3
	 wp8m+xG4gJFslkVlvds5OVZqQFgns2IoAQlNT9V+YLVyQz0CmtMo+ja/RQnSLpT0Zj5b6
	 Vw5XkkyfARUYcddonUuQ3YXMvmpecS5JvOOTmxgE3sFWZIL6++EUHUhIcHRpsshlp1hYj
	 0oeCS4qmYUql6hrbTH1nJcwJyNQOSVP96q/3MVKkUQyZdW4WL1P6UFfaU5OJ+zIhcpUUd
	 U09dZ1QaKu0P1Cv/ck0ELnV0JEAnSCd9x/LYu6Mz/pObYb1bP4O89WRvN2TuKAeXRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Cshz00FG;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19689606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19689606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Cshz00FG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B53F74E41A0E;
	Thu, 17 Dec 2026 17:01:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 72D5160439;
	Thu, 17 Dec 2026 17:01:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DF5E3103C125F;
	Thu, 17 Dec 2026 18:00:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797526865; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=VEjgr2oIzYa/PfrSfUBFDlc+FQWYnEYePmF4v7n8MZY=;
	b=Cshz00FG0tb8QMJQWSJoLXkE3ENWZb1Vg/eaA5OQD8VYSkKLS9feyKihs8CqK0HXLZcts0
	mDI3yvj36ffJiKvmjnOznrlBswuGFP6TvyYJhwW7/MAqICU9hKkxF8KM0UWKihQm7Qi8ps
	8VnlI3FFhgp4/wRV+YqpJOYVb2H7pOoSURe4tWlrcjpxD1Wb1Jy+lW1A+XD3gByDjfqxUP
	jVU2JFvU2siSBud68FQmb7JKDpIQlYTzMJr9zf4wd7j2BG4r8nhI+g9FkI4X30n83JMbKD
	3N58MlRJ+r/4tm3mF7H2Jc+XZZGUSzwyej9BJZrxBuUAl2FHI81D4TvT4BJxhg==
Message-ID: <68968362-a023-483a-a5a7-64c03a028508@bootlin.com>
Date: Thu, 17 Dec 2026 18:00:56 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 3/5] net: xilinx: axienet: Add 10G/25G (XXV)
 ethernet support
To: Suraj Gupta <suraj.gupta2@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Michal Simek <michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 git@amd.com
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
 <20261217072114.3620317-4-suraj.gupta2@amd.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261217072114.3620317-4-suraj.gupta2@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/17/26 08:21, Suraj Gupta wrote:
> The AXI Ethernet driver currently supports only the AXI 1G Ethernet IP.
> Add support for the Xilinx XXV Ethernet IP [1], a 10G/25G Ethernet MAC
> with an in-core PCS/PMA driving a high-speed serial transceiver.
> 
> The XXV logic lives in new xilinx_axienet_xxv.c/.h files and is plugged
> in through an axienet_10g25g_config, so the shared paths need no MAC-type
> checks beyond handling 10GBASER/25GBASER in axienet_mac_select_pcs().
> 
> The GT reference clock is optional, as it is usually a fixed oscillator
> that Linux does not model.
> 
> The rate comes from the phy-mode property, because STAT_CORE_SPEED only
> exists on 64-bit AXI4-Stream builds. Runtime rate switching and flow
> control are not supported, so pause is not advertised.
> 
> The link state comes from bit 0 of STAT_RX_STATUS on v3.2 cores and from
> STAT_RX_BLOCK_LOCK on older ones. Both latch low, so pcs_get_state()
> polls the bit for up to 1 ms to report the current state.
> 
> The ethtool -d dump covers only the registers that every build has,
> because the registers of optional features are reserved when the feature
> is absent.
> 
> [1]: https://docs.amd.com/r/en-US/pg210-25g-ethernet
> 
> Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
*
[...]

> +static bool axienet_xxv_link_up(struct axienet_local *lp)
> +{
> +	u32 off, mask, val;
> +
> +	/* Cores older than v3.2 lack the RX status bit, so they report the
> +	 * link through PCS block lock.
> +	 */
> +	if (axienet_xxv_ip_is_v3_2(lp->xxv_ip_version)) {
> +		off = XXV_STAT_RX_STATUS_OFFSET;
> +		mask = XXV_STAT_RX_STATUS_MASK;
> +	} else {
> +		off = XXV_STAT_RX_BLOCK_LOCK_OFFSET;
> +		mask = XXV_STAT_RX_BLOCK_LOCK_MASK;
> +	}
> +
> +	/* Both bits latch low: the first read after a link drop returns 0 and
> +	 * re-arms the latch, so poll for the current state rather than
> +	 * trusting a single read.
> +	 */
> +	return !readl_poll_timeout(lp->regs + off, val, val & mask,
> +				   XXV_LINK_POLL_INTERVAL_US,
> +				   DELAY_OF_ONE_MILLISEC);

Why ? You may miss a link down, so mac_link_up() isn't called and you end-up
using the wrong link params. It's important we see these transient link
down, and that's why the status is latched in HW.

Maxime

