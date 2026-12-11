Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000696;
	b=hOtGkj3heS2HtdgdNMwMMlaiw+2o1abdanDeka2x6/dAPICP5N7RX0Dag7/vC0GuVajK
	 /3Sh3gNmylQ4Bhal6U2vmpQcTOp+1JMTuohncRaqxxrPmznXuopDeQzNyy5IqlpMNZqAF
	 YmguFb5FSIN4B4nd0HviUT9aK7SJphV1kXf9nppvL7J7lmaJbCP/FzxEPu7Blqk9i/wg1
	 r5zdZaEq1qEw+6k3lwHCDAc+ieWf7E12X6CuafPW6x09cgod6e5XlJIBcUOiD+D+Dw+n4
	 CmkynxenZpw26/OAo1vRK2J3CY4RQ0oLq/uV4u29DPRCXRVr5iU/+/Qdw2AradKGv/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000696;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
	b=NqbLsbam0ecr4WXx/+R8xKNhwmaggqF+z2xTEtB+xsv5Ra69MWFtHbBqIJ8IhBYQ51Jn
	 ZJGm4QX6bJ6H0SnK50FOWjhoLz6BWGeaTbKgQNZWVX3Odn3GjLYMSpnqZsc+8XtnCWSWW
	 soJZldtvruDJloomSt0F0YR0eOpqVlbZM4odr1ShwLWhQgI0+D5E1FqEPLR4VR0fx7kWY
	 MF7wOZpDsHDvPDRjHiHWn+jiYbESAFIJNPh2fjSDnOfB9qF6EYbJATnDnpc5LVxBHBYBc
	 fTWK76Y2fwcBqeW3x2jqj5SWG9pPpeALNbcwFSPxo7X+iBl//KGzWwUlebcBf9XAIzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLdqNSYg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DS8iGRKi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A44606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A44606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLdqNSYg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DS8iGRKi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pS282956572
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=; b=QLdqNSYgKCmZgsuh
	3NsehKZ/STLTjdZvrcAsC5Sgq27/PHeSRM/PK8gAS5eVHLVsIcQ+jdw4PbS7QezQ
	euEsW+IxNeIA+ZbTcMXd9u9KvMWFz5DOuz4exPV1+C9s+bYuerTgGGEsFQyg6ekc
	dmzyY9hOzKwESOjYYuXIgm1q8vRSVubbr3PAGK/Cs0ZMGGb82c/bD+As6fk85vLQ
	B4tdP/euJokEGJhoF3HqcjyrL792iKfu/mYZiFqsmHsAEt99lNqMCDJ6+iQIfVre
	8sSSpi9FvH+X+awLKVd/LnwIVi0hjHr2wQDKoknd+p4Ul5e2ZmjmXWoXPz5Poc+s
	BbhFjQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3ddc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:51:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a82728c30so5808785a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000695; x=1797605495; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
        b=DS8iGRKiry2huWE5a4lKgj5PLiOez2KWQfJuf5odPgjh06uZp9eChZi9pgiEKzKPRV
         00vqbf9h4lWB2iYzp0ZRDRZTSCRM4gfRFFu1BCPj6rltW8KX8ww0iw5gFi/cGHtKDZ6h
         Ji23GlCmco0wnlWsYRE9YChAnS/0XO957UIYWLWNeWqQgZCcY7j0VfR9iCf+9jbalzAh
         9xPQC2Yto+j24sG7roLySMTrNKz9EBjfYPtNDWWusMBbPdJyQf0n02bViYlqp0p0oi3L
         VDCxE+sewTAg0j+c+vcgPfYoFJ6rJISEGsLiT8ATFBCIbnT92M7AvZCqgPqHX+7L7yx5
         gDfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000695; x=1797605495;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2fBxaovEi814/Ym/B5naYkuJmcGCc3cTNDHRoSQCmQI=;
        b=0MGdBQZfyxLhk6zDr+WO2n16ZMLuxq0Zxpbw/CTMcVoFBqY5pYjgbUEHDF1TQw6Mmk
         FALmz49yp807HNoCFpojv8NQrewMds5x0SGueCmqi8oTUpZgOhG/d1kyEUXbY/eTs+6A
         qFNn3vyZkWbjfFoYS9d8qiRbKIBaEANKtocq0XrfARGNJ0AP7es95xbq1DZ2OnlqGrSW
         utW3grbxtrJX+W6TAE57J0imJYiZh3F2O7F5ZD6RTNoRF1O8eZDYFtsIZFn9mRgy4iIw
         eJfjJAdeCHzz/lqSUxcXRUYqPbNTUW9oqbUonYX/6j0mF9e6iESEPwxuU54HXoY42b8G
         tG7g==
X-Forwarded-Encrypted: i=1; AL+hErEVmbc8FyDXvAwStMyL21gPrrMlg8VUSvxhtCtPAgK0Cp+xISigcx7aYZmMhGv0TExxCuf3qsrFubPsCkM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xO8BvQ5alF76+I6FXgo/iYImmh7/nmHjnUYUZpWFWOTzCvU/9
	QwqmCKir6HJMeCRKEJDcQfmeYTAS8IbV+AwG6kBOMqQH0+TnBTu9EasPZw6jm7+p+yHUWBKHoOb
	QKFTDcW8NcG0Byir8we0UN2Y+h5MwdaRcJSxZZ+UbZ1g+9SIeIYOzljeXMqX7lcRr+V0=
