Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635241;
	b=ho9ZXqaHJl2rDx5Ob2ZCPSyH34d+2ZF8xekzUmRHZArQYfXMo88hil4e9N54I85X0ctw
	 jg8/1Agqpb2xV13Q8bv1Yh9Q/Eg8g8WXGZmm7wAtHKsKiu45wZ6pKDqeH68k0q6s3XmuV
	 sUTYGmAstyT2JGDwnJ/a79XpvbLkQcFZCgJoI9QDEbEOv51j9ggQ0lIP3UIq3TGi3IjaO
	 iXaaPV87N+dofnqMeUirJEFEZBheFKcM63nQcSRlYbs9RBg6yt6vrJ68XJaKxlpSSWweo
	 d75U0+9wFsMv3hmWoCs8MPfju5y+aVRnI72D+75qNXEaXV63oHkppc4Y5tGgDA1dyxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=;
	b=doVP6p2806r1M7Jt4dD8npdRjZzwSvFHcaFLuBGkzb9qufEsJYagXcR+L3HP2OiRQ9ti
	 KEvKS+PicV8VG4Xuw437vAqLekhHhRDCBKNmos746hlAXynkWmpaAr+Li/194PHHPg4n0
	 uHJfbQa7VkJoDx1A1xLzAHArZin5l/gcVZwAS0g29x4rOfoiMUAqnULF2RV0x1qwBwr91
	 Adwz8uizVGUDNBDC5ZaJa7Fsmx89c5fn1ah2z403El8dJW1DDcdA+RQw7/w6ITfWFDvKK
	 pWMY5cb/9rnE64F+ZUXs6jEMudyPi7j4NajD2UpOW0q5nuUX1siI6rsXbHPmQgzoanA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDSaN0Oj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LBWV2xti;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B890606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B890606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDSaN0Oj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LBWV2xti
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B791R7r4066826
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 09:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=; b=KDSaN0OjGfcmaWMo
	82Wkswihuv22Cxi+e9bw8efAMopywyr+B/gMzhucuOLbGyL2EBy1ERQPzTjLuPjD
	Ul36HzOnpBGjuqN4ufc8th2zXJO2Rya3HnxS4erovGbUEZkVrPmfF6j8X96ZQ1vo
	I/gy7Ofz3GsFwtzdII/fKm6QO89z4DBDqjTf7Wa+JTeFPHJ0361ISXNldpHui2tP
	mfBvnjNQU5tHFdBHWwZ19hScJf9y0E95k8EIDSch3nH2zAI9tlpkCE+M0yagisFt
	P74NP9cG1sIHbsonYCOassvaqDPcP2B90vO/XKI04etQQ80LsBf0kpTP8l9t2Sa3
	Ox696A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g2gd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:20:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so436085985a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635238; x=1797240038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=;
        b=LBWV2xtiAe9qamZtgY/Pfc+uUL9HPx9hHqPmtud4709ngqsOjCCMRqXCI0mXFqQ6x+
         ObO590+pln37bBOqFmSKWuE66WALLVTWthO6Cfr3dFYg42WT3Tt9xCHRwBGOdjVNk5ZL
         X3EFmwpKuuGp57injvQendHQFFjpa6xkL6eXnRjV92UmhBYIjo5nfJflsXqCNpM6pMZy
         CGROOyUqnnVG/0RrU2iHqG70LG8b1nlLWx0fWORWNQD0ya47I/BHZ3gCQvSKUPA4wU9k
         Yx6LcLFZycZUgZYXZem1Jd1gVWqTI8PqbaLoVerkqYnMf8NmtTOk1EHC+ugz1+LRzIlK
         Wodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635238; x=1797240038;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=;
        b=DW8PugDrJHLATUerLtno3RipqOlq72fH+JsITGYZfF7n2VK/Un+YRbzQF8QRb3y+8s
         KvvPv0wSDon79PHRH0jY7OFOWUDVXrjKd4Dhsjo2SZ/UODtwJaf7u+pqvoQRhXFSqikY
         n93/H2VUY5QqoZqH6GRu/WC7uoYf9ZIj2sXprh3juYwRB5MCrtkNw7VMPBOHESD7gbJJ
         nfvJx2/SoZpb6jLGPWmULRNXExlU+0mPjKh3FLJ59i2ChpB0WfnRpx/aQPKoZfcr13MR
         Rb01Wr0SA2JH1Gjnc9075YugWjZAFaPjgD2zKWMxUHOQwJQRjW3UnjfrIABv3K7HhNpx
         VDoQ==
