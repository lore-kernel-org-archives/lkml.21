Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213738;
	b=JnPlB7s/d4lT5s/AQLYoVmM5s654IfjeW/j7o+1cFedyNpE37JS7GjuGo3Y8MJVkdEqK
	 GIFd7w/ce3N/9ecncK5oRCSjGdsFInQbUcKBdZi+j5y1/B78dUZu4/x6d0ep+TYBQ/P2v
	 FtH/D6cGnjONlJBXpCgIs/PVK90gdSIvVEn4tuqPp9wvdqOdIBJ0Df4Se4aYYycZbjUpx
	 Og1r/FIpbtSDcrz59josZrJKDQZLtn9cGOD/y4bDWX+H8DnJpiXx2m15F9l+Rpvbk0GUK
	 f+hh7g7P0EoUF3BMyKMc8UVUuHQAw16aMUUp+4WnaND+JVJbQQnXWhcLFqqwOOpU1vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QL8iDlc3GnK9guL1bEz7ozizXPzwxmqeyabn13uG6Pw=;
	b=pGOiMgTa4CWOXZDP5ZOyv12mtQ4jrRLiI9LNvF28Dk2u5EV7ewHODLoueKqflXj5qGwe
	 wgpBTnWU6/QZazZZBPru3droj8cic+KRhnf5zg7ooZ4JXtNZ81Mqwsk3WZDLn/kJUdj/y
	 Yif4xkAdt5VsrFCTWrsywfemGk+E/OZjMqruBU/C6pIGifrRXhcT5nVbsR7nNBIf4Vg/a
	 LPliqsgqXWWv118NQljhO8+Sb2qlsbLVC5E6M+9zRRQOgOMEyU245X2uo/Ilu6ClXkdRE
	 3Mxc2FGKqCdZvbPKPxfU1FtYH3Sr5O2xAB5/p7E+gZrL2tWxHkqSXBqsAnIMRqqlXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AT0m3XKQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHS3vUNY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4260F606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4260F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AT0m3XKQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHS3vUNY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2mKS848815
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 12:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QL8iDlc3GnK9guL1bEz7ozizXPzwxmqeyabn13uG6Pw=; b=AT0m3XKQF6ke109R
	xK7YmIWFkC3d6NhZ1bbVP3vIAWKfY8VdzrIdqgMVgORXAO1+FM5ONcBwHAuOsR2a
	mowx2He1xn0bihOKCp0173X1dVKsYGGAipyXYaMnEOT3ssolgOOi4DgWEq5Oy0Xw
	DOuL3RAexrOzuI+5sU+qI6URHRQhqxkU/YqUdY/pFYIdJK310JHnKyVSslAkS1vQ
	7MKSAKLknLX5+kbTNvlzUItF8W3N+R1PBqP+RTxpXb6SgjGtrV0ydcWECy2E3OQB
	jW0iPBW0x0v0ANu7syqcL55UqJuClUjDWWyIcOxUXkdphhGcnhRdhEwqhRGeh7QQ
	2LbqjA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4308qy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a59717b0c0so8900520b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213737; x=1796818537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QL8iDlc3GnK9guL1bEz7ozizXPzwxmqeyabn13uG6Pw=;
        b=GHS3vUNYHohernrR6jOUED49uLvJ9khpJUUClyiSkw4EbCXxLhW3hDVCHLJ2gtiV8B
         3rflvEe4XGxzGW2vItNKaK04ImGgxj1lR+FkBxYyTmBLuCBFD01a/9Cgh38ZOrRGYii7
         TmfLL7dZ8yP2BxBrzyoCLeVTsYTV35uS3/ek2urn9iBAjhMtMCIfKfV+JzkY28gaWCYw
         gqUed0Tw/gKOeoasZmNuVfa/lDyVMuZ2g7+0fbnmgG5ksezue+tAZS6Dd0yrZwIFmoLW
         eMRFZ4cBJAejipYEn/gTWIc0A5bh5693YuyKULRmUvLcfKEQ94fjDcWlFre1rkeztoSX
         7SDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213737; x=1796818537;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QL8iDlc3GnK9guL1bEz7ozizXPzwxmqeyabn13uG6Pw=;
        b=NNIq3inukwL4VxqvKXYxDFvLBWYSsHHCeV+BYNGXo2qflHVyUcYH3Y7p4pf32EuQlp
         hOhnM3vaI39FYsaoRVNCcVsopBfbjyLKwAbskLouhbcQqacXmx+LOJBjuRrW7rKqxk9r
         UXtDz9AWfFKjPH1XVm0jejeKopESTEEqplp6CgyqZjbqmcQDdrfWxMxZ1Ix618pUGkh+
         TMq0U3ZLcF8tY2UsNm3/B0APLuTV5R/hVQjm3UZiMgvnhQPfUyfmUFtTSoCoZx40mkfi
         UCuuY1VTXLx/5w0axkxPcVVy59QJZUTVABNEy76PR4BA6q6QviAAXW3IXGPLhf+XobJe
         Xuug==
