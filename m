Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455648;
	b=ZUQkBcEfs1syPy7LzBfXMH4MIqKof3GOTcwqFym5kVrVIRDtS2zXqsijdH6+NQxrwpY7
	 DMsbG6S/50YmPRPFY2rMvbuZqujDYVUCYZSk5ZG2zVNH2RygZdfTrRmwm5ExUTOB77IXU
	 XeJRxf376YClXObzDZLJ1LPk51ghakhbbiSIA+gDSyMEmjrKAoNEOcMup4zjh3pwJCED7
	 rLQ4N4u5Z3WVmJXHaKmVwrkCcsUccHDspOS8qPMOFtYj+IS5SVgTSOj1sB8Kgjjurd6/q
	 YkJ3mR4a00V/mThnOWyXwXc2o9w7Cw17CF6Cvk5/sQ+GrfOYxBCDdAp2gfZucXxobIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
	b=Wv/wYe1s9uNi1CgINfVtW7yGxkbQXwV6rBCu/oKGYGL22d26+cGidXhhyKtHJmiqQGB8
	 +bLWS7hwaJY/pmn9V0osh0v1mn50Zoc3Vne3XPp2gVUow7GcxAhgBeaVINHA6Dc1UDgeh
	 gXGW955xh1qPU/mL/6f/t4ollg/s4nOwJpX5tVj29pGPS1F9rna2IM+/78xk+l6aWBWT3
	 gZBJ6NKf+PjqREhS/NocW1ezcMAX4AN6ayyVe0kDPn6pFjUsI5H38406m3IuA1/Ohp3tU
	 TnozqoLqUEXXJWTEEZnPCU6C2TmhU/YDRLhExPdKcbifuk0fdGmF5sb0QDIznOF/6gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pl2nd0aw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E784E606A687
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E784E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pl2nd0aw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pHuS2109878
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:00:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=; b=cbizKO7hirOWb+2S
	wo1oc3r8e2aoHroo7oPs1E4nElpanl7+5zmxZMpVcYIs4YWC+kCMgwUgZnllDVfe
	k/vlkW6VFpAsaliTvRirlXew6aYaTKYDmq7IcbyZyi4Px3z2Uoaod2dgQa+V02Mo
	yFcAem8pA/fYLgNavwywzVIWt3lS40kqsO5XgEVgUBJ8xlbtehJj5RbR6DcZfUgO
	+oQCP9i2gnf0GQQcJifWFrmJvFyawXWryDeq3DSQ1vXXB9Rzo70xpl9eVYT46awg
	zNP5GdEkXXQ6jYffjLPTpOBDnFnOJkEsvLn1UouHIJTcKRkKPu6S0O30M7UiOkmb
	zJcF7Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7my7j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:00:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so77610285ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455646; x=1799060446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=Pl2nd0awBSK606m3518WQLXIyxG4Ea9hFd6uvCCFPs1IL6r4nIL94Mg/rk5IgEEJaE
         klJs/dWVPvFDe4ibNGDmBSTjjCDKuFk+dY3dyTqQyMta5Zcb4FTB2XchISF0lv2I1+ck
         lImoCIh2RHS4VwzoZ55bGuWopa7W1AnKBb2o4QNeSLJ7inYOCMkhjO33gfXxc5Zyxsol
         dmabRi5dvIFEYn4dOHGN79cIkrONvMsc+OwJrFXYlqg+wPDxbr7TBOXVqm0cuE3tNq+G
         56biAgaqe1DLLIat8YFz4xcHfm6aL+tYCZ/ALyxZ/gQz5LuDhAZvhIkegpy+gL7kjSc1
         Af9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455646; x=1799060446;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=vc3nEVXM8IX2t4pWBIIyv/b+KjbDPXbZSkWOM7El+/hdLaCJ3i6T+lRjrr1Z7AX5kN
         /DhihUszEqngC7GYbMmq4nM2VSFecICcyqpsCA9JG/+1DO6c0erl+bNspIOLy3xtPTxD
         YAkfg56lQq1/3kUDBlE9/o2NcNpN9k/s+a8Z70zggqTeFgCJ+K+iAwNxtdjV2j2E6sCI
         h2SYy1ljXnjFQBLg8hSS9i1cgFwOq/KOuhmjqHbd78HT1uDJ8K9F2G4RWuEg+dXR0qa5
         vdLDgxM6MDl9J8dVLPc069mGITDosRvX1XRrl3YKDRu7yXJvwfSohZjFHt89SfIx4wA5
         vHQg==
X-Forwarded-Encrypted: i=1; AL+hErG1cdSD9OevvCf93CF6soxgH8D4EyIUFKozkNS9zYZRyVKGXtwW6hkzuBlcTrOT5meZ7NyBYZgDsRRAKDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ9LQk3NvgjDOyDvU3V5N3zLuT8buVoT2kBSeGhQ1hQkRqebGp
	HKPj0+r/gtGlRWBAsVkJuM/qYvPL5CH3c0moIp4on+fotpaS2whBcQIVBf3jdK8PvvzGaaCce7D
	qtVCmGJXxjNciFWJcdD8uN0/jqkLhaTWrV/4C+wnIOz477SHv7Fe3JHZfW73leejY4C8=
