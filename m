Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333081;
	b=hIOg/fAYHQW5xKyFO3aNvHNAnCRzuyr1b62afi0ighCtaPYUzHR8pH89vuQWL4/WN+OS
	 QCgYvQgnnDtBBgrZ1enj9fqOVkgjRq0nFPm3m6BVbeKf6HaEDZLI+rV6eDastxrMGaTdI
	 DIooRmNfF6mPUq6lFmuh8+vdnkvexAF573rUjx90Svivhe+svDpWAnnzmm8vcq2wsL/Tf
	 fJ4AWz2EaDK568TbAW1Sg8UUkfi/KL9NiCi95byu7ZLLFDEPtr5wCFFvhlPnSidF+Kwgx
	 FbmDpo4q80qFb260kOs9GC9uXYZGXR2rBKhTvFLWWC2emg4kWuEi9teGP3p8G8sBTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=;
	b=nAa+Q/X1r8AJn+uSFTLUHVTJBhxizF8dZC4vJzI9irA5FleAY6T5YKe5uDpd/tVWYrsB
	 Vx96Gpyr/okKWF9nWMvP6farYdcNOrsZsRyyDdgIYf2Yj043i2dioixfLm85TybvutHuA
	 Mwo6KXu749jqU6e+kjbP3nc9bjrWHe2Tab/JdJU/KEw1arM9uupC7+U0QO7YHPyXFxG7s
	 hGeigX6T0YiZKmtytPea3UoVnpVtG8ZPqLWwCw7ILfnpztwh4ayxM6S1gIp78Rj6JKPlw
	 l3Hy8eXHmMyl1q/CfRSceCCUGEMXUOKhriyTXUrytWW1SyttkkjSzskm9DUFuCp/fxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i7djUcy9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a5CIqi7V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EF1606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EF1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i7djUcy9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a5CIqi7V
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Nq7Y2932534
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=; b=i7djUcy9EXanCtKZ
	0kkkKTkjuJLEuLsTi3pjLPSkCNCE8mF6jng+o6LTGkHxQXHsHryox4VUoddtdEr3
	5rLesD9fc4ZQHd2w4lZ62+QcJhkBj/kU7iBfBOcffPnCKMyWmw6oHpFRuXUXhKNI
	pStlsW7aa3w/pp10IBP/FEpuGCkhmRIeOFiga9TiOoqV7adhfjUqVHA24LHjPGxk
	XPqEqKwb36wvT8tWc9NRnaWdCzUh5xTxwUWZHmCP6KdgvY8b1k0lXwGxi+7zhBWB
	AA0TwkWNVCFoG7FwezRWHAeRU2oPze4NaL/88xlPg68DT4aIwKTfE2vOFIUCN9K/
	TXeRfQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51x34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:11:19 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso1502791cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333079; x=1797937879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=;
        b=a5CIqi7VdgiFiaXxxXvvIHVxe0oZ1uy6udQfxj5JDmuBh4CKjqu7vE5tyXYNuL3rbq
         vz0w6Q0NF40q9uAsNVae1fCoHqwr4ELG9JPZbD/vQ8eRJcktdk4XpcyDwjCQdnGNQF4q
         lG+oOnBDH+QW+tG3XBBdsdWXJGL+fRTx3gmYL7PqqPd4ALxJfJefHGeuX1wT74GiUGrQ
         peTdyfRLl9HibtUaaWsS3uwrOZsK6AXz3JeFK4a727oO0GXsMdkI1X7O+fxAIaN/AXHh
         eSKYXu0nGC3Y7oCahmFUPqU6zsT0xkTxAfmq/rkN3oKcx6Ps0a5FYBDIH7VZRblfjrKT
         efww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333079; x=1797937879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=;
        b=BKx4oPJ6eAwHv9eVn7gikCqIvpwODm1UeKcTY84sSx2YJwYWvskorFcftyMyJA23fX
         i4RggKeArWkzA8NbEW5/+uLKRyI8vv0X3Upwhh7M1rlkFgUFh6niVrYqlL0KLgVZh/1I
         V9fWw9kYUDxjfFSACnC/0QREsDmlceUSaITZORGjgzZ7ar6BIfGCnxzRWNf7i+m1/TX4
         8NF90o+D/Xnzn5EK/Fnn+oD5XdXjbJ0T7ErtQbIjDV3bwIsFwC4ydHmHE4YoteVOXFmw
         BeKDYOzubdgNR07YPe6NMm7jJ3aP5Wsn461yD4+BSlrbiUfHnk4wOqXt7iYuR1W0qTIK
         vNfQ==
X-Forwarded-Encrypted: i=1; AL+hErFwRB03uYiaDfZL1e9O+wbEJ+fWTn4j/YMPtYoyBi3yPcvHHTJEj+rFAk8V2F3AN6QcKkUVgzMbSRQrDJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFys7niYOAUzuL+9XIXp/FEAFIFJDkAPHTCVnW+uGEAyY/nUwuI
	/Bp0GBWGQm/PuX+5CYeCgwRaONdUOiZItuRDB3SUZaHrLw6OQB8et+PciDeGcX/+LDET64Y53EP
	wJW7QRvbJM2ynqOSCBPQ4DlSZD5LZnm/HqCKHubEfm025T2tAsTS24XsFQVM8e3XikAc=
X-Gm-Gg: AZFdTZdaVj3ZjdKlsel8k+zXEDlzmNq22WQBv3wHI3J+TK+C11Ldu0jo7g8Ymg7aXG4
	MKd9NJXXHosgjg6kEpGLo1XNF2bNI9Rzcljvv2xdheY5A1c0RF2OUWyCDzjKLhO8Fm5yUU25mpP
	aItqtUJ8uwq9Io7CPHvOL2L/am7W6aJhXMrXy5m+JNoU3JJGdEJFwNOeE0Av3QX6orZysA71MWv
	HBSma6uSxd77xKY8XHgJDJnTT/5n1VMgFlEl/sMsft1JDDGYT0TYgE7+9Q3tVpZ56xAPPk/NtH3
	Hcwan2Kc9aZ9LiH7tk0LCfZqstO0hr2YwtXpuX9eMdAFQ7IaXpZZJooFHwKMbWMUHO/AYkV50M6
	sP0AVsWTBWK73Uy0cA49b3Fur6ydspKOTtLD9UJfBqoaddfOP90AaiJhIyFKp5sUYfwuvu2g=
X-Received: by 2002:a05:6214:acc:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-92423b55f8bmr44106496d6.4.1797333078699;
        Tue, 15 Dec 2026 03:11:18 -0800 (PST)
X-Received: by 2002:a05:6214:acc:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-92423b55f8bmr44105846d6.4.1797333078199;
        Tue, 15 Dec 2026 03:11:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm581903a12.28.2026.12.15.03.11.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:11:16 -0800 (PST)
Message-ID: <9867a6b8-7217-4625-8699-31055a4efb4d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:11:14 +0100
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
Subject: Re: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status
 after power-up
To: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        Josh Pozzolo <sweatshopking@gmail.com>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b212057 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=qIHr-xOVDqqNRcy4wPIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX5/NIu63idTeh
 lvWUWrzAGCcOt9CrlTVo2AJR4tCjGq7ksyWeWC1/F42R4se7h4IwEff6UgyCVP/E/stS5BaoP4z
 Fd/Jtqt0fCrtzlfec3bUik5G4EVWNt/VH7k7+7SutZW3VPHmYUXJMqzER3T22t0+Hll7jN/HMe3
 FpGD02qZu3WHZESPd1EFjzCKYpTCt9/OtrKwDbxcnGgUfPB+0vKwnDUhZv7iIOdvCffg/9qjoS1
 flBfVRe67lcTI/QMxmjSgx7qb6mSlu76hrgXWz3nmiE0Ro+ITXwbcgOXgF65UMpPLfJiNRcZ2FP
 zeRXU3OpHvPE35FRS/74qotJ7nApo17BH4krtlax6gCeH6c6vj9s/ZbIgtSEbiYvTizOVs5cAvj
 teyor8j3avcPV62pu2ayU6QEckCg9ufOFMurkKTzw7LIF1HcyPTZAfEXM3peBnSccB8XVQFe/fT
 MQR8Ah+PI308rzemPnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX80f2f+ho359i
 2BP5353naZzdzrx6d1ZkHSPZEWhsO6qKYOx9peNC4ZiTMUmNEW9Djwg8iL/lc/q4kvdcFXzx0Q3
 nA/Z5uX9Ww0gDUWC5fdOPD0RwMfeADI=
X-Proofpoint-ORIG-GUID: 8XmcxOkrClNKVrxclL6Gy2b-C3KZSSbS
X-Proofpoint-GUID: 8XmcxOkrClNKVrxclL6Gy2b-C3KZSSbS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150044

On 12/12/26 10:10 PM, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since the retimer is powered off while nothing is connected, it gets its
> final configuration right after power-up. On a Surface Pro 11, a USB 3
> device plugged in with the reversed orientation is then not detected at
> all. The normal orientation works.

Do you get a pmic_glink orientation and mode event beforehand?

Konrad
