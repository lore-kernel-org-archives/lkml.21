Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648218;
	b=CLAnTJUP0qXzs5XdcgGdiKXrl01VwslqaKXvxEohOqn0URC8QNIAQa7svsKq3uqtxWnD
	 WCfNKndRS1i87bSWru+nmu0g8ZMIuC/TxT57qX+HzrC2iBn84EpyNGwnPoJJ4ruj9+juK
	 AOhi9TE7im1ajOH//pmCHXOu8DPHBsQbm6+OuYSc30gVdrLeTRHL8bhYl1DInIdNLR+Ac
	 +WOJfUGo6NkZz0CaIASRAQ3K5GIb5gN8uzXrDufXxzeLMXJFX9Yl/CuyXWUpneED94j8G
	 1DJ6qzUh2EKSOajMrVmRfQLA/AiI+Iwaj9WaX4xPGA0VxgwYhoOpbeLfZ2g8gjlLyVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648218;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h6PSXIfflYVbShqmcGTEH2zpuc97WuWRCNSwzvaaAG4=;
	b=FBm8KHiguSPixbnSu8w+cj1vDcdlcfDgBqz2lMWBDccQB1B3hgWcsbjidIM1IJJc7RZ5
	 VFNF5kjAvSuZW/v6smkm7XVAC0QnWLH5zUD3W6skyfwdgeB/1TVZi8bUGXvhnJxN8872h
	 fwo6lQiqxO4hUeUbrai0iarEvcCKcSvseujutH8g31WUnupLhOoABE7o5v+noLnDSVIx2
	 Jbh5RTY6n1sYkUn4Bb+rbjHVPhU49OlXpEiK1Ebyn5lSUk0Z/ViXhK2GUXJmsSF++S+hG
	 h7YpdiydPprTWn/8VBLj4oXoTb9PU2Yp62QAnaXohe7c8S8SnILOOiBJ9/O08aOvIKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxgWVwRb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I/0etBOk";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245F5606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245F5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxgWVwRb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I/0etBOk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQDcT1408902
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:56:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h6PSXIfflYVbShqmcGTEH2zpuc97WuWRCNSwzvaaAG4=; b=BxgWVwRbxC8WZwl8
	Thn1bYmT6YcNGqofpXDfmoS8aqlQK4SqueLJ7gYySgIpoI9gp7sRq3pKgt0z4ihz
	TKkI5SIo0Rga6a05rO/MjcIYnLusGi+FTRbUudmU8S/26g+hd2dLghW+KWBJZGaH
	Ir0celVKWbaqqDFUd2tJLeVjJM8vcqGrZnYUUF9M+VV/U3xvQb1ZSdXm+e/TQHyP
	N0auEGgoMkXtuQ1+xtK6YoZJD89JiRrX7HvpoE/0vaUfFeVEX84gvLjjPWU+OjzC
	j0fo7dJ2UeoD0Rik7Trq1lRkwzpI2axT1sgkpit46hVuK1UnRntc5nKHkCq/WVLE
	f7angA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvymsy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:56:57 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso5547902eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648216; x=1797253016; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6PSXIfflYVbShqmcGTEH2zpuc97WuWRCNSwzvaaAG4=;
        b=I/0etBOkZDskY3Y//SgWugNTmGIArNox5cre0yB4OQn2iIdvUld+woPKLcTt3cpGOQ
         XDgRuVenO0BP+iFoDsiEgswVKkecyoXDC3SMvGhKtiKk7G16FmHLW/5553uYVhYZpuNy
         oQcIIbdh+UVz07SzA2Pt9n8pqKlzVI7VU67E2xQCFgnsnNxOxFJNhYMGy0jQdsyzJU94
         9UcqwObOex5NcLsUjefgFl5APP6R1qTUzOv5cjPM1dU+1fJfhqv4N6Mctg8wBAXnzFzh
         pEMji+HY/G0w8zjS7LPG0OC8QCIKRn9oPG/Z5PDGdQ/XxBORcTZlFrJI1rui2I6sZ5+s
         X3kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648216; x=1797253016;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6PSXIfflYVbShqmcGTEH2zpuc97WuWRCNSwzvaaAG4=;
        b=pakLl3olsMY4Y/ouJsp7Ko2vjG0OVcZTkXAXRrhOuORlVLx+8gO/lMzCJByIV7w08k
         +n5d6yTvECiwq9MlrAMZcwUptjlqnYZlU9U9P/a8udIrLKYbdDkzLWq5ab0q7ko81GT+
         3+VOdxLTPkpAL4NnvxF4AgsOg0yOoHOEyDHModl4neZE71mNHb7n2IzFnCFxxjctRfb8
         kumQuN27vaz94kaTTjzLb8yUmcBRSkVmLZPSVw3ierheh96qZY8ZuNhIo2w3Qvemp+n0
         Mg9ZvhpfDjiEUEVe6V0HrZGgXe53x00d/2VsHCMTlqxuDw9OQ8rYmO/LO1ZcRFTJ6YTB
         ymbA==
X-Forwarded-Encrypted: i=1; AL+hErHUqG4+jvsZ30V+G2Svo8Cu5j3rbLh2ssriGrVO1Fcr3AP929Vki4da+TbxyY2WuFQGRgs1cFoXmFniEtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhU6rWuJxGzpe4fgObkWq3027AVTVK9vGNVhsP199x9I7iJTGZ
	qUkbDU5FfJbJoX22nnj5bt9887E86ohAJnmto3LuUgu4am8InR1BKBZe8pWLwec480aANB1K4CN
	Fve6amtFwvHJG31cDjbdQHDbYEaHRCRuFANm6Spr+XVoZB+B+sm8yMvONxPVsNWf2sQ8=
X-Gm-Gg: AZFdTZf+Hmymw2RJCa+UTuRCbCMe5grXSOsH2C23Jk2h6vxxMgKxm5ervZFA1zDzwoa
	aVd6BDjlOw0vuld99FFdRmI+fHUZ0lJo1bsTr68e6gthDO2cl0dWf+xvuXUaag2XJ1rZmQNsQth
	IicqoSjqplh7Q4Fdsvfnp8g+bd2xqCkzqmWa+Dm8amTdc/kpQOpV8tkIZpPvJTSua1bfgrTrFYf
	aTRZsF3hpF8Xlp9hTDhnCRon5djKBEIMPEztOPTwFOSQb4+cYC9Ep5Ely7CKA65rF+f5fnQvj/g
	wTK4+vnoBjBghSjRPL/HtQQ1+rDoCo0YpZcB68iHgaZ8XH1OU4UV8L4xpNVG52AyH03YI61bP13
	MidwcuEE/NVhmNn2zSJan+D1osa4S+v8DncmsIyUDFtcHnvZCXKzuk/ot4N9WNvWSf0jc2PMp/d
	MbNfvy
X-Received: by 2002:a05:7300:a225:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-3875210ab65mr10823912eec.22.1796648216006;
        Mon, 07 Dec 2026 04:56:56 -0800 (PST)
X-Received: by 2002:a05:7300:a225:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-3875210ab65mr10823865eec.22.1796648215270;
        Mon, 07 Dec 2026 04:56:55 -0800 (PST)
Received: from [10.204.101.12] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm37930926eec.17.2026.12.07.04.56.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:56:54 -0800 (PST)
Message-ID: <13f6cdc4-5134-49b3-8093-1dfd649047e9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:26:44 +0530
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
Subject: Re: [PATCH v8 4/4] iommu/of: Add support for "iommu-ranges" on a
 device node
