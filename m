Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097551;
	b=VnCjEfqKgVeBQJAe8UT3QM/jTzHWYR2vjvUgFkeTw7TbuT6TyWQwTBHA+qFsIfxg+vq9
	 161b0v68kryfb5cox9eJZ/Oa9ZBRg0pv4SpojK12YQxC4vabSLusOXqh/olqUiroNnP1Y
	 6eXKR4THQ+NlolbR9XwjlI46b9hKm5510F0dB6EH17Hr+Y+FK4rCS7efikGQWP1J0u5/Y
	 mtuZ84+6egMyZ2oZQD40oUhz0OfsyZt5N2c/U4Ow9i2ytL6N99k2r0fgAC9JZ4sgUAQe7
	 uV/cZGnAp0+4trL9sHmB6xh2JL9vDWAnHly39YM3sloe7jZQYoVw6vIhPYxm3s23x4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
	b=I7H30BGNkYJ9EqDL3Y6T5JRWQ/+5parlh0IqT+n6yZ9LQzApP7sYKrrqcfHO/wtx/ml1
	 aCUuxuKf0A49xn6nlBx3CIlrrN1jyvohECk4FNW2HjmdnqBTvECfVYS89VPVeMxOF+qH8
	 8Sp0cMZGdh1sQbQEPeibrlXugepP70M4TUJoXguFa9LdGyM5rAjgfV6iuZxHVhuLdiRBD
	 QFqH0u8u3AdLwjh4s+Y3JX1+wY6i8QB1xjXPWE9NmzWiZw9e5UDj0xeRMjW08HjlnOqMs
	 RxqOch6Bx52AmRh5WzE2IakC7wfP0ywV0ydZi02WunDjUF7EG3J9R94k+7MlDpOs8nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G98nrt4V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2WCtjvj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2006606A334
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2006606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G98nrt4V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2WCtjvj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Z051828414
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:references
	:subject:to; s=qcppdkim1; bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH
	9UUH9+CU=; b=G98nrt4VAsNXUmHjp7cx5WZh5cK2lGMHNXwJUo7O2XfCr9ww+wH
	98ZyNarvj5IY+rklbKiYPdOO0vb8uwJIf9ZWfKsnho6NJWEWmOfyZJ5kiWxHpeuk
	B/V2ddbV4KIi25m4xH5R0dD1fbg1qH4YAwMEuH+p5wo1z8omcOHxGOpCrbXY8Shp
	HQFG/z6SIow205W4ATEaHD74aKDmMY19m2uPRGBP/0gwGo1TWmRJKgVvJ/PqNxX0
	WkvKu4EpUIA9Au0YQMOdjuMnzIdzK3OUm7Ao9CJwza811AcScjyXLpOv4anlFRgH
	EEbESB1SeoJcX/VT871/9oVosAh2SW1T0fA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd95cv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:45:49 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b2fb1f981fso28509047b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797097549; x=1797702349; darn=vger.kernel.org;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=Y2WCtjvjrNjyyDF39CdHikCvpBqcJ0UR+Wxt9zFWjIWlWeBLBNZ9L4LU7o2TYSs1Fn
         ds3IOuSOuxlSk4DJsMgeAA938LPlOa+Ur2cRJsxDMH9Te6rFfkDxj+FYjUhMPaMRRGaP
         nOKMV5UH2yyX+sifGtf351/op354Mwobu6DMufAPwUCFHPYdaeYafkxMrbc59cB0Gqdi
         so0pM34dpp5x/ZI4pBsh5ymfDVgxS8u13gC2MghiUDU2Auqls30UPTNt2xFekh4AAgYc
         aruCugg9UUHUH88yOQaI/9iI0KYyAFbMkVtxnarPblv/xzmk0K9pB/V6H+ZQrCMc/mCo
         TBBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097549; x=1797702349;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=fgbWor7GbBoKsuAWYCa5+CVlGaVSND4W+2PmSQDTsEnzPd1QkUTCzJanLJe+lc+MgL
         NOAby2GU+qVPwHp/dHSZ+jKR9Uvtmg7bg6TKmGnAZtB+LqfBOCNFR7EbK7c0R8iZUjyl
         FBfMFDxErBqzrYjcQ621IDpDWl1GMaa9KDuk+N/cVoZE692o9cfIZCt06TT3T3HlbDXY
         LQTAx/zSPh3j/+hAhjEb12oUzqBS99qmQVTbtK4YahKVVMKvHPrBIzB5s+wgqF3WURHB
         LbAeaxW9z3u9IL4XB2LLSIiANYc8Fkzy5WYWulGcpn76wTn8QHKwwwPVZJw+3kohhUuU
         d6pg==
