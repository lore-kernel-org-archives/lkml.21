Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643765;
	b=3zWB+JwbikldlqPghSOhCFBG1Ktu7xCDFpWmuo+Kv4Fno35B+HoSj0B5vPKdbkDd/PgS
	 bZ1cDXsum7uTcpNe3oh8XPgeZRxjgoKu53cAi4sHMMUD6f+KwbqQHQI+gYpN9C41YaV5k
	 5TzaOgmVg9w+Y1YMfPTX7AVw0DJBuRXzHylFHHguXcg6bmcL1WJdtYHpPa1CW+kuo0mA+
	 0Tx6FDegQFNoK5qiQ5J6wE53aH6QdiTiDki1fChNuFZ3AqS5q0TGOOLxkH8XGAZkWi2Kc
	 3zUEuNkhh5ejW0J3UaH8LvuSTIiZ79gI53g9yCoix4Qv1QdrNAxlBsfkjeS6i4FPzBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643765;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
	b=NEoQSg4V5nm+s/J84mCEm2+WLMl1eoC7TAa3dBAt5h9MOKRCCrq+Lc8sjgdBRO+p6tFr
	 c39yluXj1Z21OAU1ZRCpJ3sXWjNc9Jpl8qaK4OlkZPasHR4fd/F7Mx6jhxSSolJORXYi/
	 tr2BG+lGTi9v5cjgOv/VzvhiweLM7oabFRlJVPketplNBJDv0s5V27tP7vFxmQc4Zzk3R
	 eCZ9i3GJD5WssYp5gu/FbcMwE7g4sHDSK5jnKCCqWNSDHvps+gPs7Biwf1LDcK0GTWm2C
	 bQzWlL6RZSI13bnSiYeWp370eI0i4EwnkBW38XkI8jwVuXtgu9/309DLt8+8axUsU6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHZiqs3t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H2NySs/w";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AB1606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17AB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHZiqs3t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2NySs/w
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQFhL3347603
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 11:42:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=; b=XHZiqs3tfyu3XpFe
	qDD97eaPvXHGBDI+5dlWbwN+fAEm1G/TZ5j7OCiq7i6c7aVHL2pdXzrWiTnetmGx
	3Z5V8jt0+Fgir1JkVItDnUWF5EPbmNVfZQOevcOp6bJGf11lXKC8VH28d9t1NUjy
	m3Zp32PQSdlnSVsu+lUTDnkzFhZn0lQtAOGKcxHJ8z3k6F0kfxQKgiweHL/EoKPi
	Tg//khwWfTrVBp6HuXtZv7338tldF1K6uunfKvJ8P/2wAUCN+6STJE8/5FdngNYr
	MK3JDh84insdBrPV4MwNEdeNtmm0NYqHnCI3HS+PBvdhlkGVNxbA0tFtWQWCYL5s
	ykKzhg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk5759p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:42:44 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9212335e257so66934206d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643763; x=1797248563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
        b=H2NySs/wfnidwR5ps/ORyYihZrinIZycOURQugDr5dJJcPIjW8BLQ6eLU3XnNJj6VV
         Co7PI65H3L6Hhvrxlwn2qBNZjHcJakIqdDfACLmXaMku6YAN1udga5qLyM1ZOWzkYjlk
         wR8vGNtzwe6OONuuMBBLtgjyv3MX2LJcBB0GssYTgxKlTcv0jXX2CtCskhKqlTU8oywE
         GUj/sMgedCq+fxe/k/BfTmNmaxD1YxdjAvYHwOlZIBVEu8PsGWN043AOWQSZOfFC37NY
         t/kx4b02oTy5a/j2tVpzpE6sriKcME9gsaaUCfYECsSjeH3pAO97ihSGDYTv55kkLM1f
         97bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643763; x=1797248563;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
        b=uR2cXfv89OJ5jHNDaYPdOPaJTs9JUj/aG6nfGAyMttzXHgB0LbsxZH+cmkTlbbs+Nd
         MP7LNKD0WoiSJgKqJa2z8gNaxdivkUbISEVKrejfgP1/UQHUknTUEn3bj+li3aJUP/YD
         FY5LDhxTiQNy9MYgtAPNzSoL4EPSk8e1z4spK4PwExpymRwGBLW2YGZf1xZg73bCfaHh
         YQhnfbf0/ESN679PIUtye1iIjM43SM928tDwp7KqhMGu1y2exe2+vECC1bgrS55PZStq
         0bicZ0/FPS0dbI7e5SRphjSBZNqOBtxVAxEqL7Xntdag8QukmuXUErt8UWc0UUUbnTON
         /fhA==
X-Forwarded-Encrypted: i=1; AL+hErF8B2nWe1ftGYhH5f/I0WGWkJHSfFd2TEEh2IasTIZFK+KjeJftlv3A9J54jNX6AyBze2/dtlXFDAho8j0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dsDgVbM2b455nGurnDTSe2oQe5st3ll//eezc72MU3sN8Ggij
	wMQbCPtA6nIzWoDmO/U/bM1ZTsfVYW0Etm35mV5PE/i/jY4rLBlgx0K8s6d7L9brMnHgZJfMtgi
	9Ig2rRFmW618UtFAdpotiEQ1n9HTeSHiB/XTlW5dKNjrX+qTDEOPdjlELH1b5UP7uyJE=
