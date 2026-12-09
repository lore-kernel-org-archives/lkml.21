Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856482;
	b=fIAwvt0OLqqqvxQKdexK+P+klABfe2m98yaYxCp8u4UQvdraT/8nOC8EJFwkdy2A6d0X
	 K08DYxXR2/77d/MH+7ivaYsqoxxMzspD6ouavvJ7BQGEvosPM+KLjCbnsCNsDo8LHPPDX
	 PLVr5Fyf10SoZgQJA9MFaCMvqA7C8Kd1/EyXuoIwhiNODw2fcgIxWkfZiAZOdIPktxihw
	 hHcB62fpgouH+riOtJTPy1reQYuPwseR/mWsPMHZpNi167UeNdtjibS5YPnRIbsHihjao
	 ndBAW56k8IiolgRsQvl6I/MCKguzRDObi1rIxw4VCOn/d8t2Ije+esLpZ/Ror726cuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=;
	b=JOh0dpgMNH4JmdMrJXS14pksujeTlfGUNZEDwCPF/zvcNTsrdNr4/zTCFQzatyeYHxmb
	 snwxIvBzShvtJ9NkCSYIU+RYhc3pW8ltfOMi9S7C8WYZ9mzafYxVMFtI8XyZMxxo9CtzM
	 isJlXRpiYE8+cjjjC/8aXfaR63IrGvMh0SCOGWjNcQUs/qMHysydl+e7xayTGSXCoCCtF
	 1gMjo9gE9mXVzBi0sdlR9MYtwf9CUgpMzcnjLk7ZvjkBsbpXvYMgfU/ndybgDLyrmYZe7
	 FH+52VRHeBM9Y0i4XFm7qsjRb3QvM5u+zZbU5UuB9WSucsEH3ObV6pyNcRVFfiEIP1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ayDG9us2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DmDJM/Zc";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8524606A697
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8524606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ayDG9us2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmDJM/Zc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Mew0U1062992
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 22:48:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=; b=ayDG9us2hBiHzjaq
	21C9a3UrEHrUrpJFMb6NHxF4ozX5seXH2lsleUtbdtUb307Fc++Ll+2Kxd8INJVa
	09lawH6ReyqSe6M5P6PstMdaXqpU5onGxCpEFBKHsbxWEyLy+AVYtJ3xV4sSWJlh
	8vrt8RpoFpQyYGsQ0v4HceByvoOBgU1E8vR+jgnzv6wqgAVs4cMav57OfGwGiTY/
	s6Nq28VgmqoB6X5nWgDi6hiCsoM8Hzw63clc8cCfx4sF2R7Zbmk3d6dt0S38XN/T
	K5mDBmcLtX6fjYc4crZ+8+7rEHzq3RpLEjx8BVundi9OGopSoUk7pNHbVhB5laFp
	Qcq24A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqu1jw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:48:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so467903eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796856480; x=1797461280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=;
        b=DmDJM/Zc4kGlaIQRaL3VEZWYKaJ7o4d0RxBB+iOaXE7DNLx3BJycO4BqwbUSbnMlla
         RoJcj2AVYYB0iFIRtrwMnlIrSQh80HLrksRACzGjX6aTBsLuMqKNWPpSwAt/ho9iB4dz
         RtTmp8gYojJCmdZf4iPbDg/5GyCumWGvT8NMMFH0O4Sya2Q4VubCr6o8xODsn1rq94FK
         47QCsxxhY/fKNjRwzlkI+ostRLqJO97vS+vhC2I5RlQyBYRxzznMD8Z0gnWmn4buQLMe
         dVKCthpTM5BvPhHPFgrcXmgV0hhn9anejIpaGhCY4vac4ik3vbkbzeWO+rbLJZn38YyA
         mhwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856480; x=1797461280;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aH1rSuSd1Q9959Cjc+tQ83dQEvDD1GdpVDpBjAt570o=;
        b=Pq+gx6IeWkMnaeP+3LANZ80NokGYpoU+/bqbohWH2auGCT/uTb+nBHUFlblQ16ljKS
         YtZpjpPyDFX79g7vrZv/f0Ul/Wfx150Lil0WmGPY5xuPuC4ZZHV6AjTdymUSV5l8hsTH
         LGhhlhxfelgHpVsWElaWw7HoxDUODhaNWU775Ivq0s2kdPsg68J0hGLR0IqRMBfTEqo8
         y54qPKtjrpvqBIouWjuqWyTFC4Y/GnSjyGLrucR36gBzuoLalXpNLkreVm1VSR9t4rJl
         GhSyh2QaBtdwhUKAHwSqTlcav8+DePyCXYfaPf+1BNGZcD9NSIiFZv4424/MRSxBuUpx
         bmWw==
