Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807842;
	b=O16VrBfqeHwcWE0Vh6OZ02k9WIaMDpNCF8bUab5pfcZt1e5/cq/yvzMfTjLXEtMq5W+m
	 9rMXcaRIhSVnl5UZl+tki8Ly91rT3c8NKIYyXIJ1BZ2b/PZ4K9VziLGE6CK7edG4CiwT0
	 GWuVKGBW8ww1ObR10ubbQuKdXauHLTG64Ng8/xbg4QCIWPO+kSeeptvToJBxnzX/xNNTF
	 SPUHm/k2cLzNbpImrTdCsXBYMSfBlErHan3o6nbTho+tMi39d7Pbi47X9WfEQBox62uOD
	 RLYRmRhaPcTP54fpqPAx57pdtuNCaCR2o5lbEB8O5Mz+smaLvp0mFXir8qt+4XTI1kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 Date:Message-ID:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yGfXoRWUSU5VlJW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=;
	b=0mz5QqcI7VR6i/mXowspLObTnfVE5l5MgkR2hFQDQBduJMgYiWH5WRwHxVkiR26AnSlF
	 MVleyC2HzdbefDe/Q/K9+zlFHZnGjbrTO7GOiNsuIkIR51Mu9Hro2rJ8SLIzpv7yDg18T
	 9YKPKuMTTvOsVf2Ljh1UKvI8KcqRGgdgcexB/xPD5QehguqjUEgnJnd8OeBuBVFgx3B4f
	 5BR0NCrFXyBmtKjnHZNmfoH6G27erx5gVz2NQoCbulKATQuaklwURlivMPGP2r9deeUPI
	 oojIDvDrsIQkD3j+ii22c8nB5cF358FlljxBiJqAgJOd76EXGDXikYM7KP4YhNrul7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROb6nvQJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud7wvH1j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC742606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC742606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROb6nvQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud7wvH1j
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701AmWgY3809445
	for <linux-kernel@vger.kernel.org>; Fri, 1 Jan 2027 12:50:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:references:subject:to; s=qcppdkim1; bh=yGfXoRWUSU5Vl
	JW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=; b=ROb6nvQJt6p8PH5rOh/WmT2mk6Fhl
	KDWQSfG+sdfALhbCeSRuKpDhYO4Szg4GHihZ5YWN4BZXCm3bjPHIEo3VTl0wRlCE
	g4LYsMuL8b5UV7u9sD06buE1cZw0+OtwcjKig2bKsrV6qOtzDz9gpzKyElHp77fq
	RTpsZm5qzBq0EgkEiuvFcAq5O3R8ptn4jkgkuYVfaKSuThUWt19iMXpAJYNP8TAM
	TqM3oYTro72p4gvnqSIViN0qhTWw0nluyRjgXnVlsw0ro38PBqw5ITKiF3tclpid
	I2+fRnF/YvYW+QSgBvsFNfec3vwVvl2sLeCf9X3gzIu2fsinEerjAVlPw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bxc7t1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 12:50:35 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b922e41f4fso101069527b3.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 04:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798807835; x=1799412635; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yGfXoRWUSU5VlJW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=;
        b=Ud7wvH1jshA2TLeKz6hp0vPZmUz7isj4lbnUJoDIZ4sdCAQ/BRA78ecj1inrEN3kmt
         oTOwzAYdpr1lQUIjS2s5r8YXsAt+58oZy70up0NUmYNj1yerwhdYwx5iIBSx9HqPVZh3
         Gg0nKY203ogeHLWPNTPJl0ky7jOUFkKkwSSBugyLNZZuLxfCwhVk4PTtTLl0iep2kMjP
         bradcpAIqO6qLo4qKKINniIqbIjpKQEZLncUpEkUtXF6888aUZY3R2vsA9oE969wf+Pi
         RAOqfkUNy6+s9fmTQgx3UUG9g33YoNX5y/A6PyoTkB8JrnO+N1u9xJd7RmdoE6PLgS72
         WkDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807835; x=1799412635;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yGfXoRWUSU5VlJW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=;
        b=OBSkYxT2PD2unL1we1HayjOSXp31HxwKJbUSJyV5bwezbmDjgtqkP9QX32vDPtYOGO
         4YJjKPomEBGpwINSOy1kaP8xq3XXMxkvoABAYefItPvC98lNriOIOKzLYN4vX3Kpd9J2
         3PVYB9Czjjxzp7KY3MAJJi9wVcZzB+yk2qS00EWCPnvhvr7PvTWrwfm3BfaXpNlhkfKh
         eGQ+N6sJH7HqcPVqK7r+VvvYOakqLl7wiZMSJLyDp1rcTEo0/+5LxTwyN6WsIyHE2DAO
         41KH5JWlyNutp7UghZb6ADR6EG4qPdwm4Ir3yYsjYM6Um6ffAFbNMnztd8T0/wsym480
         25sw==
