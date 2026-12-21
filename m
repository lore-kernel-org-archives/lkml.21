Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845649;
	b=LrUyWrgaN3Xl2NxC71asuX7y216R8OUmsbgu1sdqrvf2FBKdkKgAV3B6GDZ25XPiunht
	 IP4+YIOGB3zw6f7fJVunb8FC56hMruQT92J90sXWX6vfBBOiNRHPn8OViRkpsr5DqzNgN
	 xM4AUHJXvbGf/zOW3H6rRimD1RaAxbpS2Xs246DiHrAamvWOoVlln98l+GAz87bafIoL/
	 kb3dV4Ge+dk49SbeoxGgrh4YwkONKqVY935Vglw3LihWPY9BT4sOQSXMnwpYr23Y6Ai37
	 ivIM8F1kuyT9shCdZ4gerbB0SR6vyB7hkEScb/FOB2QWsqqQRmGb922DQHKnLzkA4BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=;
	b=WymZYYkBC1jIuuymjaz7cI0KqYKrinrIUzuDmlYPbvCyV1AQdCdh6oOz/b6N1yuQ845A
	 oXlGYfxDP2YEG82MnsrRrVy1aBSV0wgA0TnqY270L6wdgrer/IT1nX9N4H4NmEcAzzhzq
	 jrFpUwfqt0HYETdmTSaoqSsZXaf2EpSjn+Y7NwD8tStJpp/6rc0xkTBIbP/CUc1/GDFAS
	 Og9bH/Uxaa5k/6ZnreJwRT/EIsFdrDxDmCeTWuiVaTRtyTLnd3lf5qxgFg+MjFYMp94YF
	 If0Ut/4eKtJSdE4cGMp/nycURvix4SpyRUxOUy88MIpulceJRPLtn9tAxrzCb8nyvSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2pGEYO3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0h22PM9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4705F606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4705F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2pGEYO3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0h22PM9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pDIF3784801
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:34:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=; b=J2pGEYO3n9TAE52F
	jFgfwdOjeJH92TsX8H7B9MihugfgOUFI5Z20cHlqEDYXglawU37zoghk5pDGt9cU
	OMHqQScRNV9h1NgCWBtzogYchjlXaXEojskn6Ze9MxuoyFSszev1qQKyTUHRNRDg
	GgeJ8+DaXAodWKciMA3t4vaeqk5znhnVY+UmyIEvWr19eE6JkpvoHx3VxC6bxyN5
	7ftluZaXxFuhV/ajRdc66ZzKnjI68103YyNxXCLxBzsshOL7zPsI18ycbfGQY/zg
	j4yhQnt/uCJR168nXMNC6USGOx29oRlbcPBuiSQ+uuQO47gOvN0zrYGrI2MuQ3fn
	ySAAdA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agmcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:34:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-945e8a244bfso33476585a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845647; x=1798450447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=;
        b=e0h22PM9m0J912FRa4oLZRZGFlaL05qSHdAK8gCQmbcBHMg1s9zeAZ1o8dWtNRhvMf
         h34L29VNG1H8ImCQIc6QSdwnnvRappgAeM3cqzs1EwnK4+xcT8cOsyZH7+QnUIZuSrRW
         D2uU9EVhAQHomN7cf10k+QYrMfakIJi0zqo0tjF1ss19ZzBVQdInXt86K4bW+5UvbHup
         WO8mTGrtwR0uchV9+qYfPCZh2eS6kwphnC5QDaV8uiaLbcA8RSjt9GSwcehuv8f6MNHh
         N/QMDOA/ft00Pdi4b7xxwlyOmKYo+EuorOki8pFgfbG/aHmLTM4llxNhsf5yKnKjUeqA
         Nfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845647; x=1798450447;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=;
        b=mDUgKOGDzZ/zFZ7cuksl4+atvOweZ4/cTK7Qpl+EApLHsvQ+3sIC32cOWqDZ8Ztyln
         mZGDGbA2LKyss6h+LIMjSqYUBlOk+h3fjU8MfN+8WlAMHqQHJAlDOGjuvzkLeL4CnXsJ
         n7+WProKq8PvybSDA145hILWo6nN1CXdhKdt8r9QfcT8KFuo0pkJGmwPleWmH3y6rKxv
         5wJ0A0woVEZLuhO02oX6Gb0jDR+DEFM4lD2EzZMYi/bStsGJgwKLmwXhmj3MFlRL1/V9
         pbIrN2Acp/2r9U6P47VO9YgWf8aohnLPxvH7vSEEsXb6yktSmJI0FK3yc5fz+e3xy9sY
         KbVg==
X-Forwarded-Encrypted: i=1; AL+hErH50GITXVmvIiyCDzmgIewYDo77oK9RzW1mbkdE1lsqBTQLJYh9m7z82NIxtQN0g88HQaTkMwsAwfXWLcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJrzmFcKfAyneVEQZ3hXdAJtBaowk9ZCX7Kh5NPqXyc7jMDif5
	Mzqb8j6iVitL8p+DMyOtGsKKBmy1yKlfoNGJ1NNsFwuPACKpYfvg73k/mxZNpWaKeYd8BqCOshF
	5weJ+kNIrYfovAWUkYxynzWW9Ohxwq7Zn10aBkWOZnK9ngUHXxZu8jpbVu/yt8m1OJyI=
