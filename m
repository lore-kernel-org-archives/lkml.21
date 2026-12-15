Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303493;
	b=i79kEz3W79yug2112OuSbDVGj6lo32iJNqentCxasbECIree1HoGYXv9dPUc574dfO0F
	 d67uNPlB7ZvttVkvnL+ssQgK5nS9v+YXwq6ZvIHxzf1AMXT0OF0AfVp1IxpJIjepWZlPw
	 j3/GNnvcpri4dEAMvMmSRx5pqihgKhyQTSEHLT06vosevsoYOZvvNRTM1/WP7i5+IyJgH
	 1kNSCi7hRocv73Pm/5LvlH8bNy7I3g17Kh19Hd6/8+H2OFO+THZeeybU8WbQN8jXkpTXm
	 OHBXWL7Jl6bG3bZ+T48+FCFuglo2vaWGxz9g5xB0f+081vFg7HB+huq5Zmr3kiikSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
	b=5iNh7O3Wn/+EPBWeiV7cevr9Y/Tt68xHgv3oj5olXXYXgRSde8Jtwq+BYZHy5yrA1+hl
	 piQg1Re9jvcVNLUcnPyOee1W1MzxEmk2IGZ/1PEXXOsPq8aOPoytUyZxSByOTuAPWIg3I
	 umYfJyIkOmQ69ENX6dUVd7twj6/zmFH0mGc+vmxGhIsBKPJGRO7lYnTQZVxiFHzBub3xl
	 RBbJXOn7fkhJdVo484ZaPQEmGl0ii/aLm/K3IP63ixuMZl95G3rJJd50pI7zP92vMKJf9
	 Z0A8hLs4U1X3uGFHVPRw881yFK4FxgtSUD/zL8rmBoDwtqcgQLHgG6yz+g5Ivg4D2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ta8ubXcg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNR9CFQu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C36A606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C36A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ta8ubXcg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNR9CFQu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6W7e2215417
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=; b=Ta8ubXcgvvJTdj6Z
	4riaWf/SJW1McCGjNAn8ECsMJW9AzrOTZLrkOuFiLgeecw0BCOYxUqPiboOuhDkj
	ckAN2b3/9BfNV41PepZNImcJg44/QxAbF+awDeOAOiSo5JBjTqLfePtmVcarIyzA
	emSELK3dl9CmGzx9MvTtmuGKxoVFF42GlYNsLmXfIbr7YvznGDwsI2D3YTxSljuF
	0GBpYB/ZmTHj1hlt4+kzcCnHMgW6LLD1sXyN7c/WlITCBp0QO6D2h4hVxRgN286U
	8TGyJtDnkuprUK8qPzOAALVUvlSSEkd6f/npBzhPOy90OBC3/0cu6eSkq48zog0h
	w9rRNA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s91jv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:58:12 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so575375a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303491; x=1797908291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=PNR9CFQuUjoW/JVF9C00l0m/VQ9jnH7Qv0OZ/duiPY3CU8YHZVwAtpgrFKzuRttdx1
         jPhLMR9iBAuKpPFrzHNdN5uTkYj+FzdrygObx5IyehI/WdxIQBNIQz6zEJPwjw4Ni3Eb
         J3HFL2UW5zO4Fa1BaTLcUmXiwNCRDqgxuGoqtUH31xwbXmd/KmQvWGOV4IOg3KaZfbIz
         Ip6bgANBEEzv32N10CErkaZQp67oXdPD6HKfd7AiFDb4ixqIc2VOrti9cNb58/IKOqH9
         u20XdZcMB3Zlf5XXWO55KwDjpCaPubtpGbjUpIdWPNbWtcNhyCAwaG4pLxGlqQ7qe0lj
         UTyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303491; x=1797908291;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=hBXzuzueqzfsHpSkNY1diEFoqvibiOXMW3H6jOqLyh/OPx2Jg45uXCIZJyp0wG3zj+
         DsKCMaM2NCI/pBS2hcevfsWfqUMQZ8H8eVpXRn28kFW4ajIxItglRLUgaajRnq44di9f
         NfAS6KdWPh0x4JkiqukgGjaz1PZFaH+7zrBFLjDzb2uDBgDTg8nUJs4iKyqGYUjiJe2c
         8LkdiVK3ofnLVkZe+DFWrkydvWQvY0AsO7y2XWXC67kE7dEEO47mf5n2Y6b0ExlIbf0E
         qrDqsKzn8uCAmavau9O0ZbBOzufAc4TJYfuo8UbYkrfsgHlqhnX48bKGZLat4jHO5U1t
         kTuQ==
