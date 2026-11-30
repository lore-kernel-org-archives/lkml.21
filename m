Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032182;
	b=ZVZCeqwzkq41JmRr+A6sxdyHIBzvmBNmdHvLR+IK7ZY7mEjS2UVxUQ/2rS+2rYhEuyCz
	 ZrjCpdou4GJyFyeP+iNWgjiXnthLqTeqONkra8bXHQPyZkYFDEiKe83nhCRPPLmvHb77K
	 aX5+fZn+DA9476bVLQ1HKKcz4jRfo/T3iobZqZ89HkBbL/5o3CAi4+0mmK7QVgp20vUKK
	 zG99XH4iCKUVEgMhDxCOopHOKEWE4FS3VpOdM0xrzhQ8+HoxpWtoQKWPGawtlSWqXbj6f
	 NwDinSdADEZeZMOTNAFOWwaXglR8j7gB/RZwie+TxsXuXkw/X0QF/pRJhWomFmHz22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
	b=yhmwbn83W6uhBMyQcUWKUsXijZ78F0VHlekKjL0NYOXtI7GXLq302oQliirJq/lKkSWG
	 zrKG94PRv9o071asmvjBjsHZNOYhEC6rW+5wwKCKPH7l3Nl26F4N19ZMrp1HcOtgj4SSx
	 qrXAjP7k2WdLIPTfJYE7pBdjyutYdq61PZ7s2MS+sphUB93uYPbmwbhZl9V7/KU55OP6z
	 uU/3Ff70A97pi75Sb6QP/vG81CKU7t36w0W9mjJrY3NWjZz1ODqIYdzTxZEP9EnVXfMCK
	 56sQKWBfnpXzC+KT5rMKe0sUX79e/d6NbcqRlM9YyJEiCpLzi/gGhHJxxEVvRbewxVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BVg/rSQK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bo7g0uOa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2107A606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2107A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVg/rSQK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bo7g0uOa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V30s2004166
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=; b=BVg/rSQKqeYiukEA
	CZrUZ5K24/88okoOedykaJzLRRQEd0x/aXUQuef+lEdyHIDlj0T819F8GV8EnhfN
	63aV1zIcmr5mcz8YoBqx+DTBiElnjd1r6e3h7o0SCykp2hGoir5A4+I5ERLbHp4s
	DVZpjjAuo+SydXuIAl2usCDcb6nPOBEAfFJ3TaEdlkDlqkvGNz+sYMz+W4ARR3ha
	a6mLbTJrIIY2wG5iFi/GRuS+sKfyqmmjLt1Kz/IqNQpeFjAYYWlvcszAPaVPAmcy
	ydZzpIpukHyo7f/iEWfjw7ax7c54KGaBt1sBRY07cIvTTzUrjEhwPB9vG3tDHaVA
	e+6TlA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gq48-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:40 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16788821cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032180; x=1796636980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=Bo7g0uOateNLRkBdDdUwRwUs4BRYBnvIhCvmybWsBHyknXDs5RfHwXkBR28MSfOrVD
         y5T9NN3SfEVI/NGUUFkFuGIZt1jnwnwE0HMN+T6iTJj73+UIbqLPXbiPBvKRLAPcKDH/
         AmAER5xnQXadGdjp9pVmF8ZcxiIh8j2BvsXonF9YCARTZAv1FT9yJvqO/3Ym7aOUwpNh
         SgBqr55rzBdx43PHSVt5BA1uhQttbdJWTCrd7QhkOtsirb+gBl/u7Gdf7g7oDjN1KEnG
         yIPaqjvDN5LsmcTm8JTtmOEeqpKrW5t/cLATRhPgVGBp19MwNpFtp5PbbxB8cdI7Ljni
         GBVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032180; x=1796636980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=RYpDgaZ/Xh3GdhZW620ukpcogLyOMCUHbD+n++w1fcHIzOExNvYjH4B3xMzgEKp5Vn
         cJZcFIZdRixycVrS30GPyBHPwSnMC4mWLAnhihr+CoRmfC6MjNxgDflvOLu10DK41slc
         i02azrId6Ug86UaB0fBVQz2h2t6PjvT95YAegErUWiUWLm0WhyzqfZoYy7b2gz7ZNGbQ
         9VQTMNVTzwY9LBuLhgH57aAsllpjYbAIhEvQzoJvCOnpnoS9VEHEZ4VTxTc6n4dBxsPc
         rSKuRmiNLpb8waIrDuYpPL8MRaSARI0jPs5h4fRX62WfoDwpoNhQ7gvt7hdHTmoxrl7t
         wjZg==