X-Gm-Gg: AZFdTZcDOEMd8dmG0OSddNM5gPfRouyPvZPnbsxVTSYs2Q8BGPVWMEhBNaBv9DmOE8t
	tnpgT+MySYA16ih9CrCcsLAeZk9JDOrwPY7ne3SU+MumO8ZxqAC0PtywjwLOY2uHwMRztLDWDbD
	ZG3r33d3aPjQsozF752ewjWPoXo75nqjwUekvpXTnQpH9L4OoN7+b8UeItddAgRjxY4AH7VZ6Tj
	pgm38Zp+Fi5m3Sf3xsTXCFM3wY0KA08tNZUYdOc4+3HUTcgFw7HC+nsmwnAPLsOpdBk3Q3AkXIn
	9PNXRlvPJuef0s0URwVE1/GsosvfZz2oBkCuC9VTKwMRRpgBia+zW7dpk/sLr8iGdtwWUMK559j
	qR8bn6aZTCMKGqkr6HcVzwkmkyc5aZYY95rw6iSB1pcH2i7J/aBPsS54Nwo8g9WNc+srC/H7fA0
	0Q6AxZf60Kjqru4a3g
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164924045ad.4.1798455645742;
        Mon, 28 Dec 2026 03:00:45 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164921935ad.4.1798455643139;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
Received: from [10.204.100.88] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm150473055ad.74.2026.12.28.03.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:00:42 -0800 (PST)
Message-ID: <9b15c52b-d8cc-4717-ab7b-a8dbb2d91784@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:30:31 +0530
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
Subject: Re: [PATCH v8 0/4] of_iommu: add support for "iommu-ranges"
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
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
        Alex Williamson <alex@shazbot.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: d4V4ObOluLe3XjpkVWPSgvfToeiwdgLp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX+qbPtSip/ClN
 5DVbuJ8mSWHWJoWjRjNKet5Qdyj1xS5ZV/tkJWYKq2VVnrqijwxTK1YiN6MIqlVnqLhY1Q/UWV3
 i9G6oVJIeDBENKAj7Hg8fNAVTXPE8nAOjGNyCh+pkgWmP4KL+jdS6duhPyqzxNtI/oSSzant/fQ
 4k6luYH1JMUHBBPWHowyVv8/QNBc2OW+/WIzV2RqHvq2UsUnrpVaAT5Wjs5++VUOhezUEC6neRI
 5v08y8MPYJNmk0mMstIs+MyinTKT590V1RCnUmnl4SfRwC7Pb04PZ/gDXXzm1ngTmilHOLkC+Fq
 yrLbmDC2XSrVy6JNh4XpJ2RMTzAlG6aesUVRqv6xGBfKBJEmsGeibWnEl6WBdXTsaThnbfugc+x
 MMo0OzVVjOwVkPMlvjz1459Vgytvii5N7ZkorDvYnR3PBkxy0n4YObiNnZ1vydsP8OOUaONZKg6
 2HhhXhw2G+WUcB+hsVA==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b32415e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=0P34rZEz5xlu6CPbOlUA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: d4V4ObOluLe3XjpkVWPSgvfToeiwdgLp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX7MEAbLKkujQm
 Cu4qJgY5eztBBld7JJK4tOdG7yliNU6iXkv/kO8Y/4SfSn8ihekAOuYPhixE9Eyd+c4qxAgI/c0
 svr9r/6bz/WV4Q9FiT1QFLlYw/jDS3s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Hello Will,

On 11/20/2026 4:05 PM, Vikash Garodia wrote:
> Vikash Garodia (4):
>        iommu/dma: Keep reserved regions below the IOVA rbtree anchor
>        iommu: Use resource_size_t for reserved region length
>        iommu/of: Make OF_IOMMU depend on OF_ADDRESS
>        iommu/of: Add support for "iommu-ranges" on a device node
> 
>   drivers/iommu/Kconfig           |   2 +-
>   drivers/iommu/amd/iommu.c       |   2 +-
>   drivers/iommu/dma-iommu.c       |  32 ++++++-----
>   drivers/iommu/intel/iommu.c     |   2 +-
>   drivers/iommu/iommu.c           |   2 +-
>   drivers/iommu/of_iommu.c        | 115 ++++++++++++++++++++++++++++++++++++++--
>   drivers/iommu/virtio-iommu.c    |   2 +-
>   drivers/of/address.c            |   2 +-
>   drivers/vfio/vfio_iommu_type1.c |   2 +-
>   include/linux/iommu.h           |   4 +-
>   include/linux/of_address.h      |   2 +-
>   11 files changed, 140 insertions(+), 27 deletions(-)

I have addressed your review comments from v8 and posted v9. Could you 
please review and provide your comment/RB tag if good to go.

There are multiple media patch series which are waiting/blocked on this, 
and this has been there for a while now.

Regards,
Vikash
