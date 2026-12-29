Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510354;
	b=sK/nWLfdq3DehOqMSa70z2elQyNWt396L8JqFvKelgnCBIJMoxFBAwn+aAeJt/ct9cxS
	 mo5GSWLGwPNhCLA07kwAOTEzhyfOC8AQ1bXVQz7y6bsAKoG1JRY1zrr/EXIJS2YjENYHO
	 aCCmPpDDZBwocilAFi/ufFkM3IbtwQ7MsMYS1JjE7+ZcrtDb3HYtxN/fvF0iyDTIWlJ8f
	 VwV37xDKYBfV+jpj/kAggZaA8qxI45B4kggHfYY7dEo1fXDZuhyW3A5Tn2rKACTK6fozM
	 scb1FU56QaI+kxX2HN5oAaKbxJgqCYK1UWK8sqzwOXpSedF1O+rXYAY/axT9wMBc9pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
	b=Ms9uL2N1kEUI3XoW6H6hNAu/an2XnN6ROwX7W4C49IXm4EKqinozkMCGAQLQ3UWmGvs/
	 adQNcmn0y7k6Xa7NaTrgM1XOfnLinci0/xX+bQ0w4WuhcABQQLrMow4iCCue4EKVAccPR
	 e2T9/BwjDYPjvxsKEcT1RDrJAGbHdKfpN80pWFISBe7P8KBgwqR9kOXJ3Nc2OXm469k2Q
	 DffJFBTN+8zI8kmL+mc6cUuKr8Iwo4V4Rhh9XGRYslAZY1yPtrcTMDY60N/0w1V3iEryM
	 bgHbgn1V25n6uWvplKoHA+AZMXjebTphYCTEiak/QHqJYR0A6iihMtygH39Rofr+wIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGnUeQOC;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28749606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28749606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGnUeQOC
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92446832f5cso48086356d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510352; x=1799115152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
        b=xGnUeQOCnJkD9sRU5t/V1xGbAi7jE4rzH0Vkw4s0gqCcznmGllcl2XM7EJzINrGJ2t
         eV6PAc1aW/v/+oT0WmuPbwoTI5WJ5E+w9bCgXIEaSFkGpNiw0D0UMC9V4AotFy5HXOeG
         FYb1bbV4iBq7csYY/jL5OKK+hzO+9Pj8F/qmsuahCO0MiTHMocg8vmpJ7pi/bqMDUxFB
         mRWoSeXo+a37Af4JVY3QSKbiEV0ZpMSDcfXj6HOj9tWyTgJ2z2bPBIxK31HMBCsvDmGh
         nLXrFInMhDz4kPXPTSAq11wS+rdWKarASvc12Pd0n5r98Zi20gSPODPg5CpQOdOCE8zN
         LBNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510352; x=1799115152;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
        b=MjV88OiU+ilPAXXeHu2I67IqtI+OF7dYF1bdaO44lfYOw3vDqup/R0KPOJsylTMok1
         ivJDJgkr6BUF0XgyBrhZ4dHW2/qGGaVx/PjKE0Mn6h+E3reeAFeknYL/swgzIFyVuApR
         UWu51IQq8ENOJflG97j4PXZCadawyuYA4bjZm0eGxoUVhaEyp5xp8SaRNHodtjctXLmQ
         +xzR7Sv6epF7EDVta2rPqE+qPI27Y87PqxPNsZN3T5bIMI8tNgvhLaX85s8cvwWEdcA4
         b91/MsCABb4maoTAfTAg1XME2ImEVyHsAuBMPn6UeJlLWfjvIfADjsQt487kkrjVr1iW
         /zgA==
X-Forwarded-Encrypted: i=1; AL+hErFAcZ4lus5/1qrHmnoARy4rqHAMYQZJN/4R090wJeVLduBoxqX9WOiakNe8kICbDHPZqWNH7/HaVh9NPno=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNSp5xVtWLgMOmwbO+S4frJVy3GuwTS8RGED7tPL7Cd8ae2hBW
	h+C6pR0g3mcAA0nYulYgKbqvU3AQS26gM1LbasIzs08jXKxwuipz19gx
