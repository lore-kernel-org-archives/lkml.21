Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665404;
	b=IqOmjuOD59ATvWSuGiXhotYPRX00KrFvsAV4xxy4nWZ4pQ2P61VS8BNyvT0Xu6c4kEqs
	 4Mo2EJbaHy76If0ThiVdOF5TApMDfPzzeYn2LkS+N0UuRHXVl35cfb1sw2ljLnde1cV6/
	 bnQ2C0U842O3oGm7Jyn5apQnjVnjpB/W2qhqK6LcX5XpzgXsq0rWPD/X73+W9uy0z8Xyv
	 V0qqmKag/02crkXRgvjW8Wi52Z5Abp997ukWvpRoGVBrO3lp9/k7uJ2RTr5qUbGFyOtiW
	 cDd4syI97xicEfLOQgyMS0GkNe8XdKKdfD6Ckf+SsXXeu5dqfLaQs2BQCy9zHHwEEzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
	b=XPBvBqr+LupSIDP4+cjxi7Mb0DHaehcf/fq4A4jBTZUUnzCs/a1hyH1zYiLsbIuI2bwW
	 lMl9sKy9jOE/nBH/9IUs1dxlDsJHoPkT+mqn4V9v2sPIsLaY+GadMYDLRmvE4kIXyf34x
	 py1C4097HUN2QzTYeA6kKkVvPcBQE2LVcPsr7cGaHBKFTrk7z65dwa+7BbRoamBgmVKCQ
	 qsK0y7nRupGc/Oxj1H6suaxSMWdeOMVfSFHduGBVIxpt2d33E2FLPl4CZHuPP1Ud6xAlf
	 RalrslkUB7qUeJq+HVMwwStPJhg0nrheGbLm9dc389xRjSNGQFIRU/qLsz4fqpYUyww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgUdczsR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ubuaybw5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCF1606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCF1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgUdczsR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ubuaybw5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVGKV4165941
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 17:43:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=; b=KgUdczsRABA589fm
	UeP2OWr2LQep9aNTuEO/6lkxpOnnYt3d8bCYK2LVTdcxS6MjiVmYyPcXGZ1wlTN4
	/yOeyMukmoUpr1vcQ8REOdGVwG7PLr1y7ltDrOZiePEReHEC6Ut6UkqS3AsGk1Kk
	NLM0uLS1Wl0uPqZrW6grPKGSlNP5kOy7PKXWcYKT5J4VBO0ngjQN4+cqXOpcaOLy
	7FsxVO4Xp2FwgR921+6trNvCRULm6g9wM/NXGrPvvDUqovpIEILh9NZLq0xG9vI/
	NGRAvNCA6mgmo6WiiMf3qTIJqI8qcX48NlG/C6sTAZcwZ/2kXl33HTh5LWwE6kJ1
	DcGqNw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e9ce1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:43:22 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so10367593c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665402; x=1797270202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
        b=Ubuaybw5X2t6k4PQ5vZAHyP/j1TrD4QPj/teksATIR+YsF4bZdE9IGZNOpfhOZNg+n
         Rmtsg9BRaiNl7dmrwORlDHqcBuCCvAf+iRrDOZq63qbCawaEaxykq2Ub5kX0uMZNCZmy
         2nJmWNGywSLfzGi742Lrfxa157RhYDWU9Z6iayTA6ngBLl8fzipUt+MQNtdXKWu6e3SV
         W/rSXFiV9FOlJb++r+Yb+KjvvQpl+R7/IaMIy+4QYWAs3wkqeRCuIstkn1SR9He0JOt7
         aqxMrGkU4m5ZHQUoXfroUo0Zc77rWsTOncelFMTaBgfFmINi26UKzNuAuFZCWuGqv+3g
         ELuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665402; x=1797270202;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
        b=ig8UUuc9y4cUZoMMbWtM4EByp76oGSC+uwWfxFitoIDsVdCErCEGv+yDpDkd0/zW/6
         4oNhWpmFYrxSNhuCVDqYrpO5mTf4NQJ58XcgXZnqJbT8LneJl97fDyM/SC/NZaQPvPDV
         atslo8EttADmJQW01AKlb+0Cs3W0tHXdMUubEMFHQsonIuwXgDlrjJoIaf5x6qfhF2Vq
         B7jTDFwkOAMZPHcJAv+u92fWnsEUHdoeQAco1yiWF8LzRVk7UmeFgDPoUbejpFG4czWI
         2o0pTlG10wFubjL+7gNpHVuqjPRsxmYrzcK9z9cmBtKm6ZcCW7F2TgfeLFIPX8xLM1TC
         JWRg==
X-Forwarded-Encrypted: i=1; AL+hErEPpgQVOWnMcvABIJZfc4n77b7/dcVbrkfnydmrAUOALaTgZ/04WrXS5kLDOy1IsbO0SAxgZLVL7y4e0+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kAMJDkuRbed9fjOKGEjqF2PhhW2VQM2n0ncLQ0R3ms3sCFazI
	qLsbr3/YuLGa8Qk4oAdUuEz39rTc3IOoXa/BYeD8STqXnUtITQSThbGT05RO6qz6ZjR2uGn8w+S
	mB9IwFbNeqXijKda1+1OLg0712Chjpd/pcOpTifPsHwCEy74amP3U+6lHGQVM1A6l8el+k5H9aY
	s=
X-Gm-Gg: AZFdTZftF5DB10gh6TbnfoRUCFTMHrbtgQ/T5VzkAdutFgQwSFEr8gNw8cKyQSgIq5N
	HbNd3NfJGEB3lY8EQw2jQoMbuL/rttm61z2ZDyONhId8J5sAmZVv7BvhZYNfI80jvGNJmda5dr0
	LzNDWEVEiV1GMIVtsjrzX+jeFFuqY4091w79gIc8W7JNV/RM8tuCvMpbSn9mSOa0jZ78tMNsWwx
	NkcVcE8BkT9V1kRV8JbqOT6kYl57J2OeMyC2Tth/nW7/ESI78Tn7MgsoNWvt2CZtIWHIbi1tgRq
	lBP6/M1XAkprCk2/wo/JWXkmV0Of4wpvf469QVRP6M4JlcMw237m6xXXW5XsGWHKE9Yqe/NrUvY
	z1I/wZgHJRHylXk4hx4yTB3Pi8sMyFNsTLxRnLvG/3BmoC5fZlnxp7xq4ab1PNCmRGI1gRo4Y
X-Received: by 2002:a05:7022:6628:b0:14d:cb67:afc4 with SMTP id a92af1059eb24-1b5d71249d2mr19647569c88.41.1796665402052;
        Mon, 07 Dec 2026 09:43:22 -0800 (PST)
X-Received: by 2002:a05:7022:6628:b0:14d:cb67:afc4 with SMTP id a92af1059eb24-1b5d71249d2mr19647511c88.41.1796665401492;
        Mon, 07 Dec 2026 09:43:21 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm36399474c88.13.2026.12.07.09.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:43:21 -0800 (PST)
Date: Mon, 7 Dec 2026 09:43:17 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Suzuki K Poulose
 <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc
 Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse
 <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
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
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 02/11] KVM: arm64: Pass range filter to
 stage2_unmap_range
Message-ID: <20261207094317.0000472c@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-3-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-3-steven.price@arm.com>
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
X-Proofpoint-ORIG-GUID: UJIshovaQoBpqSMZoJpVqtQ67pVEYq12
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16f03a cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=EVoZ0LkqcxtRmrcllzEA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX3r1jp1mKcf5e
 tEMiEbKyw/fRq8PzcLinE9svnNPzLo7xeozAoeKqdiLOydNqT4Ws0AsrZzikKwg3v7VpJwMypBd
 1nFD0+GOWfdvWVcTo7p0WOOEP1YiYvEAhoejq2QrnLfcnF9+aLoiQuGTqhJi/2/YvgGSbxc46mK
 XEYgT9ItUYYWPEZBm4Nc9UnfxfLQPVvCPVapoNFGG76adkMTA5jMjHie+y0znELccfYKsx97N+K
 sqAntnNjALLlvmcjCZXbHUsQAUXiBkmaJZ+fiLr1T2jOun4/uZM8w4h4PBpQr0twZz8w+iZt+w3
 LPVEFs4H9ne8nHRJWRtsf1E+E2GJFWXEOrdamvCh4NJ33j0HwO6I/KBUbmnZ+/GV0V2YXGYe4Qv
 jrfiRNE0MVGKMuhMZiyRNAID9yHhnNVV9D6GgvqGz09k7ctzzr+KdfNFQK7NoFzKIvo/zHEtWPQ
 3etMSEewLQB9MOKIlrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX2XdyVu6apQ+5
 pIdyBkludEk9nzB+6Ndx8JqKeAWT8+qZEPr1c93SqqHo/HWBXUu+oFsrZE7SDLc5/zjIhSP3MAH
 33r78nBQ4BiZeDyGx1P33V8z9kjZs+8=
X-Proofpoint-GUID: UJIshovaQoBpqSMZoJpVqtQ67pVEYq12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070060

On Fri,  4 Dec 2026 11:57:09 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> With the introduction of private memory support, we need to
> handle invalidation requests with filters for a given type.
> Pass the range filter down to the stage-2 unmap operation.

Very short commit message wrap. Convention is somewhere near 75 chars
(some go for 72, but not 60!)

Personally I always find the boolean operations on enum values passed
as parameters ugly but it is valid C and used a bit in the kernel so
I guess one more case isn't too bad.

Meh, not my code to maintain, so I'm not that fussed.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_host.h |  4 +++-
>  arch/arm64/kvm/mmu.c              | 31 +++++++++++++++++++++++--------
>  2 files changed, 26 insertions(+), 9 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> index 8438251e1d1b..9d6258b213d1 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -233,6 +233,7 @@ struct kvm_vcpu_ops {
>  };
>  
>  struct kvm_gfn_range;
> +enum kvm_gfn_range_filter;
>  struct kvm_s2_fault_desc;
>  
>  struct kvm_vm_s2_ops {
> @@ -243,7 +244,8 @@ struct kvm_vm_s2_ops {
>  					  u64 nr_pages);
>  	void (*vm_stage2_unmap_range)(struct kvm_s2_mmu *mmu,
>  				      phys_addr_t start, u64 size,
> -				      bool may_block);
> +				      bool may_block,
> +				      enum kvm_gfn_range_filter filter);
>  	int (*vm_mem_abort)(const struct kvm_s2_fault_desc *s2fd);
>  };
>  
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 7ebc8959d6fd..1c72c7a622b3 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -324,7 +324,8 @@ static int kvm_pgtable_stage2_unmap_tracked(struct kvm_pgtable *pgt,
>  
>  static void kvm_vm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  				      phys_addr_t start,
> -				      u64 size, bool may_block)
> +				      u64 size, bool may_block,
> +				      enum kvm_gfn_range_filter filter)
>  {
>  	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>  	int (*fn)(struct kvm_pgtable *, u64, u64);
> @@ -339,14 +340,16 @@ static void kvm_vm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  
>  static void pkvm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  				    phys_addr_t start,
> -				    u64 size, bool may_block)
> +				    u64 size, bool may_block,
> +				    enum kvm_gfn_range_filter filter)
>  {
>  	WARN_ON(stage2_apply_range(mmu, start, start + size,
>  				   pkvm_pgtable_stage2_unmap, may_block));
>  }
>  
>  static void no_stage2_unmap_range(struct kvm_s2_mmu *mmu,
> -				  phys_addr_t start, u64 size, bool may_block)
> +				  phys_addr_t start, u64 size, bool may_block,
> +				  enum kvm_gfn_range_filter filter)
>  {
>  }
>  
> @@ -388,25 +391,36 @@ static int kvm_pgtable_stage2_unmap_tracked(struct kvm_pgtable *pgt, u64 addr, u
>  }
>  
>  /**
> - * kvm_stage2_unmap_range -- Clear stage2 page table entries to unmap a range
> + * kvm_stage2_unmap_range_filter -- Clear stage2 page table entries to unmap a
> + * range
>   * @mmu:   The KVM stage-2 MMU pointer
>   * @start: The intermediate physical base address of the range to unmap
>   * @size:  The size of the area to unmap
>   * @may_block: Whether or not we are permitted to block
> + * @filter: Filter for the ipa range (private and/or shared)
>   *
>   * Clear a range of stage-2 mappings, lowering the various ref-counts.  Must
>   * be called while holding mmu_lock otherwise another faulting VCPU may
>   * come in and mess with things behind our backs.
>   */
> -void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
> -			    u64 size, bool may_block)
> +static void kvm_stage2_unmap_range_filter(struct kvm_s2_mmu *mmu, phys_addr_t start,
> +					  u64 size, bool may_block,
> +					  enum kvm_gfn_range_filter filter)
>  {
>  	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>  
>  	lockdep_assert_held_write(&kvm->mmu_lock);
>  	WARN_ON(size & ~PAGE_MASK);
>  
> -	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size, may_block);
> +	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size,
> +						   may_block, filter);
> +}
> +
> +void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
> +			    u64 size, bool may_block)
> +{
> +	kvm_stage2_unmap_range_filter(mmu, start, size, may_block,
> +				      KVM_FILTER_PRIVATE | KVM_FILTER_SHARED);
>  }
>  
>  void kvm_stage2_flush_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t end)
> @@ -2597,7 +2611,8 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  	if (!kvm->arch.mmu.pgt)
>  		return false;
>  
> -	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, may_block);
> +	kvm_stage2_unmap_range_filter(&kvm->arch.mmu, gpa, size, may_block,
> +				      range->attr_filter);
>  	kvm_nested_unmap_cipa_range(kvm, gpa, size, may_block);
>  
>  	return false;

