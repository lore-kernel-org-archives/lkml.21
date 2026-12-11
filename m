Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015879;
	b=SBIPz7vjU4YozUo/omcNJcPHEDj4psIzgvvl1BIORl1ORIl2gykN5+/yxKAKFueY1sSb
	 CqiP82WUl87KPDJOPfT7fAgv8nMaCpX0vXMzj+S4vhWxfv0xpquCoeL+r3flnRAgvfOtK
	 lkXuhict+k1nIOBMXyxuFPOTH52Lb2QD5kgdrItByUt6AKgy6vGw79EIuEl4ulmH84IIS
	 UuSLCnthAJosvIDE1eY3DW1Jmp6Kup9YtVukxR1GvY59uqx6ZfPg5WPeXkxTzV374hY2R
	 4Bay95tVejts5D73SU+oIJxF1zD0G9UCmJb6gljEkjLFyBxjxUsRU776ADcsZSDosYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=;
	b=hC4uNvy8KPdoVkoFMXX5/nCG2CmbGkpP4ith1iy9HetnBc4qPAbeVJoNnIqWGmmsKQ8X
	 lIxYzHFfFCCgCC2gN05V5Xp//+1LtElAQRVMi/ss2neLZd71HHcde2sYYcZUqpbZIt4U5
	 Qko6LszLEo9EEYpP8UFpmVR9e7D4JXIqJ1UsL74n62bHpq++T37WvS17LUUhpvmWNHt9W
	 lW5U3gi3C5wVvj/IPj3s7atLvLAo691VH7ZJ+tzB0E/PLmfh91V2EaDXrinvlKxoO8qF+
	 UhZCJbZw7PUzIvb4Q8lZMJ4rtV1OQGIsvckx9PzN3I/HXvvTd2BwXaukwL+NN9caGhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NR9VkKi6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y5R0L1EW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6BB606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B6BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NR9VkKi6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y5R0L1EW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBI8IW8577782
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:04:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=; b=NR9VkKi63w07LOxY
	SnaX1t/04Psa1lzl57H+85seotn79IVvaNDrZN/FKcsp4uWa4yziOQZ4yxWyYhdB
	ZWe2ue/VhhmsfgZMvM13f3BbRpo0BqPFzki7JsENGx+uu/Pz8Pk34UWfNybJRvVA
	xeFpZRusXZwnk/74LapQ6BoRArGN5hAFQ3QhX39uZA6KnL+i5AleNXGZPY764fTd
	i/oiMuUC7/04bGtop//QFLANph8/txhBbiJnZ7olQEwBl6W2yELT4VFOVsFJsVWu
	G8H5iwIin7apYf4RmGLBvMgD5cAnRUc5W0L+eVKo6ePtXZQmBnNfuRcvy9rR7hfo
	IkQo6g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6br6fj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:04:37 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923b512be02so17380336d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797015876; x=1797620676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=;
        b=Y5R0L1EWs1sb8BP91W7GFl4AmS/EC8YMZeT4ClLGSWFbvMsRzm4Iuo1GsYr507/W0R
         TmpRsi9QVoUNxCSRg9LCIC54emEksXxPcc7uXQqSiT3W7m6OruskcrsFRH54rXhFdF6C
         WTqkyxui676Fe1LuN+1jPOLujzhPPq48XTf71CHf1K53WHpPCePd6ap41Jyt0QrYZzoe
         1E6eF9dyidlTEPMhDqZdU7OeH3XzaGchKB+T068roYqLJbXoDx0Ns1ZQkheZziWrhtov
         Ho1LlfjsGKg80GMo4ts5B9bLJ97RiGSwgPFp3/Yg1LKyJhOCekdkC0nY/VCnjDmTiXwN
         wNHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015876; x=1797620676;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StyBwF3bkbP3DvOuEjZvplexculiQu8XLd3t5+pIKoI=;
        b=Au3wg60fzkHGAQ9Aj5XidNbOkxQeeOboiOt+8MGnmBXnZRaSF0oihxhaYvZCP6TuqI
         G6VL9s0uuVtZSHr6xZsKlFkDfUbVg2wU097qQgf3k3wfmRYHbMUnTiJSpnQZ6S0aht+n
         2cma4CAFSsdH4y2Bcng27h3aWyQhQwIXIy/P3+NnhoiJQFPNaIj+MHbIKGYWiIj7UQcL
         SI983Vj/c9g1mWRQ9RUZ/fRPejM0zDcnBZz+EK8f+gzOPGJtK0uemtFWWpDZQT+ITY52
         CKXbpmSwqVxUaA8oV5mOY7oCyFV5c5v6gFImsLIdTp0DNCPnlwt8rpIZVmY7uOBOMEhg
         +8ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGVrE60mDGBHPzQ4fHmqZzArVid4CoKktaeFSSUs+Y/Dv4xlrGSPc4DPVcokzyEO8mshoWezdUaKj1sUko=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bTidz54/LNy1hQDqSQ9bVhXTcXH2ijdO5hlelTprqiIqn1JoL
	dOM4W4oulhVXvIshgfh+7iIrwmt/YGO+Z0Lu4ztT1djOzT8IFhMXbl6yxD/ZjHBAuA7FmH1jlQy
	CYv9qXsXaoR16DI4QXWnyfrpVDN4JBZjFNE3frDhCU3wZ5EDyvRqN01X8MdbzRAqZ96w=