X-Forwarded-Encrypted: i=1; AL+hErENIe64tswIClVV87JohzChQXMYUqKrKCaj7ZE7+BM/JHdT5VbUw0mix/3z7g7eePBrPh4l++XLhPgacS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/v+dri7e8Myj2ACfeh+0MgdwIenBO0EF5rhfz4CeuS0SbdL1D
	ZMUwNozjhDOu2KSh65W7Lal4rMxeWnpjfeALwcWfkaBsXg0tXT4k5As9W2S012XkqWaM/V34mG+
	tiiNuct6puv+/3CgCjAvkS7pBvsF5iGzhD8QGWpGhdtDqLWwB0NjRsA0fY7QMMuvv/J8=
X-Gm-Gg: AZFdTZfu2oeS2Mkx8AdJeKMz0iLaoB3zdHHw1Oa2+m46K5cISz4UgwFuCJzHU/Zq+rH
	5tBtyrVEvb01xr1OxyictmuH/XjmivgVNoP0zZOHwRKV+aButHwXL2g7xknHsqyYekrv4skC1QC
	Z+xpyLvgE2sgdaZX/hcdPiFw2VqSRGYwecqJG55/VfshfhqkwbD2gI/V1MiWMXOvLcy5+bIetzL
	zScMbb8JXEi63pwbMy946hxJ3uxItNsweNw3hdKYt+Ass3kfwqXTP9VUQr0noJWt0QvdGxRqpRH
	127RYNgT96PFg6kuC617kZe8qIe2h/JFXNHkFiPv88M9qiC5TCmAsUcoEG5lGVT7LaDfMM4o3QH
	J9FCe/3cstCFhyFU+iuNEL5gOmLj9LuGm/IxagTj+XlzmLqwDP+yyHM3ELlj+QRA3F2u5tsjA
X-Received: by 2002:a05:693c:41ce:20b0:386:ea18:7868 with SMTP id 5a478bee46e88-389ccab4663mr834708eec.2.1796856479632;
        Wed, 09 Dec 2026 14:47:59 -0800 (PST)
X-Received: by 2002:a05:693c:41ce:20b0:386:ea18:7868 with SMTP id 5a478bee46e88-389ccab4663mr834688eec.2.1796856479008;
        Wed, 09 Dec 2026 14:47:59 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm12126918eec.6.2026.12.09.14.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:47:58 -0800 (PST)