To: Will Deacon <will@kernel.org>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel
 <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org, virtualization@lists.linux.dev,
        devicetree@vger.kernel.org, kvm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
 <20261120-add_iommu_ranges-v8-4-d90486973b73@oss.qualcomm.com>
 <axLKw7wKrpuBUx4A@willie-the-truck>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <axLKw7wKrpuBUx4A@willie-the-truck>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: AANW1ZMhqlr-qV6Elx9aIbLNoZkdaY-G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX5agv1a2xU6AG
 bInckxvrEDX3jE7qwI+vvQZ6ycwSfkfgGJQznfLCnpRfc7y9fq+8a86H4frNKaIofdKXB6HybL1
 ZVgkOBAwY8FwW7PdBorNX82/FDzt+kk+CKZP4pbT2ey/5c1xOOxMlFERoj+fVTxGdM91PssHiFJ
 ymkQbGhK4VXiKIgrujqP5G1YI/yLSJOfPrQbORUh+5T7DJuCrMhS0QuJDierZdb8ufjRyeHSesS
 5D2G72IiXuSI6ORUvwWHc0frGgJaRz4Uv+9sYb3YmN4eEXc9uu/qjIZW+nye6SPa81andw3pOvM
 VGVvvF1NH1yZrHLb5Jn+nu7hM2OLPezfgDmt6DwsnaAHrF4yDVmYY8Ce7WFvpdmC62Y5bQEEb4E
 Vx9q34dPcCuQIF4KJqKOY/Laujn0BRd6rXfuda6AF6Y6lflIHzXz8qIV60WLa1ktcYHPC3VB9FZ
 jFYW0jRwo4aLvduX3Qg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16ad19 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2Jkhp5sGFY-Eil9ERPMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: AANW1ZMhqlr-qV6Elx9aIbLNoZkdaY-G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX39cL4bd8YtLz
 1lglU4b1+IVcVoS6sJC8R/790OQSsmlMHPfQ3LqQupg0sJ6eo3xaUMi7iXSigrdkItvCLzDZ6vo
 HRdc6XKqzUJrFLh4645+7YnrXHks0Q8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070041

Hi Will,

On 12/4/2026 7:44 PM, Will Deacon wrote:
> On Fri, Nov 20, 2026 at 04:05:16PM +0530, Vikash Garodia wrote:
>> Reserving an IOVA address using "iommu-addresses" requires it to be
>> placed in the reserved-memory node. But when "iommu-addresses" is the
>> only property being described and there is no backing "reg" (i.e. no
>> actual reserved system memory), it does not really belong under
>> /reserved-memory. A device IOVA range is specific to its own address
>> space, and does not describe the system physical memory to make it
>> qualify under reserved-memory. Given this, place "iommu-addresses"
>> inside reserved-memory only when it is paired with a "reg", otherwise,
>> define it within the device own node. It was discussed here:
>> https://lore.kernel.org/all/662f7093-fb0a-4564-9ca0-98e03e68ba9a@kernel.org
> 
> nit: Move this to a Link: tag
> 

Sure