X-Gm-Gg: AZFdTZf26y54KKUPUnFQF/UrZkaFR+LHXzqiNm/XebpGQIkMa8VI57JK0SoM0qMbJ9a
	w+j9F4VacshiGF7jgaxmWbQKef1M+ADRjmiGAyYojxJLnLx9T+D/bT6lmU0ELYEf/hMVsG25xwj
	/0iAxOTcVT9LmI/TPj4CgPUlq8ssTSA8Vy+TX9xzXvtJSbZhdftRf8W5yeqC2gUi1lJYVXI0JGa
	4NYDAJT7L+cYvPb4Ul6s1dX+2aQLd9dXo/HvFPvG7SIHKBsWDZJ0IpBoC1+V8BbWuY8K0yyk8+i
	ahcpp80FHGpHiPjfwJLlJJ+dTz8kzXLSlyb6bhREoM50Ic8+9wbseahurofgBLFnJyyNW/QuI3p
	VhBHdc0CK9aRCU+9gEVSDyIbuO4Qcc5mm8u2yFM6XUvBaw4ko2JLl2usVPou3NTfyvDUxDNo=
X-Received: by 2002:a05:620a:3f8e:b0:94a:b964:11c3 with SMTP id af79cd13be357-94ae6f2b719mr356617485a.6.1797000694470;
        Fri, 11 Dec 2026 06:51:34 -0800 (PST)
X-Received: by 2002:a05:620a:3f8e:b0:94a:b964:11c3 with SMTP id af79cd13be357-94ae6f2b719mr356611185a.6.1797000693823;
        Fri, 11 Dec 2026 06:51:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda2fedsm840663a12.7.2026.12.11.06.51.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:51:33 -0800 (PST)
Message-ID: <f2362350-cead-4289-9a6a-80a1392c5ada@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:51:29 +0100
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
Subject: Re: [PATCH v3 01/12] regulator: dt-bindings: qcom,usb-vbus-regulator:
 Add pmi8998 and pm660
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX7TQFesZIYDsy
 ZcxrcxKRuwVBtqET6fg7+iElDhv0a9LVkY1q789ADRxscWpwdj6d1nuTSFSUBANZgAdvlv5JXkY
 QUqdZyOiP6qAnrETJIo3w2E5v1je6ndK4ytqUrYW31DIkUgJRH8uyy65I9UJ7SLBKc35mrFwk3o
 +VEioH9/tXQijVHEZEwhgBWVSts3/iV5FiMyGtPz41Zy1iVggZ1Iu4hEKQqQCDzsLrR248RrkSx
 WsvI8nEfjiDv79fg0IrNUCS48wVEhhk+LGqQR5L79jcBqOUunEpzuu2WqcyDHVBiczQfHPnU+Ki
 kZy9jDR5luKEJxdE9c7hvtn9FeWrIAjrX0f2y3tkW/FEhi78qR5sN0x4w4KjXXMSm2w6r3BcycI
 b2ewA0f/Y1H53GbP7e/7sSWlvaFpvFMEG1Q6/7bGmBH6ehJngDwvBAOohMOkm4OAZVkNLbj1abz
 MTzKd1eM8OQxEnqr5QQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c0df7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=gOHhlT8vcA56tdrtdkkA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: Be3039b2cq-s1VDJ6ftG5KMrSa9rImsA
X-Proofpoint-GUID: Be3039b2cq-s1VDJ6ftG5KMrSa9rImsA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfXydz7UuqgPpaf
 V53l40ldLAzI3fZT+ZIpfcWvHq9UxI3Po2JMFsv+u7RNAhC8SIGqb4RW57mRmgdokd/QH7U1FjN
 O7UuEHojruDzHMKVMFqHgZkYWJJMecU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The VBUS register block on the PMI8998 and PM660 PMIC shares the design.
> Define corresponding compatible string, having the
> qcom,pmi8998-vbus-reg as a fallback.
> 
> As a part of the definition properly define existing chips using
> min/max/multipleOf properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  .../regulator/qcom,usb-vbus-regulator.yaml         | 56 ++++++++++++++++++++--
>  1 file changed, 52 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> index 024b34d0eb1a6..7e984ab9a1474 100644
> --- a/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> +++ b/Documentation/devicetree/bindings/regulator/qcom,usb-vbus-regulator.yaml
> @@ -9,35 +9,38 @@ title: The Qualcomm PMIC VBUS output regulator driver
>  maintainers:
>    - Wesley Cheng <quic_wcheng@quicinc.com>
>  
>  description: |
>    This regulator driver controls the VBUS output by the Qualcomm PMIC.  This
>    regulator will be enabled in situations where the device is required to
>    provide power to the connected peripheral.
>  
> -  The pm8150b variant uses an OTG current-limit selector, supporting limits
> -  of 500 mA, 1000 mA, 1500 mA, 2000 mA, 2500 mA and 3000 mA.
> +  The pm8150b and pmi8998 variant uses an OTG current-limit selector.
>  
>    The pm4125 variant uses a different register layout with a 2-bit VBOOST
> -  voltage selector supporting output voltages of 4.25 V, 4.5 V, 4.75 V
> -  and 5.0 V.
> +  voltage selector.
>  
>  properties:
>    compatible:
>      oneOf:
>        - enum:
>            - qcom,pm8150b-vbus-reg
>            - qcom,pm4125-vbus-reg
> +          - qcom,pmi8998-vbus-reg
>        - items:
>            - enum:
>                - qcom,pm6150-vbus-reg
>                - qcom,pm7250b-vbus-reg
>                - qcom,pmi632-vbus-reg
>            - const: qcom,pm8150b-vbus-reg
> +      - items:
> +          - enum:
> +              - qcom,pm660-vbus-reg
> +          - const: qcom,pmi8998-vbus-reg

PM660 has some more features and lacks the FLASH_MITIGATION register
that is found on pmi8998. But I guess it's merged now and the removal
is not that big of a deal since we'll probably lean on some phandle
reference to the flash-led controller to use it

Konrad