X-Forwarded-Encrypted: i=1; AL+hErFt3xUbBwlvEuF9J7Oj7Kl7EGYbc28eIIyliZZvoIoPl40DmbHWnGDs8qZrEEDXS3Jk0lvaAsvgtDRdjSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3QHY2pashgeQHsLYDeTJlvBPGK3KjrlHhBnFXTBqBKZBrBzII
	EqKRxKlpqu29alBKgNhtaBlo3MbYfTEPaoBkZcUPMSQ560MllnhLQjsSbkjyWCkVxzmUgNtfOWE
	LDNsxcFaIv7fgkuvSFWMmSOcamix3l8CGVMqkDs42AUP0FC5atE4T2hzw8xUXZsEF08E=
X-Gm-Gg: AZFdTZd1BISvDfZ6yJPOeMiJPLlTWf14Lznn6Go2kNtw/lKkNuho1ucv4E+kaI40SOY
	Rvj1vQ5EjeFd7556ZJ5k1qgdKi7FDHKvnucmzVqHxXBrqF4AoIdJm8Pqh+l0G97EFkI23LlC5yg
	LW4V1Ijkb/hMRXLPxprZGWnhjI0rxxhpxDv5ACf5foYA3U+jHYrVV3u94s6kaF+rGrvZjT6dXp2
	LJHKW+KaZvn80W4pNalkBzFwGXTxN9QZS1s/76nNMCVKwal79z9OuMGBfLQPo6u+QyeQOE7yRKg
	6PVn7Te5pDRmrGiOtrVwpD61B8K2KdhBYBG9w2GXvDKsi+tWhbsfMXdCIEp4BRR+E4x7b+v5Lnr
	y+9crxA0LOb2Lbyay6R1lJu2LCuYZauO0qMF3gv2+WGrA08EtxA/p/V4f09lJOAdTrGgBpRxLUZ
	IAitE7rnwuMcQRoJIC5CyOoDQjzWOZ5JG13KMRZLIBIyDj
X-Received: by 2002:a05:690c:7488:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b777466fa3mr6427747b3.19.1797097549022;
        Sat, 12 Dec 2026 09:45:49 -0800 (PST)
X-Received: by 2002:a05:690c:7488:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b777466fa3mr6427657b3.19.1797097548501;
        Sat, 12 Dec 2026 09:45:48 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b7fac42sm3616127b3.7.2026.12.12.09.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 5/8] arm64: dts: qcom: hawi-mtp: enable audio playback and capture
In-Reply-To: <20260923084627.748920-6-prasad.kumpatla@oss.qualcomm.com>
References: <20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com> <20260923084627.748920-6-prasad.kumpatla@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:45:47 -0000
Message-ID: <179709754712.1586321.16604995993781061279@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX8SNEvTZDfTyp
 60OGyNChtfIt/uq+WrcRBoXUsvNVWS3eOkRvACcU0yNeAgqLM/2QOImDt146m569zL1ej++cxrE
 aZs6IUEKHOuxjuwl5rcXwwkn/Kj5LLsGf08BoDmpQ3NMsNy/olysA/mbq54/oK5CmosvJdQfugY
 dee+HTFC7X6B5UwBkH4p0O3/xep3bGhembJ3dhuDevR9DjMj8ZNe1TPldz7eo5hk6P3+9liEfe+
 fO+nOCIJt5/dPuAuW3ckSlobzRVj4XYPF1YHHNRlJQzvEr2Cd4i50Ft3Le3WnYwlAkRv+E1bQZD
 dbs+fruAV4dvd3RBGGsRWrpTCloJFQ7jcqdEak8HrfM+PJEF4Qz5HLn9l4dcFeJbWOreHksFW6w
 xgy+zd4o93oAb8/+E5TFzPRDqfTW+cIPez2QT//I18N0y2fA0FfoYyEqR+QkJVyKTPLz7pXN/KN
 H5kGPtIW7/nNo/ZjoFw==
X-Proofpoint-ORIG-GUID: TKd2OtCwkDYQJQgWZHu1adWjmoofll5g
X-Proofpoint-GUID: TKd2OtCwkDYQJQgWZHu1adWjmoofll5g
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1d884d cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=sOnDfXEmMANyBQqeG2kA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX3cFbc9n25mIk
 UOochiAC2+UBLqz8/x24IZMbeLGuv3eSgR9ZclgajH3DtNg6tViADNuuAFr04A/RYQhtrTFrq4n
 yYq85ML9q3ty+7+Klr3ACSW8nj+j2OM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120070
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
