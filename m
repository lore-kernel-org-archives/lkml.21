Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591529;
	b=5MZBp/IedAxmRyX9oEKql6NoHkXHFgA9TRj/A2UNAghjwKykvME86SxiNbKH9+v131Jw
	 pKwidlo+W6gWH8kBZ/E2LG+fASNXxJVeMRl3V96tMELy9G+mjNveKJ0e45GjRj3ZCgd3W
	 rI6MzjY8NWg1+Ki4AcBjO0nwe5m9tLevSu37kKJ7s3uDPhNMz+uJO4xQ7qFFBC10HwXr0
	 7BWESXKOQP8KFPGOInM4EvEwhZIa26zx7SaQ5iHpYWhHaGO1oynGbq71T6ZTmdcMSTGyE
	 eAD5XCom5ss9jY1mYigvanPAhTIsRP4Njlie0q84pyuHWwNhOKrTvF3VhIpY2oTGclw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591529;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=f4wL8UqlON0o3hMfUc+nadZcLvvCLUmnjcFSsY2l85E=;
	b=yxj2HbQ6DdlGPg0y6vmszRH1m6NR/Gra5tweUACUhOFJhWRObyw0htHYiguiRe5X2vIW
	 VuN/XXJpT6igoREp2uC3AqQKB6+wP0XOk5gMg50rer4Gpapka4rvM1gvmrH5L/mrJgHtw
	 do2HdyfOUW4knqq0mVKTktjNDRw2YYhjpevc+QjPJMKzLshZrNDkT+jTE10ODKLQ0rMqI
	 K5S2kN/Qhq1ORXrX0jZKbBd0ubwE+LL6jZF8cEQyOFxWn2pjdFmTMJ3kTF8hjtyx9xggC
	 C5ON+Ot63AVms4UmhaQODSL1xu3uZ7ivQs2g1Mmj57MoB/ONPxlPZEuHI3LE3unR77g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=PMdKXquf;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B861606A31F;
	Wed, 30 Dec 2026 00:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B861606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=PMdKXquf
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5D74440E04AA;
	Wed, 30 Dec 2026 00:45:26 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 0F6uZ5FncnWM; Wed, 30 Dec 2026 00:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798591522; bh=f4wL8UqlON0o3hMfUc+nadZcLvvCLUmnjcFSsY2l85E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PMdKXquf13nxh59d/SyJPHJu+RwyUQvjjWbJz+QxvZ0iQizJTPRUJK+AYqGPwBzTU
	 09gELocn9rGh/hudLyCORcEIBansJnlU1EVKFHAkXNrGXuvbzGMSgBMm04CFPCQORM
	 qtLP4Q0lCQKdRLBm1kEsVfD/QncDzZSq9uiGFIwM2kHOc3CtBm+SBk0tBaA6gzWpxW
	 6ocHIR2F0KmwqC71CYT+8Bwp/wfai2tma5LQex6k3lQRzZ3b7Q1exwmCEWoTQUQh/K
	 bBqPxjn1EuMMfHxYhQoNkV+dstJgB+47b7CkdeVPhnG9KqQDLNEhen1G3P9cdwK7kS
	 WMT9jtxQ3UyHY5d++StOn8x+Qlvug/wZPLWpQnRbT107nLhf/CKT9Co7EoGOxL5Y0b
	 rs4SPQh7PDnPIP0liSd3j3g/mNfMTasfGeiIED9RBEEB9k1WYElevk2OTAwPaDjBKV
	 DO6nlvFmHtTm9VgmQl1IWUiY8GXqU7Jy9Xk1n+pyvQqf96861dhtwNe0xXvImECCWs
	 TqoXQ+DCo62KVpJkAo4BJguoP15LN44mEOxYZ5nhbo478O95bDMOH1yCj/Ez+Fy+nB
	 Kg6l1xEdisMChsyfwkyp+j40hknxxCdS6yXizPfKjUUALt7gO06kc6RgXcNV1n16YN
	 c1meFzxyMzuLVgm2Q+2IQDGg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id C793040E01CD;
	Wed, 30 Dec 2026 00:45:10 +0000 (UTC)
Date: Tue, 29 Dec 2026 16:45:07 -0800
From: Borislav Petkov <bp@alien8.de>
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Cc: linux-edac@vger.kernel.org, git@amd.com, haydenrinn@microsoft.com,
	shubhrajyoti.datta@gmail.com, ptsm@linux.microsoft.com,
	srivatsa@csail.mit.edu, michal.simek@amd.com,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Tony Luck <tony.luck@intel.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/6] EDAC/versalnet: Fix NULL pointer dereference in
 mc_remove()
Message-ID: <20261230004507.GCazRUE8lrsYnTXgcN@fat_crate.local>
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
 <20261229074327.1526185-2-shubhrajyoti.datta@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229074327.1526185-2-shubhrajyoti.datta@amd.com>

