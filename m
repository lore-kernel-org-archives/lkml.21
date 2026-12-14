Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259766;
	b=Hgu6+fuLTEqMwRf2rtRavge8EpgWtIoIHkJnje3DmUe5lEYshlK/K6ye4H9ri96tHhv8
	 pMhDeGoDppGtZQmY7UG2/BQ3GdF0DGT2Dl+f5nuuQ31r5shIWmi9z0XxQD1K8uj0jwEh5
	 qBwVgVMf0wFtqDHhfPtD4abBvTWgMHDcF5GmtW+n3M2qdMZzob9kqw7+kuWXlK79c4BNY
	 NJtwQyxcl2/omFjnoDnn1hNhZL7VxXYVYHEBk9Vg9JBWHUQM/PlTdn2CTVUpQZWzs0v3t
	 aHVOORHaK1tko5+fSuwQQjloyr1pbqnyyvkNP0AnSW/cE+R7HfyddYwIbJ+X2YZ2bzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=;
	b=S1YfoBGytHG/LhoAwH56Hi+EnB49qlLvvRHdBp5kseeigTU+baVhDCabikABVic9THX+
	 unQKTRlrLoXfFT75qqj8rkzOXautdnKEC6BNFG6x64Npl83yuLdRLddcyKuPhwqVKIPxz
	 PeBRkEoUjVloF+gQp+ZebxmJ5c2EfIa3qNexGFbtCdtj95xKEV9JYzbo18geaP+LCZal3
	 yyqLC/odp7lf94YB8iONjHY2PCkmZI4DemDAePF6W4AoFBlBxUDqDha0glavzu3B+V8BK
	 FE57xznKiTdNGW7TJyD5CZG1EokB6JuhvjQ8+ho9LpdVwRRILEQ8H13TL4PzM3EARrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eSsafBIV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Nx//dq4p";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDD1606AA33
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDD1606AA33
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eSsafBIV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nx//dq4p
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjxGo2297637
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=; b=eSsafBIVcifRKhTS
	Bgk11BW9iIh/AiXhl95OaK4/594pX8Uo3U0hzCdV8Lq4J67VILOW0uSy9x+lJBjY
	XqfZgjNmzjYxxKvTSeazk95MzQc/MyVGOLgkY0wH2260El9zGW4zmvB+xiI3D+K6
	gLneEhQXUdcVf80mHhYDr4pNIpOT+j7471lRyF6mi+bN+wGpGXxD8Bhpj4EKPXIp
	3AZqfOCidRsWSBbN67UEGQVPVdy+mIQ6AwBWKmKSrX89l/Sj7AH7VkmmzB/354WK
	j/44v3a4/p6p+pqZ+pyuW715fCznvHHBQtljZa0DofqWssd3AUaph/BaNwQoXFxm
	YdnZyg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu96s4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so4019315c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259764; x=1797864564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=;
        b=Nx//dq4phgqdGOx6JS1xmiwvtDn9mHsnscMvVXle823JmoTQRdX6ia3Q9/ORYTe9FB
         qDboOcLWESBcLHApJntisc1SnH+jvI3+Zj6EkV2dEZeUyn8x9Vso2SjuPhsgKVSIQtWx
         bGzCJ6dEFplnOvf/u9skUvBkkFcoRbP0L8FIMTf6uZ7Z4MtrAvXTM7sDd1sUkF7Rzad6
         dtM/lgerw4fjaoe4qS5f25vrsvA/lCElSujOIYRBfLy6aflFGgSS/tcECpHY/vZf0gu6
         j8K8lJnI9pSmWuSMwiId4aFmir8AsAihCbMMpUYrKrDJSNYIJhp9E9p/Dpt7SODLP8NH
         BKMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259764; x=1797864564;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=;
        b=pIJBYtapg5FAYjH5koyovz/VvfxvNfUHZOKmOpubSdaQt6ioFn8sfc51THKzGENj60
         Ja1RMNrxXg/87WItVw/ueXCW9MWSd5sBMeHrgz+kl8jASZyJHpK30n0lSrGY87mRBTF0
         wvJ0naiVWILgEtgy95bqE/WYbrm464NSUcDZd337jwGkFSw2iFNxlXU1BUvUnFFXWgIr
         05L/Kb30Fmm+DSt1ujTgsY8AVLOKVxKesjNsvlDbHSwiWVys6BqhcMTEFqNWk1JlIcBW
         UOwEEYOzxd2jEtByLjJgwcfPcc/5j6axA58IWTfBg/lbBRIUu7e9GI6R53xUsfLKbPD/
         CqFQ==
