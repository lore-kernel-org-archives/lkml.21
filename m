Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589800;
	b=sV4ZV7epubYvlCFNhfpq9pr7GfxKAfVEWqucrgX7580fANecx5Gmm+Mm1vS6rMxvkrV8
	 tlMEeCcnFUjl2RGKpbEUCIw+c8E4grz8IbhCTEdYWk99N7IHf3AZ4gw/usXJbWotcTTp8
	 f5uMkDMjpxJDbtcEBTUaKuEZbsKdNo80TGqu+pdj41v4mYmyUsf/1EcCdybnxhtL5Ch0X
	 OLiG3G53+lsAGJA1IrsZxZ1zHnSKQLoflAEwrMwADWLbzCvP9IZYrQxqVywvVnglL93zu
	 m/i3dRqOMdjXjT2NiVKAnWx1RXD+gFyusXhyvc1nasMFI5JwzdxVsYdXFPo32gT4Ysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
	b=49y6k/gzrEO2rCJV4OCTnGKmPvzsDlgbgnaCPcyZ7COyMOB6SiW78vhEMkY90g0rAxmV
	 5Hlc/cFio1qANrcJv2o3OpDsUgmpJdFSmFwqGR2J+SSRTcn0uBwMRN1/c7PByRtu+jlvv
	 hcV3dyQBUeUGv/yreMI+KnLeu77OLNe4DAW9gW6eaJe88ACDqPXqYPlXkX7pE0Vpk3H84
	 iJqWiYdhzKZQXGKxXoUYwwhi5ZgE4lJr7D+IBhsA+uV921mB5Rw9er9X4A4EsXzcbhAT5
	 kosApSrDKmZpQT0DekWMsbcYrAf+c3dlYXfY3nDWYoCqtwfHFJv7zsVJH8FUwBpgc4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jtbg/nIH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilsrB3S7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FB0606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FB0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jtbg/nIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilsrB3S7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8d31844802
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=; b=jtbg/nIHmsMyIPpC
	DN1rGikNXuSNQAeWS54uFAfiV5M4TpVC8fvR8cbtjWrf/6u0ouNqAwPHZAo6XRrF
	MazzsXfsNJCozpjlNhthyaFOABvq6LGlBWYyeWWzOjkkdzLhVnphRRbuJM64QFk2
	PjCuTLjJfAN6Xhm22b1mM+dMWWlsRp1YfshTaJq6+p39fDbHLc0H/6VJw327OXNt
	PWK4jd79QBYZ7WY+ztcOfvOEJc0+uuLaVDZdjZbN+CVATFQyt73tDT85uCBfP4PO
	IZw7IHicl6TpWIHpJyNVSD3bxxS9lyZpS9nSS7jYlO4/B9IWSqjtAx4ZWVviKExy
	uXp6gg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp114d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:29:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e8dbc494bso44151385a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589798; x=1798194598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
        b=ilsrB3S7iRa8Jqumpyy4S0WnyOvplMDpbtuRSNBXqNZPBlPs0VFeHU+hwWVNsVdEZO
         vdY6/cYu+vHDuiY/RtU+vtk1XaDAIbV/vw/etw2XOFwWUZfsROzABZ36E3jk3pHDSxb4
         xQ/+91Fp/ggPl+QNE8igxG/udHRejBdui4mvy3lcB7nUFRXVHWNWv86uPEQ76SBlagWC
         ceIDQRkjShapnEJ3AXEUX0oXm0AaHmy+AuXY6FoP6nYvClgzvmhnMsfOL8OypuQDaNed
         2Oh4Q9aK6OUw0u7Sxyn1JFinUUPMVV82wXOpPt7KUOcMIWPXSIOrsqheGsxCXttJV5Zg
         j0Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589798; x=1798194598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
        b=GCfew5ji+Fw4xfVy5PY3rsi6LGG8YzJUEnr+t7k5zkvt2UZeRRWLycA+7HL5dNGtYu
         a0wHjmvNxbWNtgiGzIObhDzSTR0YHkURf9iqMrh3uekXDiO/Q60RR0nSzWkV5N9rrpqr
         k7mpXrIg8qfhewaeyZyPh5pJlpM/BNnFZypBl7vFJ7M5bHsXsu/ecqVY8AxNz5ZvR+pD
         fRrDrALi2YmLkAw+ggX2tsxabPyfd54Elb/blHSupdDFq00i6rFIfnZpalsgLaxWpSzA
         nP+/AXDYp5v+s8+ICNOpkfbmySXcYnt6a8c8X2GIYDlQusBUP444xzLf8DhqtJag6ksB
         Au+w==
