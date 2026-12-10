Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927692;
	b=v9ZPLm8NxwpD99B+DVUWOk3qM19FID6pkPceZ5dCfn2RXtWdSN4NZhoicY7GzMT2BB7+
	 5dgl1XcIWjiZ7asjiWWnTfrTZI1LsAh3SLY2mGGdZAglJ+kOepu76U2MRaWYInc1NSwpX
	 FkP/XC6+KPzapmGJzkuKZfXyVRRCYEpwfCSSx5jwBiIPuo27wFO75wkPQMpsImU8DrbPG
	 bVylGedrtsr9GOXrjJ26vrEiD5j7LPKI422bzBYbj+IhODusnAW3mqBmlLs1TdrB3P/Nz
	 hhyT8xWfzFijPr43SUCt50hs1rN9N5wMblPtyGILdgtTJS3pyAkwvOx1I0MXhETXs3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
	b=yQU6Fmj4joSB6VKuFQ2gAnibyGYQQSB56q2BSIZNxwtA8NdOO2VqanPg9lQr4dtee3Jy
	 3xrbFXHawFhq49267eJhoFQ8kych8gunRiwKU8fu+tPN9e2Em9kV805ErDqfHiJgJ0z9l
	 TSiY44GQvtL4+cE2dNgxKEgZmjGGFl0otjZtCDM0DCRrGHHnDks1wyve6TdBhaGICcKqf
	 +ehUr25nKe9s2zTp2Re71vfHR/WcbKdjB7pGMjKz4Z3vHZwdEL3UadaVVIvLylZFt2TNG
	 /52QhTt/zlkMeEY4FQcUeXo/sRD4uaSWUFdFBdMxhQxMRxqbDiucyp+w/kS775xhPLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gLz4atTb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlZdGgby;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF8F606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF8F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gLz4atTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlZdGgby
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIWUY42509745
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=; b=gLz4atTbrZQafqU7
	PZZsEGYNRq+d0JdX54tZjJNtdWu5OrRvY34HS7f3D87ftb2Lin3lLy9s84fSrNFI
	N5WKO4hkdhClvbWs/ang4Sjolq1TP4B7JuySspYRe4e/rw3ypJtbBQqnYrdp8XEX
	jryZkeB9cPHwn0raVGiY/Rov9jatiTBFfebIBsrkyYRv2+dOCAiYVhWuA8yGRxLX
	UQlVuxjzfbBmWRLKeK6W/oI15VY03lgXPcwCWKjuEWKalyQpGDvwpwtFLAxWcXxv
	C2kRm125RjXHqWr9NEzOuWMUdWnD+4NUww3USeQVSOKggknd0TYMrVDsHJdvgEU3
	WNlB3A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1ehn22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:34:50 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a66so361354c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796927690; x=1797532490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
        b=BlZdGgbydAPVPVUxdNn5xtn43ADV2Bx3PU+BkVaItIkyr/kK4p4LAAMfjU1fvsbtvj
         X8Q2HIdCLDRVZfB1EiJRdI46B3LZI6F4ozNUBMIP9hddcTs0SDYDXDcwhdIMmaqYcT3G
         7GTEeAVecOW0wwz/U8A+TbOe+o9AVHVIvmArvbUwBcWe91kEOkrx9L8rpWAL3VpDbjQU
         M9iEvglrmdKUywicLb8wB00+b8ZBkD0EVbtmYm1vc+QbsiDoJVVnVIu4By7lIeo7rn6/
         wBdDVYucFKrzxpBsuV3xDnFQLvVfRwre02qYdhv+OHrrCipxbNzDeGjhOkHm+U/hEKv5
         BSGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927690; x=1797532490;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
        b=oXMNcKxtWzgeuEOsl19kuEss9CEgnVgnoVWoVYnPPQDRPQFwaJSHBzjPK+RMlnNT6T
         0emITxfOEC7ERMJ4Wz3MLY1C8d+l0D3G1ZSgM9+bxUHZvl/+COjwM9iVzwZg/Wr2TfNv
         dYCAVGOBrX0WFP0liefYA6rEfOzag/ZpEh952AJPiDbU4qijilZYrXESCUUTIC+t8MEX
         r7RkpTRtYDpw8tCVnrB6EOXBIwAdQeVW0mAlxSc3F+icS+kDdGBAiIm4ih2v7hxr485J
         tLQ53zpG/auwTxNJA8aDfZOc6rizI8Y8BWFZAB2jbq+6h3uEcKiHUcWu+MLsQAI/VrpF
         F6wg==
X-Forwarded-Encrypted: i=1; AL+hErHres+0dqysCPTTGq3A79J/GmiccuuPhLgOJ5VAhqtfkCCFE1CGtTZkBRA3rdQ+LKyLtpNjc4IS0TX1amU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kG8Do9bTSyO36PsTctVLepP+IfxuGH4TyDLmISzaE659UjjGr
	zQ/u3xfeTjg4XNo0dJ8qvEh1HDTLfE8XH1v8j/e7lhCXdgM/p0VvIzbUj0yujjPvFXV+NLKeoua
	U0/foqjbFZJhK7tuXwjWYrGfEsLnXMJLrfHomRwEjwqDTW8CvnEHs9w2X+Zt0ywdYfi2fdWCdNd
	k=
