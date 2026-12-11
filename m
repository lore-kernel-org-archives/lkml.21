Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010483;
	b=h7n3/rmSoEeOwWZjgIW+7JNSAzZm0PWwtSE0LihXJl/Zzz/IcuTkP7DntD4Y6Zyy6kvs
	 pjas78ADYORSLSn2woHOUy7Je/c3O03K+G0iatD/l48ea1VhespOpcqtTJpMZx8seQ2xH
	 ptInINJpblJj2Oo7NF8kf7Lr4/XSoDTVJ1+Z7j9S0GTfsp6vGD9J8CPSUxihSbYvWFqZX
	 Fn5Dpny+wqmeI8GKfeV6FvMypeROjESArkQ4hnR/NgGWD7WK31u4q9SLxrGgKkOqEvqqE
	 gq5qatflJFTwz4yILtYli1USVJ+RxSB19NACD8L6GqpyiXoBB10YutiaAKXqP3lqGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010483;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6Mr+bDkKRnf2PwOfe/ajR+NGuMJZJoqbKYIA1ScRsfI=;
	b=lrRZOVeVT1AXUt5MsrzDrxmgXH8CFLe7n22cMXAIvJvvHc45zzSpctqSFf6C+9EQ/6rZ
	 BqcCy/XZVGfb9KxareD3C0HDU3Tc8N9vNsQI8MKhqnHUV6qI5FKsCGy4hIDv3dz997NvT
	 cnRQQ62/DuDXlaSth+RJppGo2j0mWnhiI3Z5aW/pC6zCKWvlm1VVtnGvWAOcfGYotH4sK
	 xqqy/hWFU+7d+Tyyu+DA6I2obcbgCQxh2kCa28MSn2xISrK8eM8xozEEEijwR0+zkbJwn
	 7n/8nI9k6fn4tfWWuPPHT2NrMd5rzdGdwsTPsdEkkbgA1jfD1ryBGNNFF0wQbt1DW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Il+BsxVE;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60167606A31A;
	Fri, 11 Dec 2026 17:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60167606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Il+BsxVE
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 6651640E01B5;
	Fri, 11 Dec 2026 17:34:40 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id lVWsmQr3zSKK; Fri, 11 Dec 2026 17:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797010476; bh=6Mr+bDkKRnf2PwOfe/ajR+NGuMJZJoqbKYIA1ScRsfI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Il+BsxVEzhLoJ3XMYMHuJOccnci15gUgTeLLVIRKB68h8fkg+zpcIT2QQXQbSKTOR
	 2SgCpv5d8WHI5+rUGmgElTS03FyCwZRljBe5lXdwLD4GoruUEk30M0pUMdswGGiowE
	 rSYcV4+/UnwfK86w3vCbx/apmuJgz7jTQHZCwjArdhA0B/Sj+Yn662jVA3cINx9bTK
	 jQR624j9TlKHEZbFTxemFNmY/4R+FTMZNlOsi7v4bbWltjzTv+vzf2jBjckrVUd2mm
	 KkM9QpsmxQCgQp60jDHU1qj6HmLcnAFf3bmbYBru99JIG3n1Ff+zmztct161tMena5
	 /4KENBWvbSlJZh3qfG9b5pvmc+o3as9eDbiygOnJux852Gr8X8A6bi90+F05S9TWhw
	 pN68SXVwTC4WDpw8NgNEFgSQTYk+Mn1UhtTqoH4uCSwSIqQ4it2++7QepZ/xc5gIEi
	 vo7Qs59Pa7sZpy+rUymdye0Cen2OHmYv2FQx0sbb2jdNWKd9gnjGKvVKn+mDetwX2G
	 WBurnZFVlfMppldkfOpULk9YphxZHJ+QUV2H6Qnp/MOHwRw2atLnFrrf3BLEXusR1B
	 opoHuAFqw9kZcYtJsKfiHGX/iW5dw2TF2jMjSoOXd7dvNDxdqj3WyCHOSw7T6h7icr
	 r6MU5eGZPmSGR0QQreI1FRd4=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 141D740E0225;
	Fri, 11 Dec 2026 17:34:25 +0000 (UTC)
Date: Fri, 11 Dec 2026 09:34:22 -0800
From: Borislav Petkov <bp@alien8.de>
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Cc: linux-edac@vger.kernel.org, git@amd.com, haydenrinn@microsoft.com,
	shubhrajyoti.datta@gmail.com, michal.simek@amd.com,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Tony Luck <tony.luck@intel.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v5 1/7] EDAC/versalnet: Guard against NULL drvdata in
 rpmsg_cb()
Message-ID: <20261211173422.GCaxw0Hu98h0SaN8Qb@fat_crate.local>
References: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
 <20261211120936.1762656-2-shubhrajyoti.datta@amd.com>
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
In-Reply-To: <20261211120936.1762656-2-shubhrajyoti.datta@amd.com>

On Fri, Dec 11, 2026 at 05:38:07PM +0530, Shubhrajyoti Datta wrote:
> The rpmsg core creates its own endpoint bound to rpmsg_cb() in
> rpmsg_dev_probe(), before rpmsg_probe() runs and attaches mc_priv via
> dev_set_drvdata(). A message dispatched to that endpoint in that
> window would dereference a NULL mc_priv and crash.
> 
> The same race exists on the teardown side: rpmsg_dev_remove() calls
> rpmsg_remove() first, which clears drvdata back to NULL, and only
> destroys the core's default endpoint afterwards. A message arriving
> in that window reaches rpmsg_cb() with drvdata already NULL.
> 
> Check for a NULL mc_priv in rpmsg_cb() and drop the message instead
> of crashing, in either window.
> 
> Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---
> 
> (no changes since v4)
> 
> Changes in v4:
> Reordered to 1/7 from 4/7
> 
> Changes in v3:
> Add reviewed by tag
> 
> Changes in v2:
> Patch addition for the rpmsg drvdata race
> 
>  drivers/edac/versalnet_edac.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 729cf66c5c79..6965c7bdc919 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -597,6 +597,12 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>  	const char *err_str;
>  	u32 *adec_data;
>  
> +	if (!mc_priv) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Dropping rpmsg message, driver not ready or being removed\n");
> +		return 0;
> +	}
> +
>  	if (*(u8 *)data == MCDI_RESPONSE) {
>  		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
>  		return 0;
> -- 

Sashiko has a question here:

https://sashiko.dev/#/patchset/20261211120936.1762656-1-shubhrajyoti.datta%40amd.com

And note that you don't have to rush the fixes. If they are important fixes,
they will get routed to stable.

And fixes which need to go to stable need to come first in the set and have
Cc: <stable@kernel.org>

I see only patch 3 so is that the case? Or others too?

If so let's sort them properly first after giving folks several days to take
a look.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
