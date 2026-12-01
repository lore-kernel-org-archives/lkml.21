Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129051;
	b=dCGM8gJ1g4ROvZH2yHXPQfSzMe0qp8FQfvPJmM+++YMMEV6SBnNPqUgqHGihDaIpIFRr
	 6p0qQQall9GXHAKVbTe017eVw+hao3L1Z+OWd1+sWJw+2nMDHwwHp+W5PVY4Qylk3AujO
	 ydu0JIiwYkqCK3wXA2b14HpniGl5A/ZgH6ByAc54+Vv+J4S/sy9B4fL2A8CK6opsucnqU
	 v2Q7TsHO8yr+HrulaM27jc7l0rDKcIcuWMQCWtosiLdT4Uqc+IVogGaXzU4jBNwj9Y9nJ
	 0ECtcUE/UxOcQdNPM+VlFXxu0e8EMCBH6qzsdbqm4GKytrRnZLq+5ypDgOfuVNHxgkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
	b=3YJoWsmIll6rnbtTJC3dNfi9sO2yyHwQZpkw5qETCHkWvIVUw+IOMXwoi3v79igWigB9
	 dp+uMZEphkMFpRg/3EmDLsVTrIpoD4wPaLnpttiUdymS0M9TPwPx0JunLDSDQMLbrCpG2
	 y7k/FDZtHkHN+N6kkFX/tg9DGYSniyRX8585RrAoKei3kC7SRXwnZvFJySUJYGW5Tn3o0
	 Hg/30NvbvlIUpQIWaP2sjsD1cH+TL7Z0hCqxt6/lR7YXpDrbXH+FXkcSrOoJfI3crGYE2
	 IMP4fz7l3nzd9euso/XYmj8vR0qc6288Rtryq0DO6jNf3WoeoUBDzm1LRESF11EKlUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1yRDC3x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYbXRcaF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCBE606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCBE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1yRDC3x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYbXRcaF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQPIZ1483872
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:44:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=; b=e1yRDC3xupgUAdIu
	hhrX/suJRPwlS5o8viTqnRaVPSbtvsqDf0Z4LdUJj/B2VsUvoZVUBVgSLTP/cjM5
	VBQ+VkIhYUtKG9gT7XIIspRTXulXuLG7gRdt9ek1WPEw6+pefFi0lUi3iiOdlxxB
	h57Jpohobwf57LDHloizk+P9xRGawioM1J1gflzQfG40PzBAM+fQSzD5okKrdoPK
	vB9366nbPnO4W7DWp3cITi3UB9jPp6P2b6LanxVQWubDAu+jo/0S6foYqJBKe4wf
	AvErFFe6C/C0fwR49NLhroZQvOnr51rlvfbgkYC57HlTskgoZDweyvGfTOZ9Fhb+
	U3N93A==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4sv77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:44:10 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99c3ff9015aso198605241.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129049; x=1796733849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=KYbXRcaFXEp8UkZEqMKDa08czO0b0qNY98MN8ZGQJVeXGgmYFGbcWExi7UUqS6EZHm
         rTWU6nar5qjPLGRbgD21GPEEaLMYIeYwdo8MtBR4EJ6boRvyx0bjSE991eDusZg04v0f
         olob/1Gx+HnHF0wLhbxjNsi+/R5aP152kxdSn50C9iz/iDYmlZ76i3W2djqltMJdVMDK
         j5liEHs3wrAGv1XJOgIJlrSoALFFVJBWSHxVqq/suD+DplZpSXLJPBJEOF6nuXxMxs+a
         aZUdHomvhxQwGqf9KbvFPLllVw4MULFUnXQD+gV+uh16tjLx/l5FREvFzloMahMPZitT
         zjSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129049; x=1796733849;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=jTMJKm+nOfKHVi63Ekq4ErtIIfOViL5r5Z5172tWjd71gT6Wie8JSoa4bYllM2BVAr
         LjNQeWRKQTqkXwn1fFV4uklNjjNq8TLHB8SghxdjnwI1Fq5doycZBJ9V52vSOggbstAZ
         RPs2LZ1dy/4HT59F5srJAYBJMSjkFOHeYILZCN4jSjRqQm3lnbiYbWuIA1PO6ZTKlyns
         z4WPt1Fkv9FIa/T4BLqO/tFgkG5QYIP3ZVzdajpKS2zFP4y6TSSOYBvXB9oLmx5qfN0h
         B7rKeWPjVFuwMXaS4OacFVM8giWED+icXixtfHvEBPUjKdzvomZop4QSb0qNS3v2LfK4
         walA==
