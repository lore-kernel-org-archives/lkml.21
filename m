Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733256;
	b=Xp5ofKSWab75uiScO/1I9kqJ3T+7xTUnam22Bf9DACt0APhKb96waaQIBLgdDvQbQOBV
	 YJngIfPWxK7+XrgJhp3r6XvBGXqYJc9Ni/0fQTCufI78frz/3L/H0mWDLxt7EIIT5Evrr
	 6qz4/3D3N9xlm4ytpQyCbvBx9Oi3fjCRGZaYwef2AB+j+jn0XH/fGcDRP5K50P3Hps5WQ
	 SBWt187wlpI96aAzJvF3h0OlGNE4t0nyXf1f28H+MOTkvuxWDhzBeW2h32P79KCFYSiBz
	 pXiwRUPGQZpiC+vWyr8RbBTS5SltY9LfywDuY4z910LzjqC3fK4nWpu/v9HPOxOQNCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
	b=TBnd/ELTn01PR0SccQS47eeomkbFC4u3McIH53kbcnwlInofDIObbeTAl9rUbXYQ6VOs
	 NS7OtF5f652VIcr+rtiJZs9lOV0wwR1tFc0erP8MCkCy/WPkod2pbobKRXhjmDtM48FVc
	 KHNFc07kV7ozJtXDnzFd99PpqB8SGnLtkISLn5xkjjcZmc7Ql/6x0LUQZvzSyZjVaP/Ym
	 hLzz1LrAXsMPQo40C99VjitUlLBVScmBPkCLEDcZFJQ5ianv7S3rDasaI0QIfSm4r1QQq
	 sqhm4bGrcgdA2Xz9yCsDSniFmasxcviIVy4qjAJfuLOV6/VfrM/gYGoIMJ7cWCt3i7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZXHToMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTk8RHtL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28B4606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F28B4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZXHToMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTk8RHtL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQB60784862
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 12:34:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=; b=NZ
	XHToMFpb2SixlnLdhvQIsXeQ/tjJj9VklcOpKnI6yyXWxgzSCPKzWIVXxWXHxR/O
	SYLtpYEpXPDVlEEYsaWTuCS3upYx0NGZ/UPaeEsjHv8u9X0R2BHWhyioQu29JppV
	uxydGzoM8GyQebaRyikQ5jMcqu35/hv0FTd7f0YDmbk4qmGL50BNqSxe6+Mh/WNz
	eOOMT8cx05g9AJ8oqvLu5dM38bw9gF15caaW13W1/Q3QR2WDaKYvdLZNzLOZjM6x
	B3yUX6KVTY7mJJReYeDiTKltXa8oEpMkEr8ptHQ+1Bik2qAJSzCnvH36zV/kQ3Za
	KIurrRvmy+S5gv+bc7zA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yguya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:34:09 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so14572284c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796733248; x=1797338048; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
        b=cTk8RHtL1GSVZxDp45QFAYVWkZJ5J0ia9W8MsevBP/k7cMdTiZyf41Lc2fml6/wKmg
         zp0H42v89w7BfLU0HO9Dw9rL2F/9IyXtRllAAADfS95Kn0DM6JmIv2tcyRit4Gy4kEAJ
         PFO3fLpY/KohqsZBXN83DkCfARsP/ozTnXhtvMffcMaf0UuhuYNF2zGGp1vSSg84RPqL
         xBOuqKDqS0WJjXIs39Yt9Q9MWDGROTmte30VTf0GNMPW37SjP7CVye3ARUzXq4ZnNvG1
         SWabWPjR5zbMcwz6CcdrF0h3p/x8jKHhRwsaacEm6umjtpf6ja+uX72bhP4RXNrh38s+
         9CXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733248; x=1797338048;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
        b=SKU8ppY9KcO7riOnNTq1fQ02vshk3XnjrlPZc8LSy99GP3YHDm+0JyiySmdN9z1kU6
         ZixysC7jebY+9E5yMEQ4puJlV/ftcFcspKsCvk/IobETq4VB05/bQ0sIAcz1y4NknaR5
         6Ydnxtm1Nuwcs9WkHGr/CaQ/GNt+LPkBLCePWg88KyIWZeWvHk9mUeNeZANmjBjir8aL
         6AD24Ko2GNAxXOJatHGN+7R4zzHXteusDyFiLV8BDc0MZ5hO28MblGGDnJm4HPRNIqOi
         2Eom1jtoim7P9Mx11ccBCr1zxT0gZH3GafNTV2rirDNTbitn5C1nev3qEBt1zdXCNhi6
         PswA==
