Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808410;
	b=mmxlctjjNZ7ujvqTc5jpuF3u3d/luv4wpOiSetsC/51EnJRi8nz3yxEXjmn62l6g1Pkx
	 hyn7F+msbSSr2EWJn1KcbAlFk+vUAyC/q0f95p8fdsfKVK8t17pi/NaT8Nd1/G0cKzE+S
	 XCBiNuKOYk0Zp3BDV3K1J3oVWiJcPHRi1DwLHZ+jJp9IDFN3kq8wDzt+gN1I+Z3Kx0ZcD
	 LCMz++k9H3Kus3gQThnvxOR237aaCMd2xQIU3IhLWXGbqiE43pmFqxvSEhginc1v2s7tc
	 KLm/mblbgYtnej5nrxyY47Wp/DRWLQx3l3Fhza+QpNFYMW5qIdNL9af+7H/1dKopFVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
	b=lW5Kl7Xzu7HxvFuqEA3norRQMYeTcCEHMhJFyLq9YQ+oW1v96d9E9lXkh1VBAJXsn/Wa
	 lQcND1pJz5+WgRQWZZrKx/fX4Ucn5UX1XcZZkw2kSXIOFqxI7dfGFXqfSduptvlZCoVY8
	 gCMJYY7QJXiLUBFKi9qQ24Iu6nkQvAjgjIOthl6Vv3xlUNiffCLlyecRwDorJucnjw6F+
	 WZiq3XBX+4q8NyEfI061h6w4GeIuwbhMTnpPSz7I3rnuDoHHqxIzuNLvm6abkDpk7rNd1
	 dkwtRXkRsTrTbWlLbKtHhPRArTk0BymrkJ1dQKl31P/h5xE7VrJqrx2EMSZYwWQCbCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rrj3VuCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JL5bsdfZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9733606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9733606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rrj3VuCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JL5bsdfZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aJUO568891
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=; b=Rrj3VuCL9ml5rCpj
	pJo1h/yxt7bbsyNW3niUqUIZoNX5oqdnbvGb4R53CRmS4cQW2aHYrJ/fRTRWLBcE
	iJn6EmBQCepm88FBb4UlEldrYSh2gpTVfCj0+zMAgJrPSnglP9FLrYIfBdyVshtk
	w4iEt7CQisfloH5VQfqJ3N1wvqHMVSW85wPP082CEcXyOwsq9/TgQ11PChdmq8cw
	pePa2XDSLwchM3YKvISkBtr7PBltPtFsda41DZSa/BJGT6GhLr+XkWAHn3/VI8KH
	Oj2Kq1gF0ECWa58TVUnie8IQzCa9j5Ojlyjjn66nG/+jJ306DxAzTmwTi2m2g9Jl
	3y338A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2nbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:26:48 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f052777c7cso12696295ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808407; x=1797413207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=JL5bsdfZGxXscI30V90G5nNCj9BbQ27wusI5Nd0TEQBjnPmMsEIbIjSDQZff/lplKS
         JpaefLJRBNVd8AskaipwR2/17LoSc0OGbYdDkz7m/uQ5v/GdHpii2bUZ18TOenzGKFHW
         R3qC0OT3TS5TcpyWFdVwODig5CNUT+CNTygbmqucJfh4fjX3iTPihMP/QILlEyfMGQbs
         65kS2oexRZdbeSYnLi/fFkkh3v2xmipj3T2HczAi2PssUABTGYaSJKovF3zmr+kIUvM2
         VpQoUQADY2q2VVIlFqVh1LlIPbkq02XJyS/oo8LBUJjXQSnZYWn8NyxxzNskclt14j+7
         OqsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808407; x=1797413207;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=zp8gTmrhQaWvbQCh/wB5Tw/5ZJgAnDclqNM65A8zMLA2t+ozVDz1bUWmUZDItA+e0M
         44ToSa0VBe5fMEU4AfOnB/kz6WEMb0Mg4ibnBN5ARXaxa3LD31JXow09FrUAd9AKXZMx
         XyGMN4btOSOLxKdI0vdXFmWezLCutcqIaR6lg4NXmEj50Q754D6+ZayFX2O/mqRLC1Mn
         1C5VcxMVHMX7hhwinS/j0edRdTcMSa05Ettp5FGvEzHOHQktvPo5iBaJvLVUR7lt/5ue
         rQ1fXFUfuBt7EMZJhpkIyq5/dfISXR+SfEz7aJUgnwcVH4lFsuU5J683z+Sst27b3GvH
         /kNg==
