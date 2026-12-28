Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429837;
	b=sG9mx7hXhzSJwuCivooIbAAbbx+KEVXYJd4GHaJuLeciUfqvij4s03XEIcPu5YHtGAH8
	 CO2MVD8eb6tHtAII27Is2jHThM1PbLC+IryPxeJoBGGnELLwsZTeRmOOKqCsMi86v4S21
	 fSSyK6fE0l58nCsTfc59cWwkq3pMj8Cd55Dz5rMioh5d+vLMsMWe1rpAwY5H341eEjVjS
	 UUeUQclK8wWx6QE5uVlW3VeltvNXBbbs1DIok9WBRa+s5FdAXHgJ5AX15YZnybzHCZjYL
	 VM4t39A4TishFuuz/sPAitOr3mBF6DrfL85+1wwUJRP5P39RJVqwRpn4TUOis+9MTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 Date:Message-ID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pxfnh437b5nUGkwhcwluT4+X/dv8jFKk9gHpfHOszlE=;
	b=wl6nI+dqVm1LaWzvDh3h5toD7i2P8XqrIk0hxwwBLNjrEZYbue/nygXhVQbaNwipXKz2
	 rAuqAfh3jn4A2WJqv7OgpfNqmz950b56oo8xaIGdAWbHW5K8J+rKcSLv6jdIkoWM7R0uV
	 HQ1hadn42nwTAkf2b3STKgEZ9cTvZOoJBa3OXU1PBimI5I35if/FEf20DyAyAggF5j8nF
	 wRxXxsz9SOXnq2m7NxFYarK7j1J4NweWFfaphiRUvE7APWza1TPnf6uV1GOwsh2UtHa+b
	 P4iea91jdN/Xs7PaiOkhCdnfeTK/ZwHOVj3HrPFsAVgDhPlvvF/enP/58y7G6ECOEMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9gdsjmQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfYQtIZJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB39606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB39606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9gdsjmQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfYQtIZJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS0LC2E1637492
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:50:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:references:subject:to; s=qcppdkim1; bh=pxfnh437b5nUG
	kwhcwluT4+X/dv8jFKk9gHpfHOszlE=; b=R9gdsjmQJAt47bfU+i+6OWKecP9K/
	HOR2TrVKj71/9mBl3TQxjEwLXcsnsGYeRcw19IxICdK+jjwk5oJtIBcgwoGAK6NL
	3E/4lhWgjlkb6RQsuBrvt2Z8LaIcZR9QkFrR/pvbqygGOsHD3b1z5oZjkg9OEJ2J
	gAQZ8eYJBzf5qTk6T0hJWD4iIpQ+bIXYqf0KW4vwoRi3LK6fP0DF9FMzOog2qlyr
	lZm9Wl1rRvE+qObvTMmMFBmLZvylPvuIjASU9dBFG38mPC0+McsfMNQFfIc/v2ow
	OxNrDwCb2MCsXgIWDWfU9UGPK4AfDwrwr4St61Rjeo0V4i76yZ5h1Ut/A==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0ur9p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:50:35 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b92f6a59c0so34333087b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798429834; x=1799034634; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pxfnh437b5nUGkwhcwluT4+X/dv8jFKk9gHpfHOszlE=;
        b=jfYQtIZJ3VX5T9zU4UD39g86vYowrM03KJqSl9MK331RAZcZsjfyb/yd90kaG6CSHi
         fyTolWmSPbU8jcrdd64tc/ttaRvAPHJWX9xzQM6mpfb26FpZ0HTi7g1aBBCCB0XoKCCB
         +kAEHq+8T840wEKHxNQQhlxJY5hjCgvtsZVe+eT2wE4YXu/byRWMGQgVdtqwjFbOqdnc
         TtnmPkKQ5YVFFix00vjqZi1zyoJ++aoZDvgARBX9mxGn2NNNipIKe0wqFuy2hlKDCN4b
         dbdQ0kaL14HF4AbicIgNfDk53MH+3ywwVkdzdshaS/0gRXHbdtK7JED+YpcULPU8kPtQ
         ZIUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798429834; x=1799034634;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pxfnh437b5nUGkwhcwluT4+X/dv8jFKk9gHpfHOszlE=;
        b=RoZZRcPoWXFRpyX4SxKWJ5OIrx0K7ivaK0ZP4o/Uw+FlMhtu3fpffHir/noy7TeyOx
         Wy9AXCdaOUP6aFVaKEMaYkn3MkepHFaqeGjOpebbRjxqCjO9ZQrOJqJ7AaH0vlG5C6GV
         eP3jxlaSj/+zc5+ERHCWDfk3lVmxo5Z5JgGqGZPTsfMSaRQJLVwM9Hq6O4yiyboCi0fZ
         9K1a0fkgsNbzaQeYcEnUHGHWt7FX00WZg9JoOmOxX7nYko8g5ZHNF6earw+T0hBVxM5E
         cbOXVW8sXzIPvJ+aMGCEbhL/CBwP2GuONvHlY6EGEpR/4q8crupx0HpaLVF+uT2MopTr
         mNJQ==
X-Forwarded-Encrypted: i=1; AL+hErFxzuzxe7uYazmd7PNc1qSUVgC6OCj+jv98YHFZFLG5DIQFl4Mka2Hsxb3f3n9jKINlGVofOBVDe9G9yyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg6b3rEhiQ9q47K5basobxmEc9IWGmo0p+TO1XvsgxEqvav9iS
	gFGWGxHuYM3wSLvdEBw7nC2fupt5xh6CpkprZ8eWpetm9miR58P1lTq1RggRhO4RucNsLJOXABH
	zdSF8ZjWT/HxYX8+aEGK1cNitxnR2u6+ym2j8R+xWLxii0yTW3q6g7ky97Rkup/I7o1k=
X-Gm-Gg: AZFdTZciTORoLgcA8pLINyFxdVZEfS0IxoqXJvkXKO7pgMRwdbHzBPISBXp2ltgp7Cm
	vLl37lmYfdNEyFNk8Aaozc4lVg7dy0DHjxVfS2st22BLEj9VxSj8fTH+0l8fp548H11WeJ9j1j3
	tr4eZqtmpBPYX9NaSg2pC2PN4rEByWBoMDWNakGQX4MPSg/sEvWOoFQxZHrVmVbO5VEFa+Stdr2
	d3AVIYp9Ev7U5TbQk6xZ4oOxyyb/Kp6BCFVV4yQ5utWNVo3n+8b18XaBeemzHWtzsSbXDO9Z6vJ
	/OqHcwvfm0F/k9R7wmZ4mTdMT5tn0zq0fa1SYOLRvzlQ46C5hj099ZCiZDuk/3vufkRIim3pwor
	gTPU+YU75XM0jQSbtAQakgdjMB0i/NOIJ5MjKi/HJXAMaKvrSVMGdIEVgm2fTcE0Wt+OR/zJdeW
	UK5BXyaQho8c4H3nENrW3GEmss2GisLZ7EIAMm+Evt+63RTPWoqhlyHC0=
X-Received: by 2002:a05:690c:a84f:20b0:8b8:fc74:f988 with SMTP id 00721157ae682-8b9193872d6mr29172687b3.77.1798429834339;
        Sun, 27 Dec 2026 19:50:34 -0800 (PST)
X-Received: by 2002:a05:690c:a84f:20b0:8b8:fc74:f988 with SMTP id 00721157ae682-8b9193872d6mr29172637b3.77.1798429833789;
        Sun, 27 Dec 2026 19:50:33 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e86f19sm120747117b3.19.2026.12.27.19.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:50:33 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Luke Macken <luke@phorex.org>, srini@kernel.org, vkoul@kernel.org,
        yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, okerixx@gmail.com,
        gopi.kanala@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] soundwire: qcom: wait for the link to stop before gating the clock
In-Reply-To: <20261204195210.3952887-1-luke@phorex.org>
References: <20261204195210.3952887-1-luke@phorex.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Sun, 27 Dec 2026 22:50:31 -0500
Message-ID: <179842983112.9981.590267267747404623@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b31dc8b cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=_dRij9bGa7NbiKAu:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=bgGHnYRKP7qzuTXF1KoA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxNCBTYWx0ZWRfX6CLPSZtYz8z5
 9xKKkz4iHFFpgZyxoKuE4WTE39GunxIWl8h4DiKI8w9oXyrncupur/h80VC2XTJltdGUWFbWnNR
 K6uEjYhxiY5zzaUIXlqgUTF5vUuHfpKjtDfyNfzoqlVdgpdSyR9Wm3KA6r7yU/AjVI7VeJqwDGe
 Ba4MF1OPiovyhtGbtA8hjaT9wtu7Ay0X3NTpBrDePYoibFRTWaArBQ47hEL8nzW7vTisuajL1y9
 oKRco/9YwwSXRVghnzin+6i3RAAVpt5enemSU3n/ixASRNMKRNbYje/tK7hBY/IJRPPSbzadND8
 yuE702oYu8kpfyM9ehsvyEk6C8HlXFwnhopkZhpw35uX5oyw5bbFwGsRUPTes4tHci+aWTXHpIS
 e9Hs7jxEpr7F9kQrMVrf/y9ygk2v01DSyy6e+hCBhqrw+QsXUFjRyQeKiDlVxyixACND47XKIcN
 sgeGsR1KN6eGqAjw1Aw==
X-Proofpoint-GUID: fZSdT0OJQeSwVQkajKHaGy8XeU4eEyJr
X-Proofpoint-ORIG-GUID: fZSdT0OJQeSwVQkajKHaGy8XeU4eEyJr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxNCBTYWx0ZWRfX6jZPSEXizQzH
 dFmitejJhhgSbHqjS9RjiAg8huE2zsgEDw9PeJQV7Ci/KiZ/98Lpdg95ovj9RwdE5Pr5EqqR4ok
 EsIlW7/nBHQoiLyAx3LPyYySc6GlRxE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280014
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Fri, Dec 04, 2026 at 12:52:10PM -0700, Luke Macken wrote:
> [...]
> On this laptop the speakers sometimes stay silent when playback starts
> after a runtime suspend.

I had the same problem on a Zenbook A16. Every now and then two of the
speakers would go quiet after a suspend and stay that way. With this
patch they made it through 442 rounds of play and pause.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
