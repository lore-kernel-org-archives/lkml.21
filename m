Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001794;
	b=Ide6tAlKUvPFMIedbxEYo7KT+2SN4WKt9y1X9lIjR0EhH8hObOYjaA09VwPB4bBpRwnb
	 DXtDK8P/iQwpJCtFXh4teuFt6M8ivLP26FqfYmLQF5NmlOVXgxrFE+XbNTT3gcMyQgyNI
	 eczGr7Xge2taF7SO1SCDZGvPM/Vst/tEM204Ll43QePythzbSsI5hBDxLP30Q8bRdMBOo
	 Z+6SKkroA4CHl9kCrZ7bWXL7P2FDRP7Z/rI+eaZXgPjm91mT+p+0kPtl44QdlYbqsJShP
	 wVtkRP45lfGRm0yt8vk0Mpn1EHOuqoNot9URs+4QfPaVCgxSQ5sjE6D+pMRq5lDoXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hGzF8olgRg68yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=;
	b=CpVeDSV1WbQpXUC6NV1jqjmEWdvbFaVuty8gWPTsvR3KYWOGu1aoX9oITQLZ+qtUaoIW
	 JvlfXc7Abizv+NpJS1dhjp/v0+ya2iC4FnCqM3VUuUNbmWCvTxTdsAXhTWXEeIT1Irg+8
	 8iN9zTKrX28DObi8ixyIH7EzL+udec1V+G/tyOlzCBfhLC7Tw4QppIDAWVF3aCGuqYLXG
	 cXc9mMi1SbLsyj0z9NEkcR4SHji4hD2BCQOfOxYA5aZFG3v+AlJ1mg7ly+XAQH1j1ycrU
	 Y52dbN6kKJvAYzGO7rI5lbB8PJHnrt+jLA1aD7n0jzE63pSahrlV+go+BbrBBxYOLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILAE8ER2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Nuu/Op6E";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3EA606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3EA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILAE8ER2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nuu/Op6E
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMUO896966
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:09:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hGzF8olgRg6
	8yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=; b=ILAE8ER2wXVmO92Yu/XzXEAcfjZ
	fRpsZ6hUNcYa4dPlUq1H/mFBlUioAshrdizPdvdBQe0GgRCy1k7aNDHEXlAfx57t
	fnzOB9IsBX0AmBdNjYpCrERM8SZURXexT3F8XNTICo/ORVaaahWKoOYgKoqjW8h7
	TBtJYxQs0kTtGwzcxVaZCgXQKBqANpM6BiaoyHuwqbT0WaBp2lEcDu2twDlV2YJ6
	g+nWtV0nu9hSsRjVV8IpJITRvFKQt3DWV6cAIvyszVgbqvzMFpt7JsF0gWHq5cSm
	lj38gg4LT105sK20ouG8khDSHkTKB+QSR37rDALQuG671cfPUL5P5k8Zmxw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91tjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:09:52 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so14395485ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001792; x=1797606592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGzF8olgRg68yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=;
        b=Nuu/Op6EeznFTBHegj7WX6zajTqWcHnQka82iB8TMUqGlYQsTy2d5mLNokVj4vyBVo
         juKOP4fE1Uoqo5YdGeD58slzTsc2R0Dpru0g/v50tt2H+PDapiIAjAg2+4Iac84l+z1s
         NTXAiMvW9i8CYLNWLpa8pCr43x0Etm9wArKGI6lXSTnLoF6p7+0isj4HvAYMEA4Blop1
         BF45Wls32mUoshJptXdka1vsdBNUgw/HnsVMbdH+AjrOZyCDjVmzj/nfNmO45JScc7Al
         arPFf2bcYgQD92ts1JrKwwovbgh4mcT5sySaf8tHQ3hfOEk6l8gsPtvdwvbngi8eVA3b
         MJuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001792; x=1797606592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGzF8olgRg68yKCVVRiNPLV21y85OZsp1QBpx3+FFDE=;
        b=AFukthlqn5zHFxcEvJaUuqQFGfJJTiejMvOXKVydgkOyG/EHkKuR/47dScXKfCeWcZ
         kSdFNHy/C1rVCz8TdMVaTlHnLcwoqcMxz8d2kmK0GVuPIh6paorxdtA1itGylUhOrjRD
         lekOF9SxonpOofD5+cHq80pT7bPvZE4PfUUh/zG4cMqR65u87fLuq6Cek2EQIRwiPa1k
         AyeZghII+EsEnF/FUcC4CqVStirDWuSIMU0qfhoE7Yuzb1fQg4al+J12zQ9JFzZVk0NR
         iOhd9PlpXzDc+SB1xM/WMgmTKGuzyMR7EdaK/Kkguipyff2Ec1b5C1VtMYcAcbT2ak6K
         4+jQ==
