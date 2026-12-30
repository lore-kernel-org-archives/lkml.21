Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611202;
	b=DJmLTaey0nmhNcIoH8R9bd8DdhA9ZwmMFbVEObCIxilfzM4bwonFQSIH3xMfuff5cexe
	 On9ZWA+HMVfzvgNMnnNSct+dzeuT4bpWz4U9u0o5eDvEwSMy/Z+AwjW/vMla/rMYXUqrC
	 JbeM7Kxs59pKlh+Bao/NyNeEHfqVgcIc3vFn3vGtQaT9MxnGeYkZQxAWEkJz0D3LBjHED
	 vvuSx5gBundI4zLY3WLlHNVgRm+8S/6OAmvgsgo6CUftY7ZqTKUoFPQ5x+27jmFXiBYIQ
	 eV89OIybYHHV9m/dwCyBeNj2bYS4yNEgxNezR1EVEzQbY5Ygo4ISz/c2O0TfYme5l9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611202;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=VIz5iSbzjcgFEDOamArdx+48BAv76ewtkk1psMzmPl8=;
	b=fKj6oOS62ufIJcfg3jrPPSW3+42su9NsOnzQbet6NtpHd7s7pqNArGUQOOUqeaVUeFHh
	 DZlClWJ4wXJrdGLCyhZSEznYgbRRiqdgINLttNQYud3SO3N5/WSb6PFy9clZtTB4yhyML
	 zMpjbZju2JkGEgPXfaJZxda99L4qzA3/GtNBB7iV6PeXF6qkuG9Eq+KiBJ6/iIEJ+GA+b
	 1pUqYbFBzZX42N09Ysl+omZ5tnF2wE0xGB01EYMg+EwLlxggHdRaWpmNXC5cjBHCW5CBB
	 mSWTW20dv2CRgXrCutOKtiA9SiizjmVHmhBeBxiS1dRpDVMP3eIHKHl0nr7zlKXQ+Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=VqaQjUpS;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73FC9606A31F;
	Wed, 30 Dec 2026 06:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=VqaQjUpS
Received: from [192.168.0.7] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id E56B620B7168;
	Tue, 29 Dec 2026 22:13:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E56B620B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798611197;
	bh=VIz5iSbzjcgFEDOamArdx+48BAv76ewtkk1psMzmPl8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VqaQjUpSP0VIDTZKA9EgEpI5VYU5lJq5GH2Iet23XWAYlh8OOX+UvfwE8xhMmGm+k
	 D83bgo/4HJE3YBfJ7+uWizeoKHX8m8xwxjYss8uw0wtjCdw3asTsCDEPWPdJmrO/Zh
	 Z2JnIZLuClOdbJzUtRX9XpL+qoRyrnzNanuoVQCw=
Message-ID: <3ad2df9e-3b36-4260-88ee-2817dd20febc@linux.microsoft.com>
Date: Wed, 30 Dec 2026 11:43:15 +0530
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
Subject: Re: [PATCH v7 1/6] EDAC/versalnet: Fix NULL pointer dereference in
 mc_remove()
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-edac@vger.kernel.org
Cc: git@amd.com, haydenrinn@microsoft.com, shubhrajyoti.datta@gmail.com,
 srivatsa@csail.mit.edu, michal.simek@amd.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
 <20261229074327.1526185-2-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261229074327.1526185-2-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I have listed some nits below, consider them if you are doing v8.