X-Forwarded-Encrypted: i=1; AL+hErGuYAluSTZAlsOHsSS+3SihTiKreXA3rjU0/kav2AfJY0RgSLfTTo2vRP8YYJG2a2n7/hMugvk6newDrg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iz5Ix5Q7nEoLliCTCjeXDl2zK+1Ul+xSIDohjHYUFma74oVGq
	rk4iVwZdmK32TtEzYN2Hi30l9l++cab9PyJYzio/xjq0kuCw+oshlBB1cpT0q5OKgo4ATGeRQ0P
	kyTl3nS88zrjXoEn0suw3OKW6l0dGyoxfeV4YVub5jMXEYrIUMLzWaeqhouM7gnVW5Xg=
X-Gm-Gg: AZFdTZfrsdOjMOLuA8owVf7tzOlnduPxhDzIRWwRDWyULe/jXFDevQpqArV5U6HLyT6
	gSxpPPyhXOFP13VlDOY4Ey/dBpU280FMz+UhDc0SGUPR7VTraR/3QtMen36a6B5U/w0F+uuDfSD
	gG0dlM6hi1N12Dxb599Q4KqKazoPrpweDSanq+8vC5xjDTowkLOWN1NBc/vvRehpQ9/8srD/g30
	BQZ4ZOigTsG65N1OfRHdWobNjSqIM/neTENu8xllPyZNOQcglCJoF7dvlbKRdloQP3IhuCZFtwS
	TQsxhu6Eih9UYLVNmSi3uUwTsrsxxion9/Af7m+BLVDrNq98QaOY5AXlHpYR5KGexyCw2HkNql1
	RE6+1pAoxyR0a+txF0mqe61HcpcPSTc7XhZCWFrHUtWL/5xl15cib+kBJkoDfcHl1B8JlDdD2vL
	5/Vx/LZyuxDp/Zd2MXeuCHjE3DBf1s027aap8MGuw2HDu1IaobQSor5lVuR/Wt/Q==
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr1330042585a.50.1796635237512;
        Mon, 07 Dec 2026 01:20:37 -0800 (PST)
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr1330039085a.50.1796635237018;
        Mon, 07 Dec 2026 01:20:37 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm414718865e9.15.2026.12.07.01.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:20:36 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        "Maxin B. John" <maxin.john@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Mon,  7 Dec 2026 10:20:34 +0100
Message-ID: <179663520849.10240.7190331176264017051.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206192201.389134-1-maxin.john@gmail.com>
References: <20261206192201.389134-1-maxin.john@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXx4xllfG6Rjja
 MI8Ff6hh4avCrmLGpLzHWq3PAvUTXe2zae/USW+EULc9ix+v70eglcyFBVYukaOXFWCQI3h4+Lh
 ltcF8Sbn07OqMWImpLYXEEWZLCwI6hE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX5Z3xMXi0fTOi
 J5HD98JdnEdugwpAvQBSsAa2UeDempIl7L9ER4CB0YCkokxFhBEYVYPYn9dt4n/C3a6sZ2l5KC5
 H1CXUJxoZvRG4M/HOmGGGkFRcmkqUEP1DQsYD2UPXqg9XSR+AJH6G7sNjymXkBbQMd3xNoNhFOw
 vZrip6ycvpMkN5DWPv793synirNRSfL8oCl/8phT9P7slFwHCVcJdVNGFesRF4UVITbBDfyMy9Z
 pNcrNDUOOUabD7XxpWE2S5BInF1vfC9/5j5NF/gWYV7fZF/UE12ODBExe0qt217A+ESoPMQ+QVi
 EcSBco0ZrnLoFRX7s/4ZnfwSLeZJxkYUMcZTvBqeUlf3GVjrH4cow9oeiO7rYfuuSBXTquXJadQ
 gLEZjqPCFioNubIIRGlkBSXt2quh27SMDRa+PRAvtto2QRBdclliEK5G5E7QcyoW37oMA1Clfkq
 ZPaPdzf2iBduXOMWNZg==
X-Proofpoint-GUID: jVvNcdF-W5YhBUmNH1hcHkOxXCAbmqY_
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b167a67 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=dYhnL3_TdsOY0o5dF1oA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: jVvNcdF-W5YhBUmNH1hcHkOxXCAbmqY_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027


On Sun, 06 Dec 2026 21:22:01 +0200, Maxin B. John wrote:
> gpiochip_dup_line_label() returns ERR_PTR(-ENOMEM) when kstrdup() fails
> to allocate memory for a line label.
> 
> In for_each_hwgpio_in_range(), the loop increment unconditionally passes
> _label to kfree(). When an allocation fails, _label holds an error
> pointer, resulting in a crash as the iterator advances. Because
> for_each_hwgpio() and for_each_requested_gpio*() are both implemented on
> top of this helper, callers of both macro families are affected.
> 
> [...]

Applied, thanks!

[1/1] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
      https://git.kernel.org/brgl/c/a507e6f0eccd40263a05b2f64f885050836c81d6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
