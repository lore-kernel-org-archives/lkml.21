Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035858;
	b=rdUtW82538x55ght3o6htMoFnnlUsF61cRVc1vFVqUQcME+/a23ekT0R5SsZBEPwy6F1
	 o9vy65RcB3s2XzbwTXxCukh9kxMsndTJgHCBklLZOm7eORl8YplmJvbR8Wdc+gU6JcDWy
	 6odoEoYeW9lFYDVodOAMhWuqYjtt6MHwGJDtta+T1/wJ8fLbayvL/apyC0Uc/KJ9R+zZN
	 kN6h0J7aorxlosg0UMvTh62e2NNrFzAG/gzFK5mkhVzIpofTykAAiQQWC8Y/zoS52g2fV
	 Hv64vAKYrQ2aqRlLR1PCv2wL+ZrXTIgZp3Xz4jiVJtT0g9Ophm1zyD5yh6vTrxx/R7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035858;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=wAsbdiUM0cgyBlgU3Ay1GRrlFAJu85JBG9oA8HWyM3M=;
	b=ix5m8cmLwRR5YySlPewAiPu6C0RauPL9JgjPC74giwN7zZIB8gutaa9dAczLO042kLDj
	 uMzG+XIx1B45L1NlptjmFvMptNCiD3L178r6+n5Aao76QuX5XZBkL+XlsMZKGN80vLuKU
	 SdOYudWesq7TJb/drSfJvag9zx5itWpwSvf+lUV70anevan+tVGBwK/eDjKACYvZkL3Wm
	 jj4T643SvJAIddEa1MYhQbVroNg11yX7HIAeyNQUKE+53+dwecn4T5YQ3lmAcKVAa+sLU
	 oGDiXchqfbK4vHVVkautnZpQQZGAcSaxYqadda5lrMvw39XrT26Reu4g1Pcf1fyFDwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=huW6Md7I;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43E62606A31A;
	Wed, 23 Dec 2026 14:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=huW6Md7I
Received: from [192.168.1.10] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id BC7BC20B7167;
	Wed, 23 Dec 2026 06:24:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com BC7BC20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798035856;
	bh=wAsbdiUM0cgyBlgU3Ay1GRrlFAJu85JBG9oA8HWyM3M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=huW6Md7ItyR5fDf3IVJxpVtts/hoeGbQJ7IT45uBu0WRY/vTzyIIwpFrpYpISSP8V
	 dakCGHb8QrBj1nNPriBO3E7nEsKrqV6dr02vmQk5KY7DujeUgjXxiD1cyYD3LQBglz
	 40NOiEF2qQ8/RsLT2PLGPWya1v1pj8rY65FE6YP4=
Message-ID: <e57da4a8-2e9a-47a4-82c8-8124c3094a51@linux.microsoft.com>
Date: Wed, 23 Dec 2026 19:54:12 +0530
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
Subject: Re: [PATCH v5 0/7] EDAC/versalnet: Fix error handling, teardown, and
 robustness
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-edac@vger.kernel.org
Cc: git@amd.com, haydenrinn@microsoft.com, shubhrajyoti.datta@gmail.com,
 michal.simek@amd.com, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Shubhrajyoti,

On 11-12-2026 17:38, Shubhrajyoti Datta wrote:
> This series addresses several correctness and robustness issues in
> the VersalNet EDAC driver, including NULL pointer dereferences,
> resource lifetime problems, shutdown handling, and probe/remove
> path cleanup.
> 
> The main fixes are:
> 
> * Robustness fixes
>    - Add bounds validation in rpmsg_cb().
> 
> * Probe and initialization cleanup
>    - Move platform_set_drvdata() from init_one_mc() to mc_probe().
>    - Reorder probe flow to initialize MCDI before RPMsg registration.
>    - Remove unused pdev parameters from internal initialization
>      functions.
> 
> * Resource management fixes
>    - Fix error handling in init_one_mc() to avoid a potential
>      double-free by reordering device_register() and edac_mc_alloc().
>    - Replace sprintf() with init_name by dev_set_name() to avoid
>      use-after-free issues caused by deferred kobject cleanup.
> 
> * Code cleanup
>    - Use a designated initializer for rpmsg_channel_info.
> 
> 
> Changes in v5:
> Fix the error path for the when the get_ddr_config fails
> Update the setup_mcdi instead of the probe
> Exit the loop at the first occurrence of the disabled controller
> Rename the variable dt to dtype
> Adapt to the variable change to dtype from dt
> update the return type
> Add a typecast for the len check
> Add review tag
> Update the commit message and add the reviewed by tag
> 
> Changes in v4:
> Remove a comment as we are not registering only one controller
> Update the commit message
> Check the received length against the RPMsg buffer (header and payload).
> Check offset + length against total.
> Treat offset 0 as the start of a new message and reset part_len, so
> one lost fragment does not cause the next valid message to be dropped.
> Check total for the CE/UE error IDs and add MC5_ERR_ID_CE/UE defines.
> Update the @dwidth kerneldoc.
> Reordered the patch
> Move the "ready" check from rpmsg_cb() to msg_is_valid(), limited to  CE/UE
> Shorten kernel-doc for @ept_lock and @rpmsg_ready
> 
> Changes in v3:
> Add reviewed by tag
> Update the commit message
> update the numctrl check
> implement get_dtype
> use sizeof outbuf
> If it is a split message then discard both the messages
> Updated th description to dtype
> Update the memory allocation in edac_mc_alloc
> Update the kfree sequence
> Squash the "EDAC/versalnet: Wait for RPMsg endpoint initialization"
> 
> Changes in v2:
> Patch addition for the rpmsg drvdata race
> Adding the device tree parameter was suggested in the review in v1
> https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.com/
> New patch added to bailout if the cdx_mcdi_rpc fails.
> Sashiko comment
> "This is a pre-existing issue, but are offset and length validated before
> being used as indices?"
> https://sashiko.dev/#/patchset/20260724171945.2812749-1-shubhrajyoti.datta%40amd.com
> New patch to fix shashiko review comment "this is a pre-existing
> issue, but is the per-controller width overwriting the shared
> state for all controllers?".
> Patch addition for the rpmsg endpoint race
> Add reviewed-by tag
> 
> Hayden Rinn (1):
>    EDAC/versalnet: Wait for RPMsg endpoint initialization
> 
> Shubhrajyoti Datta (6):
>    EDAC/versalnet: Guard against NULL drvdata in rpmsg_cb()
>    EDAC/versalnet: Make get_ddr_config() return errors
>    EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
>    EDAC/versalnet: Add bounds validation in rpmsg_cb()
>    EDAC/versalnet: Make dwidth per-controller
>    EDAC/versalnet: Move platform_set_drvdata() to mc_probe()
> 
>   drivers/edac/versalnet_edac.c | 305 ++++++++++++++++++++++++++--------
>   1 file changed, 239 insertions(+), 66 deletions(-)
> 

All changes in this series looks good.

Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