On 29-12-2026 13:12, Shubhrajyoti Datta wrote:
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
>    mc_remove+0x34/0xa0
>    platform_remove+0x28/0x68
>    device_remove+0x48/0x7c
>    device_release_driver_internal+0x1c8/0x220
>    device_driver_detach+0x18/0x3c
>    unbind_store+0xb0/0xbc
>    drv_attr_store+0x24/0x38
>    sysfs_kf_write+0x44/0x54
>    kernfs_fop_write_iter+0x11c/0x1e4
>    vfs_write+0x188/0x2c4
>    ksys_write+0x68/0x104
>    __arm64_sys_write+0x18/0x24
>    invoke_syscall.constprop.0+0x4c/0x114
>    el0_svc_common.constprop.0+0x38/0xd8
>    do_el0_svc+0x1c/0x28
>    el0_svc+0x24/0x60
>    el0t_64_sync_handler+0x120/0x12c
>    el0t_64_sync+0x174/0x178
> 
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
>   drivers/edac/versalnet_edac.c | 70 +++++++++++++++++++++++------------
>   1 file changed, 47 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index f9bcb3f978ec..9b1e1b38c032 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -138,6 +138,7 @@ struct ecc_status {
>    * struct mc_priv - DDR memory controller private instance data.
>    * @message:		Buffer for framing the event specific info.
>    * @stat:		ECC status information.
> + * @num_ctrl:		Number of DDR memory controllers.
>    * @error_id:		The error id.
>    * @error_level:	The error level.
>    * @dwidth:		Width of data bus excluding ECC bits.
> @@ -151,6 +152,7 @@ struct ecc_status {
>   struct mc_priv {
>   	char message[256];
>   	struct ecc_status stat;
> +	u32 num_ctrl;
>   	u32 error_id;
>   	u32 error_level;
>   	u32 dwidth;
> @@ -435,7 +437,7 @@ static void handle_error(struct mc_priv  *priv, struct ecc_status *stat,
>   	phys_addr_t pfn;
>   	int err;
>   
> -	if (WARN_ON_ONCE(ctl_num >= NUM_CONTROLLERS))
> +	if (WARN_ON_ONCE(ctl_num >= priv->num_ctrl))
>   		return;
>   
>   	mci = priv->mci[ctl_num];
> @@ -646,7 +648,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_CE;
> -		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
> +		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
>   			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
>   				adec_data = mc_priv->adec + ADEC_NUM * i;
>   				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
> @@ -657,7 +659,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_UE;
> -		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
> +		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
>   			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
>   				adec_data = mc_priv->adec + ADEC_NUM * i;
>   				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
> @@ -775,38 +777,46 @@ static void remove_one_mc(struct mc_priv *priv, int i)
>   	device_unregister(dev);
>   }
>   
> -static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
> +static enum dev_type get_dtype(struct mc_priv *priv, int i)
>   {
> -	u32 num_chans, rank, dwidth, config;
> -	struct edac_mc_layer layers[2];
> -	struct mem_ctl_info *mci;
> -	struct device *dev;
> -	enum dev_type dt;
> -	int rc;
> +	enum dev_type dtype;
> +	u32 dwidth, config;
>   
>   	config = priv->adec[CONF + i * ADEC_NUM];
> -	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
> -	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
>   	dwidth = FIELD_GET(MC5_BUS_WIDTH_MASK, config);
>   
>   	switch (dwidth) {
>   	case XDDR5_BUS_WIDTH_16:
> -		dt = DEV_X16;
> +		dtype = DEV_X16;
>   		break;
>   	case XDDR5_BUS_WIDTH_32:
> -		dt = DEV_X32;
> +		dtype = DEV_X32;
>   		break;
>   	case XDDR5_BUS_WIDTH_64:
> -		dt = DEV_X64;
> +		dtype = DEV_X64;
>   		break;
>   	default:
> -		dt = DEV_UNKNOWN;
> +		dtype = DEV_UNKNOWN;
>   	}

nit: Using the variable name 'dt' will reduce the diff size.

>   
> -	if (dt == DEV_UNKNOWN)
> -		return 0;
> +	return dtype;
> +}
> +
> +static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
> +{
> +	struct edac_mc_layer layers[2];
> +	u32 num_chans, rank, config;
> +	struct mem_ctl_info *mci;
> +	enum dev_type dtype;
> +	struct device *dev;
> +	int rc;
> +
> +	config = priv->adec[CONF + i * ADEC_NUM];
> +	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
> +	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
> +
> +	dtype = get_dtype(priv, i);
>   
> -	/* Find the first enabled device and register that one. */
>   	layers[0].type = EDAC_MC_LAYER_CHIP_SELECT;
>   	layers[0].size = rank;
>   	layers[0].is_virt_csrow = true;
> @@ -847,7 +857,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	}
>   
>   	priv->mci[i] = mci;
> -	priv->dwidth = dt;
> +	priv->dwidth = dtype;
>   
>   	platform_set_drvdata(pdev, priv);
>   
> @@ -867,7 +877,7 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
>   {
>   	int rc, i;
>   
> -	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +	for (i = 0; i < priv->num_ctrl; i++) {
>   		rc = init_one_mc(priv, pdev, i);
>   		if (rc) {
>   			while (i--)
> @@ -881,15 +891,16 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
>   
>   static void remove_versalnet(struct mc_priv *priv)
>   {
> -	for (int i = 0; i < NUM_CONTROLLERS; i++)
> +	for (int i = 0; i < priv->num_ctrl; i++)
>   		remove_one_mc(priv, i);
>   }
>   
>   static int mc_probe(struct platform_device *pdev)
>   {
>   	struct mc_priv *priv;
> +	enum dev_type dtype;
>   	struct rproc *rp;
> -	int rc;
> +	int rc, i;
>   
>   	struct device_node *r5_core_node __free(device_node) =
>   		of_parse_phandle(pdev->dev.of_node, "amd,rproc", 0);
> @@ -928,6 +939,19 @@ static int mc_probe(struct platform_device *pdev)
>   
>   	priv->mcdi->r5_rproc = rp;
>   
> +	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +		dtype = get_dtype(priv, i);
> +		if (dtype == DEV_UNKNOWN)
> +			break;
> +		priv->num_ctrl++;
> +	}

nit: 'priv->num_ctrl = i - 1;' will avoid doing num_ctrl++ multiple times.

> +
> +	if (!priv->num_ctrl) {
> +		dev_err(&pdev->dev, "No DDR controllers enabled\n");
> +		rc = -ENODEV;
> +		goto err_init;
> +	}
> +
>   	rc = init_versalnet(priv, pdev);
>   	if (rc)
>   		goto err_init;


Overall, change looks good to me.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