X-Gm-Gg: AZFdTZfGAyutK8sJWOJUlQvMr3NhmUz3vTG7rHTV1pZ1gE+3xgZX3MZ2wenYttuq7C9
	y/UqybXtehDFFzOvCmocCK3bZU6caSFQIrEh0sczgciwKDo4tWtl1UAFoG7VrjXIoP0+08rlADU
	1u4iyemASDjFQlp2NLLgj69digXXznXsXL6T3dPVV6fwSUwAVgdnD2P8rt8rHLSZLndXRuXryWg
	l7FY8UwYvxn4Oz5oQCViq6lJyf12h3a+jmJ+H1EYVN58faxZowGGy5lKQQQMYML7CT1OxcVXgUF
	gnJp8iQKQFeCv1HDLwGiiuiaCkGpTPNoVakoVC9nXTdrkRBR1ilz7GTpit6WE6PeseiMcFkYlW1
	5aHhrsY8UbfJo2CbBzgwdXiWwqbTvTWy0fXfqmGHQowj0ytY9LlNAHqM5Lgny6FIsUu3QoZBVvj
	YgNTnx4Vw67bSh24c/nTkJqno6enNYRwfSX/ZXjXu+BJUALxDxIrEGvO086eK15vjeY7R7cf+Th
	spW68+uLKmXSHOfq+eTGEkrCdq9mWnqptdBhf2xSTVK8m2mz28MtNB1bkCaOehFw+rrbCYCU14V
	LsSo3W/Xq2Iy9KD9WWHE7cecOz7yFWX0Fa5wyTS1P6dWYWvCUoeYDmCYAu8dE14jOExbabmKvrp
	GGtjZo7nVqqAxAOb1CVY0NHMOIpT+A/GMH5UUo+sOyvYZMbNiB3B4LpT4yVPz9vZf24uCITSCEw
	==
X-Received: by 2002:a05:6214:62d:b0:924:9f27:42ed with SMTP id 6a1803df08f44-9249fe40d01mr396165566d6.31.1798510352053;
        Mon, 28 Dec 2026 18:12:32 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm249407716d6.10.2026.12.28.18.12.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 18:12:31 -0800 (PST)
Message-ID: <15c89220-6e89-4877-bacd-621053ff8cf4@gmail.com>
Date: Mon, 28 Dec 2026 21:12:30 -0500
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
Subject: Re: [PATCH] iommu/mediatek: Hold a reference to the cached groups
To: mattcabrices@gmail.com, Yong Wu <yong.wu@mediatek.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261226-iommu-mediatek-group-ref-v1-1-d00195c7bf8f@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261226-iommu-mediatek-group-ref-v1-1-d00195c7bf8f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 11:01 PM, Matt Cabrices via B4 Relay wrote:
> From: Matt Cabrices <mattcabrices@gmail.com>

[...]
> Take a reference for m4u_group[], and drop it when the IOMMU is removed.[...]

Can repro on a Moto Pad (2026) MT6835 using a port kernel
(7.4 + MT6835 patches + out of tree decoder + generic KASAN). 

Without the patch the decoder probe fails once and removes its port
devices which frees their groups. The next modprobe gives the observed
behavior, slab use after free in iommu_group_ref_get() from
mtk_iommu_device_group(). With the patch load/unload works, resume/sus-
pend, no KASAN report or warnings.

Tested-by: Haipeng Lin <jimmie.lin@gmail.com>

[...]
> 	group = data->m4u_group[groupid];
> 	if (!group) {
> 		group = iommu_group_alloc();
> +		/* m4u_group keeps a reference of its own: the devices may go and come back */
>  		if (!IS_ERR(group))
> -			data->m4u_group[groupid] = group;
> +			data->m4u_group[groupid] = iommu_group_ref_get(group);
> 	} else {
> 		iommu_group_ref_get(group);
> 	}
[...]

nit: I think the iommu_group_ref_get() is self-explanatory here since
its symmetrical with the else { below to increment the counter for
the cached copy inside data->m4u_group, so the comment could be dropped.

Best,
Haipeng