X-Forwarded-Encrypted: i=1; AL+hErHWkbBIfzqOz7be3ZrMIDIRPZHublbLDx1lnixky6y7IjPKE6iolN0tOsgkbtgDp+NRMldgXU4W4w5pXEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9Cwvi4F7HakL+umixiB/ZsQLZTE5HrwSzTsMsPmH5tuFb9TTR
	EvsCVGexSzfm9yQtHO8swQzUR1hvp/ROM7ZKmiWnBTVZAuR+BO/QshQMAfnNMCSulHj+SP78P6S
	4Y5a5KSJBrEUS1lEu6nSe+Ri9sJ82UJko3tApYAsoafN7aPwTciqKw+KTzqNu6SdmgQk=
X-Gm-Gg: AZFdTZfQVbIhXZdu9e5BH5xDnbmSB8sShoEoEk+pB8S+W3cUOBO3W2AggE+LJzlpcMH
	Sv34l592Yy+DtZdzO5tPBEbubsvIfZEPvoqrPCSvi7A6nkQV14j6/CysA39aqBnp5s2yP7rFbGO
	pQfKCrhPWjpzEJ3stFpkAgX/2gnwgiYj/pZ0hD5Sm6lbO2N1ZnNQqlQUwT6nsBgjH5syp39YUJZ
	7W1GSzstBx5Vd3/5xANd/5WtL3Z47J0lDo/lgbDYgru31FlQwLzkHGNL0usH5oY1dOodydmRtN7
	oUXHSjiSDjaJk5hNq/XhP6t4eoO1G15ib7U9VXQGsuS0B+mfvFlcYG5BVzNrNbq/brVuQvdUq+x
	IL7LTqQjL2Dn5km6hh8Vzkf2GLhvYyXV4hO4E51SOVQm3yF9qsih04sqXLGzOEWpV6xQ=
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22129905ad.58.1796808407419;
        Wed, 09 Dec 2026 01:26:47 -0800 (PST)
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22129695ad.58.1796808406917;
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Received: from [10.64.69.165] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm12062455ad.60.2026.12.09.01.26.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Message-ID: <d5bf1890-1b43-4008-a9d9-b646b01ca8c9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:26:35 +0800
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
Subject: Re: [PATCH v5 1/7] arm_mpam: Fix the RIS index range check in
 mpam_ris_create_locked
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
        Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-1-150335a79381@oss.qualcomm.com>
 <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXzSV/Q/pyXFwi
 GpgbJmiZEdnL7gV7OyCq0xQBMbHX4both/mOODDIH22KG/2Uuek7YAf5cDkcgnS8g8rvsAIvHzN
 0SepYhs3bo7fbZjv2UmyfobUOZIWxj6CIA4TyUEPbdnV8d8AiiZXjdTLeRahxXxmUVB/dINTbD8
 9aHI6lwE0NHqfv6iE6Tf0buUWYPeLgub1uL1ZjBwCbjXE6Pcqt4eB0eVoyc2ifUE3xmWCjUicw9
 dkcWjdGCPMD9jyrill21jVKZCDlvpt0F+jk7n66vCPshSDK6tuROZbJFPr08TNrkWcnnF8+/1Ir
 dvFdhgi+yZVsVHuF3GVxvlA/AszsAB+kgBztxZEpmKD+55ORrdtSIB9hXUwNeNV0W6Jid2ZZG6r
 VQU87VVwxb6wdfHeQedvDmqvIGXjDE5YM3YDZkrjo34BxKe726BCTZwu5vy767n5NMgamEieFi3
 Wh0v97YCWPTj0lkhmtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX109ADY8CAD52
 t0PQVePJ1ldyn4NY//QZmuqXx7zosb/Z+qIve6giz1fuZ+VW1KX0CCjXJOz+OIfjAiGoJ3P2tbq
 md98iVsYX3GyrKEzURgv8gpZ4DB5vRc=
X-Proofpoint-GUID: SEX8CyqsKfAuzCBV-aSrMj-4g_reLZE3
X-Proofpoint-ORIG-GUID: SEX8CyqsKfAuzCBV-aSrMj-4g_reLZE3
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b191ed8 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=-jf5B0n1RJ56b120GPgA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034



On 12/9/2026 12:39 AM, Ben Horgan wrote:
> Hi Yin,
> 
> On 09/11/2026 10:05, Yin Li wrote:
>> The RIS selector field is defined as MPAMCFG_PART_SEL_RIS (bits 27:24),
>> which is 4 bits wide and gives valid indices 0..15. MPAM_MSC_MAX_NUM_RIS
>> is defined as 16, so the check should use >= to reject index 16 and
>> above. The previous > check incorrectly accepted index 16 as valid.
>>
>> Fixes: 01fb4b822472 ("arm_mpam: Add the class and component structures for firmware described ris")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
>> Reviewed-by: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
> 
> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1]
> 
> [1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/
> 

Hi Ben,

Thank you for picking up the two fixes!
Looking forward to the remaining patches being reviewed.

Thanks,
Yin

> Thanks,
> 
> Ben
> 

-- 
Thx and BRs,
Yin

