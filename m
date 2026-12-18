Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615260;
	b=fJxwJzhQ2mfPb62FkohrYK5WvVmvQTSevfAaoaY+L0K7bf8PV5ke1pdMg4diVihi5M+2
	 dVbNm9JRLOCQfwgN0iMvRzmCE57AdrvWndxpA+7r9Ypa9MgUqNoYpjN/yyG/5EMYbPFPr
	 lam+yogAo5zgEXi1YIZk8bGMPNjnvENZdPHvHfFV+U4dItUeExF/6lKOJ0rTLvHoIZ/M9
	 ELZSJzupd5PvzahKoPXwDnTZnb025LBBU4vKwkv1/ZN1vOvspM5GvQKAQVQn3J1qNUsEh
	 UrxIksFVRqWbR3utIvEJTh5oj4PtsbM6nJYga60gtRMZOqOhsFIxugA8OEiaOA1i+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
	b=QxDSJlR+PWVHZaDsx+du9izE4HK1OY2G6oJ0UmFHYrCYioN8k1MqTsMaU79Q/ZCqKLto
	 4rB8H8bxx1tTHuZPq+PI7eVf49kfhnnf7AYewRa+w1trPmE8yY7+Gq8eC333F/583LC6F
	 96ZnX2msq1KvmyGdNrCdL+zethmkv09tndpceAySCqEYfiqSjaPbHoWRFIQBjxxIzzqCO
	 TpQnTfpFoNnn7KyAx+TH/06bz0Q4f4i/FcBJDR0p0uEOvGZFMOARMmFxmFQJaWn9yjbgP
	 9wSX57UHKa0C2cukVcu1KgwBvuHC6oi76tsKgyh/mlRgPtb4aQG1X1r01nu5THSdDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NA8bUncr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hAmzzg7x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1304606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1304606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NA8bUncr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hAmzzg7x
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtuck2659481
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:34:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=; b=NA8bUncr7zFPwR6r
	GqC3X5J1Y4fYgk3Y+POt/NnMYZjiaau7GtSDvZ6Qpa9E+YXVontojvFHDUscDxYf
	nkZRgbMFz98zHsdRxBjY04U7S4XK7yrQqwUQmvbQJ3STmD+gNbsnvBNwM95r1BoA
	+h0fkiI+/wOymLt2hZ2TKGFAxYCI7EdsjaSq7UWZuFtnRe1uWbMgDcauAjyFLK71
	6jp16nXnUimmg1p7a2yh8zAVkqgBsW9teGj/uh4029Kr5d4dtwmEKZnMIigWSRDB
	BRBctJumaPvjmqruSInwYNzq4Wlf7r+5jl7amb/223mj+gkYh2jY7QAFkRi7B6ew
	tw47Xw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5bggk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:34:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2733574eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797615258; x=1798220058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
        b=hAmzzg7xugxVldqCIlSpkdVZCObwf6k8y2G6YLEGWFWTXaUsKnkod2FWWBVnV7KE+u
         A9tQXNitAl1Lx1CKIp/De5bj4JLjOkW0FR87vO20stuBx3EJ9QuV9ycPx2whmc0ds4E9
         sVqAqaMicLZb0wo2sp5A9/PR5cEZVE1oC3Vp3Y+57NooEdLSvepZ6otFRbvmzlrjZzq5
         Nxue3Xu11E7/2Bk9M9KrpJ/8/Fob0D4rcn2yk7yvHIoF+T3MjrjHQKVuMA5mPlN0xfXG
         c7N08pg+wqAcG4emE5KblgJmJHh0k1/b0TY4McjM+nQt6p3r1lldcRUfF4ysByoHqji+
         1DvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615258; x=1798220058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
        b=njNp9VDJ8mHlH6RlxIS6s7kmAJOp/38XXEI5W1tAqzFpBn1C0tI2/Lqg8lUNvhZD6+
         /BmYowvRQxIJXeeYH3m3vHrlEfJN1Wx9U2/N+saihXzq03vOeHuA7aT+ZUXjSJoADi3O
         qMebQBHOLZfqfv6F4MBUydySbmzGRN4jTSLULBH6EJ3pb1DbwvkP76AngeHd8czLAxaA
         o7n5Mv3z80qQX0eWOoUWXEZ871Q3w8SQM1NDt0RFSN9+kh7Y4YctXmv/aWxJu2FPJXl1
         xI9rBiIcnn/eRBijvKEHmEzGYbgTNMA1f6VcknrxxC8ZOJtFYI7ILWOy2+PQEPnjFlAu
         /7Ag==