X-Gm-Gg: AZFdTZcbO97zzNy2C7P9nZYxaMldo5rZUZr2Y4Z8bTZyOdOYRekT6/nMiPvpIs+G+Ou
	RBcPC9Lia1L8+JJ10Ys5quQhfu2uatDjcC4Ro220Z0LR8D3ev8reHlRXvymX3HNKmDs7by/hgWZ
	0T5RsorpSyOgSukidsnnrlALasg/Hec2N15NOjbxTnmcD2+sL+zuOPyy47sb+Bi3pU0r2zCyZ6v
	GfHasT61pHWEBs7IjlBxNcDjp4vAK3WY/i4Bwu6i7f/yYTJSvHEvtSZe3YvCv35DvjTvkINexZU
	uwXTNw4PDirHmHkD03hD8Xso5gCqeIi23u0+GmlCDIr0LCSFOuJvl170VoBnVXf6FCXKuFkar9U
	bLF6GXMXNV6OGMFr1gOy1JkN683rhX6WbfkwmW8UAY7+iw/8mYy3AEEZgvSxLN2Gcbfm57OrakQ
	==
X-Received: by 2002:a05:701b:2313:b0:1b5:7351:955f with SMTP id a92af1059eb24-1b614f00aa8mr307242c88.27.1796927689576;
        Thu, 10 Dec 2026 10:34:49 -0800 (PST)
X-Received: by 2002:a05:701b:2313:b0:1b5:7351:955f with SMTP id a92af1059eb24-1b614f00aa8mr307192c88.27.1796927688938;
        Thu, 10 Dec 2026 10:34:48 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6156ee636sm321101c88.5.2026.12.10.10.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:34:48 -0800 (PST)
Date: Thu, 10 Dec 2026 10:34:44 -0800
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
Subject: Re: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261210103444.00001634@oss.qualcomm.com>
In-Reply-To: <20261210110722.31693-7-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
	<20261210110722.31693-7-steven.price@arm.com>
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
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1af0ca cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ErGfUNjkPwPtru9cnNkA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfX75iSyJJ1bxWy
 omHkHveiqZapwgIrgqz9dapjjlaI0s0WRctPHmqnHEMDyVWHxuVhEzPKfRv2IaVgXqDMazif8pe
 0RHdYQetHvOCduGsqJDrK63pb7TpqEM=
X-Proofpoint-ORIG-GUID: w_xSJHHZ21VZVDhrP9GZcZSr0iLXdz_W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfXzQfBa7ISBgVu
 GvjPjoXK2TbqE65K5Ue8Cv2LAWW+x42+gT8dyk1asF+zieqMPZe5Ij07Qe+AX74ii/XqYfEPODy
 GHn0x/t3HZLzywLO83OZB+LKvWfDuFjoaTcVKOzy4a0jUYOVHJC99mBlJcgt9zOqgpDW/WTHhRz
 FnAuNTUnXxBn9/xsMNBJT5UW+gO46Il92glkPTryj5F0+fooWD/P4UO1VnOBtueGrcw8W+PRS3H
 QphQLhJhKI57rN4AX+ThgQm/9ARvEqCy51l7g8qRWmZTxtiOe2RyW5EkqLgONuLpCSW91HGQIWd
 Dg8ABhu+e8TcW/R0NFD3hpAUCcUPo7TttSf6f7k8ZdauD5uXNoTdmrlUPYMbWd9lriCqiEq9YoI
 bL2xJpOqy4zIgVzkHQ+3S3t/MVpud7ki4CeyDgCapXXQMV1gu4fNs/ybEQLKXLYpQuOJceXzMao
 aZXCZtx7OQIex5qqH7w==
X-Proofpoint-GUID: w_xSJHHZ21VZVDhrP9GZcZSr0iLXdz_W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100073

On Thu, 10 Dec 2026 11:07:16 +0000
Steven Price <steven.price@arm.com> wrote:

> The RMM owns the stage 2 page tables for a realm, and KVM must request
> that the RMM creates/destroys entries as necessary. The physical pages
> to store the page tables are delegated to the realm as required, and can
> be undelegated when no longer used.
> 
> Creating new RTTs is the easy part, destroying them is a little more
> tricky. The result of realm_rtt_destroy() can be used to effectively
> walk the tree and destroy the entries (undelegating pages that were
> given to the realm).
> 
> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
> the protected IPA half, then use REALM_TERMINATE to move the Realm to
> ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
> entries are not live and need no explicit unmap. Undelegate the root
> RTTs only after the RD has gone away.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> 

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 1f83b8390b28..94ecdef07509 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (unsigned long addr = start; addr < end; addr = next_addr) {
> +		phys_addr_t rtt_granule;
> +		long ret;
> +		unsigned long align_addr = ALIGN(addr, map_size);
> +
> +		next_addr = ALIGN(addr + 1, map_size);
> +
> +		if (next_addr > end || align_addr != addr) {
> +			/*
> +			 * The target range is smaller than what this level
> +			 * covers, recurse deeper.
> +			 */
> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			if (next_addr >= end)
> +				break;

Now I see the change I asked for (particularly the = part that hadn't occured
to me and only applies in an even more subtle corner case) I'm more convinced
by your point on v6 that it isn't necessary.  So if you are doing another
version and prefer to drop it then that is fine with me.

Either way
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> +			continue;
> +		}
> +
> +		ret = realm_rtt_destroy(realm, addr, level,
> +					&rtt_granule, &next_addr);
> +		if (ret < 0)
> +			return ret;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			free_rtt(rtt_granule);
> +			break;

