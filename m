Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033819;
	b=e9ydX4ry0g5yHs7gXWkdWOxz6gKm42y3Az9kkTa4pF+XMSqOq1eIYGwhc1lk/Sj/tvC4
	 OH/hHYwYa95vEW01L7GhieN483P3jXKcNbgwaViU+b8EgOphgu84Qa8LlHdXEaPq17nrZ
	 IGdpW3p40hz0FMWg++I/3bHoF1S7a1c6CJWm+/V63af+5c+AJITRNI1OZnBPI15qO5rjJ
	 McaW+XFsLkfFJQgpyPbOx2EQBxbGT4wIZzcbGRzWLBF6vuSqcILUALIeL2zBZ+9eUfuF6
	 XiUNagmHWiJa/+8dhcmRz0POuOzgP6xs3EP2FnOuOCdPILcndxVBrHFoCPz8j40ngyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
	b=opVTPwKllJIg7bNcrejiIwFjLNXxuNRAPIAtHMQ3JBH6MO3ObMHUexAY9fc+EZP/Gzso
	 B0oThTVWdC949ByJr3Jv6LkwE2evQWwJP0sjl60/14d1ETibKvpmeTFPRIy78cy6xAWB+
	 FlW5+/SNYmoahaP17z1gA/Cxb1vscPs7+hR+uJqFQdeQ4G3kn9sj7HrNzaeqtluuR+aHj
	 tpUZVlLk630Wq2SWuI26I1jd6hKMMh/kwSkCOYFlG8ZFFdtc+Fu8VeVsBuku9G3lNTZZX
	 IeMtcpi9+lnpXMcUX+7XLhvD81QJxqwLUHCPtcLikdjvUMw78RD7IeBkenkVT3mRsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727B9606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727B9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XkI83935421
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=; b=BC+8kRI+UrT4J3hu
	8SeJvCchRjWVwBqJ4oqgZcxQlaL12uXkmjBcdpWkZxSDLQglm39Q0xlGCpEeP/KP
	vkcCqHvHS6Skm8Ps2BWxkF8rGJq/pt0y2ibDcnNOAvwEDrpNBJubhraifsDbVKSI
	MRZdiG3FYKqurnf6VN0yTDEFylcRvxIFV4Q/K7F7SWhbZLj/VdF+FEd5PuOj3IDL
	r9FzF2N38R96VEiBZ4o1nE1XTpusdWvyFiB3ZxdeZhl41ddBazB3xc4DUgWuBx0B
	L2DDihOWfhJlgxCL8hVD1crQiEHrvvIIqTTcdISKf1/MBi2MUpHBgU6zwIfaKHgt
	S1N0hQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj9ng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so1038414285a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033817; x=1796638617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=TkU2qPuQ5Xw7JNhT+RM/NfhEmOJEbbew2vp/uJjac6t02dC7l94IBURwugNRBRcyn4
         PJ4hfjxOaBUIanbWlcHYrJJ7TstDB8ahZIOs6kx5JNyu49wHy2jKHVZ77ROxBoFE6XgZ
         amWqlCA4+UdSO8/KywwKQK+SGB4kwoxFQvnP680lvE/e7/6v9uz6N12L8SBm7bOgx1Am
         Q2auOjgmf2f50RDVuZWLsmN1znmGEjZkNsG2jfot+wDW0Bzutvp1L4uIO4wVHPgwaKSo
         ZmeJb7LpXa+49JEQ45wgTsGmNt9XWyJ57eDV0y6Ep3E4vPhvqhy0CZXJH9n1h3UTZIDG
         HKZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033817; x=1796638617;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=0ZzzNcRGM336i21r419+hhCZrcaG4DCWo8bUBYjJKit8UjpIzYWVsaKbwf9xiYVSuP
         YvNDrFv7x8W2CK3MjqalKQbMbwYU5XoXSG6YyHLp3Ak1m/Srj/R+xtQcXrKdNKqoQ5vG
         JcMPA7VNnzQXnuepkctROPK3YMJrfk55pUOFPzLVYjGQvSfW0GsM08PDgC62aYNRjMEI
         C8mfN8x5IS6fE/AYCIDkvBx95YIv797cq4WBezAtynAXsNtJVStR7/PotdilhaHfyIV9
         hosBgt4ex9KKqOU7wldF1PaT9RJOmgrM3pWB+mOad80Gynaf6BIA+g8AhSBkl4lbDCzs
         aC3w==