X-Forwarded-Encrypted: i=1; AL+hErFl7mq4kSBc97ISgAA7Dacw5rKGIkMuRgKed1uZ58/q+0NiDz2hlUOPy8UIBbmkxE5oAcgfSJwaQJ75/ac=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mi8f8uCor/hHen64T4rMp6N0zmV8cxCzViSPOhSpWU8XYGP1Q
	Kr1Z9Hckw2HKcJ5bC6bJLzjXZq66VcGmFYKrsDeqFES84nDg+bGJ/o8VzWBzZbtHw6XK0plxbbi
	S2UTJAPfWshregO03dMNkhUoV2DrHEfRNBc08qzQj1+nvtE9SMpgDhSCtIxxXndgmlSSJjxACwM
	U=
X-Gm-Gg: AZFdTZdaGy7NhgoC6BFBfzCsvYLKK20PXSDn42qjNpPXIRC3nsWsNNSxbIMngb1DJLE
	Cud0/LmcL2Odnry7a7v7LrS4Yqfjh7GT09XaookOXtXQJFsmklQVWd9dVQOBkTZcC1gOLUWd7Qa
	MRGlmGKUVf5MnD/Alo/5tljD/FW9+HQweD6EHGaI6vBRQP+KBfNuF8fq6JLP9BhhcEMMwtPDMx9
	xiWgfUvr10K6R9yWHUsFSrWGHsduWZN9l58chJqVqZHVV57lIKH+TCtBZYN4SbuLJt6U7rjNs/U
	VRLBiGXnBa+DI6qSuiw2Ir+99q2SnaxRTvntFpI70OGEdFiTyNgblcfZrjtREO4csmMXeE/OG2F
	J9Tw4lKILSHLBC3QgjRLbsjkOThtar3i9YDUybJG8T3nu58qwsHv2DkUuBdHBcp0TFdfjnQoaQF
	UsTUsYkytXpYpw+hWgSpVaDgu89iTNJXwPWebdVw==
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr4705039c88.16.1797259763980;
        Mon, 14 Dec 2026 06:49:23 -0800 (PST)
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr4705017c88.16.1797259763402;
        Mon, 14 Dec 2026 06:49:23 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:22 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261104-db9e3c75b3-wifi-ath11k-1@mail.sdu.edu.cn>
References: <20261104-db9e3c75b3-wifi-ath11k-1@mail.sdu.edu.cn>
Subject: Re: [PATCH] wifi: ath11k: Fix potential SRNG configuration leak on
 init failure
Message-Id: <179725976255.517218.11273114095150815827.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:22 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX5JQ/VTixbMUu
 imzYZidAvHfQo25+8WNneg37n+6QnqsWeYY/gJpy1wmDTsGBp7t2mbaxefy0KXypO9KvUNTx5N8
 15hOz9HWYeDxHXJsH1DHL5mOOhdziR6fEq+nsleqKB5RQVKiDMXpPrevfqObfgBILd2P+t5ih3E
 gA+JhweNACGyb7gN/rmEBKcmTFypnZUKcNyXI/AnqL0+wuxrRf0j5ZaXhicJ429/FsMIVBGaPXg
 OAYNTwnpyBBrME6xQvaraHYN2s+poZ0kRWNzMLWozO1SdYeeCcxaQ2cwaTmslYtR2/v3Gd3T2EH
 1Zy/2TFRj6+K/udAMIlz6QPg3vJgzDolUm+PX0GmZgDl25yZPIEk9nJXMrLbDYoo5vCALQG3H7R
 VcOxZtFGOj0Wztpl3LBtxBmQPLwBhH7uIhbA2EVwoyHbWWbUjhc+JDZ6e+IlVs3C8b64yocbn9j
 HGruh5U1WmhQfo2G/Eg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2001f5 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=1y-X7YYiyRxnpW_vcDcA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: Hbzdnvra2glP67o67LEeXCg8XnRpncEn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXx7rjbSm3KHLx
 ZJd0EsXkXjkWn7/9yD0sM1TV26lo5R7xGOeGo5RLFaQ3TtXDJXLFD5PsX/zdBPiS3tfhRmjPZkq
 d9mzFLT3R7FsADqXbCv8ctdqcyLnb00=
X-Proofpoint-GUID: Hbzdnvra2glP67o67LEeXCg8XnRpncEn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058


On Wed, 04 Nov 2026 10:33:42 +0800, Guangshuo Li wrote:
> If either DMA pointer-buffer allocation fails after the SRNG
> configuration is copied, HAL initialization returns without freeing
> the copy. Its callers skip HAL deinitialization on this error.
> 
> Free the configuration on both allocation failure paths and clear
> its pointer before returning.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath11k: Fix potential SRNG configuration leak on init failure
      commit: 924f3233c5a57a9a951b160f8d98b8cca565de30

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

