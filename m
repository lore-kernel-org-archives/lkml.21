Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617562;
	b=Ak2QDFHYriw7OtE1rRPXT7ZY/ryAJeNDy0mXBgjpYkCwgdM2kq2yHWCo8Y+QP7/5FFiw
	 JaK8JFwIPTf1MNLYqD6sfUfIEf+rD83YU/KH8bLv0wFQD30h/hdpForF1YEizYQ0RMEZ3
	 CPH0S/ih+3/nEA/9txqyyBcQuUw9tToNnWCC5rTIVW6jRz+DuGir44v89yATAqkUPk9k4
	 RFTR1R4d0lm2pF8LKsMoKqJAxYEM0LTWnpw5UKiQFk1+CmCcOb6S3gYj1yFSgWF5hSUKV
	 9jYvHc2FqcAKwQ5906yJ3k8IwP7kw3cSs544Bx3AKah6ZmFwORhuxRvOeHQ40c7qYwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617562;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=oa+yPhPeSbOFvVNbHNRbWJmmGix3s0SjmL4usBb30u4=;
	b=f1PFbbB3dn7xyT2CGM6pbh+ymIaqqNbb+nf80N6DPYxnpyB6AnsA7bwaDZ8oAbc+w/kP
	 2TIpVrx65/YnRm8zATqvq1lpp0TDZACK7tM7xjNPIgeVmDekM8b6+j3MaSqL7/ghzSJQk
	 Vnkn9dns7TsIv2lMxoZE9QmbkKGytKwL8RMLF6BcGnyXXTOFSuPodL2OWxRmYJOXwAROe
	 fdB564hmVSRG9NsG2M5r/7R+JD+UlJSPphBaGkY1QrPIuJ71ebKIaSWoLxc7ZgBGsGXn4
	 3NSabtwPFy8O8qAZJOiYX4iDuGqiB9wo8NHA/gbvyzvp11k2XYhcGg9DgfjoWzMn3Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Y7OpDOlA;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7C19606A6AB;
	Wed, 30 Dec 2026 07:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C19606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Y7OpDOlA
Received: from [192.168.0.7] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id 83FBA20B7167;
	Tue, 29 Dec 2026 23:59:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 83FBA20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798617556;
	bh=oa+yPhPeSbOFvVNbHNRbWJmmGix3s0SjmL4usBb30u4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Y7OpDOlAfQ2sd01Hm9VWi47DwMmsJqFdY3sns1n3F76Y1ozloS6/ESiMhGhxqcrO5
	 WPLixHcWkOXadEjMkJfeuKoFIdBwnUpTMBoTUSemgegGxF4WRiyMJzRB4vyQWHNq55
	 poGJ4usspV8X/H8qX+bsJJeBKjFt6jhQPX70eYtw=
Message-ID: <e668a5c7-398a-4fce-9dd5-50c2e7adf7f1@linux.microsoft.com>
Date: Wed, 30 Dec 2026 13:29:15 +0530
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
Subject: Re: [PATCH v7 4/6] EDAC/versalnet: Make get_ddr_config() return
 errors
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-edac@vger.kernel.org
Cc: git@amd.com, haydenrinn@microsoft.com, shubhrajyoti.datta@gmail.com,
 srivatsa@csail.mit.edu, michal.simek@amd.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
 <20261229074327.1526185-5-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261229074327.1526185-5-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 29-12-2026 13:12, Shubhrajyoti Datta wrote:
> get_ddr_config() invokes cdx_mcdi_rpc() but ignores its return value,
> and proceeds even if the cdx_mcdi_rpc() returned errors. Also it
> copies the data out of the response buffer without checking that
> the firmware actually returned that much data.
> 
> Make get_ddr_config() return an error code on failures.
> 
> Now if the mcdi rpc fails the failure is propagated to the probe.
> 
> Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---
> 
> Changes in v7:
> Squashed one patch into another and
> renumbered the remaining patches accordingly.
> 
> Changes in v6:
> Add reviewed by tag
> reorder patch to have the fixes early in series
> 
> Changes in v5:
> Fix the error path for the when the get_ddr_config fails
> Update the setup_mcdi instead of the probe
> 
> Changes in v4:
> Reordered from 5/7 to 3/7
> 
> Changes in v3:
> use sizeof outbuf
> 
> Changes in v2:
> New patch added to bailout if the cdx_mcdi_rpc fails.
> 
>   drivers/edac/versalnet_edac.c | 20 +++++++++++++++-----
>   1 file changed, 15 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 16d7e6081f45..e72f7a953be6 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -571,7 +571,7 @@ static const struct cdx_mcdi_ops mcdi_ops = {
>   	.mcdi_request = mcdi_request,
>   };
>   
> -static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
> +static int get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
>   {
>   	size_t outlen;
>   	int ret;
> @@ -583,9 +583,15 @@ static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
>   
>   	ret = cdx_mcdi_rpc(amd_mcdi, MC_CMD_EDAC_GET_DDR_CONFIG, inbuf, sizeof(inbuf),
>   			   outbuf, sizeof(outbuf), &outlen);
> -	if (!ret)
> -		memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG),
> -		       (ADEC_NUM * 4));
> +	if (ret)
> +		return ret;
> +
> +	if (outlen < sizeof(outbuf))
> +		return -EIO;
> +
> +	memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG), (ADEC_NUM * 4));
> +
> +	return 0;
>   }
>   
>   static int setup_mcdi(struct mc_priv *mc_priv)
> @@ -1031,7 +1037,11 @@ static int mc_probe(struct platform_device *pdev)
>   	priv->mcdi->r5_rproc = rp;
>   
>   	for (i = 0; i < NUM_CONTROLLERS; i++) {
> -		get_ddr_config(i, &priv->adec[ADEC_NUM * i], priv->mcdi);
> +		rc = get_ddr_config(i, &priv->adec[ADEC_NUM * i], priv->mcdi);
> +		if (rc) {
> +			dev_err(&pdev->dev, "Failed to get DDR configuration\n");
> +			goto err_init;
> +		}
>   		dtype = get_dtype(priv, i);
>   		if (dtype == DEV_UNKNOWN)
>   			break;

Looks good to me.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