X-Gm-Gg: AZFdTZeXwsmnjpMntI60tNfB/Vrhi/qmk+ascrQgPEF0BMwL7nFp2eUPGKtnJSL1Zz4
	Dd5khKoCRncEJ08uJLSDMneUPu4uGg7KTHyTPcV0cBYUf514w5HHrI9tw/AzZt3Z23RIOHAoEF9
	HN0rsQ9wpBBePRIR3nVB+9zSygXukmpUzz0bdoh4z5raeMFYSZZhDrpC5Ss/dApuSjIHnUFlwrv
	vOyj/ALpWRrdGqEwDhjMw23qOOLyykTQ+QD/OI0Cqkw2UFtzVxMj9X2L5G73LMn/OBWcNQ1oRsU
	YRQDbnW7VycTHYXVwurf8zjWwunYR9YgFXuZSCym2mmj7vU6lY52eYC7C56YY+ekFoOFUl8NRTy
	TLNtSEBICa7A9rHOxHYEDnt36oK9rOg3LKyxDhdJ1nuGbvQXr0NaLywfRVwu2pEQae2jqQXf1vm
	IBDpn04ZACcUU6TCPYvs9TM12F9xfiAMBd7PhJ5KPRaFO3cStE54Fz82+SAbn65Q==
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id af79cd13be357-94a82dd7483mr1450830885a.50.1796643763180;
        Mon, 07 Dec 2026 03:42:43 -0800 (PST)
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id af79cd13be357-94a82dd7483mr1450827785a.50.1796643762757;
        Mon, 07 Dec 2026 03:42:42 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17d428asm210535175e9.4.2026.12.07.03.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:41 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bamvor Jian Zhang <bamv2005@gmail.com>,
        Jonathan Corbet <corbet@lwn.net>, linux-gpio@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] gpio: virtuser: add a selftest
Date: Mon,  7 Dec 2026 12:42:40 +0100
Message-ID: <179664375691.62285.11952195811077072957.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201142703.900902-1-rongh7426@gmail.com>
References: <20261201142703.900902-1-rongh7426@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX+yT3uXp0ig+M
 RAyI+fIqsoxIKlerUeW/VKSS1uyaDWsFGfsFi6wuIpxvJG1ODvQ2qcJpZgYhtUfmRytUb99poiG
 048RpAiOO6DrqdvJcJuWw1yGRxaoJ0M=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b169bb4 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SGp9OhRWwx7w_kg9oLgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: yGwkOUdqkdW0fJn23Hn9U0ds8BW_Rz2w
X-Proofpoint-ORIG-GUID: yGwkOUdqkdW0fJn23Hn9U0ds8BW_Rz2w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX6A5u88OYvBjm
 vH4RvAwmd3ku5PQAQo4qlO2k2rphH8W0X+9IZGIPL8FUZDbxCXTg1T8NiuXR2IEU5oBzMblBotc
 /rltTRKKp57UTCNOejVJRNzbRkgK0QXVzWxh34qv/m/JpOMvoBiwc3Fyc0b0fk5xrAoDnu8zkWo
 bB31N5lxcvbQvI7+zgr47Bj9yo8DDX5LssV7e4bwyPprGuVHYUr7+gVQC2jJqt2DQ4BhtgDsF3w
 twl99t3zv2JvkdWUDfVIVSz/ueTo2p5vwK3SspAn0ySxoP7WJRchOPj3CEnXqX5pVmgeHuJbmSk
 o4P0vze3uYl0v4oObxU57jgVzEzwc1kS/rVy6ZlXE/sPaNPWyFYyt+7RZUB0A/+OqMGexG00uT1
 aQ7x9T6O+IJs8WcOb2JJpTFbHlyaY7RjnLyd6xRwbJVU0RpUFRxuW8bYB7K/hduLwh1m3Fc0hSo
 Msy9S2SYOiGcEVEgc4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036


On Tue, 01 Dec 2026 22:27:01 +0800, Lin Tzu Yang wrote:
> gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
> do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
> Writing it turned up a documentation mismatch, fixed in patch 1, and
> two driver bugs, fixed separately against gpio/for-current:
> 
> - "gpio: virtuser: fix one-byte overflow in lookup entry key show"
>   (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
>   test 2.3 reads back a 4095-byte key. Without that fix the read
>   still returns the right bytes, but KASAN reports the overflow.
> - "gpio: virtuser: report the right dev_name before the device is
>   live" (sent just before this series): without it, test 1.1 fails
>   with "dev_name changed when the consumer was enabled".
> 
> [...]

Applied, thanks!

[1/2] Documentation: gpio: virtuser: list the accepted direction values
      https://git.kernel.org/brgl/c/0c19b9aaa1344cc79766d4cb97ce5688f191c087

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