X-Gm-Gg: AZFdTZfG9BjlBmIt+x4ZnLTiAZ9KEgZms/MCKskXzQb4mIQT4LwxL1uytbgqxXMKPon
	givOZklCBttVH6Vj30iAlV3qnjeIw2WnffeDeh67K9PizGPCMSgyEli8NVjyXHOsycLj9ZE+bwD
	crHO8Ltn/Rj/zsKaDIp6Haba6h8S9wovz3nOyHCrX9wMHLhoNgh9Pao8pU85KA1pknWRkan1jvM
	jZ+AXtLHmDEX4a2YtFSlhLdz+0TLpfZMacjBe8IWPhnssJLc+o3mfhYKB7ob2M8SnHPg4Q9jl7N
	9fD68blnq7nCYBikWgmej7/90M4P/NHxDKFZvkq+YAw/gOa9/TqvknQWUPPcHQWEYcISoW7vbb9
	G5feHz4tKTDo/AdjhJP0ozRA3fToRcRXsFoR0BWRNFsE6exEXUtjxVqmwP4/TbDCeYGfL61sJWE
	14OdMQqtrUXNVfLcQG770KD/hHtBuFyn3UPxzx6VrhVBahI9kdeVlgoEGwO4ti0C+uXkPWGhalU
	ALWNdoAvqXCNxHHi2XdGxWfH1XwyHZ8jeKW+nFnO/LUJZEHNumNdw==
X-Received: by 2002:a05:622a:50d:b0:536:1287:552c with SMTP id d75a77b69052e-55e991c115amr62022371cf.22.1797015876426;
        Fri, 11 Dec 2026 11:04:36 -0800 (PST)
X-Received: by 2002:a05:622a:50d:b0:536:1287:552c with SMTP id d75a77b69052e-55e991c115amr62021791cf.22.1797015875773;
        Fri, 11 Dec 2026 11:04:35 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950877sm110080166b.28.2026.12.11.11.04.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:04:34 -0800 (PST)
Message-ID: <7649a629-7d70-4ae3-a04d-654f1b1bf2bc@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 20:04:34 +0100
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
Subject: Re: [PATCH 1/6] i2c: cht-wc: Add Athesi RT80 charger support
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1c4945 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=69EAbJreAAAA:8
 a=niv629CSO499cM3ztgUA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX5TuhBMMElh+Z
 4/xTYJf/FE+ADwo3PNgzKvWe6dfQP9xwoVxeQfRtJPSbYZl+P4UyeaCSVk4Kjajkk0UVxxf3ukD
 z+Utmg1LBQMuSHZ0SbX2P6V5YpZv3SSFVoCyh8HTdjKVrKIHzSf1wUMYzS0s6Cc0xsG5Cr4FZYi
 UfY4CcyA5KZnlb6p7sUh84M5YJUQKNxZuPhBsmuLkHlu977iyyqe9TRZIKgoFT86d+f/hn/zmms
 OozP8DRDS+IpSLR7l6Jae/GIekW2rO9GiHwL7QW7Euc8BDVNB/bQ3WyzInl0yI8PhKmMn4Cyg7e
 Kmp9ZJazHQvBaxNc1PShji/seHORMfEVWnaVnm0xyWbyl1TS6ZMsZbH3qnRG1oQQ2NgxWOBsiji
 1XVO8C+mSneTI7UB1lk2KSbUKK10XXW7rEr6NOBxWxHReRi2qVSIYGtHgfF+Z+F2TXK/tQe/6ca
 4/BHVyADqPA1K1wVPxg==
