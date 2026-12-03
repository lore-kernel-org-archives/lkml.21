Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308277;
	b=V8oIOilATLPtH1Jot8qJDg4RbqT1McFWKQ3JYIP1ds1sd4TzX22i8Puoq1F+v949rOlZ
	 62jR66DrcfWTLmaBuZcUHUc4aI5wKISCW2l0UQ+Ff1wji7EwkcICSVqNk35j+XMaM2GlA
	 u/a/B2VZVSe4k6c8MqZTUZGcqu3jsUAUK2xXtF9SprRKCsTXzg6uWV0HyemAI+v7YVGDn
	 Uh8/Ry8mtO2D+AXQwCQhSW5945RDz/qplnMQ2M6B6rgGs+/CEPHJ/gPAMdQuMLReMIouE
	 Qo9qEXuG3sYltIdMOI+UuoKEmPdFr+/2Y8UIbFrFlE5igRsvInyQ8cF4xA4TR7i9U0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vYt3azT3Jfyxr67YOgwzLemteZ1GRS8zGEGogzZySu8=;
	b=R4y4m8aEsSr3zN/6P+YX7MgPzUDJbQRdEFWp57nGnNAfajE+hsT71PlZDj0zt0aOOsPr
	 22I04JHWk9Id7+9z+vn+pfqwXpfnYT26v9gs+Y9EfFGnssTpLrijPhZ/i0vMg7r/s2+nl
	 bhlx6Hzu9DKPt0eVUWTXGMFHV3tXHJ/+aITkf3pT3VRISkO8cKkuhYQ6axpB6ViGSpGPq
	 dYlJslcGFGPqw7AeQ31Jd2ndFRZwz4FQQhc1IvmcBj8fvVZdKP2wnvHVX/3ohZ2Ulb0GJ
	 Ah6iFZe+QkslKCdVdNrGpVE2qds7NX+FO/gMpbBkNk8Ii1RwtcRDnfSI7TZDKuY5jHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B004cTW2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kOZkioMs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B44D606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B44D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B004cTW2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kOZkioMs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAqNI3226763
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:31:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vYt3azT3Jfyxr67YOgwzLemteZ1GRS8zGEGogzZySu8=; b=B004cTW2KSYhU+Gy
	/hLaE8owKSx/KFt/9tE52AaOSNIhbZRMw5gVNAvS6gWLmOOIGrMJAzQy3xhfgZnT
	AAjLKstW/TK357/Qud+plLxocI8KREi6ull8Zg+2mNPrjMmfXX2mbH8PR7gnoJpo
	TVhwZrike6JI5+xNidic5LuxL+C2slBewqkx2HJN1wBjnza/htwvEfzOlLj9riU8
	Cx4GstBars25Wx1yGnRCTebxthU6OCetbJ1zc99QmjCOc3QOZXn9jCjIwD+x6Pia
	E9BoOh7bWuMo2N5T/OeG+SeQaJgI7Qi5vOw2BgbvvLOxdOBneztbg3Hcr9U2ZRP7
	Vuqtzw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga85t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:31:16 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b502255651so229102807b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308275; x=1796913075; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vYt3azT3Jfyxr67YOgwzLemteZ1GRS8zGEGogzZySu8=;
        b=kOZkioMsOAEkaDxVqOcfc+xJUf8+MzumGlHxbH5O3egZSZh5JKuWxodUREUUpvDZDI
         CSpJlHaA+NPzUfaJKniNd3lOlN80+cpx6vFVoYyB90lHdjbNyCDSaZcBX4QFO5KXqv4k
         d7VCEl0DfyBKhqzEgmN9dX46xAblwbB99XZUqJ1RD7I28JvjnVi7tgEs6ugx1jDNxJGx
         ILzQ31tOsnSdsTOkHLAnDf7UkeqBlWem3acHhvEwWoHqM53IQPFaLGE8GhuLZesLSPXp
         g5GP/OwIaqbeEJQ32fwNl1yO1RKNISvyjqAFa9pGsHw+8PLAfVtoJVWS8P8TG4jvBbuT
         BSCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308275; x=1796913075;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vYt3azT3Jfyxr67YOgwzLemteZ1GRS8zGEGogzZySu8=;
        b=2zhGXgoHy9vJeOTq30QkONsTImunysEdxFORzFB+ZJAnQYKOwcNL88kujg0ux8aBDV
         0F2QwmGdGFdo5XJKZ+3s+iUS4elgCc6x+voy8D5AIaOewIaCzmej+tUsJXjUxVQMnNRc
         0QwBqLbBicuQRM6DvGMbVpbNeYzcb+tv18O7WizaxsSNOlUCwKrHFPqCokxNNLK22+0Q
         U+UlV4KkH8003dk66FvAqMjlAMjAuEhXqn3ucESfz3zmRzUC6V1s34AZOLuHzpVQRq83
         Fc7+uoqPSOECAtiDDiSG5lmK3NkDiY03dlBHvyB0nh74436WBG1w0uQZ+kjBM5V7OVPc
         kdCg==