X-Forwarded-Encrypted: i=1; AL+hErFgusCNgWX6d7wa9Yq3YTe59qXY+72mV2aXB/z79pwiDYsZrweFKfJUMGZ/dI8B8En/Y3R9gLdlVZDu9KQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB68vkqDcnrwctufHW3FC03GMXGH99pSfqy4DQZgb/G07P3eU9
	BuUTnhl5jqUwzAFUWqvtANOcNalKs4u7F2IbMIolbrC7+vwJg7Ral6/3qgvk9BLMxP1WHhqql7A
	4/AUppGlDJPHmHroU5MseM3fJ2lHi4M4B005WCETfh+NhwG3htf4qfc2TBRvtxsLa8Nc=
X-Gm-Gg: AZFdTZcF/nsC9Q9o5dzitdWGzCiQOTQxCMVgx1Mfz2dse+wcNF3qCrl+aAI+NPL9B2m
	9QpdnX413jeGkyJ3E0gesRcZTnEA+LkdusA4iIWPXgVihYVIjSM29mHe1ePBryR3zRaZJipWI+q
	fpfhrtVqduW7+Mv1X7BVWP8DAC30QWyk3LjITB8E7U/+7HAFSDVcNXBmipjTgQ27uRThiaUuLD6
	QHTRUXBkur+8JuiLll9zxZ2yZ1LKiH9oc6sjuoDEiDode73y7e92/LayGqKO5qhRjGfF34eQF5Q
	tqnidtiWJ+unbslwNpOqf7OTuvlw0/IbdoNeOfLZV7063OHKgUX8l19eFAV6tjpg9+S76KiUFy6
	HoLikF63ESC3fJlXXH/n9VxCrEdeUVOV/uz9tZEc+aMs9BAStXXTN/6JbNInEe+UaSNp0BqRtY+
	6FHoxlt/ypZA6iUk9TYQ==
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr917539985a.0.1797589797995;
        Fri, 18 Dec 2026 02:29:57 -0800 (PST)
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr917537985a.0.1797589797601;
        Fri, 18 Dec 2026 02:29:57 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3895627a12.29.2026.12.18.02.29.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:29:56 -0800 (PST)
Message-ID: <1b7dedd1-28dc-4479-9eff-aed2723e203d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:54 +0100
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
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v3-0-46dcecd71d78@inferno0230.in>
 <20261218-camano-pinctrl-v3-2-46dcecd71d78@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-pinctrl-v3-2-46dcecd71d78@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Ow1xFnUnzgfBW-f0mPN0ghnEKFOsdF7R
X-Proofpoint-ORIG-GUID: Ow1xFnUnzgfBW-f0mPN0ghnEKFOsdF7R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX05T51gse/me0
 y9Jp5KsPJZnQXZFhWa+DSEq9wv+6qqd0w5yBn47lwJy/VbSEC8UfDScy8DewP1/Wseu4Ry9cN+o
 CTU6i81mW3SBm16HEtx+xqAfuhn6X84lqsYyHGF/EnsYGWgz3vwutg6f97fLZ8caNpEIdsdAf1U
 cfR8O84FKEzF1Zjct40ux3KeXoX0ay0zbt3YAwxjdOtywgSyVc6eUk9dhR0uK9r7MOqSiDWt2Pi
 znUWrDYzTwQWLFNwb7Lx1GE8MLtor97ckGYuY1ey3lSqTK0SHCPIYsOhX7/pvRcA8KVZwl+pAvv
 lRbsjZgWBWcm/vfJBntWSzOm/KtrmuH+lCwfjolVKnScLNvIGnwGullHSI+rI3qDbfK/4/lyFR1
 HYm2FfwFhmXpG65kJKulkT/BJdgkV5pFPR2Vel2q97OlouPOSO8Ues1lpdIYk2PW5Oh74TT0a+u
 WMkqrbchfs7TIs9AFOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX7Nj4gUplyuJz
 AjOA8zebFZlZlZhLpIZRMreUPL5n355Sz5vKB56xoHIPiUWw7XUmzkGotQZtl8neX52SvY+wPrz
 hCcqkATMUyKCjcqkwelXKixliFNKouM=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b250b26 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=RIGJxbxSR6RGYj41-LIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041



On 18-Dec-26 08:46, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Please set .i2c_pull_bit = 13 in PINGROUP so the common
pinconf code can program and report the strong-pull
setting.

Konrad
