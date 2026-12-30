Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613668;
	b=itVxH9jUyOd3hb6Mg6HWyOx6Uvh63d1OAlobv4jWI1oXeJ1o3Pj2IF2w84ILW2yHZn9U
	 jMvREAodMKng3pk8NCF8fBZjWsj+zDPdByiIBu1D1idAiFDKEo6O/sAghSFcgEdva6aNB
	 IXPCpCDQdVIRUcJyqR5r13+zmJZNhgpaZEAkEiDup2q3EGWVTq+ykOVk3ofMDb2myzpRu
	 fjosQe0FZt7zDNaRncov/OUPvHVNgFOXTW0yPiWTRmQliU5TkaslT4A4cvbYp3fUjzR5L
	 r5H/JZBolaCS0X4NNk7ioap9aspsCgIS6hexvgsI5rSTvwO4DE1UqmxAKmLojlZlJOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613668;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=H7wtpby3HDG5vE/dHb85HhEPNTjIt6Dq2khBWlkD16o=;
	b=BWFPWJj1S0I7W+LJyLy/DH7I/YFqUjMG94L6GnJpMNglWj7gOx1PHpVLjR3GOExP5cVY
	 H4pL+Hq+QQfgXipXGo/Z1P7EB4FnxDAztEvj5w0ChHooJVlRwwDacmxU3lK8tNTFqHhvr
	 1917JW26UTX8wMd6WbAvjo5zOAWZO34alfHlLwNm0TO1N9KMYl5ajDoD8HO7Mo6Qnm1jP
	 mNLb5yLOpmqC9PkTEZOZfJMnfk0RhUNPxay+RVwwqWqlXtLLpSL26wjq35diVDTAQtGef
	 4ze9gj7uX6x7EQDHYW4XjN6WNJmAaYMDKVXwyrs7FflyCvDDGJXAJpGNIVZ+SAo7/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Bwm3qyxG;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E023606A31F;
	Wed, 30 Dec 2026 06:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E023606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Bwm3qyxG
Received: from [192.168.0.7] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id 9585020B7167;
	Tue, 29 Dec 2026 22:54:20 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9585020B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798613663;
	bh=H7wtpby3HDG5vE/dHb85HhEPNTjIt6Dq2khBWlkD16o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Bwm3qyxGliRs7X2urgtD85KOe7uAqvzU4JTVN+n78IsC9n369rtXcC3rxDbk+J7Ry
	 tri7gEoO68Ias0pYAjGWWJ3PoJvR0WwEj9/vzh9sj52jPqOFXQ9NwiwfK76O57JO68
	 RaBUkV6yxFQb3DGzoL3HPA4bOTGy6Vgv2WggDa8A=
Message-ID: <acefd132-30cb-4790-91fa-958a237dce66@linux.microsoft.com>
Date: Wed, 30 Dec 2026 12:24:22 +0530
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
Subject: Re: [PATCH v7 6/6] EDAC/versalnet: Move platform_set_drvdata() to
 mc_probe()
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-edac@vger.kernel.org
Cc: git@amd.com, haydenrinn@microsoft.com, shubhrajyoti.datta@gmail.com,
 srivatsa@csail.mit.edu, michal.simek@amd.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
 <20261229074327.1526185-7-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261229074327.1526185-7-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 29-12-2026 13:12, Shubhrajyoti Datta wrote:
> Move platform_set_drvdata() out of init_one_mc() and into mc_probe()
> so that the driver data is set once during probe rather than being
> redundantly set on each memory controller initialization.
> 
> The pdev parameter in init_one_mc() and init_versalnet() is no longer
> referenced. Remove it from both function signatures.
> 
> Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---
> 
> Changes in v7:
> Squashed one patch into another and
> renumbered the remaining patches accordingly.
> 
> Changes in v2:
> Add reviewed-by tag
> 
>   drivers/edac/versalnet_edac.c | 11 +++++------
>   1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index d9d04c522256..929cbccd9c54 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -890,7 +890,7 @@ static enum dev_type get_dtype(struct mc_priv *priv, int i)
>   	return dtype;
>   }
>   
> -static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
> +static int init_one_mc(struct mc_priv *priv, int i)
>   {
>   	struct edac_mc_layer layers[2];
>   	u32 num_chans, rank, config;
> @@ -947,8 +947,6 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	priv->mci[i] = mci;
>   	priv->dwidth[i] = dtype;
>   
> -	platform_set_drvdata(pdev, priv);
> -
>   	return 0;
>   
>   err_mc_free:
> @@ -961,12 +959,12 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	return rc;
>   }
>   
> -static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
> +static int init_versalnet(struct mc_priv *priv)
>   {
>   	int rc, i;
>   
>   	for (i = 0; i < priv->num_ctrl; i++) {
> -		rc = init_one_mc(priv, pdev, i);
> +		rc = init_one_mc(priv, i);
>   		if (rc) {
>   			while (i--)
>   				remove_one_mc(priv, i);
> @@ -1014,6 +1012,7 @@ static int mc_probe(struct platform_device *pdev)
>   	}
>   
>   	priv->dev = &pdev->dev;
> +	platform_set_drvdata(pdev, priv);
>   	mutex_init(&priv->ept_lock);
>   	init_completion(&priv->rpmsg_ready);
>   	amd_rpmsg_id_table[0].driver_data = (kernel_ulong_t)priv;
> @@ -1054,7 +1053,7 @@ static int mc_probe(struct platform_device *pdev)
>   		goto err_init;
>   	}
>   
> -	rc = init_versalnet(priv, pdev);
> +	rc = init_versalnet(priv);
>   	if (rc)
>   		goto err_init;
>   

Change looks good.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