X-Forwarded-Encrypted: i=1; AL+hErEzRXkDRjh1zb8hGe725gC7K8jt5OC4MtsQvsPHB8f5CJOWihOjANdUXf2KdFMM+qZquW1mOGWoN3Wl040=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CBJpOVvBtfu7PdsD0ArqmJQX9zHn19j+aHwXtHW/gZNEi7zMH
	20MkgN3vlLCKJ2x/Xsee0qWM34AHrZ/zJXZfyGwQ9bpeDxQmzjC8vm5eCakacc8rbIY1NejOlg0
	4hW+WP6qp2imNYvv5oOFyfC2IVbpbV/OvlTmzA5xlZu8z/qxHhWEULr/MrBj8WKfQBOM=
X-Gm-Gg: AZFdTZf2SDywE5ebAMgaMhMI4gsAB8hPfLyiqUaIoSlPwg0M/GPnKoVLQpl3rHg9jMV
	M01APIc0jb8ENkzUqs3y1Nj0eL4VBjOTyomiG9IIOyNHjcI76Ed0RR7Cjo9XyEydGLaAxtIYK/7
	zdxDCw67RFls5yiikPy/ak4g98bPG4LrCN1SPk1JhrFP4o69lM9Acn3T/kDvPTPfmF60TsxSczF
	TuHt+Z1CQidCE4epE8sTwy3Vy93P/SpHMkwEE0z0h9WmLeCykOOxcYQXARAeXeDFLmXqgPGb8d6
	6ZzQyQCZYJnhpHH4Y86tM9ARlZY2IDFtx0jaKeJl6ispvGN8aTOSdQd/REf7AxEMAdQnLbzX4pY
	LirCPwS0PN9Uk0gY+sjIez0WHc9IHCnIhMRMQ+kIER8wR8SEFtttBjtH8XOLjNPs=
X-Received: by 2002:a05:690e:1916:b0:67c:a46:f448 with SMTP id 956f58d0204a3-67df44330e7mr15767024d50.72.1796308275167;
        Thu, 03 Dec 2026 06:31:15 -0800 (PST)
X-Received: by 2002:a05:690e:1916:b0:67c:a46:f448 with SMTP id 956f58d0204a3-67df44330e7mr15766990d50.72.1796308274512;
        Thu, 03 Dec 2026 06:31:14 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm86840377f8f.8.2026.12.03.06.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:31:13 -0800 (PST)
Date: Thu, 3 Dec 2026 16:31:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-kernel@vger.kernel.org,
        Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Subject: Re: [PATCH v2 3/3] spmi: Don't export locally used function
 spmi_device_add()
Message-ID: <num7sm5erjg47tbfa6bsualzne7dpt37zxwwo4ue6fp7tperma@ilou4y37bh2d>
References: <cover.1795703292.git.u.kleine-koenig@baylibre.com>
 <534f8f3eedc660003267cbc3c87967781a90fffa.1795703292.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <534f8f3eedc660003267cbc3c87967781a90fffa.1795703292.git.u.kleine-koenig@baylibre.com>
X-Proofpoint-ORIG-GUID: dp-MA-87RaG4xBiiMX_rnr36F0LA4Svx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXz9Tb35ThcuZF
 b3k8SZ431b7Hbpn/6b4wUNyxyDWOqiOV6oGrVS3mYfllnUaGukGfm2Fr3bsENRRNQGhzyraUpND
 lw0+7Ox3rbHdM+yQtdVdmG+BrmQA02e3+7THMI9JDO69UJmoyOHW5Dzr2SjdwNe3rOd9aTn7Rbh
 5V0MDAKjflh+ZVL4xZzYI2Fb5OnhuVe1W8eLt5eoPWc++6lXOHWAqxIDvMGxB/uaLM/B32hCPHO
 CZ4k966LvlAX09NFGK8e4W4ZsmI6bqmJklE8MEOKlNbnv2lENMgpP5mUEdpp84ZMBQNqL6KPY6F
 z0HlwwBbIEeS3RdPAP6+mswDNCmGeKhSoEXZRi4CqBn78xMVo1EzVcrrUGoUTle6DGzc6eFoJmT
 ut7Bqa6fdNkv+vOkVgiA0wdShcOd66n7KtY4RRPD7KMhfcDee3rWgETw7oNhOU9G975bX9O3gyz
 jzeO4Wlb1Tj9VY7ceBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX6XGVJ4+E4OOt
 LtkNwzSwND8fHlRK/Bdz96vWMB6aUog27ZRfhKo8DiLkSBkXSCsX7M0/QEmrxVVP3haUnHTGPgW
 eYsnvU9SGy5QUquMQaimir6t4Y/otCQ=
X-Proofpoint-GUID: dp-MA-87RaG4xBiiMX_rnr36F0LA4Svx
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b117d34 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8 a=EmKKwk-mr3rU7xcqDeMA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=O2Oun7DTmUEA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 26-11-26 15:48:13, Uwe Kleine-König wrote:
> drivers/spmi/spmi.c is the only user of spmi_device_add(). So there is
> no need to export this function for module usage.
> 
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
