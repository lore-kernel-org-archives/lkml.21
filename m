Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007024;
	b=obLKhPEzRPtpw6uscIm5h/BZG88SRJTsguh9uXAI9/A8Zq2MrERdQtM1MyJI5gA8vmuS
	 DzGP4GbIjaBLrqcTwDlIpzHjfuFsypQ56XCZVLEFvuvO/FqGHD3VPPcoXrpiVf4T8VN1x
	 kEsu9O5CRbw/jSw0YOqvLiA4nNSJ/ov9bzClOvEciLRXA1HZsCwzYuWOFGi7HOAlTLl2C
	 3i7tM7uPtqLRmPgvFsEQbNByfXyGmBptJY/kkLLWRigZVNndbtc0GTkfu/g7hBugC3ocL
	 lZzGh6qML4TsEw6rHvRkYhwQy0WEdicG+lRJpXCS8P/IL72aBwY3yOIUql0YkqB/FYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007024;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=xht9/GjRz7JPcKxF9hJT9Bdt76+3oyQXSxsjvkrzTgU=;
	b=ZPObkQDAcUn2HJxlNrj9PjdqRtTZQ9woW4hT42DZJ7XTM3XNcjxMr3hHvJW8FT1Cto7a
	 dkhs1GiwvDsXUFELo05jDt9Ll2h5RbHWxGGdGplq66Y3dN6VnG5P5wm6bcvGWhWPhe2C1
	 0i/TAz2W5ZQp3HrHhr/Xa+gtyWEa77a4Nlqj+A9TNSf3s/g9fcuBz5akmIITiNymy8+7o
	 v46MLBOi3z3einPznGmhcVzWD35oyRrOl4WUDWchNEUK8PDb7EmORyssYZZHVwo2Ptq+8
	 mGH4+5LLzpYFcPT0jFPwJQw7RXDBPCZaqI1r1tcgwKXPmW2yFriNhI0P34A+eEcuSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9638D606A31D;
	Mon, 30 Nov 2026 02:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9638D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.102])
	by gateway (Coremail) with SMTP id _____8CxPtNs5AxruyIkAA--.36369S3;
	Mon, 30 Nov 2026 10:50:20 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxNs1l5AxrPyo4AA--.31482S2;
	Mon, 30 Nov 2026 10:50:15 +0800 (CST)
Message-ID: <cc592bb7-75fb-4b1d-8c83-6af643896ebd@loongson.cn>
Date: Mon, 30 Nov 2026 10:47:24 +0800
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
Subject: Re: [PATCH v8 3/4] EDAC/loongson: Get DIMM size from ACPI _DSM method
To: Borislav Petkov <bp@alien8.de>, Qunqin Zhao <zhaoqunqin@163.com>
Cc: tony.luck@intel.com, linux-edac@vger.kernel.org, chenhuacai@kernel.org,
 linux-kernel@vger.kernel.org, Wang Jinwei <wangjinwei@loongson.cn>,
 Dongyan Qian <qiandongyan@loongson.cn>, Chao Li <lichao@loongson.cn>,
 Huacai Chen <chenhuacai@loongson.cn>
References: <20261118030330.25779-1-zhaoqunqin@163.com>
 <20261118030330.25779-4-zhaoqunqin@163.com>
 <20261127232310.GQawoQ3plxyLGp8raz@fat_crate.local>
Content-Language: en-US
From: Qunqin Zhao <zhaoqunqin@loongson.cn>
In-Reply-To: <20261127232310.GQawoQ3plxyLGp8raz@fat_crate.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCxNs1l5AxrPyo4AA--.31482S2
X-CM-SenderInfo: 52kd01pxqtx0o6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoW3Xr1rKw13Aw4ktryfXr1DurX_yoWxWFW7pF
	43ua4Skr4UtrnF9wsavr98ZFy3Z395JF9rGFWxt3yjk3WDX34UXFW5Kr43CFZ8Ar1rKa42
	vFZ8K34kuF1DCFcCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvKb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y
	6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr4
	1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_
	JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU
	0xZFpf9x07jepB-UUUUU=