X-Forwarded-Encrypted: i=1; AL+hErF/aFCjRXqRBbY9s3VPVc/I9LDktbU+7HxhUAcGZuM0Pao7bakcKIKsguYE9j7GLmJJiLFGPCuMfy7i4l4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8s52FLbzGnH7EWy9YJl46UmpOXLzLC/b4xSVpWTBYPPzkwZDYw
	6hEhQM0008+1B3CKv6amGAE2k4I9rzCawrnqDfMYzm7lXhOqI6dZvKX+fGBixX8/dNiByFUAXHU
	smLzzg6Z7jG4s+h/izJFeIUb5jZYPZ7419Sf6x0/5YNWq/o+SQJkTTHCsiKAIG5d1zNM=
X-Gm-Gg: AZFdTZc7mJ1RPEyyJihS7FK3ls8UpuQn/16Yf5XBX9mra03+E35xxkffvzn2yekQ0Ra
	lyxXOp464Xj33TM6bY80jAk5NahwHJvxxnGSVN1W4cMssi29E8M4+uTNiON5Z/29WKAm7d4IPxW
	Th06oeSkC01IOUSdCXtlsGukrQnmCFOu54FrQUevGYLOxRuDuGYWiY7Y0yTQcvpCZP1yrFywsgq
	LUfAIdrJCliyunpc0aO49RKJkuc6iHr9gAiMrNXEGE2fV1pc2SWxCt+HVxhuzdywa2EBkbVZ8Ku
	UvqdkQgTtOu/Ml+Pha65iFV9lOC6brkYypwFRdR22BzKWV0mr4v0EYvwkGvsdSI3vkxhKkqlji3
	IrPLxANtXNNBg5Z52QYtY9yaZezC7Ijcb84NSSkGLak/YRbJQg1hb8Gaq63mPAyAWg9UWhhs+V3
	8npV7Fboh63mRtjndnmgreVLs=
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676524637.44.1797303491155;
        Mon, 14 Dec 2026 18:58:11 -0800 (PST)
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676499637.44.1797303490610;
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c83c89c7sm117339a12.3.2026.12.14.18.58.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Message-ID: <953e5312-6003-4a55-8e7a-17619e989299@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:58:01 +0800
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
Subject: Re: [PATCH v5 3/7] dt-bindings: arm: Add MPAM MSC binding
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-3-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204830@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204830@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX384pSxXf+zzf
 P+uo0HdtGTmUqt0h3nVm5cYplfGIeEfwgcZBgaE49eFQIkR8TqWMw50QOAbhT1FypuIG+QkBwXC
 1ES+XQaGqsBb3ueWpMU9oyZweQ9IqCQ=
X-Proofpoint-GUID: uziK22sFShhyPNK2IlwgJXkhOetH3Ps5
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20acc4 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=WCqZPDOcVxPz0aitJ0wA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: uziK22sFShhyPNK2IlwgJXkhOetH3Ps5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX/bmBJ0ipZQeP
 u4cLwBpmOXW2AO6+vQ5leO8IkOaAOX/nxw0yYW8cgLYunT6xtbLx7u7cX+IyIhml07hV9lbP9bZ
 uEHAes5e3xnUyUKX5SCcamWPZo3TaQQAwwGctNeO9js3QOwQ5bGqhFiDTeY0dXRrsDjSJWTeCq2
 tD0lB/XksGHH9/qYYBYEc3iG/qiqV61I1RhwcFLQea+GuDK8Rb5ByeST68Lfez/RxMxD/qO9ydQ
 fZNVhk/OX/+tfTruCsLZFZS1YEnO9xKacwsBaJC9qENGbuN3AU9OHVwNEsLW/QoMOhhKhs9RiAo
 B1ojnxSEVP+ovRju1RwLZUBbfz8XATXwUzCo/A12iEf15YvbjAJGgz6cN9rMpqHEZkQyZh99cVW
 O211hxPG1BNtLv6po23GW9TTmSp7r6Pql3AaKXpj8Xo/B18gADyzA3gDwUtbXoHVHGsggfiSevE
 DS6tuGjfczqhT3UWBpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150011