>> Existing "iommu-addresses" property expects a phandle, which does
>> not make sense when the property is defined within the device node.
>> "iommu-ranges" was introduced to specify the device specific IOVA ranges
>> when there is no backing "reg".
>>
>> Suggested-by: Rob Herring <robh@kernel.org>
>> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
>> Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> ---
>>   drivers/iommu/of_iommu.c | 107 +++++++++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 107 insertions(+)
>>
>> diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
>> index 6675fc900e6c2d55b34c61dc9effaeb48e24f18f..2ee5490ba3572cd9f2d2b7655cbe93055ac87d03 100644
>> --- a/drivers/iommu/of_iommu.c
>> +++ b/drivers/iommu/of_iommu.c
>> @@ -190,6 +190,111 @@ iommu_resv_region_get_type(struct device *dev,
>>   	return IOMMU_RESV_RESERVED;
>>   }
>>   
>> +/**
>> + * of_iommu_derive_resv_regions - derive reserved regions which
>> + *                                are outside of iommu-ranges
>> + * @dev: device for which to get reserved regions
>> + * @list: reserved region list
>> + *
>> + * A device can describe its own usable IOVA ranges directly on its node
>> + * via "iommu-ranges". Everything not under those ranges is derived
>> + * as a reserved region so the IOMMU allocator won't use it. Entries may
>> + * appear in any order in the property.
>> + */
>> +static void of_iommu_derive_resv_regions(struct device *dev, struct list_head *list)
>> +{
>> +	struct of_iommu_range {
>> +		struct list_head node;
>> +		phys_addr_t start;
>> +		phys_addr_t end;
>> +	} *pos, *new, *next_range;
>> +	int size, prot = IOMMU_READ | IOMMU_WRITE;
>> +	struct iommu_resv_region *region;
>> +	const __be32 *maps, *end;
>> +	struct list_head *prev;
>> +	phys_addr_t next = 0;
>> +	LIST_HEAD(ranges);
>> +
>> +	maps = of_get_property(dev->of_node, "iommu-ranges", &size);
>> +	if (!maps)
>> +		return;
>> +
>> +	end = maps + size / sizeof(__be32);
>> +
>> +	while (maps < end) {
>> +		phys_addr_t iova, iova_end;
> 
> I must say, the types and naming seem like a bit of a mess for the IOVA
> stuff. I'll reply on the first patch, because that's really confusing
> in this area.
> 
>> +		resource_size_t length;
>> +
>> +		maps = of_translate_dma_region(dev->of_node, maps, &iova, &length);
>> +		if (!maps) {
>> +			dev_err(dev, "%pOF: failed to parse iommu-ranges\n",
>> +				dev->of_node);
>> +			goto exit;
>> +		}
>> +
>> +		if (!length)
>> +			continue;
>> +
>> +		iova_end = iova + length - 1;
>> +
>> +		if (iova_end < iova) {
>> +			dev_err(dev, "%pOF: iommu-ranges overflows address space\n",
>> +				dev->of_node);
>> +			goto exit;
>> +		}
>> +
>> +		prev = &ranges;
>> +		list_for_each_entry(pos, &ranges, node) {
>> +			if (pos->start > iova)
>> +				break;
>> +			prev = &pos->node;
>> +		}
>> +
>> +		new = kmalloc_obj(*new);
>> +		if (!new)
>> +			goto exit;
>> +
>> +		new->start = iova;
>> +		new->end = iova_end;
>> +		list_add(&new->node, prev);
>> +	}
>> +
>> +	if (list_empty(&ranges))
>> +		return;
>> +
>> +	if (of_dma_is_coherent(dev->of_node))
>> +		prot |= IOMMU_CACHE;
> 
> Why do we care about 'prot' at all for IOMMU_RESV_RESERVED regions? This
> is just about the IOVA allocation, so I think we should just pass 0 for
> the prot.
> 

Ack, you're right that prot has no effect here, can be replaced with 0.

>> +	list_for_each_entry_safe(pos, next_range, &ranges, node) {
>> +		if (pos->start > next) {
>> +			region = iommu_alloc_resv_region(next, pos->start - next, prot,
>> +							 IOMMU_RESV_RESERVED, GFP_KERNEL);
>> +			if (region)
>> +				list_add_tail(&region->list, list);
>> +		}
>> +
>> +		if (pos->end >= PHYS_ADDR_MAX - 1)
>> +			goto exit;
>> +
>> +		if (pos->end >= next)
>> +			next = pos->end + 1;
>> +
>> +		list_del(&pos->node);
>> +		kfree(pos);
>> +	}
>> +
>> +	region = iommu_alloc_resv_region(next, PHYS_ADDR_MAX - next,
>> +					 prot, IOMMU_RESV_RESERVED, GFP_KERNEL);
>> +	if (region)
>> +		list_add_tail(&region->list, list);
> 
> Does the list of regions ever get checked for consistency? For example,
> if we have overlapping regions, or if somebody tries to reserve the
> MSI_IOVA_BASE etc?
> 

There is no explicit validation of the per-device list, but overlaps
are already handled safely. The "iommu-ranges" entries are sorted by 
start address, and each reserved region is the gap between the end of 
the ranges covered so far ("next") and the start of the next range. If 
two "iommu-ranges" entries overlap or nest, the pos->end >= next check 
just merges them, so no region is created for that gap.

On MSI_IOVA_BASE: a derived IOMMU_RESV_RESERVED region that covers the
SW_MSI window doesn't break MSI. The reservation only takes IOVA space
away from the allocator. In every path, the MSI doorbell is mapped 
directly with iommu_map(), not through that allocator.

Regards,
Vikash

> Will

