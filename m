Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201375;
	b=lT2hdz9qY6s84yjwnQH1pvtG+ie3VLjMbyB//wJeSp7wsBAS+Hy9HAH6BQ4/xKuifYMo
	 fCAzysrGo/hbv9vK7gweRfLpegaIg4bkMB6KxWeYgrEKsQuPcCiRi74fQFRxKyqx4YyOF
	 Cx++Aerrmjl5o06Bo/YOTekcjvwZNROUGXKyyGoVR19kxQYjMrKqdAj28GTnMOs9cpw/5
	 O8qExutUlMHq1L82eYdLy8jdWgxIs21TrYiQqub+36gtzStfAxjfYosmsDbSZ90AXow6h
	 s0fRWeZbIZ2vokW775u96qusqPU5Qp+dO591KKon3byDG/ECTDvNmSHXvmNkaJRxKuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201375;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=;
	b=2ID6QtGeRenkPye0SHphOxTW3wlsrLtuDoxz/7wtnr4Ss5sXmKpiPyuKQMNN6GEyhIi9
	 Mkw9eJ6x9x4j8t/3yTikUf8hkJAplTAVBNNaGmI7LEjBJTRqcTGmZUlw+U4eJQgA2/jo9
	 44UwLbQY7ZhegKGYD4WgTJSaT4MRqMq3oTqFO/ldCj07+Phq//xahKi/KRIpkNgw8GJlE
	 WTHELcS2DFti+eELEidJ8/X6l9hbeUwxhFyGAshwJA1vQs95L+FiE5nFIkrQTsbDpA2cx
	 XcGFnmgP6MLW8bF3WumQ6cdZNV2u+P/uBjgyHU+RoFpoM1812R1jEkchBa6hveHRHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kx+A1t8C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+pYlF0S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B377606A69F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B377606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kx+A1t8C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+pYlF0S
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGMs3829925
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=; b=kx+A1t8C4R0zKnhf
	Fud2Xv407VZupyE8VNiaf+QxdralOV+4r+VRPgDZdI/eQm7BnJyqPxKWBTRCB+p+
	3xIX7ncgkzoz4xrRgpQY2Y9yd/ZN8y/2AODr/dsi/mpY4DRExTb+IDIlhnALx+qp
	K6x5lKtwVxMxqjmkkIIoa1zz/elCbnoFM6QOsRF58OB63rpnJdTOEn07E8k+zvVO
	+dcBXpmy8Za65l5a9y1SupPxz/gMi1E9XukQpZZbGheOEypegTMILduFtcmBKjbB
	I8AOpPZUCxngJmO4Ws3SKDI1qjSEnNjFHJZ/mdGwuq9VbqjAz6cIznhebHzOvLkw
	iLKELA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jmk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:49:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fcso486463685a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201367; x=1796806167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=;
        b=b+pYlF0S+dk2EywMSJDU+tnsdAdipW/aJWF0ORd6X8zYi2kbcAaR+WAFSpI0KKXD/m
         2W5lK/YhG3SuZTqXuJ4XxcrGpvjFXSYTxoABBLEbwP0G630nhmz5CrHuB7LB3Zj/k7o4
         iOGNNmUi1wUosd8WfYUXIoH5LBhvUrFyyKN3U8u+BLfldcXbK3fbb4gGEXkPpOkANdTn
         obhVwhA3RzR+axHNZ4GqnpDYdXUf22OwDpKsAPWJY5WubyIOLrD6RquOwcDqvpy5M5e3
         zqLsHRftrPIj+eET9lGgDNjD2Sj5pFeUwq+V2HB1a8yTV5Yr9HxB0/2+pvOBAnsNwo48
         QdEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201367; x=1796806167;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=;
        b=AMUqx5IoMDSdpjadTRiyyfAEcGO93RkF7XGmvjjc73ebM/y/Msnbb6GfMPeUhto1rd
         fqMon2kRQP2A85fB10/01gC87OPX4shiSb1JHF8JgrRrAVufk9i2WYqlLdRu8OHXoFVf
         M+mU8r57qnKUYj3cK6b/qyhGRMgnRaeOQxDhavr2TnpQgNU7DwX3Ah2hTDpHyvDCCp5x
         sPzhOE+Udf/W1RA/Q+8pGbYW/HuxrPK1mf8kDBOd6gMmBBum12XGCML7Dz7fHvzMlfc3
         gj7Zo3ACqyiWpivkjQtSQ+s+TluMbrNk1NYr21CoiFzYKXR/GHJrZVs7FWcgUYwB99dS
         /zmg==
X-Forwarded-Encrypted: i=1; AL+hErEKbzKQeuFHWDDAiaMioTRdL7z8AXVdmFnhMuk2+uIrBb2UhjzIdczhZx1jstbAdIlhuv3KvW52987UQCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MlF4QNG4rW4q85Kb5h32He+PWEQGJALas1akDi4GYfbMoVJHo
	7J8ZYmLnE5EWq45PhRSTACGcFRMJUwoct7lA19PEpcRlrUUGR7yZVmcoZnOdQD3s1bNFS7QCeO0
	ZfRoyIGUH20G5aQo39N9ZMICsiI7blDCrXKHI9b7eNfRddd3CEwu/RVZMHVgxnESaUKc=
