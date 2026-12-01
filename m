Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130154;
	b=vWRyJp7Rky9GuOnHs4JsJ+caSDmHsSHSfedVNLkPQ8IcnIulIIOjWvCwnjRTjNFsxXEC
	 e8Aq8uCuQU29XUqVkzRKI5VoIvtOKGXuPjf5rvFrHWE9nKvRhzDEzZIVE3dm86nNAr8u3
	 7kLUyc5ct2rfM06MybcUUale6ASDppYRFM0Puv30bkzBpSuCJMrCKm3lMxfCEx+oCDAjk
	 +EAQ+vz8Xv5t97WKZUA1MwLxK9NhOirt/AsOkrL3pzJlTRZ7asw0nRAcHr8iiEo7jjj/B
	 CHiR6KGAmpJ9gJQSKVy0HCUzdtSK0+b406H0rcOQqc2BNWVbfxeRW2b2uPqZ2dF5MbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=;
	b=cdM7lguigpevui2rHX+ElE4o8cKf66QCN78FUeSpve/k/IJnoWugmKk+qArenO7rgHp+
	 K+6KF6hbO30UTyWO/Ox8daNWKjCN8iUeXUNjzlQJZtjSYHYZmDIIuf1VsUu/KTcrs2Vxq
	 WlgNce0XFHEL9zsXUImu+5VkON9v2nxP9KgcisaE2aUyW2M7bEA/b5yZB74kBzdEDDmbc
	 CYyaVRG4ddCcNh10KOdWbRTZcqz6LJaIJrD2twHCvLekupEbvN3Fb16LgD6uErvy9KUGm
	 q4eX/XbBgX3BaAx+6I4qJjEEGpH8bNigo04eltDkJNInV326ptYV5rlbm1g56hTgmnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bnSWO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y9cJVPmD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8AB606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bnSWO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y9cJVPmD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1iq61722819
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:02:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=; b=Wv2bnSWOe0BIqBcY
	j3wR/cvKxiTrPVs+yRCHy/zHrpoBPhbubZN/Zvx5rRLtJPjCtjNPVOJIYcfONZvD
	EDVn3af+/jHCiSiqOg+VzziQHGrTa5lsNdr802O3Ln/YeZPEi5+DHq8UC3HSWywz
	QR6HPBkIO5aFgIkkMD5osSSSl+CWANBoam+DL1W3+r6lkKhBfXXeKhi0BF2kh4Py
	uxCpxPn8j8vOmgEPEV1ss8rTOqnhu7Hur7BXHshANv6Z3FBPr6xlH2u9lc1aw+lk
	c54eqOL2ngd5+JCNlX9JMs9pJaSdDb9Q1U2ZlNZ7iGwcmwsVPqZiWfw6kRVeq3gM
	V/LZeg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkde2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:02:33 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so680853e0c.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796130152; x=1796734952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=;
        b=Y9cJVPmDcdySJoecEb6bZ1nQhOiPG7qGyFDLt0fJWp6SkIdjnyjus0oXJVNc6SME2f
         43kd28fG7/X8g9cDMNfTeadWCESI6eViDGuqQAMVOTOrymIPZK/ooEmgTUee1AEMKBNf
         EJbXOCMRCUO/sfBoIg+KDz8uyKubwbusFa+yNfyqCg02vqHxFsQeVixvunemfaAuR9S/
         wJ0VHFTkios7/XZLcJgqdAFybBDFt9Hb030VG6tmyX5TJaRnX6fBm1HZIY1RaXXbTzVm
         8XsAJoqk2xcPKh+TXaFGfQyiilE0S1AzCLKUqLa3/udVzwbFwQr2UzMIlcYS1PeqV7+Q
         ADug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130152; x=1796734952;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhRQnB0lUHIYVwlDfRTPrJwHeeMpK2s5cS7Qw/He5/A=;
        b=nu/6Xx7c62k4PK5IOBTQDojHYJ0syID/10EVnANR6yVifGW5uBaBRYaE/U6zU8UOQQ
         nuN3oG7UygG74i5e/Ly87VgyYUpK5pxQUhxco5zJwfDbK/KQa87D5r7HUqQpEFQEsimx
         12AtsyBlvoUUPHSuhkXj43wY7nwIycrdhbr4pmrsiH1BhYsvOwPZdG0PTCdYBajNhfB9
         UBm/XRogObDX7m2OxxXAL+icUOMPjmfAoz8J0XB4kH26Q8kl3z9DMWwl572zqp7HgCoP
         xU4rdIjF65sQLkzaU1NCRdBG93XgEA83gzMnssCxH/wENRbdLUaAoTzI8egiEpkuaV/A
         kaOA==
X-Forwarded-Encrypted: i=1; AL+hErEmZ74KJKvgiasUpufznIc7H9VJTWTUxK1qvik+ZeIo2T35JN1I8/ZFRFP7SesmU2MbQoN6Wzo5GU8BNPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1hjugrN/00PCTa3CcXCJmV2J1/Jn/EH4xQup/hBvZxXzM6oEj
	Y/KlsVd10M6l18jdqrNmYBLqFf82h2ME4YFGgqj2A/r2gnxWNKoT+8buzkC+VNA8xFGS4AhJWhm
	x/Pjmi381ic5cobCvhBsIVQkTJHMOp1mc0rjMYNMx2oRqMdI+YqFOhBwA50l3pAF2LsU=
