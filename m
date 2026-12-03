Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294297;
	b=zN0guZQ+sP++WCaJxlyt++gB1oU500qiS9WcTHVSJYu35vgusKnXa1lVFN82nrrnoMck
	 Hm0dzS5UCZqgYDGJqyUzKagaePu4Wbm84Evct4LKyrq18YGIvpC+u5qjbVvIf70GcNpEJ
	 DfDev5O3P4t2ahbVQTVDsdhJNh+D3BwGYUaQjh+ya2dYAZYm+buXorqJThNRqWGsgzIIo
	 dplTb1xGauSMtdgpqZsoJFKFpNanlEGCbP5GYL/RbcSkmaw+lc8wrXFhMijSh7+4QqdV9
	 4VCxq8Byd+LBKIcPOdAgEXjg7bTzWKAIFYmM5PrC26ix5LBaITdyPVPUH8EpYuk6pQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=;
	b=R/Fx42+pswZZEnvx3G1GINfQwduuFpMGoTAgWC5C5MQ1NSRK+DR6RrVWmCyH5kAmFLUN
	 IVNlnGzvWonnMi7hrIqvpQyr+wBOi56fgoKcv0y+ldcVvYHK+bQbevmrxTt/cp/oENp4U
	 AqBH6X5vTP3hQPHuMqaiTGHoM+A8EOMPc3+M6y0OC1c9ruGatEPsWTfInYR0h+JrVANKr
	 /yU3vpkkUzY/twRBpBQIK4WShDy2+W/SGSGIdC9nxqWk81Ym1X5AUf+gOMnC9EKzl2q7B
	 bPum5XQfm2MNzVmhXJepaSH+0fJJ/uHPfdK95McKeh3cFMFfgp9VEhzItd1bl+FIrTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzAivwah;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJw2RZGk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F16606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F16606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzAivwah;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJw2RZGk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGaiF3324019
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=; b=hzAivwahgi6qgGi0
	fq2UdO+ZntYqXPWP5saNxX15OW1j5mggq6G/cNZynDOiLcQiTHUEGuxUnvXFV9E1
	zwn+OtVwZWSXXIF9ILHQtTSL7HtSxceXCuU6volrJTH1Dect6/EjRdYat/1VvOgi
	aY1wWU4Zx8n6P+X8d0Jd6Gi9FHWxc7QekprxjxOrMiNlOYiAI4NQlf5+LMPVRGiX
	v+exbc7t10s2FbTHvcbct4nJBNpmCMUOWvrwwnKhIhYGLnmwFxkT+LTnN6H9fCHT
	ndTv2FT61+i+jj9G0OdHj/iYAzCWBi4lnnGAJp5LkC/AFkTG3XEfBFV18uzh1cq+
	ffoNgQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79dev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:38:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94965dfec53so156197785a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294295; x=1796899095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=;
        b=aJw2RZGkisgExWgdrBlU2dK7a40CjXRwyitZOJg5Lsq0Rncj3dIhvR1fzdjA1dW248
         xXYwkBV1J5bg8T6LO7D2hYXEuNfwDzypjyxJJRYt7KFf6i74b3CJe4xcyPW5gW2Ah6Dj
         QpzhkqmNAJZnpxIdt9oK0pHYFicKmEl4X05YVVEKrveOJycLefihC02IkstWlUt2pCfg
         ADs/4ja+aSdqG5fHjMgN2n6w6x4GoHSTkRQX14AGkkNPmaNgjSBkzi6o9dKhPHmjJTFA
         dn/H9wOTjfH+DNqcvHO9aR5pZxJKuCXrSCXDapvpxnbX0s8VowjKI+sePaKPCBgv8BaK
         v56A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294295; x=1796899095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=;
        b=Z3fOxYLlwFjbxA+cxsJ3J5DYb/MgDQQpt9m+f2XMeR8zqhI+hFLV3TmZxN2rsnVW7g
         ltJIrbAX8s5iDRnH7wphm+S0476PW+Nrof2Q8zgJoBr+fJK8iWDsUQLkYzCGXMhBo+Jl
         vCy6Xgjs5CpsmfhTpFBeCmd2TWTjRWCclL6/xCNakOWne4e9kq+5iy8K2TwvYrcl7z54
         ta4OYxpAU+bnPdkh6Pw+3N6h9e9nx22rziVtaKipyaZ8mvqDB9c+0l1EvErKjlCHvJGH
         VnRrUiGXJ+sjYxPfUUvjAGZXd+0znyeCZRKnf43E9md9vyEajEt1itEb4QivdD87REgJ
         yfpA==
X-Gm-Message-State: APuU4Z9ITijn1C4EKLWoh+9xRjbzaGh9Coy+qliEB1NHSalWwxrT3pkN
	71w1+wjTLgnjAxpT/9sklcK7wmvEXy16opsHERFtO+pbg+VZ87LPG8ROe2kOU2d8PwbNfRgd0mO
	Qjhl5G7LRQ8M4tCbKwzwf8HzEXztxMCh6Ua7GcTkz6SSMC129xHGjwFDjUspZefJwYyKAb6fQgS
	Q=