X-Gm-Gg: AZFdTZd02E4Qqt7HyCjHxgei4ttrJmiyX3f/3tCscdsMcjpEpnFfOKZ0+nqKxNryDU4
	P0QdGl4TFkojBUTxwqYcvcEpuYQ97i18uD4uzvHaCbq1ljYhYToEVMc6cI7ZRkh+Bp7fWHS/STs
	e1CRwojUjeGSz7+chhhjrxr558aDRJjpv4bcQeA3wkaA6/QcQA9YBdObVVANg7po7Fny2eo2woG
	9TB2Vw53XH61bldkRRwK8I8GW2rZQCiS3uw7CacNvJpJGi4WLLSbpJxfAnDkvfw/f3eJe5wLoUV
	rkBkNlGLcy829pSPVWImuMXvsPrS87bvJx1LhfEY7T0wVCZCz2OMa7acZJIAL5V1FhR/haivwUE
	Dl2QtcV/RooqhbYJLwE21VT2t+bd7s7rkXGy6aq34Ol/FWOVk7+YSu5xqAQBwQjQP0k6H5R4S1a
	CuSwfEXmNLNw49YHILotvwy69W4ff2ZUQ7x6dbz8z1rzK8ZmkfqZV3FMTR+gh4jA==
X-Received: by 2002:a05:620a:4041:b0:93e:8c7a:bbf7 with SMTP id af79cd13be357-949ba8239d3mr7523834885a.10.1796201367362;
        Wed, 02 Dec 2026 00:49:27 -0800 (PST)
X-Received: by 2002:a05:620a:4041:b0:93e:8c7a:bbf7 with SMTP id af79cd13be357-949ba8239d3mr7523831385a.10.1796201366888;
        Wed, 02 Dec 2026 00:49:26 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1130456895e9.3.2026.12.02.00.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:49:26 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: report the right dev_name before the device is live
Date: Wed,  2 Dec 2026 09:49:24 +0100
Message-ID: <179620136189.6287.6119785848166482195.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201142649.900883-1-rongh7426@gmail.com>
References: <20261201142649.900883-1-rongh7426@gmail.com>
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
X-Proofpoint-GUID: _gOtzMNhu_9e2Np8Ym0p_8z0GWYswKD_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXyNfj8qIUsTg3
 GLV+Pa5HZI5An8iXXMd/3y7aedHpgbiUtAhTiM7EnT3DFfaVQq/6ENl1TMbKHDk8v+7GmUVt2j/
 uryIr+lrF6TQlt9ngJPVK8Li7ZtjTUI=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fdb98 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=GLL8IEqGTuAPwJzE:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TTez3qQKwk4051itXFgA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: _gOtzMNhu_9e2Np8Ym0p_8z0GWYswKD_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXzY7qEIrdDzgR
 z3v12QBFKfhlADjtye1wPheml3lSsG9cKm5ROs7q1e/kU5CoJbTRGk9FTkJBFo948W7S/85/QTq
 9enVyHBnqIX0+RQc7pPC4k57TcmCR5QxcQ1z++iTrJzxl4A+5lPaTO8CDp2i33qHU40s8uMCaHi
 uUwA14KKtqfRvHrGmA2RRG2MSYUYfHH+CZLJElBCfXnZjSEyQd7gQe03doZcN8PQ4FW1ASaehmF
 Y47B4KoaGOYs9qEwbZ3Ac/wiSTKc+0qaQGNPJW/RNLZla7gK95tJynAvsZgbOmpczWhVDmDKLfK
 3FzVe4nKVyrQlYmh008aClNrul7nI1r9RlNnG7LAWqVsWfNLb1Ux4vcwYuvirHo36zSSf1gRaKf
 V3rMRRs4ciauV0JD0aS5MV6cERnDTF2es6vN+0pkTe3KbGAq5VPF2rQF9DSpM6p/CzB4joCY/cp
 SUxNivW5ja+3A2dmgTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034


On Tue, 01 Dec 2026 22:26:49 +0800, Lin Tzu Yang wrote:
> Until the consumer is enabled, dev_name_show() prints the name the
> platform device is going to get, but it uses the gpio-sim prefix:
> "gpio-sim.N". The device is registered as "gpio-virtuser.N", which is
> also what the lookup table built for it uses, and that is what
> dev_name shows once the consumer is live.
> 
> The wrong name can also belong to a real device: with one gpio-sim
> chip and one consumer, dev_name of the disabled consumer reads
> "gpio-sim.0", the name of the simulated chip.
> 
> [...]

Applied, thanks!

[1/1] gpio: virtuser: report the right dev_name before the device is live
      https://git.kernel.org/brgl/c/232e5dc3486f9aa4286579e9c490cb31e34d1bdb

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