Date: Wed, 9 Dec 2026 14:47:52 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261209144752.00003382@oss.qualcomm.com>
In-Reply-To: <bcec7c73-cd16-460a-96ec-240c3165f3af@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-7-steven.price@arm.com>
	<20261207110358.00003dbf@oss.qualcomm.com>
	<bcec7c73-cd16-460a-96ec-240c3165f3af@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19daa0 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=N7GfWNzVfFR1leTPmQAA:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX5QJpAU/zosjU
 W60lxA+8DhyMeVRv7tjJIPAQCuWuVOd0pYK83EeGlRhznKbGTG/oP3eEhnp9txa8CG4NF7CRqEL
 Vjk/DxPLtTbFvFA5V/fYKsrz4P2J/AQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX84AUxIMtIoUP
 aNfSBExane40ENvaetID8JLqaRIyxT3/guujzspU0otK+Mr2TmPkToDGLAowwLVEfHdF9z5pss4
 Q82yw/vm5qEegw5DyNhKS7TVvQw9NpysZJOGQlBPUw67Vbkiflk7d4Q18/Djo4GzslhahPTuDhM
 m0uM5Sit7XlP5916WKBXZDu9g5TV7HgL03kIgBoKm3GOr+uaDWQaPY6XLFZfn1F0dBRtL5AtX6l
 Coi1qWu9OU5Gz+w/xVgNh7E3WgQY/mS/mds+2fVlje7/xBFppLbZhqPjuj/CtssjnfjU3eekdWC
 BDDueFeL7dAgDFOvQpqrBkKjanb5h5qGMARE2XOrvrpYHpi6yIh74X/w5p5GixYMd3hTVudHdRH
 FrgoVAYwXQQpnBTzIcgkidu6tQc+f9N3DUDe6ZBK2cxxSx74VaLn9TA1TrbaebLasqEZSVDdoFH
 /vFRKgVVkhZAzXvqZkg==
X-Proofpoint-ORIG-GUID: M3HCO8EoO-HOx5JsE-HyU3Emhrh-AxMo
X-Proofpoint-GUID: M3HCO8EoO-HOx5JsE-HyU3Emhrh-AxMo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090086


> >> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> >> index ee16f5364b9a..f176ea9184d7 100644
> >> --- a/arch/arm64/kvm/rmi.c
> >> +++ b/arch/arm64/kvm/rmi.c  
> >   
> >> +
> >>  static int realm_create_rtt_levels(struct realm *realm,
> >>  				   unsigned long ipa,
> >>  				   int level,
> >> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
> >>  	return ret;
> >>  }
> >>  
> >> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> >> +				   unsigned long start, unsigned long end)
> >> +{
> >> +	ssize_t map_size;
> >> +	unsigned long addr, next_addr;
> >> +
> >> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> >> +		return -EINVAL;
> >> +
> >> +	map_size = kvm_granule_size(level - 1);
> >> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> >> +		return -EINVAL;
> >> +
> >> +	for (addr = start; addr < end; addr = next_addr) {  
> > 
> > As previous up to you but you could do
> > 
> > 	for (unsigned long addr = start;  
> 
> Ack.
> 
> >> +		phys_addr_t rtt_granule;
> >> +		long ret;
> >> +		unsigned long align_addr = ALIGN(addr, map_size);
> >> +
> >> +		next_addr = ALIGN(addr + 1, map_size);
> >> +
> >> +		if (next_addr > end || align_addr != addr) {
> >> +			/*
> >> +			 * The target range is smaller than what this level
> >> +			 * covers, recurse deeper.
> >> +			 */
> >> +			ret = realm_destroy_rtt_level(realm,
> >> +						      level + 1,
> >> +						      addr,
> >> +						      min(next_addr, end));
> >> +			if (ret)
> >> +				return ret;
> >> +			continue;  
> > 
> > I'm a little confused by this path. If next_addr > end is the reason we entered
> > here we destroy the next level, then when we continue here we set
> > addr = next_addr and there for come here again but this time addr is past end
> > as well which seems odd. Maybe if this is that end (rather than the start of
> > the loop where align_addr != addr applies) a break is appropriate?
> > 
> > I assume is functionally fine as is because that extra realm_destroy_rtt_level()
> > call will just be a noop.  
> 
> If next_addr > end then "continue" will process the 'for' iteration
> expression (addr = next_addr) and then test (addr < end) which will be
> false, so 'continue' is effectively the same as 'break'.
> 
> So there's no extra realm_destroy_rtt_level() call. But this is perhaps
> not especially obvious - so I can put in an explicit:
> 
> 	if (next_addr >= end)
> 		break;

Ah. Good point, I'd missed the next_addr = addr in the for loop.
Would prefer a break even so.

Jonathan

