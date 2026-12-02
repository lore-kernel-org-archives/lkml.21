Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200933;
	b=1TXHJrV7l87RRcq9rCy8jqYT9Clrg6wBVaqQWBTxOYSrJZyTr9hlpjyDM/wiScwswpXV
	 D9hEZ8nnE7ukoKQxpBV2Xqm0faTzMhFwGAWiQEFg1kPJtVjMNT3gRRKxVkx22HqYp+a14
	 k7N2QhYx+HNv1/C0TV3jv+4ckpRrs8W89omyXXEYcapbz4jmT+06CJlSB5hv+XBJHT1yR
	 jkA31VE0bS//NccQmOUu0+HWDyTPr7oJHCpzFhd/81FCYO89GMr97nviFCKJj/HokvZOf
	 9RPN4u26AtHYZDShah+eG0jVZSOTJ8ghlR5bR3I9cDQ4qWKDJJiFUREuQbBLbpDnLeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200933;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gWqrRO/RvVomx2y6JLQLttpCcKvBKt55H0KYqnOG//g=;
	b=gc8vqd3GriwJkTVGEIPLV9HHYmkgTT/HE3mf9Dfq2MrS81ZgpQ2n39aHMLqwB2c18i3X
	 ZPDMh7XYp9SE/eYy4PurX5Go+wEhW3nhxYmB1sOTbxJnHzzQI5HjNZn5Y2rZFfvnYHJK4
	 H4z+DaRuJ/A2VAUbgIjY1Apsy2EVr0ZT77mRvyliygH1e3qmo1IPOzfSb/vQ/fnwTuZ3U
	 lJb7kh6IqAsm4ZXH3NBXWwa2zWQPsKDiv7jXYuLd7giBMdpZp/UaNUWcRIQmgcChqC1DD
	 5FRcrzz81mkG8+sOA9OnSWNZow3VmhBhwvt4Y6FkFr5NqHiU+wyttB1cbt3gWlJCWUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dXFX+q1U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DoUW9cb5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDC3606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CDC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dXFX+q1U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DoUW9cb5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qBwJ1566313
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:42:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gWqrRO/RvVomx2y6JLQLttpCcKvBKt55H0KYqnOG//g=; b=dXFX+q1UsjNoeSmL
	a5p9mL4jRWFHxtRSacDieTGRX+6LoDWnNPiiOm0yldTNelMAHVhnoBQvDwbOo/mA
	lCmMmK/rdAL6K3Div+Z32Q6UKZo11I8OJwnO6LT4N9CWdm8s9BPW6lLIEE63Af8z
	NhgqW7hjc/qyOGzyBadjiW1USom1Tk4UZoTf57HHfPBG6cfi9cXdQqvuKtbeh36F
	XcmSpvCtJjTj7FnkoodssgcLTsrKCQCIWkKtoYX0RToYStyk6f49AW4EuI0F1b3v
	V1PP4aGifDE0Tk+vRUAvOUbOUmaIN4lTnFfIGh4Czw8Khm4og6XLFsIVX3N2Up+P
	1eEwRQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8akcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:42:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94970ad532bso1261443585a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796200930; x=1796805730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gWqrRO/RvVomx2y6JLQLttpCcKvBKt55H0KYqnOG//g=;
        b=DoUW9cb5O5so5OAd2v9gH5XJ5Dc9yybzOddpL/TRpcIBdX/hmnfU/VwY4YQyLIpeHt
         ov1HMJ3tUG6d42qaUJ/tEm0Wewt57gPZLYbm9in4wLU1gSQHNHKmTeabgbYW2V8adQ38
         nqw9MbmFb4NCpVrtagcZMWr3v+MQdaFRZmyr5CAVTZCEGFpOQD8uZ94DrAjELQmNn9ad
         6SLc2p8vLLns2pg/t25jJA8tRtASuj6uE0H0TbVXTrmEM3FElrKiGyPoadU3LzJsO5V4
         vSqfX8TXkLmdKOly/Y3WArq8FVfAJw+Z69LtzsBnWf/MFxbdLJxT2jCxNbR5fyiP5D2E
         idpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200930; x=1796805730;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gWqrRO/RvVomx2y6JLQLttpCcKvBKt55H0KYqnOG//g=;
        b=AP2AfKArFYNEhljfAjc8DugULTtjD+1LGeGBsxbppEoCkk6KipYndTtRFZKQHEKg3w
         Ep/XIzfQyoDLNDyo1QJz17tBMjpwJ5de6QbF7yuahgdegRhfzT7GfxiiJXJazZPrMi+1
         OfjlHU1eTLq3mGjjZfobbbLLZeYdMHKc46F0K3JIx9LJAL/RE+RW8TrbBVwJQQTHQ+I1
         zboExgq1SOpmKJ6BJHOqheJ4I0BllKQa3w7ywrxMeU6BREDrIibJQSq5g8LfnfnZN4hW
         DYEdT3KPxqDefOD11Afq3bwI20B0uzRZBRARdaf6fLk/7XmflRLvqsUNri+mgGVjhbLh
         mhig==
