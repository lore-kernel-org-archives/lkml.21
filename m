Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429448;
	b=FDzUjw/d4a3rM+MgWcAASsoaicCHqqcj3FIjjT2YSbnEHoO9CIQ88gwU0HjCs4X0dzVl
	 Dy6t5VbQtdI3VrvqVTZHRebKqsnqwnZGjaBh+1S4zgYioHUNgiwP+nbY5iePQy6tXkX3Z
	 KUwk8E4AERYq7XfpuumuFKp3brED4PIJblQJofPX8yzD/8Z9hyGntyHRNtz1PnobT9MhZ
	 IsbadjuFzGWm1tP0EUqdK5nxB4P8YT8NsNIuYb+5CfyiTJ5HchGfReGY7ozAKhXx0+N2y
	 1b/AoTktlIHxmn6l/q1DamrFZqEOzQhEEXb8+boyJ5MT/gVuJ2VMhv8EQuK90nSYlBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=;
	b=yrUxzxGtcattfgFrCMZxR5H05OwabaD8cxqVezZlA9GmYA3FdFZtPB8VRzif25ACQ0xe
	 DKqB36jzCXN9i1coRjYqGcKN4IdC5QHgW/m98qV4O4E+ufxq1kG9Bet9upL3JpEBwk+tk
	 YFIj1ww0MY5hGkBEmfIwj3rtVb2Jt4EWUv5uHAZjoJcuLyLjwYQBghytemIGgWiGQ1gCE
	 g+7LBbAzjVqiwmaDQKdB1cFQPOMBVnPTdsV0opjkTDjN1cgW2afzZPIgmeWW/HJf7nuE4
	 +JZViWF83MAoRj+BJcf5ge2/7Sn2oUux9HnXNO+K7kp0EOFgvGRS7Ehvu8tY/Ab6ygQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gYpJVOu0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/0qP9R4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB04606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB04606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gYpJVOu0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/0qP9R4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb0dp102114
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:57:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=; b=gYpJVOu060srhc1n
	35SnPyWoPVuSKNFBmXlDkEUuC5LsSc0M+gf+SH6Hv9nI7TDnLU+vnM1h+sA5JWhX
	s1RIC1glWebVSkSle3ObszngwdJV/H+UkwejGm83//OSBd/qI9iHylRUi8/095mO
	CD0jucD7p0Qo7srMoahqfwA9l7MaJBoIkOXc8TeAKVpSdhiTG0GymVqKBP9f4TaK
	AYYxP4TZ7zc1nme/x8j+aTC+wDZQaE5vnQ8Yarrnzg4WS7P66LVC6yXleqGPQAZe
	hmL4urFXbda3/fEiH9SjOx1u57rGGLjfgLLEAtIv+arZ7M22J5SzxImA3R+SxehW
	AJhfeA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrp0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:57:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so2790371cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429446; x=1798034246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=;
        b=O/0qP9R4vtPPcJnJbFi0SNO2X+zbM/K+zl0s4LBze8bRmHhV6cuMYEZRubXqR1mTRI
         Nl1uFyUEczifr2sEfk9vqij7ySRXQntUhRihugdHtSi6CEwjEbU0ekdlVF2auHWOKpNA
         yaWiPPRcmnQPVgvO4EUVgdojkrvbbQLvT+CD/rCLrfvJhTF1/grCKLLSQg+Sn0iHBKmQ
         gvBbxhfkBHD/VIa+WVkyD91SYkRgIspFJqQx2kVsi2uUUZ2fu9WfD+xARMeWNv0zRSZk
         aPUVAB08siwCzU8f63+q/PcEMXqINnWpwxqr4me/Kn2hX0zrqsve8LpuKmx9r0fPL1tJ
         94vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429446; x=1798034246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW3tXearAHvu5d5YXbJxDjpGZH9K8D9RINuLdtUmkiM=;
        b=HDpdYeXvEt5RpkF1ihpOWLIOR33hMZZIUmQMJAgpU9ZriiZmqZBXDgiqBYQtoAxEK3
         2qPiaxLsiD+xNRKZHvPtSytC+O0o7kTC/5BmBUUsw0C3UXJeXv6asUJ2H6VNz7gkUMWw
         ffqxltE7XXXtey2K8AjI6Op4tAj1E1oL1qKMPGgTBkO/XjU96qJctWbhMLTDK9MhOHli
         vNMm8pjiwjLzIu1DETiw+m5TQjzhiT4gRbqj8B50rK0C+SsYXXMBFnFlpZD/gYmS7XPQ
         1NJSlRqxlJQ8YeTNqDb0bkNk8UoHlnJnOX4CDGIW4NdHWoHKn6Ipzqc2FmhSERk/XLTs
         62Ig==
