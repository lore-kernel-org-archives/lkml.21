Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935207;
	b=GwTEzM179XqjBminxv3ju96zbzsvDRHMN4WfvppL02gbY6oxaj3onbKbmV8etekM67Jr
	 KfurKCHqzXiqChWuVthVaEGjC5yCLjBsZL7f6jRQjM2nST2AkZMn+aiGEZObLqnzsstb4
	 54HY96z6G4vQCCkD4/AItNPBIAbCw1TWKEid1WWERGbzx1TsYDYKhseT2p2EdJOu+KDdg
	 NHTh5g/dWwM/qpACVx9UiUtWmln+jeICkztMlpX/D0UlwUwHvTFU7gVx0ZGSRBNe9nAYl
	 H/SADjz6P8vDEXMdLpLjNmkfIURtmfgQfOfC9eQW6yZsks/tONYIteJ1H1pDu1Sq8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
	b=QOn1zP3l9XeVn9kjgNr70rhHEqn0dLfVgUpaB0uSz7szn6Txx8JiNekzcikS1XugjRyD
	 vvMTsFU3HxZf7RVUmeT4/F/wpn1OP+MRlnqOwmgNF/Yaa6TvqUOFp0WQP9wJFdlsSbLrr
	 AyI1PjZ5U8KE/4oLAtFEYgFdHIXSTiaPyh698AAmdnznSuFIpfrYO0XQQzFZc4fTqXe4D
	 yXkUnHs6LwRDL97WP4d9Ejomv6nKCDerS4R0mErQFTjhCt+sQbqLhL3jDv034ZIHsDeLU
	 Wsf39zgetaW1OYrrVfYY4+8JqSBA3D6KTaYj3XGqs2Uy/pVgrF3JhjOgmEIFunHzp6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jz2Qx31N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqbELwPm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE894606A687
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE894606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jz2Qx31N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqbELwPm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BMZv1077680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=; b=Jz2Qx31NlmXuz1Ho
	OoSmVJFRJskmXKghERJZ54wEVGq0ugIW0tshCU2rgBVsdd+wFuXE+EPZeRSsT0wh
	VSp/mU7Sf18wvK+a8ri6h7WkjqtyyuHNVGflgAF1+aKwDvOYIwdVQ5a+vlxa/buQ
	bA4zeEzzsevjxhJvqRSeBnjnxzyQm+K2hbPkdXv7WxxiwevuXjjx7NGQswwdOU1e
	yz53ADMQMiO8tp9uG1mA8sEZ1frd5Dk0wdWbJt16ZeK7cY3LjBK3ktwh1t8TLmuS
	hxKZFvk5mCABZkHp/pRypUuxQOawwnTQR4C4NqNTLJrdprw2p3WPoSRPawie1C3G
	4R8okg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0uaurm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:26:46 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f775b08b46so4133365ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797935205; x=1798540005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=gqbELwPmVPWIblscE79JkOhov7lm+Mx9RWm/hhGqOuvTSrGQWxI6kPXlcG7zLMe0Q9
         DoeclKBg9nXu6RyL2D0/bSAeWCAzWOPHF41kARlYacH4G1rSfQfoZ5mpnNhSIkNLBan4
         Q3vb93yqpevMCy4nm1gq+TAfbPC9y7KYmNOvs6eoeQEVHiJmkncMQIcYdT7cUNWxTadk
         Etb44m1E5CBtS6rqr67ni8kY3OeMULCh+tGELHObPxVZeo0t37+kF7Cv3069STtRADUs
         5q5uOJALaZYX1zZ13b79cE8nxkapGYLrFcOoAcR7etpeR4pq3ignj5tbGs2/pVhruyeF
         k55A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935205; x=1798540005;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=kTYOi/Q8auW/ifn0sQVfdfEnz+S/jg2XJb/3Qv5VAvWuA+sflVRtxzZKFBbnliEcYY
         tlgwa5OdWc5Mn7sTFK+Y88KdkMb4jIMxon2fZxBjua3XR8BfbnEHQuBzNkUh/J3uxWWS
         yHy6JsaeGwg9LHoRJIbO8hXZY3blmn0SobBbC9byL4LRSVn63t4JsRALmWWdAQKDrAQX
         W/5CgKjSW20dXX6G2Bxq9iwnmuNaiLEmYLRP00H8kFSROZsup8edlrIWzh9Veecuqz07
         9rmzd6JI2Jfl2PVCjwz7WwWKF5Huf64StEBpfb8+KnaqQnK5YoQi6Mbtjs7VhGVQP8pG
         OGTg==