X-Forwarded-Encrypted: i=1; AL+hErF0y57X9UpJ6RrsqNTqRowUDNp16+JHF8lxio1H7bE4ggGxYRBHyVns1Nib18bUZuqHpVNErT88Oc0Lds4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3069sXIqibklZlUSmD6iAug/TRz03wtV2fQoLH+zT0xBvCepw
	LAuQA4eUSaLQKJ3kbDaRckMykyhPRdR/n/B3axZP944rWn3BpQuNQ+5Gj+Byd8hxDsvMKabGaEF
	V/tNu2lqRdmRmxsjyuVVEl0KIkCi01iV8/2RgoZnFbne5FYqzd9M9r2YPVjc5FiD2VXU=
X-Gm-Gg: AZFdTZc9+nPE/cvtwyQdAAKSPUs1BdBfNzIbmXxs2Y8eiSdItBLecQI3o7rPYOXq0c0
	/Ycy56KLMdAFUICzXker9BC9R1wrGbbL3psZif1tDBOe3vB0aaOg9Nmp/ZbZjExEfZaLImgIrTI
	RFo41cIPmAvvzsClzVLdgubJa1PmK/+jiAqomDI71yEKST5MUcgGzZ7/vH0HD7sYXBxSig8nEek
	WNYd1+Mj5t9PRZelcYtpE5FwHtwNJTMDV0riV0glpBl2xdzYawYja2ZbcHGMUVGhh1PUIXGZMLc
	pUqtcmruifCvy8fRwdNAR9FAzeL3WWwyQWz4RnFUW+yLMjnaSA4J84cTIMXTmEKYvbOYE6acbc6
	9DUVrlfwlvtk7QJv5niAFQ/Trtnaa112gkdQnZ+6sqlrZmH36DstiWh82nt5a0zKsR+/sknE2bA
	Yo+Zexw84utiFPlYK3VOkP3At82k+YJI2Qx/pNLosLrL1isdF8gwBONX6lMENS0Q==
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799393685a.48.1796033816588;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799390685a.48.1796033816077;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm960347215e9.3.2026.11.30.02.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:16:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/2] pinctrl: qcom: Add the Molokai TLMM
Date: Mon, 30 Nov 2026 11:16:53 +0100
Message-ID: <179603381041.18475.9152826261752552037.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
References: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX6564oDEcngkg
 kv9j/qJc98khPwpvNs8lwQQncdQIdm83aGYvPx3MjOUzZzjmNuKuJsQg04E48pgFbsL0GSHsa+X
 LvGxVq7k9THcT13tksh2bZ+V6FT79llHqfu9O3Sn4xL/NieNGsRuMfbg3g+3hhgeFEm39hgnDfb
 mEUonG5PVN3qHQGuIzA60KS0tqgqJJSboG6aMHs9ERatnvPiabLT8o6i14csOenP0G8k7NOmmmU
 sQ5GqecW5J2EZqci7QMWWWdpcM1UIPK+mi19U2etq9Ts2l2nZJMoytPbzHdo5zFH6ifaTyLp4nh
 DF+YpJqmR6pMO0Tbh4F1Uu0m/7tLu01RiK/pHkWkuZ0WcvBNoE3eycUrqwTWJy2AAg5s+vCcG9A
 rnHtWT3omy32ERITR4naAI0NKILiLNDaAkz4PzHgrZ/9BYMJshs5bwGjMkrUVTmcv9XiuLFWHHo
 GkUHayYWnjb7dYI6i4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfXyuZyycEkson9
 VAFtV9Uti3UeATYGHoSHuGcH9pAB5YSIhhNpgJ6J7b/ugspflIxYTQ13PmGMFPbSAMlNc191MJY
 p0VNAngqaAh/RcUzlvCkXgyTMiTPko8=
X-Proofpoint-ORIG-GUID: b8BcX572OKS1hm0NBcOjcn39XzZSlR4F
X-Proofpoint-GUID: b8BcX572OKS1hm0NBcOjcn39XzZSlR4F
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4d19 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=EqrbEwyczv4Pcu1UhXAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040


On Thu, 26 Nov 2026 22:21:56 +0530, Venkat Yadlapati wrote:
> Molokai (SM8845) is a Qualcomm SoC derived from Kaanapali (SM8850), found
> for example in the Motorola Signature. Its TLMM has the Kaanapali register
> layout, but 205 GPIOs instead of 217, the Kaanapali pin functions on only
> 29 pins and a GPIO to PDC wakeup map with no entry in common. With the
> Kaanapali tables a wake-capable GPIO interrupt is routed to the wrong PDC
> input and never fires, so this adds a binding and a driver of its own.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: Add Molokai TLMM
      https://git.kernel.org/brgl/c/80320cc78e49d7d718960d0ae150fb7104c92612
[2/2] pinctrl: qcom: Add Molokai TLMM driver
      https://git.kernel.org/brgl/c/9a8c5283696715329c3397cfc7902b109fa2cc26

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