X-Forwarded-Encrypted: i=1; AL+hErFf3O7bVXQ0ihEwac44pm9PhvWbALV1liWtaXljvGSBhrKBuB63DnqCNtlWuR64BbU/tJtA4Gc1mxAdfQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sG3Gu0QO3da+D39LjqDPQat+81MWftNEbl2teBgbyZnKoUsNp
	YNUzZY9jqwkPEYil3//ImftHDpC1KIiWfau7G70LpcNu1gwIYIb4KexkwrvKOnW7dKrRvTl7asq
	HWwWByZReFsS24++XbG+QDwyJQOwc3gGZdainoGSQMTVinvWVocBjcyk3X3F1DCKyTNo=
X-Gm-Gg: AZFdTZcFsrHYD2qU8jReZkkHBEHU19JzlK85ZF3XT48bhf16k4sF6fDJkeKS0oB/YsZ
	sDGnAwUKQHH5Mw7usP6di1YJIcBB+p59bPmu2pXgrctCMxLK7YpTP4Lz7F/AghE0ZMekOobknzT
	Uowumuba/NGX0eNVLfdPD6OzDjsbGOJU1iyfslipqvaq+6AIMQkclbIsKzTfSWw1ts2YEaihD4J
	GNqbUIPOmfXYfnXSq52cgcX1e7SkJR8GKWuogIil4KLLKaw12LSlZCxhu812kVddV3/R8Q+/oy6
	HeiD+rW+9Cu//Qjtw6SKBlz3LcAnVMMuaUoY4koImJXY+Z5iFDsAaSThE+Hj39ZqK1LkGmk2b42
	UCX1ntytvpRRYmM+g6UaVCtaIwIFqD2J9fJ6/8eSflhLNvCXM8HRzS/OVDf1h75h96acaYA==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505670e0c.1.1796129049571;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505656e0c.1.1796129049190;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1242375766b.58.2026.12.01.04.44.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:44:08 -0800 (PST)
Message-ID: <3ab7abcd-c8c0-4284-91ac-73983d938a82@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:44:05 +0100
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
Subject: Re: [PATCH 4/7] leds: qcom-lpg: Add PM7550 PWM compatible
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7ZrwOkucUm8C
 gb8G69VkqH2RWEK+fy3A1vV81JM3OWdElTGaLprwpqSd+p5ZBslZ9rqooTT392dTHcYJteB3hPl
 V8tvsAm8mDIzE/4iS6mfXpTDvQ51thSw+A3KDtM1H+4L2WuUB4Pr2WjKvRwCWZkWy6YNDpEa3gS
 2rtVcOvRkvFI7T3H5Kn1nt2SVbIUSe7D5xZKEnLFPQvb77mvAzynlF9JISYLfyMpbKijP+Tlcjg
 RCbHYJG+Xunw+hp3edJrDYGLv63Mg/hKkjxqP2ahf7StVsWkVqUtzBYUpgEIgx8BRmudO8nijTe
 9SCLDCMuAhZg7ySEjCqztIOA5QsUHiL6sTY66PZHXgoCY1NHQTL0DXHH0i/o2/3RBOcXkyHPvtD
 AqtvhMmvfzUslUdYIEylqtBmNfRa9sCaUGm41Xf2D0VRdcckmy8UBGkmApx1oirHa5exWRsNWbv
 ak3X4iEVyYDefPH4T7g==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ec11a cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=cXa7m5GcArKUln-XBakA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX51Uep0eU+9Xh
 eBBzJlwai50S7K0XsHsmaUwulC2Gpx7epjPGjMxVaL01VbfOwLYh71CluR/s38A4a1uhO6ObAFs
 zarz9UVeATRLYPer17jCwxasGkpQrwo=
X-Proofpoint-GUID: IPo4CdJLyvwfF6rGb5D8DC4wPwNqaKEP
X-Proofpoint-ORIG-GUID: IPo4CdJLyvwfF6rGb5D8DC4wPwNqaKEP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> PM7550 provides an LPG block compatible with the PM8350C PWM programming
> model.
> 
> Add the PM7550 PWM compatible to the LPG OF match table and reuse the
> existing PM8350C PWM data.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---
>  drivers/leds/rgb/leds-qcom-lpg.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
> index 98e39e03b9a1..6c9cbc75bbfb 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c
> @@ -1827,6 +1827,7 @@ static const struct of_device_id lpg_of_table[] = {
>  	{ .compatible = "qcom,pm660l-lpg", .data = &pm660l_lpg_data },
>  	{ .compatible = "qcom,pm8150b-lpg", .data = &pm8150b_lpg_data },
>  	{ .compatible = "qcom,pm8150l-lpg", .data = &pm8150l_lpg_data },
> +	{ .compatible = "qcom,pm7550-pwm", .data = &pm8350c_pwm_data },

This is out of sorting order. Are the PM7550 and PM8350C blocks
1:1 identical? In that case, you could use a fallback compatible

Konrad

>  	{ .compatible = "qcom,pm8350c-pwm", .data = &pm8350c_pwm_data },
>  	{ .compatible = "qcom,pm8916-pwm", .data = &pm8916_pwm_data },
>  	{ .compatible = "qcom,pm8941-lpg", .data = &pm8941_lpg_data },
> 