X-Gm-Message-State: APuU4Z8t3NN3a4kIKNrS4uTwGgfbGWShGQGAPziDbAmhC3sdCOg4bHMx
	JUBmCSrZr5TnLQN10Ei6L+/Nx1eZYNpxyfX+ZAp6/1DbP2mtkZoCXnk3Qn9yFoir5TzNUwx7ZXr
	HSpouwcwcfLTJ0utizVeOINEo9Tez4sABT3LWIaNW96rFLCrlzz9FOBKWoSD/emMHXbc=
X-Gm-Gg: AZFdTZcyqHZTxEMS03Rk/uh+Y8IC9f+Mewqiii/HSFJHL3r2Nfrgcz1/QoR9oQGFnym
	lMnDHbfw52xplBpMwgvRao2gZGwoxv6Sku+JEOI3mZXUkRibW6ORlo43pjwL3I6FZ3bo3AC51wD
	CdPD0JkN3hkxFTN+77YZpanN9SSIlg+kobWzqdoHSTXtKu5gQebjvS5FQq1fnQst++S9Fb57J8U
	4JC+HeHBdmFnOfcwp8b/7GMg3MHufBTmq0L7q2s7HteHeE9XQFdr0MwXbM77ILfPW370Ymt+Td+
	kXJXZdImTG0YuYh+qc0BpudR7DlqRhROerP6R2DwXgScwKJRg9FakyZzekCeYbrjyuU0dqCSvbb
	uAKA6IoX7PGPVq4NP0Kki8amTorVg7Jzi5AVGESD5g9VzpALt++bH+ehxcRUPzl24m461lngsBW
	ffnwo=
X-Received: by 2002:a05:6a00:4197:b0:8b5:bd06:7aa with SMTP id d2e1a72fcca58-8c8794b8772mr34129181b3a.6.1796213736843;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
X-Received: by 2002:a05:6a00:4197:b0:8b5:bd06:7aa with SMTP id d2e1a72fcca58-8c8794b8772mr34129149b3a.6.1796213736417;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87353b889sm22163544b3a.42.2026.12.02.04.15.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
Message-ID: <761293e1-6227-44aa-9ad4-001ac758036e@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:45:32 +0530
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
Subject: Re: [PATCH RFC 2/2] firmware: qcom: Add legacy QSEE secure log
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-2-9eaf98f14605@oss.qualcomm.com>
 <363658ad-1777-47a1-8e0e-7323ecb0c4b0@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <363658ad-1777-47a1-8e0e-7323ecb0c4b0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX6v06DOxONpUX
 76PjB67GxKGEer+DK4rKIX50gZNESF8XO5q89BY/Ge2hoKMLFOzVgidtdx99n7L9Lo0Tz9i0Pin
 Io44tppfsMKyy0h+ei93AM1MTFkjKC+DaDpAEBPJAXa81XRgpN7UWQ112cV+DslD0QCZJpnltqB
 lE0FClDRceeHLI4alPszI5qVE9Ng2yaEWdzoznMgJUIr074CKEWo/aXeV6ow6hG5rEpd+a5tr3J
 BYDkx+v3+Yfu937Xeorcp9w1cI/GWpzuAYnLUrIegbyb/DZAnWDqul37pxazN7pd1qZOIbZlxjR
 gcdzwfhP3XOCjGDXt5Q56hcSW0qDGF7iQ24bmDRJejqiA7R0Bz5vx6M2UoQIq8rTvutL0m4i/oq
 0HeFca/G0NllDQgRpcyPi/RuCHOrWV4aMDbyduEzLx37l/yRUjLlLiV8XLUA+R+k2+m3n31EOgD
 736s9IaEoJ3cpra8fYA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b100be9 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=oqqo9Rs2QVqsX3rVpCoA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX0VNGnzaJX5eH
 +eXyWa+zRtS0RicGNEflPrTf1Qv4a2AaCZprBHAMnv4UUqWCs1OWG++0hjcTqGswum2hHsfYfHE
 YO7HN3FOGd1qTraJgGll0aRJSin4oc0=
X-Proofpoint-GUID: wUT9BxXMUA7NPL_fodDTpl2o3WMAZ75o
X-Proofpoint-ORIG-GUID: wUT9BxXMUA7NPL_fodDTpl2o3WMAZ75o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

On 02-12-2026 14:42, Konrad Dybcio wrote:
> On 12/1/26 11:33 PM, Kuldeep Singh wrote:
>> QSee log(or TA log buffer) is owned by kernel and QTEE doesn't own of
>> it's own. Implement new scm call to register this buffer with QTEE where
>> QTEE maps buffer as RW and RO for kernel by imposing access restriction.
>>
>> The qsee log read mechanism is somewhat similar to reading TZ diag logs
>> and be done in userspace.
>>
>> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> -static int qcom_secure_log_mmap(struct file *file, struct vm_area_struct *vma)
>> -{
>> -	struct qcom_secure_log *log = container_of(file->private_data,
>> -						  struct qcom_secure_log,
>> -						  miscdev);
> 
> Please massage patch 1 to more closely reflect the final state of
> this file (renames, placement etc.) so that this diff ends up being
> smaller

My bad! It's renaming functions and adding more diff.
I'll reduce the churn in next rev.

-- 
Regards
Kuldeep

