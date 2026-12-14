Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259762;
	b=jAXMOjLezWgQw7Idh7yp1X77Si8AstomOe6hgGQxKR/Ul1MuJRhsdEj78dL2P2ru5wjE
	 39j7R5n0XBMamhxDdyhXZlZHpPBJ4FANeiFipOsYjVcTbG2nCUidz7MJw5JBCNLmZk1ar
	 IbDfPdc0JN0K5ABT8rXXJpKRzfwrA0KsyoAZmRsjRBBSI48rIoYUju62fwa7Xp7qG9/FX
	 /eD1faT/xryBRTCiSj8xBkPTdVjn8j5lJJ4CFuOqK8WRGSgQ1T88Gg9dnOhigw8mnmYHz
	 SNlTHZPY5Zr0cqT4cn/pd5/fi1HNc+Ng3htdjwyW+zLK194CFAAO4n1LfJlcUTsA/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NgH4zRAKAdVFvORV7nBeDROY7a48u9ZdI4UNeX//qrg=;
	b=yySzqWdMKa2ia04n6BDe21ii0dKrVw2VLvpsrMnRM5gPIirTwa1GD1zgbeRydFl/P3am
	 tksmy59HrybuuZU8jiqCKO5PFl9zF+B9cUFND5tF0LU7ENK/Doq5iql3GovVTasKZ0n5/
	 HclMpfhRcSYOqMRs2bMNcmYrG4tzeFk//u9dXYV+tzRm8Zzb38qN4SWZPbW+kBC2oqGe8
	 0Vfqt0NgtGqVkpMkaiwQ1CNJKFWH3+X4LkhpxaVHsKp4gkLkQGhj/aM2TpvUF+nfiFLbF
	 AT+QY8TDYzM0nENYfqhJOdwI5zKbNsCmQZ/JiVyKS7UvruQWwFy26rc2hkBiHjEoreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jUozTZB4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AVP/9Yux";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71A6606AA13
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C71A6606AA13
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jUozTZB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVP/9Yux
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjt8K367553
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NgH4zRAKAdVFvORV7nBeDROY7a48u9ZdI4UNeX//qrg=; b=jUozTZB4g2+bypIf
	COLp5WGOzTKNxqu9UOigmaZMmzbk6HaaMU8e3M7CSN4RAS33kNXub4TV2mawDVA+
	5dlI1qfT22+EpjQ6uqYUzFeHV4vAKhQ81R1INlxPnjAKMdP+JJ3q6mVrvxL5zcfF
	ElLPy3EPdY1ToN7m2OGeGkfmq7bgqLocqQkZDG+iSWou+9R0w7NDBNFLPYcAYD4u
	3wuQ5JplXt1Wt4bC/3Qtq0TCPHuY3j+1GDeK75qwDiY4xrEQ/JYokz74sMsXvHhO
	5fCuJ5oZAm3Lers+FqjZYPsmTYpqvrT2OWjfLYTTAeGb6WXcNHpW5wEoC+CsXJVc
	jXKGYw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2h9ba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:21 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so830531c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259760; x=1797864560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgH4zRAKAdVFvORV7nBeDROY7a48u9ZdI4UNeX//qrg=;
        b=AVP/9YuxE2dS9AqtfgxJGiCrphDPBBY18GhaLVHLm0B39UsGznHqs0ExhS6DvRjiIx
         8s2gsC8sCS8VLN4F5hVl6gVjklLAKW9uUDAFLsCiT/eRKhj97ngQvf9iHIrKi7A5GJNl
         MBHxQfJ3NejcSmxRYLiwrNnmAYpjUYxDIR0lB0jYs44cswGz/cEVeCTjgiMCi5PsygQ/
         y4NKBZo0bXqal8I4ZgLeMxj0fGa8TgZyAENduJyBKuCdzVEJXh/d126+/cuUxnoDOQPQ
         RW6J500BfEDgMf+gU11FTpUZMhuiNAXKCkdNQ4Yo5glEf+6Duingmy4L0fvJLkXF0IhH
         y99g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259760; x=1797864560;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgH4zRAKAdVFvORV7nBeDROY7a48u9ZdI4UNeX//qrg=;
        b=tbbrSqg0aCST9jiGYKYOcvAzxqDhQYxRkZ30FTqnXdpZjJOWLwZodl/CpUqrwETugz
         lgSjDyPoJTqHHblvsidV/+/xFZVG4XInG+zktzqgoEuGruqUEhaIooVtdpkGBfy1/Hvn
         ZE3f+n9pFlGenjXZic2v8UTnVJZQlvAKIkobjWyllFwxgQZqbFdhimPpik11/hiuhXzi
         VMzp1u6uNdK43pl9b6No+m+BSWV8J+SltDJcdLNMjWWw/qc+93r2bi/Bc8a/gL7P0oyz
         6DjboeKTwZmZfK0Q8xMxHLdMFtzF+hjhXAgjOoao6NIGupoYeyrEr5+gpNQL+880/HHQ
         F7YQ==
