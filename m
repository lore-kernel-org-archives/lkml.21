Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300622;
	b=0UVWnmnsbr19FlAV6foorhsPVizouqm4ZJ1Z/FTWQyrwEM5EqRaIafPuNTtK6Tf3Fq7v
	 qs9P9I0sZA6vfvpy2dXJ0px62+BeK49bjkqKG933Ssjn7JDvVh6m5fWgVT0yg5EV2zCMu
	 ArHwqZ173n6kDI1jlmXTekwFUMYc1uRS81UFrepgYNfleL8vYz2m60We6lSBYHm5x+9IH
	 9VBENQ8RbVbLPWZYlNGmsLIoyDM7+j3Ox1fXWRM2Xo5E+IzDRmh0BADrJw8MUxl+IbLsh
	 ddzhQ3nMQOkWKnISgBrt29m17aXS7Jy5sQtPXNQVGiTei7+BOozUBSGk3Ffo2DFZgkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300622;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hE7tTbFSlQ98r2jI5050TEI/OXMC8WLLz3cMBM6Y3o4=;
	b=ZVulDKaiIxjq7Is1LVQ/fS+pzVnP5hqjM66lDisfAdl3gAOFPorTsNbIEdjVVAEV7jVk
	 SiTN7Bifaz/IPy2oiGc+RE6HatuJpneBk484APeit18+y2Y/kyCwpnIN/32IDk5HZnVMM
	 efUW4NblhZeWI7+2vyB57t9aJAF3WU9gKo83r76GvZaYcSeFZ/EnGIzJm4j8RYfhGsjsb
	 jVWGMtHTwdRiDIqfWMH3Ah/+xVczR54Cy6kqX4So1ONNSKl1m72y/z2VP76yzVCTguAcQ
	 Kq3tqD2hfXIMRKFSo1M8TiII4hW7k87DxuXNNE57yiiWqefvmDZuz0PWEHRg2mXhLDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KRrT03/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D5C606A31D;
	Tue, 15 Dec 2026 02:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRrT03/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7E31F00936;
	Tue, 15 Dec 2026 02:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300621;
	bh=hE7tTbFSlQ98r2jI5050TEI/OXMC8WLLz3cMBM6Y3o4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KRrT03/v7JL7ZAjvuOAdYXMUWUwiGrxGJFt7d/OP4cehtXQrr/ccai33Hhubc1CF7
	 2OyqhYY25QZHeGbLOGJxwMERc2TE7ElRerAKUUfN2f/+CpZaNvn2r3QZTPeTuIH50e
	 U97ZOQrcNdwcXLqfQCDVXJFk0OMiH3S6L42ohLJ9DYadTA49UIUoguFC3GnSOXBq9X
	 Y8zevpXwAna07nc07HnMcIVi+pfcFCX3K99wr6iNsR0W/qGZaoB/tn8BbCl3gc8Fti
	 DyiIQ4X2nQklJz4qJKZumon/Yq14wx8Yai507WhTatCwXZLpRehbK7/fAjrX7E0oy1
	 TBxfu+xXRLQSQ==
Date: Mon, 14 Dec 2026 18:10:20 -0800
From: Drew Fustini <fustini@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 5/5] riscv_cbqri: Add CBQRI capacity allocation
 platform driver
Message-ID: <ayChjN8glrlwHnOi@thelio>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-5-bd3fd85c9eff@kernel.org>
 <sashiko-outbox-264936@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-264936@kernel.org>

On Sat, Dec 12, 2026 at 03:28:17AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] riscv_cbqri: cbqri_capacity_of_cache() skips offline clusters
>   at boot
> - [Medium] riscv_cbqri: devm_ioremap_resource() violates permanent
>   mapping lifetime
[..]
> > +	if (!found)
> > +		return dev_err_probe(dev, -ENODEV,
> > +				     "no online hart reports an L%u cache with a cache id for this node\n",
> > +				     *cache_level);
> > +
> > +	return 0;
> > +}
> 
> [Severity: Medium]
> Can cbqri_capacity_of_cache() miss capacity controllers for clusters whose
> harts are offline at boot?
> 
> When booting with maxcpus=1 on a multi-cluster or per-hart L2 system,
> offline harts have no populated cacheinfo during device_initcall, so
> cbqri_capacity_probe() fails permanently with -ENODEV for their caches.
> 
> cbqri_resctrl_pick_caches() snapshots cbqri_controllers once at
> late_initcall.  When those harts are later brought online via CPU
> hotplug, cbqri_attach_cpu_to_all_ctrls() finds no controller for their
> cache ID and leaves them permanently outside resctrl control.
> 
> Since cache_of_set_id() in drivers/base/cacheinfo.c derives DT cache IDs
> purely from static DT CPU and cache nodes, sharing an OF cache-ID lookup
> helper would allow cbqri_capacity_of_cache() to resolve cache_id
> regardless of which harts are online at probe time.

This is a known limit of the initial support.

> > +static struct platform_driver cbqri_capacity_driver = {
> > +	.probe	= cbqri_capacity_probe,
> > +	.driver = {
> > +		.name		= "cbqri-capacity",
> > +		.of_match_table	= cbqri_capacity_of_match,
> > +		.probe_type	= PROBE_FORCE_SYNCHRONOUS,
> > +		/*
> > +		 * The controller is registered permanently into the
> > +		 * CBQRI core for the life of the system. Block unbind
> > +		 * so userspace cannot leave a dangling controller.
> > +		 */
> > +		.suppress_bind_attrs = true,
> > +	},
> > +};
> 
> [Severity: Medium]
> Does devm_ioremap_resource() leave a dangling ctrl->base pointer if this
> platform device is ever unbound or removed?
> 
> riscv_cbqri_register_cc() keeps info.base permanently with no
> unregistration path, and include/linux/riscv_cbqri.h requires the caller
> to keep base mapped for the life of the system.
> 
> Setting suppress_bind_attrs only hides sysfs bind/unbind on this driver.
> Unbinding a managed fw_devlink supplier (such as an interrupt controller
> or clock on a vendor cache node) still triggers
> device_links_unbind_consumers() -> devres_release_all(), unmapping base.
> 
> Because ctrl->base remains live in cbqri_controllers, any subsequent
> resctrl MMIO access, such as reading /sys/fs/resctrl/schemata, will fault
> on the unmapped pointer.
> 
> Using non-devm request_mem_region() and ioremap() and releasing them only
> on probe error paths before riscv_cbqri_register_cc() succeeds would
> satisfy the permanent lifetime contract.

Not a problem. The driver is built-in and sets suppress_bind_attrs.

Drew