X-Forwarded-Encrypted: i=1; AL+hErFsE3TWU39U0ELNvZRnIfLQT5aXcR8nHFkwLFcbkjuOS1F3hE81kZqhscQSO68LOuzpUR8OA8BLePuXQn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzyN5G7ezhphp8NuH+c9OLYhJqGDExNxbFJSbW2WKAiRNIaAG0
	XQa38M1c8wjNXpL8Yw6JBBuzO59lsXSyHDpHRS9cvW5vJlbZgh4b+pxHnvv7WtX98GaCOnj+qZc
	zcTRS2mJR1mPpuD7lAdabpdlOoLALDZCAYxNTQg1/oXHw6aR5GUytTs7Wzsckx6Nb1Z8=
X-Gm-Gg: AZFdTZe5LU8LJ6Dt9pwOOeepgTwDDR1kXy3V4qMC1IDTaIeLrcJAZbJNroWzKopOmVt
	CvCE/jkGdqShZJXM/4f+GH4XREAollF6+ydfE2BgPdF8Dnf4qJp5ql3raf358pz0K09GWZHTpfz
	c+SywelmHNuc7uwpCVPc0rB0tm/TE7jUD9C9mlgfbC4P1WzTMTvc00e1Hs6DTG/et2/7+uJYi3s
	zh+x7VxkI0KS/J82mnSJh5EIAUUqTbfEzc/Bu9+DWeMadlY8TuAPAQHqde9hPC1ahrt9y2SpRM/
	aKpFHDPhVZjpiljBxQlwVbXC0HWC1pzod5zvsIIgRYg05/7LOHAhRLMuKuaOvn2DOjOgcbSqS+f
	ApDiTKPCOFjiJ1bBbVLUKoaOD/zAJqBjvKp7SIspH0A6hfK5OigjdjbhHGgOqNyozYNRI43hRXI
	A5dIkrmw==
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr50734281cf.1.1797429445612;
        Wed, 16 Dec 2026 05:57:25 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr50733821cf.1.1797429445051;
        Wed, 16 Dec 2026 05:57:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400a5fsm1216573e87.41.2026.12.16.05.57.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:57:23 -0800 (PST)
Message-ID: <1a034dfd-a8bb-4b7c-b281-a313b325ce31@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:57:19 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: talos: Add Talos Lyra EVK board
To: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>,
        Akash Kumar <akakum@qti.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Vishnu Saini <vishsain@qti.qualcomm.com>,
        Nirmesh Kumar Singh <nirmesh.singh@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com>
 <20261125-talos-lyra-evk-v2-v4-3-73d768714a5a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-talos-lyra-evk-v2-v4-3-73d768714a5a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b2298c6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Jp08LuN-pfzWyRSQtiEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: OrdM3CrcBeOLeK7RPcaWFrKa-au9-4Vd
X-Proofpoint-ORIG-GUID: OrdM3CrcBeOLeK7RPcaWFrKa-au9-4Vd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX0WOOz0DCzoZr
 UNvk0zDkfUS1tq2zsE9oESQIx6zr8ffZeIhD4xYrT35Sdz49V+U1qtWVJQqQ+jZm0Oo7kXjamv1
 i6zlRraRD57BoGU3rwn9Nk4fexm83oGI3aOnlPSgMTK/bg7p/aJD0VjErOb2gwXmZWWRixgzxEa
 zK3teYCvuFGA0Wgl0uBUiIr5fGYprRBcWUNwSBkxfzMcAoNyQzCE6/hNNwUQ2edjhHduJs3aZY8
 EWsfqrk3P5NZT14bZeK5sNsMpOhIm6l/4l5/mY/Pcp9Ew/VwHI6sBXe4EF8pExLMiPjmIkve2ij
 PO5mI87Ddmb6DfAY/pDCsPKTbLJJwThB6KSNntlpmaEWVYlNqvrlt5yImb5xfmttyTGnbK++4Vs
 5+lriQUw8BnmoX24/F9VegleoIQC8GTJqjnHbtAUbRUagr2PRmPDCXAE2WGHcw1WA8ZRy13AfIV
 oXL3NtSG0QKlsht/GbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXwIEtdSrqCnCc
 XcRmXc4/prJMKflpcuaJbm8zlOCqi6nZJMVfYWeT3amTwjoJTDMQRtp9FT3LL5EcJVD3abq+CBI
 cNRHqpFWELSaN8/UKoeW0leVhfgAvlI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On 11/25/26 8:12 AM, Ruchira Revdekar wrote:
> From: Avaneesh Kumar Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
> 
> Add the device tree for the Talos Lyra EVK platform which combines
> the Talos Lyra EVK SoM and Lyra carrier board.

[...]

> +&mdss_dp0_out {
> +	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000>;
> +	remote-endpoint = <&dp0_connector_in>;
> +};

No HBR3?

[...]

> +&tlmm {
> +	dp_hot_plug_det: dp-hot-plug-det-state {
> +		pins = "gpio104";
> +		function = "dp_hot";
> +		bias-disable;
> +	};

This belongs in the SoC dtsi (like for kodiak and 7180)

Konrad
