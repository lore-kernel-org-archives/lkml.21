Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201413;
	b=tLC5HE/B/YruoeTjVQvG1k7JGCvhXowd7G9BewZ7Gz5sS90Bb/wabGvsjXAmdl9qW+W/
	 AnFd7ChLIxpWVgSQ5yB7o+asog4yNoOlZ7fbPOBdCRa578EN3cBtEaeuILNKCZILZuweq
	 810jk8LaLsIBmnw+F/wK3wul0GSk2DM20IhULn8LUCRwB2GR1L0PMhS1eOqtnGBFJtjqy
	 Tdct8t8uefADxaya8vPJ0SDkBoclQTXdFGvJAB3nV0CbPm7lEEOwrJSx/wJTPGLHDIKwz
	 ZcJWJ3lUTRqUdtbR7qlpDh/AVjC5KnV64//RChLhHh8cbJTKpcgNxjhRdjjIlEWMskA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=;
	b=v1B7OEQt4pvdP5ZJsO364DUWRs31YJxG7lz6HAlf0OoJ4eyc2rZ1E8KE4qOJyxSBTJAe
	 dZia07SJF4LvrsGqywPH491q5JBAA7nsFkvFaM1/3NPBAqEYCEmnXChe3RKJtdnyugW+j
	 ANxRGGPMLR4C/GgPxFCuvmB7lk1DIZZQECupVtuSNWMMMg21P38uUztRY1BxoMIw+jzBt
	 f5qJDrlsox1yNxApyjuFe0vNWKO0IhHWK7Sf9L15+OQe7tgmo4DU7WOxd0hkW990lknUw
	 QiMYpzZiOuGGW2zuJv6TVD0LjbwzcVopzfLkh8VhSAXGuwguVHAhd3eEE1VQsYfBmQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j44sgTwP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W6/eEcUd";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0968D606A69C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0968D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j44sgTwP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6/eEcUd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLlI3193156
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:50:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=; b=j44sgTwPZiKPmbnl
	ueVVEYoHP1UraAdTZ7QPHiOOnnCWRjmjbGCJ8pSC3ign4YqVAOPa+kQsR4GnPe3K
	Ko6kAcTwg7Em3Iy0hfOOVTfBO8HwwB16K2IdNrcaoZoXixmV/TuzDdLyx9hrk0Je
	mq4iSkG2KxwQjoraSmSToPkSTWS5yijUqj/y5qFtmJnFCa9ofg0Ebt0H7v7bNXo4
	bFUA8HBS8R2q77BTkt4d8+0T9NwK3DZcZfnEDvwlqE46/3Cn4E6VSee/xf7y+SOp
	RMJKSqYCN8fN0B3+CfkgzVf2iBrvCsUHufFuyIqaWcP0QQApq3lqcNWMRPNjwO/7
	dnFS6w==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92pf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:50:12 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210ec7cb34so164456006d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201411; x=1796806211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=;
        b=W6/eEcUd1D5YT7947OKdwtvZYd33A0cVDa74iY8iAE2TL0i7kQQ1ukCBM1zKDOlcSh
         oz940EtD7UW5z2qRjjc3i4nAnhVZAJsRe8dU4Hj0UOPbNOb08/0KqyJq3U4s2GDBJSwG
         bJ693tk66vzrfipH1u+4PkCuqDbs8wmztAFNIClV3cWZiGruuZ4tDvntH5GraZgxUfmE
         pqGfXabk+q9dg855wAf6A1xA4xCeIP1zKZSA/YjELceQXLUaZx9kCfsxw84jfmXffTir
         YesDBGmwUPpckcEjd7RpZ0sEhjCQ0+ct6yPiMpjno6Iv3YaL/LU7DL1bkZtjiaxreOoD
         vGxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201411; x=1796806211;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=;
        b=dIds96VWdFE19DbAljrM+6/s1pFndWUPh0fcr//2XqEnqqujQsg/6OiotyrRQZIrof
         OvqIggqzt968lVsW0on5/S4azoyzndcxKwO5XMNLkxRWOP9tUa0clsMPooRNu60KLKfD
         /ZKqUzmWY8UesHF1zOasxIk5heUjNKXGR+Cd2Rt2dCfESk9p/HReTpJmsZIlCXsHHlYo
         72pUtJGVKWFYjJMEFC6yO5ymFCov+nn5oOfjlwnPoCqn06QK92oo5DYoMLO30Xks15hU
         S6mlfRrUH4mTmrMb0ATu+CxJ/StfK3Cs3KyijNKFWUh1lFwwQnmitsiOPp3+aNHiDcc6
         4Z5g==