On Tue, Dec 29, 2026 at 01:12:42PM +0530, Shubhrajyoti Datta wrote:
> The number of enabled DDR controllers varies per platform, and the driver
> registers EDAC instances only for those that are present. Teardown assumes
> all of them were registered, so unbinding the driver on a platform with
> fewer controllers dereferences a NULL pointer.
> Detect the number of enabled controllers during probe and use that count
> consistently for registration, teardown and error reporting.
> Enabled controllers are contiguous, and probe fails with -ENODEV when the
> platform reports none.
> Also remove a comment about finding and registering the first enabled
> device as it does not describe the current code.
> 
> Fixes the below crash
> 
> Call trace:
>   mc_remove+0x34/0xa0
>   platform_remove+0x28/0x68
>   device_remove+0x48/0x7c
>   device_release_driver_internal+0x1c8/0x220
>   device_driver_detach+0x18/0x3c
>   unbind_store+0xb0/0xbc
>   drv_attr_store+0x24/0x38
>   sysfs_kf_write+0x44/0x54
>   kernfs_fop_write_iter+0x11c/0x1e4
>   vfs_write+0x188/0x2c4
>   ksys_write+0x68/0x104
>   __arm64_sys_write+0x18/0x24
>   invoke_syscall.constprop.0+0x4c/0x114
>   el0_svc_common.constprop.0+0x38/0xd8
>   do_el0_svc+0x1c/0x28
>   el0_svc+0x24/0x60
>   el0t_64_sync_handler+0x120/0x12c
>   el0t_64_sync+0x174/0x178

No need for that splat - it is clear what happens.

> Cc: stable@vger.kernel.org
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---
> 
> (no changes since v6)
> 
> Changes in v6:
> Add reviewed by tag
> Reordered from 3/7
> 
> Changes in v5:
> Exit the loop at the first occurrence of the disabled controller
> Rename the variable dt to dtype
> 
> Changes in v4:
> Remove a comment as we are not registering only one controller
> Update the commit message
> Reorder to 2/7 from 6/7 as it is a standalone fix.
> 
> Changes in v3:
> Update the commit message
> update the numctrl check
> implement get_dtype
> 
> Changes in v2:
> Adding the device tree parameter was suggested in the review in v1
> https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.com/
> 
>  drivers/edac/versalnet_edac.c | 70 +++++++++++++++++++++++------------
>  1 file changed, 47 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index f9bcb3f978ec..9b1e1b38c032 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -138,6 +138,7 @@ struct ecc_status {
>   * struct mc_priv - DDR memory controller private instance data.
>   * @message:		Buffer for framing the event specific info.
>   * @stat:		ECC status information.
> + * @num_ctrl:		Number of DDR memory controllers.
>   * @error_id:		The error id.
>   * @error_level:	The error level.
>   * @dwidth:		Width of data bus excluding ECC bits.
> @@ -151,6 +152,7 @@ struct ecc_status {
>  struct mc_priv {
>  	char message[256];
>  	struct ecc_status stat;
> +	u32 num_ctrl;

You're adding that here but...

>  	u32 error_id;
>  	u32 error_level;
>  	u32 dwidth;

... there's:

	struct mem_ctl_info *mci[NUM_CONTROLLERS];

NUM_CONTROLLERS needs to go. You can't just iterate up to priv->num_ctrl
sometimes and sometimes up to NUM_CONTROLLERS.

Especially the loop in setup_mcdi() which looks forgotten and probably is
another bug.

If anything, this macro should be called MAX_NUM_MCS and should be used
exactly once in the probe function.

> @@ -435,7 +437,7 @@ static void handle_error(struct mc_priv  *priv, struct ecc_status *stat,
>  	phys_addr_t pfn;
>  	int err;
>  
> -	if (WARN_ON_ONCE(ctl_num >= NUM_CONTROLLERS))
> +	if (WARN_ON_ONCE(ctl_num >= priv->num_ctrl))
>  		return;
>  
>  	mci = priv->mci[ctl_num];
> @@ -646,7 +648,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>  		p = &mc_priv->stat;
>  		memset(p, 0, sizeof(struct ecc_status));
>  		p->error_type = MC5_ERR_TYPE_CE;
> -		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
> +		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
>  			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
>  				adec_data = mc_priv->adec + ADEC_NUM * i;
>  				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
> @@ -657,7 +659,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>  		p = &mc_priv->stat;
>  		memset(p, 0, sizeof(struct ecc_status));
>  		p->error_type = MC5_ERR_TYPE_UE;
> -		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
> +		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
>  			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
>  				adec_data = mc_priv->adec + ADEC_NUM * i;
>  				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
> @@ -775,38 +777,46 @@ static void remove_one_mc(struct mc_priv *priv, int i)
>  	device_unregister(dev);
>  }
>  
> -static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
> +static enum dev_type get_dtype(struct mc_priv *priv, int i)
>  {
> -	u32 num_chans, rank, dwidth, config;
> -	struct edac_mc_layer layers[2];
> -	struct mem_ctl_info *mci;
> -	struct device *dev;
> -	enum dev_type dt;
> -	int rc;
> +	enum dev_type dtype;
> +	u32 dwidth, config;
>  
>  	config = priv->adec[CONF + i * ADEC_NUM];
> -	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
> -	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
>  	dwidth = FIELD_GET(MC5_BUS_WIDTH_MASK, config);
>  
>  	switch (dwidth) {
>  	case XDDR5_BUS_WIDTH_16:
> -		dt = DEV_X16;
> +		dtype = DEV_X16;
>  		break;
>  	case XDDR5_BUS_WIDTH_32:
> -		dt = DEV_X32;
> +		dtype = DEV_X32;
>  		break;
>  	case XDDR5_BUS_WIDTH_64:
> -		dt = DEV_X64;
> +		dtype = DEV_X64;
>  		break;
>  	default:
> -		dt = DEV_UNKNOWN;
> +		dtype = DEV_UNKNOWN;
>  	}
>  
> -	if (dt == DEV_UNKNOWN)
> -		return 0;
> +	return dtype;
> +}

The changes to get_dtype() need to be in a separate, pre-patch.

Also, you can save the dtype into mc_priv so that you don't have to call that
function every time but call it only once, on probe.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