X-Gm-Gg: AZFdTZc7c2pcSCC0KaLjjMOO1z9MA6M0kBeurwBq6aU9o0SZ2VZD6GeXEMk/q0+oSkH
	jBdG3jKfdWDQXbRvd+ACk/p28gLXC08Hf8eOByMPt4f0C/En2eDwJx53nQTbCuKdbblVaRjrXwa
	7tmPbGFPfomyzFssHBHV2X+bR2AexhmidTfRJz8zJJjVnrWYtQ4cdmqh86bxgOGgvlIMwlmpCHR
	1Zg+v2lQJwvPRlXBddKYsXq5+dZW5f0/VL17SdpIMxc6h1o0f6aF139lbCpAz7O9q+4XJZU38/b
	0+xL4VP0VITeIUj+FZ1sI8m4J5BzgZ3ysQm5oftqeYyo6pczSABuVWGv5LfYISrIyLG3D4UeoX+
	9OnzT/MJ/OgrwXsIfi/nBY9Uf8Yhy8nByGBCk5ipiln2KtTnVzrb8+BI8DRND9wd65cMXeJdkgG
	ZFlHytuw==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr123965391cf.1.1797845647558;
        Mon, 21 Dec 2026 01:34:07 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr123965131cf.1.1797845647136;
        Mon, 21 Dec 2026 01:34:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm163076766b.73.2026.12.21.01.34.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:34:06 -0800 (PST)
Message-ID: <97a6a70e-1131-4041-93b3-6ae763c53a14@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:34:03 +0100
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
Subject: Re: [PATCH v2] ARM: dts: qcom: msm8974-hammerhead: Fix the IMU mount
 matrix
To: emcp@enser.io, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Luca Weiss <luca@lucaweiss.eu>
References: <20261221-b4-hammerhead-imu-mount-matrix-v2-1-36ae38048f22@enser.io>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-b4-hammerhead-imu-mount-matrix-v2-1-36ae38048f22@enser.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX0cren1s2C8t0
 CZBJPA+am3igtCytnJyGwt3T1rXgSO+MYDtPb3JAF6EJN6sxZAmWut+j3L6xCBcCoku/0Ixov3O
 nZMVxaJWy2/s3BITBRmE+vjbIF/wi58=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1GGcEwc91gId
 r2OvyKuSQ0RgJxRPqE5WI1JtOuew+w5F4cZNrmDC5DizZGbPLhdUEw/+q3I2AwrifyKoK16i/DJ
 FIVkdAZ0hZm2ir+17/tBQLOF1Pk2Of0D85CmK7x2xV5PIdCoLbCYM6cyTYiiBKRgd7pIRjMXjsz
 P8LwUv+ByelMESjB8fnK1ePMlfIM1BlV8FhkwPp2q/vVsk1VHBmsZeYtE496RLC4buW98hPEkpV
 m/DVhrwUkKGNPL82VL7A9uV7QEupaAp9Gkb0kpv0VXw8zYU6+edAxgPcwzV2pIitvYwZf1pVhpx
 6UjmYIcz1795l58gJqSQGi9mEQkmkkNfWBRS+wukx9Tc2e0bejo8thq7JjD8IvKNzVn3d2JDu0p
 9IfEtXuOk9NJWUTt3IO2BfCYA5Z84r8znkW4adubph35zCKjdzBi4YXRTWiMbGZ/bqizU47Y5oq
 6BTAOfhvWOmpT7ETfsQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28f290 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=qYO4zHMerp9Cm0pJfPMA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: DgwxgeCZfzzb5-TbYqkWRpnlvAfBeChM
X-Proofpoint-ORIG-GUID: DgwxgeCZfzzb5-TbYqkWRpnlvAfBeChM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 8:49 AM, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The MPU6515 mount matrix is the negative of the axis mapping in LG's
> hammerhead device tree:
> 
> 	axis_map_x = <1>; axis_map_y = <0>; axis_map_z = <2>;
> 	negate_x = <0>;   negate_y = <0>;   negate_z = <1>;
> 
> that is x = y_raw, y = x_raw, z = -z_raw, while the current matrix
> gives x = -y_raw, y = -x_raw, z = z_raw. With every axis inverted, a
> phone lying face up reads -1 g on z, and one held upright in portrait
> reads -1 g on y, so userspace rotates the screen to 180 degrees when
> the phone is held normally.
> 
> The current matrix also has determinant -1, a reflection, which no
> physical mounting can produce. The vendor mapping is a rotation and
> gives +1 g out of the screen when lying face up, as
> Documentation/devicetree/bindings/iio/mount-matrix.txt expects.
> 
> Tested on a Nexus 5 running a 6.16-based kernel with only the matrix
> changed in its DTB. With the matrix applied, the accelerometer reads
> +9.7 m/s^2 on y held upright, +9.7 and -9.7 on x held sideways, and
> +9.4 to +10.0 on z lying face up, and the screen is rotated correctly
> in each case. With the old matrix, portrait is shown upside down.
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

Same as on the other patch

Konrad