X-Gm-Gg: AZFdTZfKmXfzCTNbfuVT91VrXKQLurGeONUyH7cs8Uttv/SEMsa7BNwQG7O1pjb3ivT
	gDKnnXlHOoMt+uJqxyHGBpF7qDzzoGLut5CPA2eOxUlF5OnThuXwcKPcnenJCxxLo9PeID4qrIU
	RV/+Y/sVKvBy36B6JElPA54NHgMuLeJJX3AWCiodL3Y2RHUdeozzfb+ePsKmzAVcg1kWVwbERbJ
	XDVktn42EPro0FAGfUhqw1dhvMFDbIQkzw6gKNp3TH4oQcG74NSqVvT867opW5eOyl2WpWJQODp
	ji6lPzHZK6wu9bMYTtAoA+d6XIAlT+IJ/4a9kXN6dx1itg6dZbr3nRu34qS+/WLCWKeopjj1uKj
	iaY+pPV0xtl0NuS1+mrUfbje9KUe7BJmU2m8DjhkKt3AIFMREAlAkFwuHPpiAA/rwfO2lOw==
X-Received: by 2002:a05:6122:264d:b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5ee8af4a6c4mr25032054e0c.5.1796130151314;
        Tue, 01 Dec 2026 05:02:31 -0800 (PST)
X-Received: by 2002:a05:6122:264d:b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5ee8af4a6c4mr25031965e0c.5.1796130150660;
        Tue, 01 Dec 2026 05:02:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1240263166b.10.2026.12.01.05.02.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:02:29 -0800 (PST)
Message-ID: <b03f2c03-821e-428c-9ea7-8556c62dc9e5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:02:27 +0100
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
Subject: Re: [PATCH 1/3] dt-bindings: pci: qcom,pcie-sm8550: document
 vdda-supply
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, mani@kernel.org,
        lpieralisi@kernel.org, kwilczynski@kernel.org
Cc: robh@kernel.org, bhelgaas@google.com, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201120357.2465896-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201120357.2465896-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec569 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=-Sp7MDgEXv1GCGuKFJoA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXw9FBgqDAfnSP
 8YpiKDhGeIRDvGotZ0PboP66L/S5pL9110IFbyqmH/ajC8pHKW9Ts454EvKjRhIW2jiLiPgBWmw
 6QPWoQZ+JjYlE4Jc5GkVVZxZHVHswzI=
X-Proofpoint-GUID: Gy4xRqY_DfTtQO4KeN-BifkTtLXMbW2D
X-Proofpoint-ORIG-GUID: Gy4xRqY_DfTtQO4KeN-BifkTtLXMbW2D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX2I3MvkulXGh4
 ATW8khspsJmL6ZEt3sK4IICA+KrAGhzzwmoqacXZG2U1uIl5X+ZmDqNrcITh2SGvrkpiAty1A0h
 ZTJG27ykJpT19a/k3QkfzsGuuWc+mlNbhS4yNE98PyfH1cIFVxN2Hme+FmkMuf83+kgRdqAoEZi
 VjgfECN3j25CSRHktmA40+5HF3qKBTQCgedIHolr0kwACpOHP6P7zeEMeG2ih6vcEJvSFPgx7KO
 UYsAfaxIaSWMFdiIZVp3rBzxP6koFM8UjpDMmAQOG+9qV1a87KXcftL3E/6vZxA0mPZaE30jyE6
 SoMTtVBpeADBD79nzqhbFhgw3ghUmvzmukQo1AgX90+yRGjnCjBfGS9ZXY33F0Xnnm2rvvs81ND
 xxF+SNxie5CiZ1qQPn+v0Z3Je6FRSroFRDrZ04wWF9B52ST7e4FaT1YBzT+Ze4IKCeLoyLF9f3W
 sVcGzrBjoBDZwJY1xJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010051

On 12/1/26 1:03 PM, Qianhui Xu wrote:
> The PCIe driver (drivers/pci/controller/dwc/pcie-qcom.c) requests the
> "vdda" regulator for every platform it probes, and the older Qualcomm
> PCIe bindings (qcom,pcie-apq8064.yaml, qcom,pcie-msm8996.yaml) already
> document vdda-supply.  The SM8550 binding never gained the property, so
> a DT node that legitimately wires vdda-supply fails dtbs_check with
> "Unevaluated properties are not allowed ('vdda-supply' was unexpected)".
> 
> Document the property so the binding matches what the driver consumes.
> No DT or driver change; purely a binding-completeness fix.
> 
> Found while auditing a board that enables qcom,pcie-sm8750 (which
> inherits this binding).
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
> 
> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
> index fb706b139..3e40f1cf9 100644
> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sm8550.yaml
> @@ -62,6 +62,9 @@ properties:
>      minItems: 8
>      maxItems: 9
>  
> +  vdda-supply:
> +    description: Core analog power supply

Sorry, this is slop. If you want this to be ultra-correct, you can
restrict the requested regulator lists per platform in the driver,
but that brings no practical benefit

Konrad