On 11/9/2026 6:38 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: arm: arm,mpam-msc: 4-cell reg on 1-cell bus in
>    example
> - [Low] dt-bindings: arm: arm,mpam-msc: missing top-level required
>    property list
> - [Low] dt-bindings: arm: arm,mpam-msc: property order and unused labels
>    in example
> --
> 

The v6 addresses all points:

- Add a top-level required list for compatible and reg, since the
   driver needs the MMIO resource at probe time.
- Change the cache controller's reg to <0x30000000 0x2000> to match
   the example bus's one address cell and one size cell.
- Move reg and ranges immediately after compatible and remove the
   unused L3 and ddr_msc labels.

Thanks,
Yin

> commit fcdcd9b567c42204dbc32cc6d1155a3dddba1926
> Author: Rob Herring <robh@kernel.org>
> 
> dt-bindings: arm: Add MPAM MSC binding
> 
> This commit adds the Devicetree binding schema for Arm Memory System
> Resource Partitioning and Monitoring (MPAM) Memory System Component (MSC)
> nodes.
> 
>> diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> new file mode 100644
>> index 0000000000000..b52599b47a1cd
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> @@ -0,0 +1,62 @@
> [ ... ]
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: arm,mpam-msc                   # Further details are discoverable
>> +      - items:
>> +          - const: arm,mpam-memory-controller-msc
>> +          - const: arm,mpam-msc
>> +
>> +  reg:
>> +    maxItems: 1
>> +    description: A memory region containing registers as defined in the MPAM
>> +      specification.
>> +
>> +  arm,not-ready-us:
>> +    description: The maximum time in microseconds for monitoring data to be
>> +      accurate after a settings change. For more information, see the
>> +      Not-Ready (NRDY) bit description in the MPAM specification.
>> +
>> +additionalProperties: false
> 
> [Severity: Low]
> Should this schema include a required section listing compatible and reg?
> do_mpam_msc_drv_probe() unconditionally maps MMIO resource 0 when probing
> DT MSC nodes, so nodes omitting reg will pass dtbs_check and then fail to
> probe at runtime.
> 
>> +
>> +examples:
>> +  - |
>> +    L3: cache-controller@30000000 {
>> +        compatible = "foo,a-l3-cache", "cache";
>> +        cache-level = <3>;
>> +        cache-unified;
>> +        reg = <0x0 0x30000000 0x0 0x2000>;
>> +        ranges = <0x0 0x30000000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
> 
> [Severity: Low]
> Should reg in cache-controller@30000000 be <0x30000000 0x2000>?  The
> default example bus uses #address-cells = <1> and #size-cells = <1> (as
> used by ranges here and by msc@40000000 below), so a 4-cell reg is parsed
> as two regions starting at 0x0 and triggers a dtc simple_bus_reg unit
> address mismatch warning during dt_binding_check.
> 
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
>> +            arm,not-ready-us = <1>;
>> +            /* CPU affinity implied by parent cache node  */
>> +        };
>> +    };
>> +
>> +    ddr_msc: msc@40000000 {
>> +        compatible = "arm,mpam-memory-controller-msc", "arm,mpam-msc";
>> +        reg = <0x40000000 0x1000>;
>> +        arm,not-ready-us = <10>;
>> +    };
> 
> [Severity: Low]
> This isn't a bug, but scripts/dtc/dt-check-style reports two style issues
> in this example: in cache-controller@30000000, reg and ranges should come
> immediately after compatible before cache-level and cache-unified, and the
> unused labels L3 and ddr_msc should be dropped.
> 

-- 
Thx and BRs,
Yin

