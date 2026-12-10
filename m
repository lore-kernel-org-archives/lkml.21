Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895416;
	b=vMQztZ429V/D5X8LREAaVsIseMPYrvIG1HKo06pZn8l3vkYz2ULOZFogjBzhShtRQ8zu
	 RRzMb5AK8XBljgDjHkSybSRvz76hb3lYR3aud/r76EeL99MEiMEm4QNu6cG1vihj5310k
	 S28Hti+Vln/t5ryn+05z1vZQfxeDUqnBzJ713a8SRTa59tNGq/nu6ZtxyYUdnQvwTpnMw
	 bnzEfIR5uVBu5fL8JAlYBSmzcG1G55Hnl8+xhevMUXjjJeFX3z0ngjhjJ2CghrvfumPBf
	 4cKEZXfc/NXJJ3FePvOIBIRe5ktcsd6r/lQkQHszM6Bw5smSfCllobCaMa0LtaS+9wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895416;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=;
	b=AuMbcM3ayz2TyEhTaHkGeIywKfvYaix+x7tWZ1cUKpabR/pBIxYQWIYT5UJMPXTzKW1A
	 MQA7qHRrC9o1Zk+RSNkOe1krrIR44Ga905zLzmxWnB8KWxCxgdkXwe2F9UpHbevQKdlYb
	 o6iSsWZuEviRfTG5CgHqpxv5abGF44mFSI6fUHA/Hu0y0F83IdfU854bXK3qb3J+M5mh1
	 zhZFoNxT8ruc0yW6tj6XqACmMDAC9FGqPtIt6eAdIe61X0mAPWxpLi5Z3KKGZ37VnNNbx
	 HofWV/lCWlLG/D4yKtlqmshs9EBabIgBWBrmZj2ykPRC3rhAOcNqoR0cD3+F1KElpew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6TYM4Sy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jo/qdCIH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F8C606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F8C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6TYM4Sy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo/qdCIH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3XjGi3562734
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:36:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=; b=I6TYM4SyMEg8aV2V
	Mc8s7cwZZNI8Te9KX9s3DJXi0oA9rRPP+QEiaNEWzY+oVKK81H3ZvRYFa9vJFIUQ
	cthRmTKcx5jZnuLGP83TFOAy+ElNaLYdkH75j63/KBYEeJqBFU5lqgoLgaui7338
	9sRRq0cNaK3sQE3PX8zYRq8IKtPXbY/98mbZJOxvbSyT0AICggFALmw+DUwgTN4c
	GDRZILcwV2Fq0DvnOu/wMXMfkkaO+gcoNR5oogX73KTlOOc0AVgWf02fzi41LPgc
	Uz7IMX6J/zC7dMaQHkIK6h/geSrFfedQzHGvCqay6SLWi2dNM9XRXWEhMnuCJbej
	3cV8Ug==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbptqj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:36:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso4829441cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895414; x=1797500214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=;
        b=jo/qdCIHkv6uNDFvplNMaNZs+J0YENdXkjGPSLRlmYQtemARfn1wgMflzM5fiUM5ht
         wqkrBrMzmo+aVP5rRNAmslSoD9VSAX85u5tlr8Mw7R+gLSICjriaxOZQNeneg2DiZ8pj
         pwUQ9GKx95h3Bo2hRVeeXy6lpS+PfsQbe6Rn18ZIJfprC7YsgZOrrcy/oKg1ARF9iPX4
         8JumDZsWMSgHLj/AwaK8JSng1xsqjc+QBOalTeHBqSe/R9+hIeN8OrfVdpC2Z414L/sw
         AbWGS7NN3rybs1Mo8/Lg+uBXI4ta05kpQhljxedQdut34I+1ahKWohTYSixUAVr0JoeM
         AJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895414; x=1797500214;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=;
        b=PurttwDeitv5rLd+1pBUC9MRgdiTWKbiPN9lz7CbMvYPFXbxJ8ksBxrMgx5hiOXA0E
         21YX8EwnuFY3jERLBj22NOae922uHrDB2bf+NgDZRh46U0aEVb3G7j5/tyb2TTcdOgD3
         9YcYXmr7rq3ZRvmkQr3SYDY2dJj5yMZ5ZhkRXbUDiMncEHMJl3V7h3UIm4uc2fHNrlkM
         GLd91FJmpCX63COahFyurGgcHFv6CF0ugN/R6GCLvoqlcwJZxtuJbTP0hq17BxWgop2z
         dSu/ngQkgZJKack2eRyqLJv16GcdY756U7vrrph3Ic5X+GZMwJy0XJvcWgzdeWAYtxPv
         Vj5w==
X-Forwarded-Encrypted: i=1; AL+hErGXx+r4YyMqgcTpZDik2t5j4ammuyMlAdPDEnovlUmyIoPyyUeTrGfcInFwl7hMasgLvtQmVlcFohI7b8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jlo9cXgHKGwin5XaKScFZ+rukMnFZsgyvMtQPjm6MAzcrGOJe
	2NDn5IKu+yc3C+AjWiZt/Sk3l2Sy7gJj71WGRkhPKznGZt2cXTOLOWlZ+YDc29XyDd7ysy6dup9
	PGmN9JCx65Gb+CLNWj/CFGLvAQE0L0plRgm3w2+NFUTL6Nb3G4eNe0DLlgsF9OlHVzB8=
X-Gm-Gg: AZFdTZe7LadHJTqh2UcVkNivIaFBb/FktghyQ2eu3FGN2qP+mklPlp8prwjDoOFk+rr
	/gnL2/lF4PtorkdhM+pT9yo3dCabABKtS4ZaUcm6uLiVwnvhRQW3L5vJJAFBTQ0Q1HiEHrqsQOH
	rGJHbUEkMBhH/mTHm4FnQK3II6AbM0Qa1gi/vCUsLm0vy4+qbJLqzGRiHZBLbGO7ZKkEr7KKoCD
	wamoOB3jb8bcFTmvNyYAXihViioI1CUT30osIVnbHUthlMnX8Xmv0vRGoWZ6jg2XXrQdOZyDuNP
	Y+UZhmqgSuAY9wjge4cTWMOCPgwM+E+Rw609IjM9VGQeaTgcqBebUNuUDSPRAcjmrT6GA1YHXah
	wFvbqwfIuQUJMD/FZwNJOHd8aZzeUIl6asegbsniXdKneKCpKhoM8Ksi61Ite5rYEsjCe+nw=
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr71633711cf.4.1796895414144;
        Thu, 10 Dec 2026 01:36:54 -0800 (PST)
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr71633501cf.4.1796895413743;
        Thu, 10 Dec 2026 01:36:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c93a61sm172172066b.77.2026.12.10.01.36.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:36:52 -0800 (PST)
Message-ID: <2a71f124-2102-4816-99cd-48383b403d5d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:36:50 +0100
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
Subject: Re: [PATCH v2 1/2] soc: qcom: pmic_glink: Add RTC client support
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-rtc@vger.kernel.org, Raj Aryan <raryan@qti.qualcomm.com>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-1-895eb6e8d890@qti.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261103-rtc-glink-cleanup-v2-1-895eb6e8d890@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX8ZJrWj2yAbN/
 YJdd3ccHls3s12hZVioqDqBzPxwLtBGG0UmVOwdYQ9nSlGn1ZjtDm5PZmffNqro6SfXqmBdgofW
 cX0JyRh+73YkFOTtoHfx5nco2ntfwmc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX5dE0twnuh6U7
 mbnLdyOcR/yrdV1t/nfNw3uza6C17QTdZY5LSvoY7Glitx3rE33EyBaFnQW0Iethh7Hvg1KHbhG
 fEviUdywqYKx8oNTiaZqYgPnUjZ2j97EgpdcTyRHVQblDKxkgbQ1gk9mnvNt/p6UXVEt5v6xN/9
 qiE+i3rjG/GAkeKU6ZJwVEuPDt8VBHvguDohQW8kk7L2BwXf24LJMuaaS53myr+SK/v/A+g8Fxh
 SF+SwHeVWZu6boZxqr9ARZttSFTD5hvHzzr/BekQstYaacNaUGesWnq9kgdUXb8/6kNNeaFTd7f
 pVQgGx1CuvX19IeQpKkdIjWKBxumUccwGD0Khg2k1A2HMHJdkjXYGI+nmu0/olDLNaJ1wIiQYrx
 FrOwBRRAvWqSw8EdJ75ICPeAFpk3/KGVfiNJYJV0CDs2zb74lJ+uNCdhTyYXFaz40vyv+ZgTwgN
 M4ZBvQjo8cpjUuV90yQ==
X-Proofpoint-ORIG-GUID: 2zU-orVWagkzM1rfEl208nI4lEem_CAK
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a72b7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=6XZrtWJXfm37MpJK6OwA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 2zU-orVWagkzM1rfEl208nI4lEem_CAK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

On 11/2/26 11:42 PM, Kamal Wadhwa wrote:
> On some Qualcomm targets like Hamoa and Glymur, PMIC RTC is only reachable over
> the GLINK interface, so add a new RTC auxiliary device ("rtc-glink") to let the
> new RTC glink driver bind against it, mirroring the existing
> altmode/UCSI/power-supply clients.

[...]


> +	if (pg->data->client_mask & BIT(PMIC_GLINK_CLIENT_RTC)) {
> +		ret = pmic_glink_add_aux_device(pg, &pg->rtc_aux, "rtc-glink");
> +		if (ret)
> +			goto out_release_ps_aux;
> +	}

Can we probe the necessary opcode early to see if this driver
has a chance to probe successfully, given it needs a fw update?

Konrad
