Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666716;
	b=hjSHHMlbTzhYmnfAsbFDnvW1aIgghOwjB2OYKvxR+v3XeidEoIlHxW23Q2q4dm1M41Dh
	 IKCSHr6nllJgmkns/5UzFLpK6XfwmXGOctqR6lpim2uvbIkiATqTsPXs0TGigvdiw1+uz
	 O8sSqzwLqaMkCmuXl6R6WvQ8y2qH5JnLfUjvlA99yBInvnPz6yAsjJDrG0EQGZrSu4cBg
	 J2Q61Cq7Avy0n+NvKX1foIhxj+8dtq3Y86EQ9+krpFGD2XyTAB/SZ4nDsvfXweP8BX0wt
	 JrpMZkjFdZz1A1RpqLWti8UsvUupIOZNgngBDI0p/gG48O0bE57efgymmp7Z0vTq4WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=;
	b=5CktnebrHjtUHFTyYm2otOZZbv12iSXerxeAVDlcpPCtlsks3f7olv7BXd6b9jOOahD4
	 ood+DBEqWLpqkgZcz/SSRy42JmHxH9d8nkLAeq7APdZqp/0k+uOOicdOiWzejt3pYn8qw
	 yrVAoD7+45/BylkU4fcyv8SAR68VeHJEeJ1Ac/W28kqKD0/PuMMGAea94xilGVChIZjpQ
	 qUauy57St84RYg5k2m3uuVl1WYgvR15g4aPIiYmZfq40bQvth7KLjGNimeAtY5EC0g0BH
	 useTSQzIGhgeFqlaU4dVnGqIGAfdqxNRl0DFVmerFXVTouqJt9msCt8aHUbuQO0Ebdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfGgg0mV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RAdqn022;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB82606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB82606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfGgg0mV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RAdqn022
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVbeL3645691
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 18:05:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=; b=YfGgg0mVu0AImZKF
	cuYkwmocV9PXGKEzrhoQlcdYUEJd3+lP0vHBl06ZMxNCdvqHZKhNigut7BueZjlo
	O2fdyR7qn/hzerHkxUeIStWVsJzs5nx1hupGQDh2JHG3eSnolpEdVJyGXWU6pxT5
	vBkPWt7N+GJEzvzYdTQf04JCHPRcwIOh14GxNnRON8H4v1M+iF08Vd16Xv8ChW+S
	bMMZOs04gN84nfpZqm8V2hnVYXBMJeqES2mfmWBrwk8u/nT8ohcoUwEUZxrrKnOU
	ru0j4fqNEx7mo7rsPww782asRffWtWXd0/NhL8xdcr17cSJtV7ay+LbFpLZMqVT7
	Q8hfDw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf41u3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:05:14 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38751f8cc15so9739954eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666714; x=1797271514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=;
        b=RAdqn022MSTTegpkqUehhA9P22FjIDKKD0To0oci/sMtuV33k8WYVR4D2JqG3ZjaIg
         ANp6XT+YfCVmZxBXPZFrXZrXgaSVrWihm342KzMCNppj4AD6byWEC819khxXEyDMtIbA
         e8IDXAJYpzOakRF1GPfbrXmWbjfMUoOj+ynL0JfvWUF0DtOmvFuSlEekFoK64c/j1apH
         EF9oHeghTrogV1KV+O6OBNKIBT1kj1Jh8B+IcKDN4QSuCV+NaV8N7XrIkMw2A9W2ISqX
         84xu3xX/7Qm4RIThC92t3YiimEzpmF/DDqpB1r5Av4fOci5oPUDjuTeo4wI5jkmOWCod
         jh1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666714; x=1797271514;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDlOrjHELMYtnw2kJfmZs5iR2qQQovmVl2uAHE0F6mU=;
        b=RWQmjp7cDnCAvamPl3Z3Lspy4YbYxz+YPNy2JLFFplDooOaZ91XsBOOeQd3ummtOFW
         +1SM/0poMT7rIjkM1jq0dDusJYn//QpNi6r1la6vLiGNbcw5o/QULU4sGynP9HXgXf+K
         IAU/1bd3StIfGh6qkOcodNk7fgMLVuMHGPa09/DC2se+iPvKqwQvOO/2n7p1EPrmdJtF
         iEifR/eOmCAI9wPeR6iAvS2JwR0F5CbQdQzd607hzOCjIrvBaPXJzE1FKgx5wuchkGBO
         tHYssKyXxbs8qy0HVDMCXd8EkrNq4FcVEsG6BpJmVoTLl3kH+LAhzMO8goEuigK3LREY
         PvRw==