X-Forwarded-Encrypted: i=1; AL+hErHN/iF6VeYn85i7UCFUIt6YQJD0Sq2AE80MPO43AIJRRuIS4gC6/ShrZVsLH8s9yiZPLjdr/lD06Gdyyek=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOdOcpxVtQJ/g+/wQCx3CunnWgR/5vnjx5/3UURwbYDP/niujV
	vx354sSQ61MNEU1o6wvJWqbC5J7OD7p8AuVwojDKGniyE/d+UafEEjhBB7T2ZWspo7V9elXlple
	YION3amGGYlmNrQtnjPnXcfKg8uTvh9vTTN0IpjwaTVAq/960ARL/ej4ZxGS/xquhew4=
X-Gm-Gg: AZFdTZfWBYBr/x5tUkSLO4lrhpoWboyyugkguPbE5cz5seL6EFwEXjnW8Xl9Ra2mR1A
	5mi0jPvZNfCQum/6KwwqGZ3FAwrOQPQifyd8pntgDSPN1ze5P92SfnhLfnFu+kfSj4czQjSRz0W
	5mrV3H+wyfNohNA7YzH2JBFQ0u71VccOvsNP7e8rnAZyJt0BqMUf0z40oX+MIMwc/427HHnuDue
	GBPbgDmxBISieDGuBgcaL2TjbYONhQLC0rnMjAbtzcOmfA/RfjY1qHQT+kPzJ5KgQJQvlxnEUgv
	pXSkqwG3I+CXY7hn44/r/2pog7ymTRj7+NnROoxCQJnvID+wlUsWEy4EyGQIo6riEEBPYmaJDyO
	tgxz99u+oVcMG24TdbgWEJRoCCTgob3WkADuVT/vtwGE4aYjAMolVt6XmVkBeVms6ydCvwQMiDo
	fvjDIyasmXtORrgJmSJsfGRqn4gOBxSnC0bQ==
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr3924445eec.0.1797615258110;
        Fri, 18 Dec 2026 09:34:18 -0800 (PST)
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr3924413eec.0.1797615257535;
        Fri, 18 Dec 2026 09:34:17 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm23743897eec.21.2026.12.18.09.34.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:34:17 -0800 (PST)
Message-ID: <0c8bce73-43fd-4817-b8ee-5238b2865e6e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:34:15 -0700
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
Subject: Re: [PATCH] bus: mhi: host: pci_generic: free saved PCI state on
 error and removal
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>
References: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX5F8yf67Pp26o
 CbTGrSp5X3R9Sm/7thabmiWqJDpSQraK+xmmvQNO6N2K7VaxZub1he8qJKq/grYeSDmKh3HRn8r
 eNc6g3SPYdAql1mWGOWlwv0eRMACIrnELH9Itr/wrh7+e6C1G7qYIEdweebmKrpZOPJOPmuzdmP
 RxQNbsqxh7tzKs2ppNupC2vNptlorbeASoxy0ZriLw6+nTA+b4ElV0rK+O5CnwXn5dxjPmdniAY
 FUhMqh2+ZI+uwLNu6YVnIP9fsLG69idE9smgD0WVf3/vkTiDJLLgXkJyy6dm5j3MQKsZuRHiVhR
 JikmVwPKPE8aefeCD/hu9RPUUnaMwJl91bfIEaT8JoIg9ld4zP16fxVO+pehm4vmuF4sZXMo9hj
 q4gqC3QNNDiZxPFRm24lvOItxaJ2JgMQSLerJX5IlB1UUvLJ9+0FBiTMPbX6Gmx/7zcLJsa4303
 Nsu/g2LByW0Vw9hph+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXwO4Fq5roM+Rz
 EANCHSWc/APXpyZb9Ely/ybACc/1LsXFU+RKSr1QpXJpHLYdArimH+pKpYvdfRI5gaTrXuS3A/u
 xwd6yyuN9I5FbOgvKbqvGL2272+Kyb8=
X-Proofpoint-ORIG-GUID: zwZwHdeHmnKe_p27q_8fa48QpJcibCAL
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b256e9b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BWQC11sj8KLq7Uw3elkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: zwZwHdeHmnKe_p27q_8fa48QpJcibCAL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180069

On 12/16/2026 4:47 AM, Xincheng Wang wrote:
> mhi_pci_probe() saves a copy of the PCI configuration for recovery
> and reset. pci_load_saved_state() leaves the copy intact so it can be
> reused. The driver never frees it, even when probe fails after saving
> the state. In one test kmemleak reported:
> 
>    unreferenced object (size 96):
>      backtrace:
>        pci_store_saved_state+0x100/0x220
>        mhi_pci_probe+0xce1/0x1510
> 
> Free mhi_pdev->pci_state in mhi_pci_remove() after unregistering the MHI
> controller and on the mhi_pci_probe() error unwind paths.
> 
> Found with syzkaller in QEMU. Compile-tested on x86-64 with W=1.
> The fix has not been runtime-tested.
> 
> Fixes: 8ccc3279fcad ("mhi: pci_generic: Add support for reset")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