X-Forwarded-Encrypted: i=1; AL+hErGe7sw3+mA0ZEFvXqkB/GyTuvCbCKG0IQbo3eFjxEgBbGDd4PIQ9v8xJxRxBvTcv5txfStVHHpe3SGLzkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0BuJi5BP2aNKuPLeT8BBroeKxDfoRyubnHa3kVzj0VaQjtXQN
	/b1rnY8LQ7rQlY+Hvtn3HswPayTFzts5O9GOBqOVIYWVRMq/fCt3pzcObPRVcxgMzhDSx9b1hqv
	SpR04GkP0lRDpIpkF9emR3keomkpe8rKAZd3sBahJp1z5zmNA7tvCrmr6oXNiGNTAi+0=
X-Gm-Gg: AZFdTZe5TZtVKfTtDOM4VAemfCj4d+bCuzcmvAPqQ/Zt/uz+oHNmPiuM2KzIbth7rHT
	oJ7lfIC/0AjuMC67zPkOuSngzKktnK3idiV9snBg+8yT7uBLYZpLqIr2Qig/PJK1eOc2ZjfR8X7
	BmPAcznB3UTQ+pLs7CLzh+bq6ayLHrNGqqNJXCGDfiT1rsVD5isI5GRs7TrLs6wPzdG7Sjg30/D
	fd+JHzvC3TshI5MlZo8HhAJyMcMRYrAtXPo427nUS+Xkc8fs5GeTm2zGZ7dCWGuFnUT0SNbX33k
	YMa2UZoeZVkaIu9jgu0zcBq4mxCHTClQdgbj5HPXV4I9Ge21EmIvX9citQXcug2D5y58k6A1f1e
	YeLaCoXkahp/Yu9o0ZUohi8husuxU+Nj1Owoj6gW59l0oId9q7u4p569+P7Q9BEE1lCb97nIJyN
	DG8DRkk9lwaYaNZkDx2wGMP/GINF+s1Wo27VMNEkNkE+Oy4IwRwnkbK3w=
X-Received: by 2002:a17:90b:548c:b0:3b7:e55b:c4e3 with SMTP id 98e67ed59e1d1-3b8ba6d7c1emr2404670a91.16.1797001791842;
        Fri, 11 Dec 2026 07:09:51 -0800 (PST)
X-Received: by 2002:a17:90b:548c:b0:3b7:e55b:c4e3 with SMTP id 98e67ed59e1d1-3b8ba6d7c1emr2404648a91.16.1797001791356;
        Fri, 11 Dec 2026 07:09:51 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm4146245a91.7.2026.12.11.07.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:09:50 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: interrupt-controller: Add Seca PDC compatible
Date: Fri, 11 Dec 2026 20:39:46 +0530
Message-ID: <20261211150946.1265940-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <69d22406d920bb2ca437604092b22648fc14384e.1795517650.git.yadu.mg@oss.qualcomm.com>
References: <69d22406d920bb2ca437604092b22648fc14384e.1795517650.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX2Wg3QOMPgSYq
 E/mZ8SATR04WUAkDVzOy9ZOjXm5/8/haOAvSmszNHBB1rF2P0A5+i8VSN4PYt9QYRW84c9Jh+Em
 wRXZeyG2HlvBfeuf8LV4eK578HyqiHc=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c1240 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=K6GfXRoauoc9KShRHSgA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: p8WD3_z5nklbPw4pxG_LYxOioT_hwE4B
X-Proofpoint-ORIG-GUID: p8WD3_z5nklbPw4pxG_LYxOioT_hwE4B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX5OqVdj4HtwxA
 cCRnTMtuehs+j+amcgn4hXLBULwU4mqnFKAj/ISvWEbCJoAJNQPERsmmiR5JKQ6K3rU81UPnvoU
 XEcuBOzslhqgNSIrlXZ6VsGbivAoAQ1MmnCZsYqc43HcYsVk1WwLjGQ19Hhg0hIB+z5v4Xd74ES
 Mz5jRXO9vHMDfKRBGZOe7Xcqpylm1hB+ER9lR+VJksW2UdgnPz6/wg9ZXqBFXPxQELXMxZDIlDi
 QLeMR4CzFD5eN1wsR4zO8MqWLe3/zYPfVHYU+KJIJudWLf2IC2jU0qYtxMFmkiAMO7ypDuw89fu
 VRtlMJobmWfA05MtMOP/eDPPtO51gnfhsWuldZ23LRZBAyebWJ5Vz/8p1a8GQcsyBTKclCmPLZY
 KEkM3YA/GsCpfUz4hhjBcBMk7FoCxmjlDSJQ3bvo2QP2Tu5dzkOi7bdPNeL/EM8IfJgpRECF9C2
 0GhEhqSeI1IGRTfHwTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

Superseded by v2, please drop this one:
https://lore.kernel.org/r/c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com

Yadu