X-Forwarded-Encrypted: i=1; AL+hErEpQPP4O6wVCcaLVuCfBF+z5lG2sLH3+uBYjtg4/ua9dr3KeejG/4T1YMuohOmjtX3wPTzvDQCmrBZV/VQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF25om82R++j2TR8atsyDfedVm8DQOWqjY0tROuWrefvL+PgIF/
	bCCKxBD9w1zuwe1iad7YMVWewqX4PL1TH9Jkl6KEw7v+mWft8L1vbOb2uEZ8qMUzQclH+xPcfvT
	dhppuW4uTr3wCEu7jkyhAkYflxfMZKz9EzoD1qXo4Ds8x8yTPl8H+d6ia2kO8+eGoEGA=
X-Gm-Gg: AZFdTZe5nqF5Syb7zsXGKo1haw+ywltO05ZVMeXwaBqA4KCKJ4sYcYw31bXXx3uuCOo
	1zSCMNjmzZGvm10H5b38F4T/14Y6Yz1xnCw9KnVEkWeMi5MUoPVbCPSsVBv0k7v36VEIzvPg3f8
	wACt5fx8a9LjBOPI2kGdgsvdh4RkSDApZfYSSYCDLmMwwzcCgKq/UFeL2SB6xvShKa0e7/vPZUw
	NltJoYLe9tJpkKANeYcJjHALhEsjR6gK8wopBH/vJQ9cwMRjzUxDj32fJFm8+zfWJxA5I8w8ZeI
	CZI8jpcfnVMo5C6sdcKW3oeCxT0wUkkNo9OyusE+RwxRJL727OwqYgjwHgNY9yDTeQkSgsG1xQe
	QEwl9Z6PPPMqJnzRG9t4Rt+9bWaR/F9EO2IMrbIqEdmMVuYv9v9KOsG/XiSKn/wUFeKvlJ9rq
X-Received: by 2002:a05:7300:d0b0:b0:35d:4185:5395 with SMTP id 5a478bee46e88-387521988bdmr10900287eec.16.1796666713876;
        Mon, 07 Dec 2026 10:05:13 -0800 (PST)
X-Received: by 2002:a05:7300:d0b0:b0:35d:4185:5395 with SMTP id 5a478bee46e88-387521988bdmr10900246eec.16.1796666713037;
        Mon, 07 Dec 2026 10:05:13 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm45060307eec.5.2026.12.07.10.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:05:12 -0800 (PST)
Date: Mon, 7 Dec 2026 10:05:09 -0800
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
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Message-ID: <20261207100509.00005286@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-5-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-5-steven.price@arm.com>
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
X-Proofpoint-ORIG-GUID: 6C77PhrLHL_ickB2Voqo3lpG1RplBD6S
X-Proofpoint-GUID: 6C77PhrLHL_ickB2Voqo3lpG1RplBD6S
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16f55a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=UJGvvl4IgURAWtrpaGgA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX3sA+gtQzw3Tb
 TWhmy5FsRDCAc4W8Qzv/x3Y24dF3XjzJzTaUIPaUnvIqq676ASO388DvO5/fgV+vGSx46MEiySG
 nS44EuWlNKy/8R2bA3qcGkLU3cdEsJY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX4HR5t7ObB/7K
 4H9B3u6TTaDC/GkD39rrcLJBt6dH5KdWRtbojGgLzVT75Lt2to3E6vLWmL73oc+fYCoDsX7Ycl1
 NZSI2kpNisAEqzxVsmE2AkbMHVVQZ4gVdztZFCpZlvLCSN44evIvY/bjMwqkCZV6g4kBUTWmJUE
 tKcNbx4l5K5krKJEowMyaFpbmBBJPzx9thKYHgEKO1z4HSUXTjjmJMTyjSGBxswcqSfnF04Rfjj
 4VInaQ6FxWa/6KEHLQyZBeM34GJ17DAbBfhfVN0POFsfyRZssafCxZBNL4Bm7COnPJk1sdNhxSG
 TyiJoNVOieQSPgYDi92pKp4YXqpLKEsxm1UrzzPnu8E5vXmXov2MzVWFRe54GLvPmgSsJZhm1Eb
 nkwyG4ZRulVMQrDK1sZPmGglxA5d63iXWw3q9MAw+8QcoIsfTdQKUu6vpUElAaQjx1UIbgrPJz4
 p7dH7yAI7NqOIgB2Ukw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