X-Gm-Gg: AZFdTZe+pDQTnb/Oyu6Xd/ExuKxLh9VmxWsCzkhzOJuhZtaiDKaYj5qcXqo9yEorTgB
	iPu9yDQ0Bmygc9zuXHGUTZuqBMnNPIJ7UpI2CHFvQqgfcU+TKywb4LTECLTe8Pllyu+LCzvjR66
	mOea6FJp0fKlPWS9mPrczVxoe9xB2GWjNx+ui+MN7IUxli5IqoAZkP4LHg2Xzucrmca2cqmlYTY
	Lra1Zqlx0dPTdGYAkNlEu3uqITkknqN8UN4qIjlcYr6klVa9J2n7b1glFe2ytqyfPYSKozfdm05
	SFfz7qe9/YwHdrBG3bY4UB0g+m3188NAXnp/HDoblXzqcAdg0mT6Ua7C5FGlqPsHIpplJzH7ndy
	GuMOU6IGyB7NmvM1BqTmrzMRuUkPYQXMGV/c5DSR4f+UOTPgLRUntdJOCf813NWCOMi/JAA==
X-Received: by 2002:a05:620a:a715:b0:949:95d6:4039 with SMTP id af79cd13be357-94a746b25admr201706785a.3.1796294295411;
        Thu, 03 Dec 2026 02:38:15 -0800 (PST)
X-Received: by 2002:a05:620a:a715:b0:949:95d6:4039 with SMTP id af79cd13be357-94a746b25admr201703585a.3.1796294294862;
        Thu, 03 Dec 2026 02:38:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm17262373a12.1.2026.12.03.02.38.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:38:14 -0800 (PST)
Message-ID: <df7d4293-9a4a-4fa8-85d9-0fd0fcba16fb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 11:38:11 +0100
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
Subject: Re: [PATCH 01/10] mailbox: qcom-ipcc: Skip of_node_put() on phandle
 parse failure
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Huang Yiwei <quic_hyiwei@quicinc.com>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Kumar Gutta <vnkgutta@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
 <07e8f9f574705f164bcbe11e6842c8aec50242b9.1796286447.git.lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <07e8f9f574705f164bcbe11e6842c8aec50242b9.1796286447.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX/9owOde1ZEsP
 8RXsdxNdAlnperBE8aswP3i61Pt8yvYMBsmbT7qUw7G8or091Nsa7rsfdRto2xmibe+bc7YQSZr
 rS0kOuSjYwThODsNygSURf65bxQEq6Z1/Ea/8VUcGv6wUwaC+hlGfbRs+T0gSTTv8t3/r/b3NPw
 DIRO4d9EbW581joBCw1bFUMbsVYxQrHq+cg1xWM1b4Vp5G98vzMHJVB/CjLkIqj50JjycxDuZUS
 cOOKEhL3chaJSqGsfdUT25tQJToWFWW+UlAFL0lg4ohdROD4vGg3bNHU3ZMb5luf8AO72iH7gxN
 eF8u+IAsHblzLyhwYB0q3dAOVR539eeQ1Z1/+wQwxkduCgDuqlODxF5bPIqdwQAH4tbmEtE3ZXv
 wS4sCRUQl0Igvs8TtwyN24yNrCiK2WOkeOZBA7ceStMdLbLHgXUkqGfb/r1IknVzT+6XL3sgS0n
 Tqeyty5CL/Rk+dlps9g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX9k1CQtvwpgOm
 E0oinDv3cxztABfJ2HE17QD89EoYgMkAinvUKtP6vE9dlYTucAUB5q7EFjq76CHqxjYITWFCU22
 JIG0HrAwfUlSwu83B8NTl4qgbuFbM2c=
X-Proofpoint-ORIG-GUID: iN9XFNfJilGV8FaA0hm0y6WyxB5DVTZb
X-Proofpoint-GUID: iN9XFNfJilGV8FaA0hm0y6WyxB5DVTZb
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b114697 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QqGuhvugaMujWTeI8gwA:9
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042

On 12/3/26 9:28 AM, Lee Jones wrote:
> qcom_ipcc_setup_mbox() declares curr_ph on the stack without
> initialising it and unconditionally calls of_node_put(curr_ph.np)
> immediately after of_parse_phandle_with_args(), before checking whether
> the call succeeded.  If of_parse_phandle_with_args() fails on the first
> iteration, of_node_put() dereferences an uninitialised stack pointer;
> on subsequent iterations it drops the reference to the previous node a
> second time.
> 
> Skip the remainder of the loop iteration when
> of_parse_phandle_with_args() returns an error, and only release
> curr_ph.np on success.
> 
> Fixes: e9d50e4b4d04 ("mailbox: qcom-ipcc: Dynamic alloc for channel arrangement")
> Closes: https://sashiko.dev/#/bug/linux-2052db5b-c6e1-4da3-aab4-7612dc67c78b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