在 2026/11/28 07:23, Borislav Petkov 写道:
> On Wed, Nov 18, 2026 at 11:03:29AM +0800, Qunqin Zhao wrote:
>> From: Wang Jinwei <wangjinwei@loongson.cn>
>>
>> Add support to retrieve DIMM size from ACPI _DSM method instead
>> of using hardcoded values.
>>
>> 1. Add loongson_get_dimm_size_acpi() to call ACPI _DSM method
>>    to Get DIMM size in MB.
>>
>> 2. Update dimm_config_init() to use the size from ACPI, with
>>    fallback to default 1 MB if ACPI method fails.
>>
>> 3. Add ACPI UUID and DSM function definitions for EDAC.
>>
>> The DIMM size is passed from UEFI through ACPI OperationRegion
>> and _DSM method, enabling correct display of memory size in
>> /sys/devices/system/edac/mc/mc*/size_mb.
> Please, do not talk about *what* the patch is doing in the commit message
> - that should be obvious from the diff itself. Rather, concentrate on the
> *why* it needs to be done and why your patch exists.
>
> It is perfectly fine to explain non-trivial aspects of the code the patch is
> touching but do not regurgitate what it does.
>
> See also https://docs.kernel.org/process/submitting-patches.html for
> additional inspiration.
Understood, thanks.
>  
>> Cc: Dongyan Qian <qiandongyan@loongson.cn>
>> Cc: Chao Li <lichao@loongson.cn>
>> Signed-off-by: Wang Jinwei <wangjinwei@loongson.cn>
>> Signed-off-by: Qunqin Zhao <zhaoqunqin@loongson.cn>
>> Reviewed-by: Huacai Chen <chenhuacai@loongson.cn>
>> ---
>>  drivers/edac/loongson_edac.c | 32 ++++++++++++++++++++++++++++++--
>>  1 file changed, 30 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/edac/loongson_edac.c b/drivers/edac/loongson_edac.c
>> index 4ee9dcb3d5..413ca654b4 100644
>> --- a/drivers/edac/loongson_edac.c
>> +++ b/drivers/edac/loongson_edac.c
>> @@ -13,6 +13,8 @@
>>  #include "edac_module.h"
>>  
>>  #define ECC_CS_COUNT_REG	0x18
>> +#define LOONGSON_EDAC_DSM_UUID "65d0431b-7eb8-46df-b914-b7d568553140"
>> +#define LOONGSON_EDAC_DSM_FUNC_GET_DIMM_SIZE   1
> Are you serious? Can you make that define longer?!?
DSM_UUID looks better. That's a nice cleanup.
> Didn't I already told you to zap all those "loongson" prefixes from static
> objects?
Sorry. Will keep that in mind.
>>  
>>  /* Memory controller index invalid due to inability to read it from ACPI, etc */
>>  #define MC_IDX_INVALID		BIT(16)
>> @@ -68,13 +70,39 @@ static void loongson_check(struct mem_ctl_info *mci)
>>  			     0, 0, 0, 0, 0, -1, "error", other_detail);
>>  }
>>  static void dimm_config_init(struct mem_ctl_info *mci)
>>  {
>>  	struct dimm_info *dimm;
>> +	struct device *dev = mci->pdev;
>>  	u32 size, npages;
> This tree's preferred ordering of variable declarations at the beginning of
> a function is reverse fir tree order::
>
> 	struct long_struct_name *descriptive_name;
> 	unsigned long foo, bar;
> 	unsigned int tmp;
> 	int ret;
>
> The above is faster to parse than the reverse ordering::
>
> 	int ret;
> 	unsigned int tmp;
> 	unsigned long foo, bar;
> 	struct long_struct_name *descriptive_name;
>
> And even more so than random ordering::
>
> 	unsigned long foo, bar;
> 	int ret;
> 	struct long_struct_name *descriptive_name;
> 	unsigned int tmp;
>
> I went and did it for you ontop again.
>
> Please make sure you go over the changes I did and keep them in mind next time
> you send patches.

Thanks. I've gone through your changes already and will keep them in mind for future patches.

[PATCH 1/4]:

1.  Drop text explaining what the patch does in the commit message

[PATCH 2/4]:

1.  Drop text explaining what the patch does in the commit message

2. Reorder the variable declarations

+ struct device *dev = &pdev->dev; struct edac_mc_layer layers[2];

[PATCH 3/4]: 

1.  Drop text explaining what the patch does in the commit message

2. Drop LOONGSON_EDAC_DSM_FUNC_GET_DIMM_SIZE macro

3. LOONGSON_EDAC_DSM_UUID -> DSM_UUID

4. loongson_get_dimm_size_acpi -> get_dimm_size_acpi

5. Reorder the variable declarations

+	struct device *dev = mci->pdev;
 	struct dimm_info *dimm;

Qunqin,
Thanks.

>
> ---
> From: Wang Jinwei <wangjinwei@loongson.cn>
> Date: Wed, 18 Nov 2026 11:03:29 +0800
> Subject: [PATCH] EDAC/loongson: Get DIMM size from ACPI _DSM method
>
> Retrieve DIMM size from the ACPI _DSM method instead of using hardcoded
> values.
>
> The DIMM size is passed from UEFI through ACPI OperationRegion and _DSM
> method, enabling correct display of memory size in:
>
>   /sys/devices/system/edac/mc/mc*/size_mb
>
>   [ bp:
>    - Massage commit message, drop text explaining what the patch does
>    - Zap insanely long define
>    - Zap loongson prefix from more static objects
>    ]
>
> Signed-off-by: Wang Jinwei <wangjinwei@loongson.cn>
> Signed-off-by: Qunqin Zhao <zhaoqunqin@loongson.cn>
> Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
> Reviewed-by: Huacai Chen <chenhuacai@loongson.cn>
> Link: https://patch.msgid.link/20261118030330.25779-4-zhaoqunqin@163.com
> ---
>  drivers/edac/loongson_edac.c | 32 ++++++++++++++++++++++++++++++--
>  1 file changed, 30 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/edac/loongson_edac.c b/drivers/edac/loongson_edac.c
> index d9c86d7e721b..250eba136655 100644
> --- a/drivers/edac/loongson_edac.c
> +++ b/drivers/edac/loongson_edac.c
> @@ -13,6 +13,7 @@
>  #include "edac_module.h"
>  
>  #define ECC_CS_COUNT_REG	0x18
> +#define DSM_UUID		"65d0431b-7eb8-46df-b914-b7d568553140"
>  
>  /* Memory controller index invalid due to inability to read it from ACPI, etc */
>  #define MC_IDX_INVALID		BIT(16)
> @@ -68,13 +69,40 @@ static void loongson_check(struct mem_ctl_info *mci)
>  			     0, 0, 0, 0, 0, -1, "error", other_detail);
>  }
>  
> +static u32 get_dimm_size_acpi(struct device *dev)
> +{
> +	acpi_handle handle = ACPI_HANDLE(dev);
> +	union acpi_object *obj;
> +	u32 size_mb = 1;
> +	guid_t guid;
> +
> +	if (!handle)
> +		return size_mb;
> +
> +	if (guid_parse(DSM_UUID, &guid))
> +		return size_mb;
> +
> +	/* 1 = DSM get DIMM size */
> +	obj = acpi_evaluate_dsm(handle, &guid, 0, 1, NULL);
> +	if (!obj)
> +		return size_mb;
> +
> +	if (obj->type == ACPI_TYPE_INTEGER)
> +		size_mb = (u32)obj->integer.value;
> +
> +	ACPI_FREE(obj);
> +
> +	return size_mb;
> +}
> +
>  static void dimm_config_init(struct mem_ctl_info *mci)
>  {
> +	struct device *dev = mci->pdev;
>  	struct dimm_info *dimm;
>  	u32 size, npages;
>  
> -	/* size not used */
> -	size = -1;
> +	size = get_dimm_size_acpi(dev);
> +
>  	npages = MiB_TO_PAGES(size);
>  
>  	dimm = edac_get_dimm(mci, 0, 0, 0);