X-Forwarded-Encrypted: i=1; AL+hErFepAgoSJITvfoCqXtGK5lq5BUkbucdj+ZPh0jx9XKbrkOXByEzTHqM382WaCExGsWi0E30rhKiKutt1+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgEgnrlto1esE88ZF3j+xfA1Gn8GK0PrRuJhnbJh8V6FleIfsm
	kBS/01CTGqyywG4KDzNDred8W751VQyp3pY91d6jYs06GXz09KNo2mX6uexNo6kdGfT1KQp9wkz
	mLuv/LlQ8QMbzsbv2a2A1F8pGrWUAogrQMlwyFVwwbXb24YLvSsZaGAweO0f0uN3YlqLydu9Fm+
	I=
X-Gm-Gg: AZFdTZdDdQgaOiejIFDoXPR6cvwya1iYaxL07hBmK+0xSuDJc7W4PQ9zNpyDNVorFkY
	Qb7Ou+HqNIaKgcNmrWpxbZOz8v0UeF5tqYYUt6lnFEoGzx4kIk/7xU+YVsawvJpDr/U2aWnL34f
	GKLeZ5bjCyuzFzYuJLn59V9dowgC1MPfRhWY+rOLufkhZ4ds4KIAlAbIPEnd4vn/DMsSCTUGDEO
	XsspphXjBK0L05GUKjLF2Q6zqzW/zw75yvyiC4m6zxbNLI75NkYnE9Q5WljLMiiQAP394z7HKSA
	RL2w8TS1sp5WLGSj9UMx9vwBI7YlHHBObQFv22QIu9ry85gKruIoZGvL5SJOp3JrHfBHvV0b6/x
	DUpiIkNwMXWYxYpdFSTwcVeMahr4jgxEfl/wqmIuiV87Lq0jJwH8A//bZaWVSw3TNsS06f67QAW
	d71f9bTB8uk5CbtVBbI2myG0TSFPwyPghf4NtX7ubKhwYu3xu4mfPQbCWPXQ==
X-Received: by 2002:a05:690c:7108:b0:8b9:49c6:d2f0 with SMTP id 00721157ae682-8b949c6e9e2mr61484867b3.64.1798807834820;
        Fri, 01 Jan 2027 04:50:34 -0800 (PST)
X-Received: by 2002:a05:690c:7108:b0:8b9:49c6:d2f0 with SMTP id 00721157ae682-8b949c6e9e2mr61484837b3.64.1798807834265;
        Fri, 01 Jan 2027 04:50:34 -0800 (PST)
Received: from [100.117.202.52] (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d9418392sm17302859d50.3.2027.01.01.04.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:50:33 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>, srini@kernel.org
Cc: ekansh.gupta@oss.qualcomm.com, arnd@arndb.de, gregkh@linuxfoundation.org,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: do not use the DMA API after the channel is removed
In-Reply-To: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
References: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Fri, 01 Jan 2027 07:50:27 -0500
Message-ID: <179880782715.805945.1762672129112989336@oss.qualcomm.com>
X-Proofpoint-GUID: VMywYAN9mTEePwzyESSMULGi6gY5TRxY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfXwTaZNIN177rO
 LmpnhKHyzBPZX+LwmXKVk6r4T616pmMY1u56SE8nSio2bUXMdkB/kKD0nPkYVii195E1cF32dRk
 Q/HgaIAu2ZbSY8TdVXcRAA7uTC/eixvoGpef2Y4VaKbAH05un1nlZpqQrXFuNfKzooHaxHa3jU4
 cHi3lYHkNOv/d6A1/RYJ1zAbWs0gJEPxXeoOCw9Fi95PW0Jc4JU/2IGsJvZEaYnTfpfDPhTada0
 21WQ2cwieVxsaZJXbG0izlsJAanZHmSPxl1H0Wu95UkxxzhB7KCud95gihR7GC9405ZiI+PUV0i
 0Ih2Dy5p/8dayuQalrGxM6QAB1lmw7X/LtBRDipfzF5EwxocN178QdozhUdv+Squa7UUolzppxi
 ifW1prcFrfCvdOuwbgU3s7woeIeiID00lMEjtQHn6BtRNrjLmPqP3KGCc3vkKc2yBuzZvMAN4BQ
 oGapOkAiPtipCZCpDtg==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX9L3Y5jjewNm5
 +YPyQXCnRyVPmtVccxkugpWoKaBIcvlx35ROJiYllHyBLiA6+BTTlwWiZ+FArF+LITBV49u+Lta
 qan5vmcv2gCclEZt3Pj95NksvJ3Y4Nk=
X-Proofpoint-ORIG-GUID: VMywYAN9mTEePwzyESSMULGi6gY5TRxY
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b37a11b cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=SneaQWK73k8xkoA2:21 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10
 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=JS8U3uj1XcDpNDs9vDYA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701010051
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Thu, Dec 24, 2026 at 10:06:47PM +0000, Ramon Jesus Miranda wrote:
> A fastrpc_user outlives the channel while its file is open. Its maps and
> buffers are then released through session devices that
> fastrpc_rpmsg_remove() has already removed and that have lost their
> IOMMU
> [...]

I tried this on a Maili MTP. Crashing the CDSP while fastrpc still holds
buffers used to oops in fastrpc_buf_free every time, and with your patch
the kernel survives it.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