X-Forwarded-Encrypted: i=1; AL+hErGvjMhqhl6DQV+AW/6YbqsGnXaCW9fHZKm6n2mBSzftiNt/D0oswLX98SQdQQ1Iff4xKguW17lKHun0mPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ABd8LQBmZE3c67/K+fRdFEnbvef3DQZ6+atekWPRpvjs+vWCS
	KruBqizcaiZSWRKAoy9dJxQATYFO28qNoMWBXqSk0jCDJf+3HnXPv8oWhbFXJjMOz6Hsaj1PDka
	1NeE5p1pnkS0Xmt7IsTg5jbjtSiCX6/DzjDJdGfBkq1VnXve629bfGW27oAgWerIFznc=
X-Gm-Gg: AZFdTZfiXeHunmPIgi2iP8kX0hXljlkolBWDfsuCZA0eVTnP53t8Dh5EIy3pVzycEsT
	tzookbZS+v5wH2WMrlzFf0jRvdpWWFd9rnqqH4XeTzs2uMr+IDKsqbNYazMvuLaDUTU/nNxiKuh
	8F+AqbNIElI68niUKWLiGTqOzt/HALUBMuvfJhrV0aIoPWqe5sVBz/WFC4v5JoNTGW4nlWCxnCM
	5ZqoN2JY7ih2NdAnTT0Iv6QDt14710mHoiR6oPJP6/dVShmIlppF1pS2k/F9x1NZ2Yg2UNKSNmE
	9V8IsHvdtBSjLsOb6n1UWr+n40uXTFhSBONVP0kv01Ly5hdCqQt3JHLdQUZB3hHC6C1NIY6Op0p
	m2g46dZk2A3dV9K7ijx8nUmimS/0nwtwE7LlFtGmfBsGxZ/hZSUqRts3Bkgoxr5VYNYI82oU=
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276481cf.2.1796032180475;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276221cf.2.1796032180013;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:39 -0800 (PST)
Message-ID: <5964cde7-54ec-4782-961e-86388b6edefe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:37 +0100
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
Subject: Re: [PATCH RESEND v4 08/20] arm64: dts: qcom: sm8250: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: xYQvRxmE15W6kwc_EcxUoei0QktpS-Nz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX0hVZ+XjiSFMN
 UGK52XjuUJPNiJn+AUpnM8BcOXKkcWck4ocCXTUvpW1x1dHLbkeoXrJ+K9Rta/5V0B1obHge+QX
 keXU4+UrFhYPTzC+/W3Q3SMgCY5Eq6Q=
X-Proofpoint-GUID: xYQvRxmE15W6kwc_EcxUoei0QktpS-Nz
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d46b5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=hjoFGZ7mZGlOR1woDgQA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX223jXUxZAIjb
 Hrx3YweKMod54gQZ5h6dOPZXp233JtHKfk33/RetYlillOA9Omnv+Z1rIpApW60mcmvYnO1QUCc
 j4VlY2qL/kPPM/G+cue14310quVbJeSS+D4rWh28GZvnEeewZ+SAjEBH/DfaA1am9KynfmT6YkM
 Y0IOFB4nAED94xZ4xJejL1hYqoHklrKt8wcttiHxRf8UOFzBpVygWSQfWRwTzfSNlESF2CK8Qnp
 9y7kmGzwvtKs5j77q+8k5hOw40lFnbjufpL0R9gcTRvfzvO9Qyix0q6DFbQwD8VwBYMNV4IUMH4
 2TkIP/Kd+wVE7LUp+tcEtN/SRZueLhrRdsJsm1O0O9jFDqoUpWX/YVGkBd95q0/KrL8VoICfNSC
 7naKLw0XT4KFzILnp5WL4eQ5mTpyFHFOV21ZJ6C0KSHyuMf6GPLsBXVfgzEzJwQ0G7Kdmrq8m6h
 uiZRY+akSJNyjE7vl9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8250 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