X-Forwarded-Encrypted: i=1; AL+hErEodLt7f0zLUAajc5X7fGw0iwoxfgpeseoP5OlGNM1MDbl9jaVSHzNxhpDbVPUhJvFUovdja0NXa3d8K9M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nG4BX+7znK22rJTDZMwbirkQZOjKu1bJREGos9p9jnw01jTlg
	1r6dAJhtpCf5BWJKBbjS8BMe5mzkjKVdrdSeiH8G43OlTFMSV7QoOmIOZ5T7TwJTiRff1KE6e6l
	zE/dZcXNyhqZzpN8xl85P9+ig45y1lYyroHDbvVFa/c8VLnuCzq0bsqyh2jE/r5nvh6g=
X-Gm-Gg: AZFdTZfta/smJ5eb3TAOimu6b97jupJqaUoNW/d8OHNSx9NWKaNn8WwfXnWNuuYnKye
	KkpFXb6Kn1ONy+IE5LoJMaX4LRKL8jMrakxQ+8SMxcAm4+sfJDxxvXNuOcc5DTMt1knOHg8ux6U
	7PPBbt4EiYHmVmLMOfICIQJB5TFhroUn0L17UrCpJGEaoQsI9yMBr4cQdbcsJ2ga65fJl7kl57z
	kKi75YfF+4oGmSu+0neDoXMJs8aYtl3JUMLCUbSNU1WBzsm28FpqW2V2ohnP2TpCN3hsRsjjMNC
	3zNIwSWTrL/Fs0YNflhSjI+6wlD7U2Cy34ZPBWb8nlQrJtLsuxiyXSeWntwpR1igDNhRjbD+jJa
	whSUI7I1oEITuaVDA+XXSVuUvSTEbkmfGRzphZMbC7HN978vHf4JAFYf/Jrz6vkOdIpKcr4i3pO
	624mcRoe6FDy4FMQ==
X-Received: by 2002:a05:701a:845e:10b0:154:e9d2:d741 with SMTP id a92af1059eb24-1b5d70ccb32mr15377573c88.8.1796733248514;
        Tue, 08 Dec 2026 04:34:08 -0800 (PST)
X-Received: by 2002:a05:701a:845e:10b0:154:e9d2:d741 with SMTP id a92af1059eb24-1b5d70ccb32mr15377544c88.8.1796733247892;
        Tue, 08 Dec 2026 04:34:07 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm39737844c88.11.2026.12.08.04.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:34:07 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] bus: mhi: host: Do not abort system suspend when the
 MHI device is busy
In-Reply-To: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:03:32 +0530
Message-ID: <179673321262.3664265.778272182013958146@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfXwU9ZdY9C5vEm
 Q3ShBsybWsHVkdyZOvRBLCrdulgXRSrhnF35j1GUa3wfJSGt2MJKFtciTd9nsRcYYqYKoI8uSaG
 t83pqN4Mxf5ouFkPnJ+4zPtL+yEoGAznnvjaQ7KGedOaZTD7BqOanQ0FIetXYSCxfZPwOpImlLg
 i1AWpyMXaArdZnXC7NmQfXUCfgRiKS5oH2qHQqsG10l6lnB4xSSiDwPKaHgS7bm8ocRdF2WjKAz
 YQ/NKyBJBx4vmMwC2B28x9HxjWPugplrUwSa+ni5SmLORAluOVwsMXrudQ886tYZL0fj0FP/L2m
 dhRuvGvftyBlPDXQ98sM3w6m0xzhimndM2XrO67ON/nFOTPaMLi7lvVs9vgwQccWbLJAcs27/IH
 A5xrSt8Iod5uXs+A0M5xWOMtcB0PXvk+TxVzN3B0HNRiaih11cxCFLfMQdYubk5uavkjSoZKTJE
 DvRUpEhaiQ9ZXEr4Vsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX7JQYtUPh13Hh
 ZUJ2CX31af/5Ud4CpjjCjmBeuuujmTzk6pKRyiTjx52H/KLuY1bhfxTYQSICdD5brG09eVWnMJs
 tpYRGgLDrT2tH2tXU+hvx9IZUZ3DNgQ=
X-Proofpoint-GUID: xD8PTLEVywonyHGQOiBLpxBIHD93L0oB
X-Proofpoint-ORIG-GUID: xD8PTLEVywonyHGQOiBLpxBIHD93L0oB
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17f941 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=RVTm2-ItYQUtVzha:21 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=clapZQLdMtV72h6GJrYA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080042
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi,

I tested this series on the Glymur CRD device.

Tested-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com> # Glymur CRD