X-Forwarded-Encrypted: i=1; AL+hErEsDchVGEWD4X7VZ/FraTlMYq7s5JJ65BCCkOMvgtwOJFN0fe/fR0szDtxZqMxeJ1w/+mypQIMgrt2tqzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vwiRKOI8zeoIRBVJmwH/0xCLYjzoT0NgEAbvTWNFwN0FypeeU
	cQQrtiYau6CtCRMLEtM1IGJB43L5JuLU2K6+9s6Bg9Mql/7uiPqkBPkawVjPuIzXIEeWvrwlpmp
	khD2prlm0m+K66mAOX+6eg+22jHdZue7Q/lzvU5Jx0v6tAs+ej0t3Tz72gQqfBeJo/1g=
X-Gm-Gg: AZFdTZexGBqw0LHySgk3hY/rf+zHoAxEG0brxn1PF7atX0R4p4K4vw+2hJB742y7NgM
	V4ngo9vIXfT4ZifYKvvHemESVE6MrIfi5fYyqF3bS6fsPSRfc577uP/sT2DDplHDYpTGlZ2nGKx
	Ml6xn5qe1FswQ4cgqGHFczg33VEw5CAb/XbfqmcLPsK72otgpeZu1HPl2O0FbYLtbX7dULHk502
	a6DjblNe/nuRSmEJfNtv3DiqqweNR74DXC7LR/z1jBH7+xIXdK24jeroZ9HV6AWMiTFVE9D6K3f
	H9Xs7pju12kXanCfaUdYHmgVLJzeCfsT2TVXnKoid1rR5UjEgiK8UCUdHe9pg7nZLsadcjqr2u2
	aGcV1b138NHqC2j0t5wYqXp0s15eTbPj1nHLuu9dwgjTfNfsWKLUYUMApWUaWInJHmKXnxENvUJ
	YP
X-Received: by 2002:a05:620a:40c9:b0:93e:c12c:9b6c with SMTP id af79cd13be357-949bab4f742mr6950527785a.71.1796200930322;
        Wed, 02 Dec 2026 00:42:10 -0800 (PST)
X-Received: by 2002:a05:620a:40c9:b0:93e:c12c:9b6c with SMTP id af79cd13be357-949bab4f742mr6950524285a.71.1796200929768;
        Wed, 02 Dec 2026 00:42:09 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87048133f8f.24.2026.12.02.00.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:42:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] gpio: avoid undersized array bitmap in get fastpath
Date: Wed,  2 Dec 2026 09:42:06 +0100
Message-ID: <179620092227.5511.3924706814819719823.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179599846717.10686.17869004160600605139.c258-v2@gmail.com>
References: <179599846717.10686.17869004160600605139.c258-v2@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX0or7R8fWdYcr
 dG6qfdvrIOi746pTxForgDemTc0rrsvGCeM8NBoYiaXZ611jNtnf/imOEF0mpkxLTiAH1pehY4a
 da40WnNogId2YPSGSwdrLcADeEThEZI=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fd9e3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=6I-L-wE92vNqTxdErCYA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: nDWwSvUkH4AyKHWouchkIxGMmC2tDIzC
X-Proofpoint-GUID: nDWwSvUkH4AyKHWouchkIxGMmC2tDIzC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX48BexF1tDP9F
 ZgMTiJIRCfr4LBqch7jkPVjf8oXRX60Df8pVY/tAQ8Y/aaUl+YRCxpQl/HilAYV+q6v3GPdtlSN
 Tei/TKyABv/ojS7QpSrDRV8S63ZXgKHcPByh6lrfcKZCRsWsCEBwab6u0+l0uDctUCu5FdgBQjt
 YUMtkPYbSmnZcx2GCC8RjCN1RcJrxZ/3CD+7B8M1LcIEt6rRb4hERbSiQQrXhBbi0E7S/vdeS26
 EmyXrcswGB7pplLlRwbFoOubcNf9jt41Hw230CYplJ40x30lTh/Uq13v9gvhZlxzm3oHrWtFzyv
 wYIr0M386aBoqVyllYOwj3Oc09z4SAmcUisQODa8HWSPfFKhS+WLmFH2BuWScqrjrODBs1P/VnZ
 aXMmo6jrtPub/UcQ+BLkZpIuG/StCEsiuw6bs0WA3RSFEiwwp0aE2ZObV5AOrsLID7toglZi7Ta
 CjRHKCgEKOOOCIMSqIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020034


On Mon, 30 Nov 2026 09:27:47 +0900, Baek Kyu, Kim wrote:
> The array get fast path passes the caller's value bitmap directly to
> get_multiple(). The bitmap is sized for the requested array, but
> providers such as gpio-sim process it for the entire chip. With a
> 128-line chip and a one-line array on a 64-bit kernel, gpio-sim's
> bitmap_replace() reads and writes two words when the caller has
> allocated only one. The second word is accessed even though its mask
> is zero.
> 
> [...]

Applied, thanks!

[1/1] gpio: avoid undersized array bitmap in get fastpath
      https://git.kernel.org/brgl/c/f8e9a003d08ed0b0d536836cf6dec454eb544a27

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
