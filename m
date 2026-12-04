Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398678;
	b=lY6cplKZZ4WY3EqJcdDTE7R9nn2f3skgM2gsxtPJzfXMRyfDRgSDUyrlrIxsnx0rU+sk
	 omFZt6Zfib87fOWVXRE2b84jarMxaKayDvZKVKHE3X+Uri4ODhTdov9E7Ed56EPo/FYC2
	 HgCOd0JCu9gF2/wmOMBZ/yjn/u4UhXkG7dfSJ9pNo5KRrWby1TnK+hySXwTzLdfLrNW9k
	 nQEvRgWcLDHGD6g/EjfXU9NJcgOCsteO/Q4oenO57BltXaWx1BrEFSrCO8nE6Oo18XB34
	 6T43DGloS90Ej045hpmFg5JOxmEv/qTygH+llUjs6YhFQncE3H7R6iEPATwnx88dYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=;
	b=JsvZ0SJAyydXF6uDXlqfSKbqBIg2x6hjJZ4KtLd4KEd2nT8NhnqVbbWgHPPPKZRRflH2
	 n9Du8WMNtRipn1BFYX4GaxGcETGhtqSJyHdWQq/Wb8W9DlXiPFuhAofNxF+vp4dZeXrDi
	 x20H44cN4szx1P4zIyzxbyc/X8bblorSj/dxZ7afjJsah4yVVvyoNF9zF0I1OScXD/JPX
	 UjevAoz9xzl1MbQICTd1suCRAgJzcijjkx+9CPrF0V3NBTy23vFMgnbGUasYXgWQ5lyFw
	 dUQikX6xTD/yL6ZzL4E+jpfggc2EPrEZsFXLZchJLVl4/gPezk02fY/OXyWkQLMNCrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvmgvlhD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1TammJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AE6606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1AE6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvmgvlhD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1TammJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ERkMa3962128
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 15:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=; b=ZvmgvlhDjfLwrtGt
	0QRHhoZ2hJGWiHAWnpN1jKfJ/EeN1i9f28nWIcLSDpaDkjdAyMhZJmsI7iGC2iPd
	yaY4XGCwjWIcTOk8n8sk6F2XGj3OMkDWPoWHCnhX7tOxmT/NDLKA79cjurHZqar7
	e1TNEeQ4yeeADcRuAqPOg2mRBOnHYCre2kxpZFG7ecBm5+nctF14YLrT3qxikVTt
	vMfA7HygRmNLMkyEIY/RkyJ02WnbLQ0QGxU/em9LN1B/LQ39EmRhzTbFsMrkicBo
	z/iTUgcYUIsKmvnqpr6B0nk2k560+EwA/YAInZVUvfGWXVjMjyyPMcHJX4J1Xyna
	fcm/LQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s1wn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:37:56 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so9430955ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796398676; x=1797003476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=;
        b=Lk1TammJ3P/SvVxsXLwZ6VmLm3QKAm0T4CUeYrYnDV9SpE2Uf6JBdZNDb1WTWKM+iQ
         APpaEzQGES+X6tJK/t0a8kFonkeOXHH7icWJ/0T6hQ01NVW6DpTCRVtjsuyTiDzavFj+
         lhC/aUaXlp1cpIk4YkChzkW+RCKyPXI9zSYTJ7Vl5KuDUsVhyPv8f9uCDVDRwIqTdhcO
         OvoRp4vvSst3dRtmjU85KjusgF/kjIkMGyWKf2lYgELAzrVLGqb+0RNIf83If3UakBL+
         43l4hFOiOJYwf3mAuLKDYyli6yEU/IMSoBHtdW8A4dOxDWT8ayE/515CgVgMZCbkgJP9
         ktbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398676; x=1797003476;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=;
        b=zco5zIDtPuhn+Ua+qqskJX/g81jUr2oerO/TgMOc2r+2E5sICOsM9/UaV24oFie5oy
         +VMaCtjwAg5GGBhLnY2yFL9KvPinievUadz0AJ/IeXcRzCaXRMsirDJ4lkSZmD9sKj+V
         qpqu0qCO7ZCww53BaKzdHWRJ04qHCYn/12W8kWQoENOs/QPfqVvf82Q2l6NYH6ZXLsgr
         xRV+BPYjoDyeYM23Y+n0SK6jEjwhI6jbnFDRH2Ir/U/G5znFFsstmVR1zsjb/hqSzrZW
         oG/k1SIr8wk8pcyS0v0NZz2djA4TcT9RIPo70GmI8Hh98ydqMTEitXUyiMayylz1c2fW
         E0Lg==
X-Forwarded-Encrypted: i=1; AL+hErEuD563+n4QhwssJl0IqERop+m7SHuQh8udnRgSJrfwYeyHWYogbML+TJIAi2qzhfL15SGjGGHTLc7NnEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc6lz0pTXsHBf9Ek2s28YbfMi92dBuSP2l5gCsfmz2uJiUQ94y
	QBWvUJephnrguifD0E76Cwr69KSj+3McE1lXonDvQLBUPffOh/+DzOdaCeqKIJO37meRNJkCIOg
	kzz73ZcOgKov78Pdjba0IlYIfKxcDDqP8BYD9mJJ4JtG/hqO4lxaIO6qfoQIY78CgcAQ=
