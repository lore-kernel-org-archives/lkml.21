Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741023;
	b=CIiF9KQa3J5dg1U4Gw6ay7kuofKRX5txxDf89eYhdYEw+3mzjT7H2a7av/ik7VCcAHLO
	 72mZ1LI5J2uUQKlcqGaL0gXbq+rZq3YF5lzUrP9M2XUuOedyj1RpOATV/oN0ffzMDiWXa
	 O4r/ClMwBJmExc6rNJ59ZUiHs5lJ4mtCVynL1upnIxjU6ipgSiDLZoEnQ2z0RuGoaFch1
	 n6S+j1hketFIxOiisSxdmTf3esmggfSI7U3Ung/IKm9ZWYd893942KiJdqjy8yVVfL+GH
	 AzJykx7rtoIb9QyqjELxD+qVQpa7Op1asttALpTQgZ4kzpraVFu0Xg/kRroXWyOV9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741023;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
	b=QFjKe53RBIJff6A4QUVvF27mCG76wXM19O+E9CEiF1NIA1DdTlOE60jOvsfIUuRDzhJn
	 t/bLBpwYscf3hyi5TNNvFMjSzk+OphZlZhOTGYcDsDy7DQepMAZLf5Ola7f2O/k/t2Xyw
	 11QoirXLXMOhBPDg/VXBnB1SkEzPnriKuOnvQ7IVc7ZIoiiFMlQGnlzgDE0VWxArk4xAV
	 HsXDhK9ojPwZUGwDLpf7Cwtu3QGS8ZHHD5yS0JgZ1MMnPvYX6XfcqTxS+8WsVy4F06t0d
	 h28VD2XCgfJp/pqttTn6ueyjpIuuK3A6We66mHoKTkHwH+d/zLRqSENYvCJfXkxmcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pi5ovCFj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OP1C7H+1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4355B606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4355B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pi5ovCFj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OP1C7H+1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBDW62734360
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 14:43:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=; b=pi5ovCFjUsHQVLJ1
	lNuzuOMlV1KSN0dA2usWUkTS8Ygs+PKrJ2JVJKTTU4TYvVF5kEpmFEWQAQrJbat3
	NBegCDkz7sVRHJ2cOtYp7aplQ97rWntPt8/GWbVHrrS5p/3MvKmsp3Ix0Mr5Gcbn
	SA9q14wFPRN4/i5yqjvLWts4QPX9tvewUmZ79U93fswFoAQmR/DC9G6dwCvKM1xt
	TCX1DGV1f4tbnJvwpR7QTNuFhhsdSPW9m5QoWkSxBatrRy7Effi4Vi6IAhr0hfpi
	C49r2a5+Lg6Ww1B9qMHqXQc+3qhnEhG7+4SZ1Vpxll5+KlSJJKmJsrPj+a5N9mU2
	TfDdsQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4h8mb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:43:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so2353585a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796741020; x=1797345820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
        b=OP1C7H+1NPEgPGbpUFlRyMhPRhU6sVMLJKwTB+jOBSBUP7BRB+gzU/sJb8xgnr3KCv
         wsSzvE1Bs+Oo/+cQPRGWhIV+KFn4AIwoiDjRP9eTETtJvAxpY/fvNdk3Oh/0Rti3N5lv
         +5Z6DzS2CmugPnS/ly9fsLceM/enC9NzCE6gAtvd6ewRzMhWko+773Tuozn9a2k1gaPv
         tFGswB6F0LDnTjhgj5dRjhmaZo2ekPt4910AVDyz14gtu37N48o7Z2URX0LtfruYVpFF
         WTOf7syfQAZfi+ZjQFEWJ5ylGCgbzhgqgWSN8utb3Gpw5RmlFGFido2K7OeK0Zy9xKGO
         RfZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741020; x=1797345820;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
        b=R/SDuQGQC+cIqsrTbIdMjUejfAQKdGE5l+01PG5QLP5HngGsURFy0GjKUGRFust9dq
         SGK8HkL+VC4uJ8tu6QGNttUQGzfm0dp82M8Z+1OH3rikijN1w2j/AMYHGu28XAoAosRw
         Hc3zedPJifS5uu7OEvyIgQoyv9zfGYi4L2W/v9TQv7oltUdKCXnvGti0BVpyjU1u2375
         XJIEGPIgYKNY2QF42qjbMD1aBFHGQpJkX0t+9ypx+Pa9Bc2MkcyKX9ymuM4ntRcLz/nc
         flGrgN0fPcUn4YdxKQY8Ky3JvOvgKmszSSh9mlhBeZotyXN8vemw8uc3zuSHW240H51d
         puRg==
X-Forwarded-Encrypted: i=1; AL+hErHzZl7+RB7c+kL7QQmXJi6Nz5WMmfIYvAdlbREOmd21GNJDSkv50Sfk0ANpZQd4An6nT48/gBvDWT9d5CY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fr0Z6pqXrHGIgN0m1JcGpr35tGkkX3680G5mPEOSre0Mp2iqh
	vTE1QDNsIhiWxNRmPDul0HrTEP9p7UKBOYM1QjATJAlGOJMbGEH6l0zlzAOS5k7Wb8jLo7g4jyK
	CCD/YxcbxXfV3IaZfj4aTS0DJ6nva+cxzbDSReJ9z2LloVSJULOYfcFcClTL5qIMoUuCWP5z08Y
	U=
