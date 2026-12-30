Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618001;
	b=xCx0Pz8WMOcqHClhUv7pQPZWMTDTfys/LqRwwp392DDv68ji0eXbA/KeI0by7PLJCC9d
	 KFlDj2qPFsLV90U14aGMueCyGeT4Jpaprmg2ikbt4ODpM7QJyPezA2XnyL0cTYn3wU1QF
	 4OignfUQO+BpwVjmLkRiqL+D2zHBlRGyJCMP9XIIRUNUYaJiPnAu98KXX5lmXUtHWn6km
	 YBdOAjmJIn3A9s4FdwWuKr1NOQ2kBof2Bj/YfK7LCJk/GWiuLW6KyhlPdP7fBFXdpxFAp
	 TnZlEADoxRSFBCj7oabfpHobcZ94d2A4SlCU05wRKG8sS0PuJR4s0dZg52Vx71FmV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618001;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=hKzdfjsF/DsRRas4ZJ/ZVBW85nyBUHBGAlif2UYcrvQ=;
	b=oB3ZI2yU4f6su4QojB+MkDdSQwVZlbbLJKidnzmbhII74L5+BQ6YWGWrpPCVbZEta2bt
	 6x3NHoaDLApzDkX5+VcjeQF6n+nMw+ep5Ci8CPGTK1MhfgbJqVjEZPj941dodNGoyT7Pe
	 r0RKhPYGIqt3xf7SQlkYEj9Qo3qnqMQH2wkzXovQsUXDtovT3A5Gkte3NNu3iwEMO9UHq
	 BKhGGJDhl947iYNMrHHjyVQaqREw9WMt1CoBwVWJbs07PTiS6Dvjq3JWmHTgjJSy0vtMr
	 INHtvXpwlMjTG0MBP15utee/557Ve2zAZQCxTKVm1O4qE2CVS8QnaVOJ24TgAicB2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MGxawpk+;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26790606A31F;
	Wed, 30 Dec 2026 08:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26790606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MGxawpk+
Received: from [192.168.0.7] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id C309F20B7167;
	Wed, 30 Dec 2026 00:06:32 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com C309F20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798617995;
	bh=hKzdfjsF/DsRRas4ZJ/ZVBW85nyBUHBGAlif2UYcrvQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MGxawpk+nxhGX2yYWE4OXoYaNPXR1B50OXQ1TAAyvDqDl5tttwmTXptMm5EcQliDX
	 RUfoPOcVvdcRSK9EZMFE7B+SdROsmjArCN/dKZkJ3uobP1Lk9KfRdIt1IluT7cLg3z
	 sS+qEGR39CUPYgnh/SzyHX7/aVEsyeyM1nhGkHG0=
Message-ID: <876fb8b4-a494-4741-bd7f-c51216c85a5b@linux.microsoft.com>
Date: Wed, 30 Dec 2026 13:36:34 +0530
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
Subject: Re: [PATCH v7 3/6] EDAC/versalnet: Wait for RPMsg endpoint
 initialization
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-edac@vger.kernel.org
Cc: git@amd.com, haydenrinn@microsoft.com, shubhrajyoti.datta@gmail.com,
 srivatsa@csail.mit.edu, michal.simek@amd.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
 <20261229074327.1526185-4-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261229074327.1526185-4-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 29-12-2026 13:12, Shubhrajyoti Datta wrote:
> From: Hayden Rinn <haydenrinn@microsoft.com>
> 
> The rpmsg endpoint can be used before rpmsg_probe() completes, and
> can race with asynchronous rpmsg_remove() teardown (e.g. R5 crash
> or shutdown), both leading to use of an uninitialized or freed
> endpoint.
> 
> Add a completion so mc_probe() waits for the endpoint, and a
> "ready" flag so rpmsg_cb() drops DDRMC events until mci/adec are
> set up. Add ept_lock to serialize endpoint access
> across mcdi_request(), rpmsg_probe(), and rpmsg_remove(), clearing
> them on removal if the channel is down.
> 
> Split setup_mcdi() so that only MCDI allocation and initialization are
> performed before RPMsg registration. Update the error paths to match
> the new initialization order, ensuring resources are released in
> reverse order of acquisition and wait for the endpoint before
> issuing any MCDI request. This fixes a  kernel crash where
> mc_probe() would send on an endpoint that rpmsg_probe()
> had not yet created. While at it also update a print message.
> 
> Additionally, use rpdev->ept instead of creating a second endpoint
> in rpmsg_probe(). The rpmsg core already manages the lifecycle of
> rpdev->ept, making explicit endpoint creation and destruction
> unnecessary.
> 
> Cc: stable@vger.kernel.org
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Hayden Rinn <haydenrinn@microsoft.com>
> Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> Co-developed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---
> 
> Changes in v7:
> Merge the removal of the endpoint to this patch
> Use the local copy instead of re-reading
> [Medium] EDAC/versalnet: DMA double-fetch between msg_is_valid() and
>    rpmsg_cb()
> 
> Changes in v6:
> Reordered from 6/7
> 
> Changes in v5:
> Update the commit message and add the reviewed by tag
> 
> Changes in v4:
> Move the "ready" check from rpmsg_cb() to msg_is_valid(), limited to  CE/UE
> Shorten kernel-doc for @ept_lock and @rpmsg_ready
> 
> Changes in v3:
> Update the kfree sequence
> Squash the "EDAC/versalnet: Wait for RPMsg endpoint initialization"
> 
> Changes in v2:
> Patch addition for the rpmsg endpoint race
> 
>   drivers/edac/versalnet_edac.c | 133 ++++++++++++++++++++++------------
>   1 file changed, 86 insertions(+), 47 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index a97ad789b1ef..16d7e6081f45 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -5,8 +5,10 @@
>    */
>   
>   #include <linux/cdx/edac_cdx_pcol.h>
> +#include <linux/completion.h>
>   #include <linux/edac.h>
>   #include <linux/module.h>
> +#include <linux/mutex.h>
>   #include <linux/of_device.h>
>   #include <linux/ras.h>
>   #include <linux/remoteproc.h>
> @@ -148,8 +150,11 @@ struct ecc_status {
>    * @regs:		The registers sent on the rpmsg.
>    * @adec:		Address decode registers.
>    * @mci:		Memory controller interface.
> - * @ept:		rpmsg endpoint.
> + * @ept_lock:		Protects concurrent endpoint access.
> + * @rpmsg_ready:	Completion signaled once rpmsg_probe() has completed successfully.
>    * @mcdi:		The mcdi handle.
> + * @dev:		Platform device backing this driver instance.
> + * @ready:		Flag set once VersalNet edac is initialised.
>    */
>   struct mc_priv {
>   	char message[256];
> @@ -162,8 +167,11 @@ struct mc_priv {
>   	u32 regs[REG_MAX];
>   	u32 adec[ADEC_MAX];
>   	struct mem_ctl_info *mci[NUM_CONTROLLERS];
> -	struct rpmsg_endpoint *ept;
> +	struct mutex ept_lock; /* Protects endpoint */
> +	struct completion rpmsg_ready;
>   	struct cdx_mcdi *mcdi;
> +	struct device *dev;
> +	bool ready;
>   };
>   
>   /*
> @@ -512,6 +520,12 @@ static void mc_init(struct mem_ctl_info *mci, struct device *dev)
>   
>   #define to_mci(k) container_of(k, struct mem_ctl_info, dev)
>   
> +static struct rpmsg_device_id amd_rpmsg_id_table[] = {
> +	{ .name = RPMSG_CHAN_NAME },
> +	{ },
> +};
> +MODULE_DEVICE_TABLE(rpmsg, amd_rpmsg_id_table);
> +
>   static unsigned int mcdi_rpc_timeout(struct cdx_mcdi *cdx, unsigned int cmd)
>   {
>   	return MCDI_RPC_TIMEOUT;
> @@ -521,9 +535,23 @@ static void mcdi_request(struct cdx_mcdi *cdx,
>   			 const struct cdx_dword *hdr, size_t hdr_len,
>   			 const struct cdx_dword *sdu, size_t sdu_len)
>   {
> +	struct mc_priv *mc_priv = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
>   	void *send_buf;
>   	int ret;
>   
> +	guard(mutex)(&mc_priv->ept_lock);
> +
> +	/*
> +	 * The rpmsg channel can be torn down asynchronously (e.g. the R5
> +	 * remote processor crashing or being shut down) by rpmsg_remove(),
> +	 * which clears the endpoint under this same lock. Bail out instead
> +	 * of sending on a destroyed endpoint.
> +	 */
> +	if (!cdx->ept) {
> +		dev_err(mc_priv->dev, "Dropping rpmsg send, channel is down\n");
> +		return;
> +	}
> +
>   	send_buf = kzalloc(hdr_len + sdu_len, GFP_KERNEL);
>   	if (!send_buf)
>   		return;
> @@ -533,7 +561,7 @@ static void mcdi_request(struct cdx_mcdi *cdx,
>   
>   	ret = rpmsg_send(cdx->ept, send_buf, hdr_len + sdu_len);
>   	if (ret)
> -		dev_err(&cdx->rpdev->dev, "Failed to send rpmsg data: %d\n", ret);
> +		dev_err(mc_priv->dev, "Failed to send rpmsg data: %d\n", ret);
>   
>   	kfree(send_buf);
>   }
> @@ -563,7 +591,7 @@ static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
>   static int setup_mcdi(struct mc_priv *mc_priv)
>   {
>   	struct cdx_mcdi *amd_mcdi;
> -	int ret, i;
> +	int ret;
>   
>   	amd_mcdi = kzalloc_obj(*amd_mcdi);
>   	if (!amd_mcdi)
> @@ -576,12 +604,8 @@ static int setup_mcdi(struct mc_priv *mc_priv)
>   		return ret;
>   	}
>   
> -	amd_mcdi->ept = mc_priv->ept;
>   	mc_priv->mcdi = amd_mcdi;
>   
> -	for (i = 0; i < NUM_CONTROLLERS; i++)
> -		get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], amd_mcdi);
> -
>   	return 0;
>   }
>   
> @@ -590,9 +614,12 @@ static const guid_t amd_versalnet_guid = GUID_INIT(0x82678888, 0xa556, 0x44f2,
>   						 0x8c, 0x5b, 0xec);
>   
>   static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
> -			 const u32 *result, int len)
> +			 const u32 *result, int len,
> +			 u32 *out_total, u32 *out_length, u32 *out_offset,
> +			 u32 *out_error_id)
>   {
>   	u32 total, length, offset, error_id, expected;
> +	bool ready;
>   
>   	if (len < ERROR_DATA * sizeof(u32)) {
>   		dev_warn_ratelimited(&rpdev->dev,
> @@ -620,6 +647,15 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
>   	}
>   
>   	if (error_id == MC5_ERR_ID_CE || error_id == MC5_ERR_ID_UE) {
> +		/* Wait for memory controller initialization before handling CE/UE errors. */
> +		ready = smp_load_acquire(&mc_priv->ready);
> +		if (!ready) {
> +			dev_warn_ratelimited(&rpdev->dev,
> +					     "Rejecting error ID %u: memory controllers not initialized yet\n",
> +					     error_id);
> +			return false;
> +		}
> +
>   		expected = mc_priv->num_ctrl * REGS_PER_CONTROLLER;
>   		if (total < expected) {
>   			dev_warn_ratelimited(&rpdev->dev,
> @@ -629,15 +665,20 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
>   		}
>   	}
>   
> +	*out_total    = total;
> +	*out_length   = length;
> +	*out_offset   = offset;
> +	*out_error_id = error_id;
> +
>   	return true;
>   }
>   
>   static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		    int len, void *priv, u32 src)
>   {
> -	struct mc_priv *mc_priv = dev_get_drvdata(&rpdev->dev);
> +	struct mc_priv *mc_priv = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
> +	u32 total, length, offset, error_id;
>   	const guid_t *sec_type = &guid_null;
> -	u32 length, offset, error_id;
>   	u32 *result = (u32 *)data;
>   	struct ecc_status *p;
>   	int i, j, k, sec_sev;
> @@ -655,15 +696,13 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		return 0;
>   	}
>   
> -	if (!msg_is_valid(rpdev, mc_priv, result, len)) {
> +	if (!msg_is_valid(rpdev, mc_priv, result, len,
> +			  &total, &length, &offset, &error_id)) {
>   		mc_priv->part_len = 0;
>   		return 0;
>   	}
>   
>   	sec_sev = result[ERROR_LEVEL];
> -	error_id = result[ERROR_ID];
> -	length = result[MSG_ERR_LENGTH];
> -	offset = result[MSG_ERR_OFFSET];
>   
>   	/*
>   	 * The data can come in two stretches. Construct the regs from two
> @@ -676,13 +715,13 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		mc_priv->regs[k] = result[j];
>   	}
>   
> -	if (result[TOTAL_ERR_LENGTH] > length) {
> +	if (total > length) {
>   		if (!mc_priv->part_len)
>   			mc_priv->part_len = length;
>   		else
>   			mc_priv->part_len += length;
>   
> -		if (mc_priv->part_len < result[TOTAL_ERR_LENGTH])
> +		if (mc_priv->part_len < total)
>   			return 0;
>   		mc_priv->part_len = 0;
>   	}
> @@ -765,46 +804,33 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		 "[VERSAL_EDAC_ERR_ID: %d] Error type: %s", error_id, err_str);
>   
>   	/* Convert to bytes */
> -	length = result[TOTAL_ERR_LENGTH] * 4;
> +	length = total * 4;
>   	log_non_standard_event(sec_type, &amd_versalnet_guid, mc_priv->message,
>   			       sec_sev, (void *)&mc_priv->regs, length);
>   
>   	return 0;
>   }
>   
> -static struct rpmsg_device_id amd_rpmsg_id_table[] = {
> -	{ .name = RPMSG_CHAN_NAME },
> -	{ },
> -};
> -MODULE_DEVICE_TABLE(rpmsg, amd_rpmsg_id_table);
> -
>   static int rpmsg_probe(struct rpmsg_device *rpdev)
>   {
> -	struct rpmsg_channel_info chinfo = {
> -		.src	= RPMSG_ADDR_ANY,
> -		.dst	= rpdev->dst,
> -		.name	= RPMSG_CHAN_NAME,
> -	};
> -	struct mc_priv *pg;
> -
> -	pg = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
> +	struct mc_priv *pg = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
>   
> -	pg->ept = rpmsg_create_ept(rpdev, rpmsg_cb, NULL, chinfo);
> -	if (!pg->ept)
> -		return dev_err_probe(&rpdev->dev, -ENXIO, "Failed to create ept for channel %s\n",
> -				     chinfo.name);
> +	scoped_guard(mutex, &pg->ept_lock) {
> +		pg->mcdi->ept = rpdev->ept;
> +	}
>   
> -	dev_set_drvdata(&rpdev->dev, pg);
> +	complete_all(&pg->rpmsg_ready);
>   
>   	return 0;
>   }
>   
>   static void rpmsg_remove(struct rpmsg_device *rpdev)
>   {
> -	struct mc_priv *mc_priv = dev_get_drvdata(&rpdev->dev);
> +	struct mc_priv *mc_priv = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
>   
> -	rpmsg_destroy_ept(mc_priv->ept);
> -	dev_set_drvdata(&rpdev->dev, NULL);
> +	scoped_guard(mutex, &mc_priv->ept_lock) {
> +		mc_priv->mcdi->ept = NULL;
> +	}
>   }
>   
>   static struct rpmsg_driver amd_rpmsg_driver = {
> @@ -981,21 +1007,31 @@ static int mc_probe(struct platform_device *pdev)
>   		goto err_alloc;
>   	}
>   
> +	priv->dev = &pdev->dev;
> +	mutex_init(&priv->ept_lock);
> +	init_completion(&priv->rpmsg_ready);
>   	amd_rpmsg_id_table[0].driver_data = (kernel_ulong_t)priv;
>   
> +	rc = setup_mcdi(priv);
> +	if (rc)
> +		goto err_alloc;
> +
>   	rc = register_rpmsg_driver(&amd_rpmsg_driver);
>   	if (rc) {
>   		edac_printk(KERN_ERR, EDAC_MC, "Failed to register RPMsg driver: %d\n", rc);
> -		goto err_alloc;
> +		goto err_reg;
>   	}
>   
> -	rc = setup_mcdi(priv);
> -	if (rc)
> -		goto err_unreg;
> +	if (!wait_for_completion_timeout(&priv->rpmsg_ready, MCDI_RPC_TIMEOUT)) {
> +		dev_err(&pdev->dev, "Timed out waiting for RPMsg endpoint\n");
> +		rc = -ENODEV;
> +		goto err_init;
> +	}
>   
>   	priv->mcdi->r5_rproc = rp;
>   
>   	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +		get_ddr_config(i, &priv->adec[ADEC_NUM * i], priv->mcdi);
>   		dtype = get_dtype(priv, i);
>   		if (dtype == DEV_UNKNOWN)
>   			break;
> @@ -1012,15 +1048,18 @@ static int mc_probe(struct platform_device *pdev)
>   	if (rc)
>   		goto err_init;
>   
> +	/* Flag the driver is initialised and ready to process DDR events */
> +	smp_store_release(&priv->ready, true);
> +
>   	return 0;
>   
>   err_init:
> +	unregister_rpmsg_driver(&amd_rpmsg_driver);
> +
> +err_reg:
>   	cdx_mcdi_finish(priv->mcdi);
>   	kfree(priv->mcdi);
>   
> -err_unreg:
> -	unregister_rpmsg_driver(&amd_rpmsg_driver);
> -
>   err_alloc:
>   	rproc_shutdown(rp);
>   

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