X-Gm-Gg: AZFdTZeYDu7EGUOIE5LOfvy7RuzhQdZZ+X5hHE8C7b3Eit5gbDh1MbO3hYV9U0WWRMF
	/vFh0bOSIfbNIyQJvZGpWhb1tMCinsJL4uOFDJeB84JQ39/n5dD1yb8wHD1+AxTZfqKgLgKGwg4
	kl8511WIeV/iQJD8E7xB56zMuZt3/fCsuhEDC3aDfduQFzv5EqRNwh5fngInQmFeYRLZ2oenF5a
	DPpSJEf/ZxpWdhjog6aFIPHHv4wyjRfcqu0d0glvR1vKtNcR+SVpMxrR50N2MLzCfYD+XQxxG/Q
	LfxsSQTWUQbIzKWZXcbXFHQ25pUo8ox4pZUnh+q6rUVm12hxVVrpwZjLqxHpYAvYheWYJW5dl8T
	GXbVByfTbL+AT2+TJLx/DvZF2bRCNEIZ/ivrje5B9KaBj+fxnwEFMRms8P5U0tZuRk2QGLTL0ZQ
	DWEA==
X-Received: by 2002:a17:903:2305:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f1ba139e0amr23034855ad.15.1796398675664;
        Fri, 04 Dec 2026 07:37:55 -0800 (PST)
X-Received: by 2002:a17:903:2305:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f1ba139e0amr23034625ad.15.1796398675142;
        Fri, 04 Dec 2026 07:37:55 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79405d5sm14549005ad.47.2026.12.04.07.37.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:37:54 -0800 (PST)
Message-ID: <717ef00c-e572-4d35-8139-d3688c69d323@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 21:07:50 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: shikra: Raise CPU critical trips
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261025-shikra_crit_trip-v2-1-79e429cb9350@oss.qualcomm.com>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <20261025-shikra_crit_trip-v2-1-79e429cb9350@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX6uXDCsnHjECU
 qsSW1XBKoyoY8fh2ypVt3jttKlbjrlPeq1TViatsbp+lJGAJaHPL0onXEPP1GJDag5E8zBmASzh
 LZLd7rFyizD/KcGGw4JCMShXBqcDzgcdyFN1HZ2XmoZ1qAZukn11vOGVLJ5rvuh0R6OaJndyrQc
 07iHIvjdwzzO+82eEyDvFb+Hr3onvTqsqLNOyoY4pv4VK/9vFSxNExPYM4NwcIjSTwf1nWbWTbP
 27VYfeFjpNs95tADFc26Ph7Us37UUMG0LI9yVZmNF0P+Jm3lEmQjzrLuc9ZdovP/9h2+XjCzeeP
 VQnVYYXev09EQ3uig0KKzzZfwyL2C2BwvkFz4tMK+/GxIVLM3e57fwKbP4/k+t80CR/64F6cuLm
 rBo7EgPknUcUsiXFA4fht6Hq7/6FkoqpmyqE2t2y1dHvLWfWc7g+eKfmPCuJ0IeFCyzrZ2W7qBl
 IJfCL5ojIr9tclynXwg==
X-Proofpoint-ORIG-GUID: 6lJovikeUlQLE6hcpUpD-5ZhNwgLIaAP
X-Proofpoint-GUID: 6lJovikeUlQLE6hcpUpD-5ZhNwgLIaAP
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12de54 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kiRkFaquz2CRADrz978A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX7KuqVHxYbq1c
 5Q8IivNrf6v6ye2rRyZbkcgV1PyKE86EpOtGORJz48/T7ZtNT2pxykric/xFXGmUIVt4MpnFebX
 tDGgg5jL9uUTarv2DRIbAVLqVRa13Vk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040062


On 10/25/2026 1:33 PM, Gaurav Kohli wrote:
> Shikra firmware starts CPU thermal mitigation at 115 C and also
> handles the 117 C threshold, while hardware shutdown is at 120 C. A
> Linux critical trip at 115 C overlaps the beginning of firmware
> mitigation and can shut the system down before firmware has had a
> chance to complete its thermal sequence.
> 
> Raise the CPU and CPUSS critical trips to 118 C instead. This keeps a
> Linux graceful shutdown path before the hardware cutoff while allowing
> the firmware mitigation range to run first. Leave the hot trips,
> non-CPU critical trips and GPUSS passive cooling map unchanged.
> 
> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> ---
> Changes in v2:
> - Move critical support at 118. (Abel)
> - Link to v1: https://lore.kernel.org/r/20260924-shikra_crit_trip-v1-1-730c48fa998e@oss.qualcomm.com
> ---
>   arch/arm64/boot/dts/qcom/shikra.dtsi | 14 +++++++-------
>   1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
> index c1f06f692f66..c4e1b78e2673 100644
> --- a/arch/arm64/boot/dts/qcom/shikra.dtsi
> +++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
> @@ -3756,7 +3756,7 @@ trip-point0 {
>   				};
>   
>   				cpu00-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3774,7 +3774,7 @@ trip-point0 {
>   				};
>   
>   				cpu01-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3792,7 +3792,7 @@ trip-point0 {
>   				};
>   
>   				cpu10-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3810,7 +3810,7 @@ trip-point0 {
>   				};
>   
>   				cpu11-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3828,7 +3828,7 @@ trip-point0 {
>   				};
>   
>   				cpuss0-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3968,7 +3968,7 @@ trip-point0 {
>   				};
>   
>   				cpu02-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3986,7 +3986,7 @@ trip-point0 {
>   				};
>   
>   				cpuss1-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> 
> ---
> base-commit: 3d7783543c2646af69ad65825e810060494bea21
> change-id: 20260924-shikra_crit_trip-7a11bbb66b71
> 

Gentle reminder for this change.

> Best regards,