X-Proofpoint-GUID: VvBQKgJ2mVh5ZAW5H_tBR71qwtbGCYhp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX56aEwsEN+asP
 cztfTqsXaCNHJp3N6paC4XlrgCQLqQv2feOoRqYVsRFVJmCwJEe6cHdUBuUWdDpNb8UvpNZEA7n
 Q7cyl0OBqsMRhuqqEEk8Uj2ghDZ9KOQ=
X-Proofpoint-ORIG-GUID: VvBQKgJ2mVh5ZAW5H_tBR71qwtbGCYhp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110075

Hi,

On 30-Nov-26 11:08, Kennedy Cheskaki wrote:
> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>

Thank you for your work on this.

> ---
>  drivers/i2c/busses/i2c-cht-wc.c | 28 +++++++++++++++++++++++++++-
>  1 file changed, 27 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
> index 0f1701b..22bf83a 100644
> --- a/drivers/i2c/busses/i2c-cht-wc.c
> +++ b/drivers/i2c/busses/i2c-cht-wc.c
> @@ -10,6 +10,7 @@
>  #include <linux/acpi.h>
>  #include <linux/completion.h>
>  #include <linux/delay.h>
> +#include <linux/dmi.h>
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
>  #include <linux/irq.h>
> @@ -423,6 +424,27 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
>  	.platform_data = &bq2589x_pdata,
>  };
>  
> +/********** Athesi RT80 charger IC settings **********/
> +static const char * const athesi_rt80_suppliers[] = { "cht_wcove_pwrsrc" };
> +
> +static const struct property_entry athesi_rt80_bq24192i_props[] = {
> +	PROPERTY_ENTRY_STRING_ARRAY("supplied-from", athesi_rt80_suppliers),
> +	PROPERTY_ENTRY_BOOL("omit-battery-class"),
> +	PROPERTY_ENTRY_BOOL("disable-reset"),
> +	{ }
> +};
> +
> +static const struct software_node athesi_rt80_bq24192i_node = {
> +	.properties = athesi_rt80_bq24192i_props,
> +};
> +
> +static struct i2c_board_info athesi_rt80_board_info = {
> +	.type = "bq24192i",
> +	.addr = 0x6b,
> +	.dev_name = "bq24192i",
> +	.swnode = &athesi_rt80_bq24192i_node,
> +};
> +
>  static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>  {
>  	struct intel_soc_pmic *pmic = dev_get_drvdata(pdev->dev.parent);
> @@ -506,7 +528,11 @@ static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>  		board_info = &lenovo_yoga_tab3_board_info;
>  		break;
>  	default:
> -		dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
> +		if (dmi_match(DMI_SYS_VENDOR, "ATHESI") &&
> +		    dmi_match(DMI_PRODUCT_NAME, "ATHESI RT80"))
> +			board_info = &athesi_rt80_board_info;
> +		else
> +			dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");

Instead of adding a DMI match here, please add a new INTEL_CHT_WC_xxxx type for 
this model to: include/linux/mfd/intel_soc_pmic.h

And do the DMI matching in drivers/mfd/intel_soc_pmic_chtwc.c like how it is
done for the other boards with an Cherry Trail SoC + Whiskey Cove PMIC.

The reason this is done this way is that we often need the match in multiple
places, like e.g. also:

drivers/extcon/extcon-intel-cht-wc.c
drivers/leds/leds-cht-wcove.c

I'm not sure if there is a micro-USB or Type-C USB connector on the tablet,
if there is you like need drivers/extcon/extcon-intel-cht-wc.c support
to send 5V out when a micr-USB / Type-C to USB-A host/receptacle dongle
is plugged in.

Regardless of if this is needed elsewhere, please handle this the same as
the other models for consistency.

Regards,

Hans