X-Forwarded-Encrypted: i=1; AL+hErH2PQjvhn9QgXGLNoTNtClSAqFAHsDx/ySrHjXwx4f/R3abbWmYwlqcAlZ3lk+htAfoRjcYdFAFajBvVWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuJy0hZWBvL21/5PRdIgV0QMTSsZpgqwLNB/6fMbVyiKlTLPif
	wwUCOyCXks7Yl95kvmRGxg6fDRHVaEamVYtf4F1iB6ZDmngokx6wp33CwATKqXkt1kgXqArbMPp
	Hv+FEtInrmsF/58hfJ1Y+7WAE8NyxWEIVFeeT5NAgKKC3q4UxLrrnmHbDqU2AK0TnU44=
X-Gm-Gg: AZFdTZc0wXo4FZwX2+injNt5oQdg2KpPvu5PGuwLocrs54uUrQpLKKGJ4EwKYj6v8U8
	B4oHz3KIdyB+tJ4Epa9UzU9zjjbCrOrQvD070HT1T52XVjSPfFKmIKKdMt9tVBp1wv5Qdmm9QXu
	C/Qe0pksnX/vrHxuKH+abBJC/8b/8lF/RsJwybqapLFNPKAY7hCa2ehVSjDYRDf3YzH5SQUCITn
	ALSODXrcTqXP0f/E+phpWjpqY5RToCJCmj1X+1HueRAsnxS4aVnvALZ7ahYsToWiu4QKK1TjY0Z
	mBgAblKLgscRJSHEOWtU94cOkY2I66cJmzFrL/FoCpLbmjBeA7XRoakBjBwL+OtJv8x0r7e4aRZ
	/RcqSGs8bFh4avO4cIovEXsdxDb7o/B8i4+fy5ZIf4RCRS0X1wMtjzK86d7G96z4NQrV/p364X+
	NmG11AMXspYkWcZFOWtFg=
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728885ad.57.1797935205289;
        Tue, 22 Dec 2026 02:26:45 -0800 (PST)
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728625ad.57.1797935204776;
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Received: from [192.168.29.252] ([49.37.100.177])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm66654615ad.55.2026.12.22.02.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Message-ID: <b13e28a9-5b10-484e-8dbc-826dae7cd09e@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 15:56:32 +0530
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
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
        kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
        Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun <alpergun@google.com>,
        "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>,
        Emi Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju <enju.kohei@fujitsu.com>,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>,
        lokanadha.r@oss.qualcomm.com
References: <20261216161749.161009-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: wDE6BuNDsfq6SbUwPmhoV3EZ9i_LZwXG
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a5066 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Cmwc0JzzMSWl/HcFgLb0WQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=MBirfsQ9oNs_yyUvCO0A:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX5REWKsWaTFhQ
 ochmGHBSQmQCTWbmB1B7yqZuP5Vr99SDhs71YxUpcd+GnYZKBqzvTz891OY2XXuH29NzDnI2giK
 3VO67RvzKCiUblVKPrxVuHjEiZeDG54=
X-Proofpoint-GUID: wDE6BuNDsfq6SbUwPmhoV3EZ9i_LZwXG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX1sHFWk7dvAgm
 W9FEb0qLMQ7vlsqLUC8SCyovIdAobJHCfbrvRNHgiI5PVUykQCLLkgMoEZ7wgMfg67pCbkXpiTD
 W+Dm220mP1+e4WwAXyOJTLcVUdjf2DZ/Frgy0TQlJKjl7fPS+J+tYJlibpOF9taXavAIvlJzXa6
 W69f1WwLu/N8ljl7tRMPhLw+7ReGnajl7zZkIY3+FxRLAPWXcsVF8cjfe1mQnON2N+OQNuYc39j
 CGI6UYjQlLeua3Rxk0OSL6QcrQcA+KnZ2dQXz5eIDyLumbco87qT5KeO3bRum5YdtB8ASAw2UC9
 TlThSPEPpCNHCFT3ZwMqq+sI2VOVgC3SQQfMdElMp3lk7f5thaiqzkpfQMvJsSLMdvKvU3hUFue
 1YHS6toDE6AFUkrLexk6/94qGATt9GuCp9447aAhVUI+yf8AyR1bBs1kV0dnLaVQzLf9NRLB9bS
 AThqwynOh/gLVsMoUHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220025


Hi Steven,

On 16-12-2026 21:47, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Because of the changes to the teardown paths I
> haven't kept the Tested-by tags and I'd appreciate it if you could double
> check everything still works.
> 
> The first patch is new and rejects unexpected stage-2 access-flag faults
> for both pKVM and CCA Realms. The remaining patches introduce internal
> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
> RTT mapping and invalidation helpers.  Realm memslots are restricted to
> the lower half of the IPA space because the protected and shared halves
> alias each other. The final patch connects the helpers to KVM's stage-2
> MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.
[snip]

We tested the v8 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.

[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v8/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag: cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek
