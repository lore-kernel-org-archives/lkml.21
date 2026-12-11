Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995800;
	b=W3VtqayRLuhXwVkHy/4DD8Fz0+SqZS+d9+OOAC462vKFMJbDkhMF/oA4DrLIY85rI9e4
	 hWhhpTQa/V+UHZLPznRPXuEe9065sJ7AeOH3DQksZCIj15PcK/x5dA/18b9zlZyA5qVNT
	 GSBLiFYSi6OiOwAEGqcwQroRlKLK2uMJtfUmSfSicweFtYUS+gM+PGJw6cUQZcilW2YBr
	 lKy/Ncuns1RXABepKY/WptpXxgTdOwFabQ/Gmpb+DRriRclwnkw0CiCNjW2HNs8kUQY1S
	 VzTM2PhNfZou1nE5v90WCrgQIGjEogYqLJ51nCX0PiDRIujNlgxocaAlBXKvBYH1/Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=;
	b=zdagY/jXJGIF6xQ0bhQ8twsyruy9a34U5h51BjQdNcln2r4MMuhow9p+iTm5By0WapAC
	 O9qbANepyLaaHXwOZZ7i9R+n9NiG0tIYoJpFD1PldH/yOwSTS0hBbBKV/Kk9w1PbNq7RU
	 tonOe3d1457209I351WkUEXQN7C7au6USg32zo3nHm/PLp6MgEgvHHDCZvRSbaLGeQ3sU
	 xulbi4xZxdoL9TECgUy7JAhFxoAeR86rLWaEex5kDKC4OhnjD/q01ca2YJl2AX3rsBnu7
	 qk0P6JYmuo1Q31WFSaEzS1kaiZEFiWahTZtfWByECJL3JC8rbgUQq1VsMq6oUniNg+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AcbfPpaE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aAx3r5Pb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D78606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D78606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AcbfPpaE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aAx3r5Pb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pru3904784
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=; b=AcbfPpaEyoS1yqj3
	prQLq+ejUKCJp0R62Fr9zT6S4P33A6htlN8rhGqge2/HgW9JVEBL6xLxYgQhhW/z
	+31L0N8COuaJ4ZYse6CBEocuuQnHJS/zgE2sbVE2oBEs853lcW1XT9RmTy6JXo06
	xmMjqZG093HxPAZLzko7iRP+YNQb2Elj4r0R3ksdE3OPZH57d/7u9Ji8E2gO5Mvw
	u/ztt2XrGlczpCf3+oKBC/ifY6wRdJmhhRXW5UT0UfV6Fb+JQvh6d0vbB9yQyjPO
	UV9IQgdXpP01ULfqD+6o1cROmoJuKuuzRfcS45bSgqsYkSALV+QL0O2DqJ7BeGgU
	9o/Scg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpajd5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:29:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so3027711cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995798; x=1797600598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=;
        b=aAx3r5Pb9A9B/ojW9+9aY4fhtqOQsmgXcieUY3/45E6UWrnmVtZ2Z04ZO2uGithyT3
         hDLLJOc6do+Q5VGKE/PNfcA9M8VwTl3W9je05RVVxN6na9leYKbzJEGWbHm+GzpB1BXJ
         5ZXYdE4LObE4cjzxLh1LGDu2PMP1cTXCQzYjjJ/lFhi+8XQ8WdbzFQA6TmEMNkIAtfsd
         Y5yL6xSJllWxZC6emD0i2RhxEYpXetwJ4zWsInCHJFuAMncWu1uMqngXlRFN1P42He5W
         SjM3K16SoCs7zl9PGr5HDO6wkScIVn43ksK8waB85J7NGo6H048+/GN0C/NkM4YRhIng
         2o5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995798; x=1797600598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyZAtr1BFm0rZU+GhyhECV0ZnGrsycruWWerFcntfzI=;
        b=RjHi0KKIQ79QoZHRwT+V0rYYgUQnWt/pblE1e63S4yHRrgDvttT9UiXQV8Rkgv48iX
         yxxzigMKHrB8BhdHwn6c37aWQ0bERImZbrWWtl5VwScDcM9tzPm50cPqsLtZreNidKtW
         6DLgue/ITkSP2QrzzEtoxm8fNyFRUiODmQMqH/8YiS1bQqACMzBmSYu6sQNm+BTrXnR1
         QCFmGXTY2uEl0bo3LmhDQrtv6tNXu8sGVsviLOS9uhOmSN8wlIpFQRFhFGqVaiMae6uF
         AGs5gmRrxOa6qvWyake4DaOLQXZ4ZAiBzgvPMUcJyqmv5ewM5OuJzkwnRGDkYNAqYbAF
         ByMA==
X-Forwarded-Encrypted: i=1; AL+hErH2IpdhgXXMUv1tOuhqEHmAK1b39Z56getOK/hCDPpiDBlzq+Wk+ugrShbJl3/UqFEeK4wAC7f53qCMxco=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mkmwpYlhRzgsUX5MzsUyvMwTdTfnZKDrznXEGZmpslWkwWjxp
	2lc2wo8EUcuJk05s8hQCKVAJcCCfZO1US7rD9gfoMnrPpC1h2WTkARewHlE0CZj4Fjt15/8CfYF
	1C0bpulCLRBXTAQaWKbZ6b2f4qIWjgvXVoygdxLCBVPekzGs0VHqKOwlrTNZztXak4CY=
X-Gm-Gg: AZFdTZctLCgVt2gpdcm596Y0+QcOyOfGq7vkgpwaAlkNWbiWIwUMwVadOnmHO3RgTXz
	0XE0vdZvIQ+20y9cHbBkqjHoDbh2rq9M2+Ssu9Jbx+oGXLqmMhExQ+tsjfgZHAI8Ij2HXCYoE/y
	nzt+LHOOSKa6w3TVp8bNXONlo9BliHRbwdBxdh0YLwVg60dnCbt8pI67bjf6atcu1+ccNvXXY66
	emWwgMPPhRzxQ7kLOMpeIdHlMd6nVbgfe12sLeZQUt29B2MvY9085fbXnZ422z5LW0DAT3iIUIj
	5m/lqjgCTowXZpuOYXf1Uzx5H3Ekz1NK/sBe9dCsPAxNETavEUio7jDeMolguy1j5bi2YqPhlAX
	+Hb7unTjThu1KT1QHLP6XQRfZeWMl0whR90TwOxKapkFm1DGkUSf9y6hNulmUfqTe0k8z0tk=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr22002141cf.3.1796995797488;
        Fri, 11 Dec 2026 05:29:57 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr22001451cf.3.1796995796828;
        Fri, 11 Dec 2026 05:29:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm81336066b.43.2026.12.11.05.29.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:29:56 -0800 (PST)
Message-ID: <618094c4-34a7-4c46-8edf-8e3b7f8c9ebd@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:29:53 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to
 mdss_mdp
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
 <179633666754.709212.4451234231315578019.b4-ty@b4>
 <20261203230657.484573-1-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203230657.484573-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX6VkHL8KOgbs/
 sJavgQ/nW8HQMTStX9GijAspHR3wfKNxeZJ0UimgonglKu8LC9+3/7ucAp3MurcZfoeczKolFEg
 qe5wgJ7unnukmubUFjNrDXDFhCL9Ktw=
X-Proofpoint-GUID: 4sZJ88dEO97vqQWPn-e7PUYwSn8B_sOi
X-Proofpoint-ORIG-GUID: 4sZJ88dEO97vqQWPn-e7PUYwSn8B_sOi
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bfad6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=tnRw-vYIpo9gNyT9X2MA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfXxR2QrP5AHJoN
 OprTIwescvQcOX1aa5lPG5JQ2U5gYFKFspzSJLJ+HyhHouvGtwSp3i3MRGvr1NZkJhLQGGS/gNQ
 y3fzCKZEYxSwO9rlw3yvgEDjqUxXCr65h0zDYvSyv1EiW6q0ddAfbj69F8Yk6PseX8xUakJTkg9
 T6/QQIfJbvLMUMOoieTKd+vAe5aYVM8lXBprm5ukwJvyCSEsmvm9k+8eeK6c+EFBtbvCVzWVHav
 C7r+77qt+s48DmocIuVfsM8qaKVtphJtk9aIJT3aLDmIcLAji4Yv5Ex8euvnJ97z1gruIGAxuTX
 OWPjfBhdOAhNRHBBAUInWWXWqluVY0BgsWldJUy4EokHFkTDmUsUTxbSiEQSU+w+7lAdcufjJLV
 VQOSueHWE9/CLHQcrkkNzln9naVQ9gfsHznZkKLdooWnT4ADSO0GDFwR9PmecAuQ/R/a7LOS2Gr
 8scI09Yxh/hGTpe2AkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110053

On 12/4/26 12:06 AM, Vladimir Bely wrote:
> On Thu, Dec 03, 2026 at 04:24:30PM -0600, Bjorn Andersson wrote:
>> Applied, thanks!
>>
>> [1/1] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
>>       commit: 4b8b733f3b2d999cd5f90d817c11f33725796a8a
> 
> Hi Bjorn,
> 
> Please drop this commit for now -- Stephan raised a valid concern
> earlier in this thread.
> 
> I re-tested on SM-A300F without mdp0-mem and couldn't reproduce the
> underruns, so the original issue was most likely fixed by another change
> we made around the same time. Looking at other msm89xx platforms, none
> of them wire up a single consumer on its own either.
> 
> As Stephan pointed out, adding just mdp0-mem without the remaining
> consumers and sync_state() doesn't help and only complicates DT ABI, so
> it makes sense to hold off on this until full interconnect support is
> ready for msm8916.

Instead of dropping this, let's wire up all the missing interconnects.
Since you have a device in hand, that should be fairly painless!

Konrad