On Fri,  4 Dec 2026 11:57:11 +0000
Steven Price <steven.price@arm.com> wrote:

> Introduce the skeleton functions for creating and destroying a realm.
> The requested IPA size is checked against both the KVM and RMM limits.
> 
> The actual work of constructing the realm will be added in future
> patches.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

I wondered a bit on whether it would be cleaner to move this
is_realm checks inside the calls and then call the create and destroy
unconditionally.  However I see that pkvm is done how you have it here
so for local consistency fair enough.


Another little wrapping comment to tidy up if you are doing another
spin.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> ---
> Changes since v4:
> - Simplify RD teardown now that a created Realm always has an RD.
> 
> Changes since v3:
> - Use the preceding destruction dispatch instead of a temporary
>   Realm-specific check in kvm_stage2_destroy().
> 
> Changes since v2:
> - Move ARM_RMM_RMI selection and rmi.o build registration here.
>   Store the RD physical address from the outset and free SRO state
>   on Realm teardown errors.
> 
> Changes since v1:
> - Cap the Realm IPA size at the smaller KVM and RMM limit, and record
>   the selected IPA size when initializing Realm state.
> ---
>  arch/arm64/include/asm/kvm_rmi.h | 23 +++++++++++++
>  arch/arm64/kvm/Kconfig           |  1 +
>  arch/arm64/kvm/Makefile          |  2 +-
>  arch/arm64/kvm/arm.c             |  9 +++++
>  arch/arm64/kvm/mmu.c             |  7 +++-
>  arch/arm64/kvm/rmi.c             | 58 ++++++++++++++++++++++++++++++++
>  6 files changed, 98 insertions(+), 2 deletions(-)
>  create mode 100644 arch/arm64/kvm/rmi.c
> 
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> index 67f16793b4d0..4ac1af622872 100644
> --- a/arch/arm64/include/asm/kvm_rmi.h
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -6,6 +6,9 @@
>  #ifndef __ASM_KVM_RMI_H
>  #define __ASM_KVM_RMI_H
>  
> +#include <linux/arm-smccc-rmi.h>
> +#include <linux/kvm.h>
> +
>  /**
>   * enum realm_state - State of a Realm
>   *
> @@ -50,10 +53,30 @@ enum realm_state {
>  /**
>   * struct realm - Additional per VM data for a Realm
>   *
> + * @rd_phys: Physical address of the RMM-managed Realm Descriptor (RD) granule
> + * @sro: Preallocated SRO state context for Realm MMU operations
>   * @state: The lifetime state machine for the realm
> + * @ia_bits: Number of valid Input Address bits in the IPA
> + * @start_level: Starting level of the Realm Translation Table
>   */
>  struct realm {
> +	phys_addr_t rd_phys;
> +	/*
> +	 * Reused by RTT map/unmap SRO commands. Those commands are only
> +	 * issued from Realm stage-2 map/unmap paths while kvm->mmu_lock is
> +	 * held for write, including Realm fault handling where
> +	 * kvm_fault_lock() takes the write side, so concurrent use is
> +	 * serialized.

Wrap comments all the way up to 80 chars.
	 * Reused by RTT map/unmap SRO commands. Those commands are only issued
	 * from Realm stage-2 map/unmap paths while kvm->mmu_lock is held for 
	 * write, including Realm fault handling where kvm_fault_lock() takes
	 * the write side, so concurrent use is serialized.

Unless you are doing something clever wrt to later changes in this patch set to
the same comments and churn reduction in which case this is fine.

> +	 */
> +	struct rmi_sro_state *sro;
>  	enum realm_state state;
> +	unsigned int ia_bits;
> +	int start_level;
>  };


> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index d79e5451923d..7c22d9474a38 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -300,6 +300,13 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  
>  	bitmap_zero(kvm->arch.vcpu_features, KVM_VCPU_MAX_FEATURES);
>  
> +	/* Initialise the realm bits after the generic bits are enabled */
> +	if (kvm_vm_is_realm(kvm)) {

Comment at top. Almost feels like it would be nicer to push the
check into init_realm, but that would be inconsistent with how
pkvm is done so fine as is.

> +		ret = kvm_init_realm(kvm);
> +		if (ret)
> +			goto err_uninit_mmu;
> +	}
> +
>  	return 0;
>  
>  err_uninit_mmu:
> @@ -364,6 +371,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>  
>  	kvm_destroy_nested(kvm);
>  	kvm_arm_teardown_hypercalls(kvm);
> +	if (kvm_vm_is_realm(kvm))
> +		kvm_destroy_realm(kvm);
>  }