X-Forwarded-Encrypted: i=1; AL+hErGQbEmtWdjsuIfBWyRaIMxzUp7zqf2BRDb6ewy/zIkrH1W66CpujwmdrIy9lQPyVg7VakS8Ky8YxSMYokU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+k/4vmsBIXimJTG66P/cfjhH0ojkoJkVi44YbbmczfiHALek/S
	PjhrUIQ2YziHIrpgedZlBsM+Hi8oiHvDI86r/qYRlS67BiVRfp4sBdgkVej0eFiLufCiGugebN/
	yVnVm9eTDH70a0WIIlw6+xL/SryOHuFVJjLcjxq7ee05TjKRSK0ejdzAYZsyWoLBBF+Q=
X-Gm-Gg: AZFdTZfwvTXoHVmL/auEgs/ItNUJ/m1XqgnEWpajO9fecyEPN4QUu/DVYONBdVQ2+2A
	y3Jz25QsGxPNBdKf3sAjJ8JP/tLyp/QDjZbx9C9FfoU9zTiN5PDM2M/mwAGJvVbU8WGLop2n9V1
	thCPT3qVhiQ0RV6aWIPFBB0eXzsx0QEPDx+Hqloxy9ezeqZ/tXMV/hTRNaWFGcn9w+7NjQyDUo0
	jsPFTt2pekPHaFH2xaQu/7Qzfwy7bRpWSv5mopGPJ1M78adPmU2uGLhw/yO0zCjoJ/NA7zKqP3r
	v7YMhuHaNPW4Py0sMCDA6mHmdP3U6ujajTngjSChQtTyIVBKsUdM+cXb9J+mLko5q7F5SYcggyX
	BleZ7WSDEqIE+6Fb8sknBOqMpPZzlZyhOrm2VATPYRlbCOO7IA5tvocUC2sWqd07b/ZV+RjELRn
	iR
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr6924730485a.60.1796201411279;
        Wed, 02 Dec 2026 00:50:11 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr6924727585a.60.1796201410869;
        Wed, 02 Dec 2026 00:50:10 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b1ebsm75148157f8f.33.2026.12.02.00.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:50:09 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Arun Iyengar <aiyengar1990@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: sysfs: free the chip attribute group name on unexport
Date: Wed,  2 Dec 2026 09:50:07 +0100
Message-ID: <179620140571.6479.5878144745339910289.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-gpio-sysfs-unexport-leak-v1-1-cbee5951fb00@gmail.com>
References: <20261130-gpio-sysfs-unexport-leak-v1-1-cbee5951fb00@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXwkGoWKJZ6kvA
 19LDDwqaqCWXSs3k2t/MtSrWpI+hKgsl5A1WMKnaxZux+1jfxoQGLs+75xwsDSySqtBHjt65o4w
 eilcC6tlSZOfoh0l+sABYMLqJZiK9ezyWSyk8qg9iZ5h2JMsIulhC3q/5utcLqcwkqtCiQjFAsq
 jwVpkkuDAz2Rnj9qytkzRvfuZ67L859z/L+FVasNGTPZ07DQRrJQwcQf0aASI1JOvujTj9DvrSz
 oXnC4hoUtCuydz8feM3OclQPL9OcfpH7DAxBEkfTpwqdQg9Y9bQOFL4ACj3lIgGEeEIFjjfjpdt
 zvP/cTT34iiQwTtyKMSKIb0Ia4Pey/BMpWGFWNKH0n+nBo8yUqejeApzM0j+IA8H5gdzquWUvqy
 8rQ/rbXnFTwXZCfXXTEXjnBUVkBc+A5MkyaqGlqbTyQhEtkjGkj2PQLfUNyN8+Z8PcZolFi5SDS
 xgrQ4B4KEnMdUrdfJWA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fdbc4 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=0eNmO--dWUG6IiZMcBkA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX23P3+k4s+Y9R
 aob9G1OrLTATosTXugSRCDWrk0nwYREPIBsZ8mz/Bt37MNR8b1loV4A5V+PF6gu8BHBZLnNho8U
 33cw2fSXeZ2t+Z1nZ+k/3i47ZDLjryM=
X-Proofpoint-ORIG-GUID: UBuWCT6i5nEV5nfbcVHB8D7BV755NEPj
X-Proofpoint-GUID: UBuWCT6i5nEV5nfbcVHB8D7BV755NEPj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020034


On Mon, 30 Nov 2026 20:20:19 +0000, Arun Iyengar wrote:
> gpiod_export() allocates chip_attr_group.name but gpiod_unexport()
> never frees it, leaking it on every unexport.
> 
> 

Applied, thanks!

[1/1] gpio: sysfs: free the chip attribute group name on unexport
      https://git.kernel.org/brgl/c/e3bff42c728585cadafee4b18db9386408465cfc

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