X-Gm-Gg: AZFdTZe/lC2voxSERlHjs6ebUO9X5Ugmj/AyuDdG3r4DpRnh3zoNMFoo1D/cZpnjJws
	WUoRVUYELFbALYt4ubxnwDS9T/7SvW68p/1m3JxD7c8CUgBEl4S0x3lajBG5Kpqk5OjzJSGbVXj
	VnjGS827EFVZaGQIKjW6QQUFvJDN7TxRJWHnYZc9Kp3/phkeIn2yxkE346F+KythIzfk9iUKL03
	3NkEPpBD8r7G9s879eOQ3cFj9buy70O5sZie7E9LepEMeIUSrAFddznF9dFVtI4rJtiEN9dtFrV
	uHrHzMjF0cmRAsz9DwIhx8/tP5AZu+CrVbQsLeX3LVkeJFfoqhROL9v9oUBzsFFz/My1Gtognbi
	HZSvxbm2bq1JtjYNQZYCHzgaKhGpzvSeT8/1E/wgC96wKwcMH0mq5+fsXPoWqlOLvStMoItSmAT
	NPnDEPGNyIb6sXSbgYNBKxkPr58N+hdXfrf1zpaB+c2kKnwwalPkesxzMADOanzQ==
X-Received: by 2002:a05:620a:2a12:b0:949:8106:3ee3 with SMTP id af79cd13be357-94a82f34b33mr2086094685a.69.1796741020248;
        Tue, 08 Dec 2026 06:43:40 -0800 (PST)
X-Received: by 2002:a05:6122:431a:b0:5e9:731b:84f3 with SMTP id 71dfb90a1353d-5f01cfae391mr11411232e0c.12.1796740590599;
        Tue, 08 Dec 2026 06:36:30 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b07dsm30975287f8f.30.2026.12.08.06.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:36:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Julius Bairaktaris <julius@bairaktaris.de>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: pinctrl: qcom,ipq6018: correct the function list
Date: Tue,  8 Dec 2026 15:36:27 +0100
Message-ID: <179674058505.49565.12927739842944283045.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129175957.2591505-1-julius@bairaktaris.de>
References: <20261129175957.2591505-1-julius@bairaktaris.de>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MSBTYWx0ZWRfX1Eg6wxqWU4VP
 giJMUbqHKWShy0bPGsJKaKcXPErtB6uxQ+Zlz50t/17Al604NHkQkK0aDudSa7d3KAIg32EIYgD
 Epf4YgWEbD04pIa5CC/SZgCo35bNZN8=
X-Proofpoint-ORIG-GUID: KZ_N2swuep5NXwMV1Yk7IrEi65ZF2bWt
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b18179d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RKUSohFmc1ruLMJGSaIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: KZ_N2swuep5NXwMV1Yk7IrEi65ZF2bWt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MSBTYWx0ZWRfX7P2BufKDJraW
 raoIWpIBiZqTHM83aVR9NCczM55YlYTWrYszLSuMpAKent+nmEq2kXAZOOmic+32/J5hfel3jmC
 hPg3sAHnqCxSWVsp+OtRdWOsLA873XhD0Ym6uFx2RFG5Kb8gaERwkix73YA61JS50Bl9E0Bbn+6
 714lG62zlPX7th+hKBF02HKweqNfAIQPlZ4g4XylNmzu3pwVyTvhl4XFeNyJTP74L2z7fD7TGf5
 3l1NKjV02fbT3xbLfjj4GDQKAQZUP6N9tv+Rwh0roniO3buwsdyHDJT9f71C0KywzrxtnikTFH7
 IHT0+Nk0sOJihzkBx2Iaa0Y3cOirfhLCP2vHaGOqAz8DPeqv0L/GO/AE8y0g0uP8oAvnSnOgODn
 k1RbXOAiUlrU6W11MzPc0Gz3sTB1rViOi/Jn0k72OnNlm6MBfkfFwgX6svxplPnxeDlsduc9UDY
 E22+7eYzDMlX43+gKRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080051


On Sun, 29 Nov 2026 18:59:57 +0100, Julius Bairaktaris wrote:
> The function enum of the IPQ6018 TLMM does not match the functions of
> pinctrl-ipq6018.c, which have not changed since the driver was added.
> 83 of the driver's 122 functions are missing, among them mdc, mdio, the
> pwm, mac, pcie0 and audio functions and blsp3_uart to blsp5_uart, the
> eight qdss_cti_trig_* functions are spelled qdss_ctitrig_*, and 91 of
> the listed names, such as cam_mclk0 and gsm0_tx0, are not functions of
> the driver. A board that muxes its MDIO, PWM or PCIe wake pins fails
> dtbs_check although the driver accepts the node.
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: pinctrl: qcom,ipq6018: correct the function list
      https://git.kernel.org/brgl/c/fc34af9c3fe33985169ef7ee6cc46b6c2e6a5c7a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