X-Forwarded-Encrypted: i=1; AL+hErHUOi6IfDUUY57ElFf6/wFdtCvGFXldYDr4HnvibnD6XglO5FYDginlJSR8YV7P4RBVW7z8mHOZhDQI+ks=@vger.kernel.org
X-Gm-Message-State: APuU4Z9x0w/8WyZdGh/Sirg12/GbNg2solQdJQAITUVl5npvjf9W2Ank
	BzoCKgcvLLMn9pv7r6lR/1oD7JXYncurvohujULVMW1EntYtn24x5d52XHORKDJwTGIGbBZ3O9A
	D9pSgVHZVjLqOhCqPq22Xx1WxS8RP902ViweM8wj1RDDF6X38I8YIyiZog7HgM3MPNZv308Nyft
	U=
X-Gm-Gg: AZFdTZfLgZ0dWdlGlLT8E9rUAFq3SVA11wFCOv5tMc5DADtNxpPrR/z31B4oUmi/MYY
	MT4gDUFk0Tj6wg8CznAU75tJ/AJrQX/ldGbTVurg8ACa3pROqFdLR5q2FaofQrCQLl94Sa1l7tT
	6Q3crBGoIru48atcEWplE/WsosBx6OPcmLyiIsr4IjFQz1k3rzSGDTpzDz4BwLny25LrqjH6gNK
	aA6OqdathYRQgeEEAcf3IobtVNo3BGCtMZ+LuMiVrSU2ebwHokes5BR8TNxD3kfpqinQ6yOxVUq
	34rvArJBfUJPNnKA45i1/PGvAMlJvkTy4PSqUC0n+idz83zoWv2puhp3ytXZlzJRl/GAvLGWxlC
	tLF8ZyHT7oeX9OEFZ0nr+akiAqkYtziHChmhiQYxgLuh4USluNyP6XHFRm9iQDkg4Cx2aQSDCAp
	XeeDSyY9cz5q4Q/aPEoEy2RovoGudtmOwf9VVq1w==
X-Received: by 2002:a05:701b:465f:10b0:1b5:d483:8351 with SMTP id a92af1059eb24-1b621bace37mr5764802c88.14.1797259760331;
        Mon, 14 Dec 2026 06:49:20 -0800 (PST)
X-Received: by 2002:a05:701b:465f:10b0:1b5:d483:8351 with SMTP id a92af1059eb24-1b621bace37mr5764770c88.14.1797259759672;
        Mon, 14 Dec 2026 06:49:19 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:18 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: loic.poulain@oss.qualcomm.com,
        Shitalkumar Gandhi <shital.gandhi45@gmail.com>
Cc: jjohnson@kernel.org, k.eugene.e@gmail.com, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shitalkumar Gandhi <shitalkumar.gandhi@cambiumnetworks.com>
In-Reply-To: <20260726074202.103956-1-shital.gandhi45@gmail.com>
References: <20260726074202.103956-1-shital.gandhi45@gmail.com>
Subject: Re: [PATCH ath-next v2] wifi: wcn36xx: validate HAL message length
 in rx callback
Message-Id: <179725975851.517218.7828259394563083162.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:18 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b2001f1 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=dryRcZXI0NogX0Pob64A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=ZXulRonScM0A:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: ASbaOycI26KFl7vo4-_ZexHgjEhl755e
X-Proofpoint-GUID: ASbaOycI26KFl7vo4-_ZexHgjEhl755e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX9B3JXAd2iSQI
 9VicQvRKjrOCGrRawpOi3gJO4Gnclc3/tNLLLOPmfIPYC54O4bxzHOvv+GL9WhJPhDNJyR9QZDm
 q8AJAoHMvqKHd8qORxn0cxIMP0Qy2vJtu+N4fdtI5qVydsAsI+P1FrMSs2DPaPZQlnr4hs6qFdB
 SbMDyZzfo7UlCGAWdZ6R2NYgztAQfbpb+JTbn0hadq6KiMjeVVM4ber8xPCNuRWcAsCh4IpZl/f
 qIaqILfhhUIvXSRDpaQZoH4mkCKG8dJhfhSznsAle1wdBmL+RGVQRHbtuBp13cgqITQSu+tICCM
 9MgcnSS140aGjhUnsYJNV+cWqbrV4H2Xj+/tVC03C1W5Wj1nwJWGcTptZ+9Pczl5cDWNVd40BUl
 57Z0vV+7xjQxP41h/KuOW8lilYoikazJbVjxWNvcYEDVHr/LH7GxkIfqzSg7X1SPGtix69Xx0sm
 MFjg0NpVdkwaEB9AzaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXxG1H7TEv+q1h
 fJSfiN+NvCBMiP8J6bALjY5hDSxyNNOPiXyDl8B4bbHFkhSJ3t29irVV3BHKkvE/Bw6ANr+qLG6
 sXOYcWdqGCpCZ+Z/aF5aSMlk0LOHQC8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058


On Sun, 26 Jul 2026 13:12:02 +0530, Shitalkumar Gandhi wrote:
> wcn36xx_smd_rsp_process() dereferences msg_header->msg_type to dispatch
> an incoming message before checking that the buffer is large enough to
> hold a struct wcn36xx_hal_msg_header. The length is controlled by the
> remote firmware and can be shorter than the header, causing an
> out-of-bounds read.
> 
> Reject messages shorter than the header. Return 0 rather than an error
> so the SMD transport still consumes the malformed packet, matching the
> oversized-message handling later in the same function.
> 
> [...]

Applied, thanks!

[1/1] wifi: wcn36xx: validate HAL message length in rx callback
      commit: 00ab391b57a32b13649118a78fa6699b37971b83

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

