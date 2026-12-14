Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247122;
	b=TKokpyNZY4fhBpEpblJdBZ5HtyEFQB74kdCCiY+EpeGstG1WJ+utHcHiiOvSWdzAJgc6
	 lTsrmm2OV3XWUj8gufrr0apj8glHI2lj9Hjw9msojb+wz1RZzIAPHrSHtd/24vTPcp5Ha
	 WYmuNvidotLn2vORWC63IoigE78Mj/W3LmW5vntki1+UPb0rUNj4dAGc9mVPCtCHBsVuf
	 H/jphj8dcnvjs2Gk5+2YtlptpMW3wxsZxgTY7fi4r8cC76NpPsTBR6F+PY4mabgBPT8fY
	 T3CK5Bsomb0yR/iVapvFfDQipkzv1y4VqaJdYPr8XrNoWmHRDeDtGRW5Bef7g8JkGVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QaDH0Ehckhp6ff11vHcs93johRyER+3G6szKE3bRAfQ=;
	b=aq/ESN8Fn9y8RDJGs7OA3Jzsev2IYGxGZjts658iBkvUTjoZzCJMlLS9XU6G2e1It4ia
	 M+m67VN02pq6Eo0W2xbeMcPPoiqZcz4yXXwywnLPh6UXQ3tTD74mLlKWBLpk4n5AE9Qp5
	 wzhMqwHXyY4aCaofmYu/l8KTlCXQz80oEeyHIRaWjY3s9sOAVtjJYe5IFm+Q9zG4C0Psy
	 8cuAMUJX91o+c5yyBdN05QZ2p6IWvQeSuchzMg9SW2QI9RKSN8mSGVWMpLChvyaHPWcYc
	 UJb3PjewxTLtBLU4uNcBfowFD75PEeFCqgGHlbd1RRm6q2GJvzGvPiIJGXax3a3cwMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORIv4G0I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0gIEmW1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1767606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1767606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORIv4G0I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0gIEmW1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHPJd1995204
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QaDH0Ehckhp6ff11vHcs93johRyER+3G6szKE3bRAfQ=; b=ORIv4G0IPFFQuZkB
	hsnHKMxwDuwAb6AT8ftIrcjHeED5QKZiYGbG+ZOiIEZnh6tSayl/8T64u0J/V6SF
	iLRNN+cFUvL0Ypf3B+unJjyaeVa+RNM/MBgYK1hH0gpJAdZDJQa8qBzr6Vy6rrDF
	n0dprqKoJKFjZD0Y3LTwnW2eVrL9Kaye3x9S9UR9PX0IYDKFks3M7p6JaJ9ijR5A
	hSz5Twm7Zr3TrV+wrj+KHKz2l98FJZsWNvr8p6mOJjHxcj3sctkMOCUeQURO/+Re
	/N0H9ntTz/2hykeuIFQvJy3U3MjHwm3ZdVwToX4RGkV3squ04BgzMjOfGlp2hbeO
	PLsyww==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0qsh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:40 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9997828d6c2so771073241.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247120; x=1797851920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QaDH0Ehckhp6ff11vHcs93johRyER+3G6szKE3bRAfQ=;
        b=I0gIEmW1O9q93XcBINUwW73QLN0Iqb43s2p8LcHt5zr9sHiuE2B0INU51yLgj5cfDg
         97AzYPnVcKGm/o31Vclip+3e27zOB3MR3osBnozxMCxMVNOk4QEBrfycJ1olf4WOLLNW
         iI2HIspxAqSPif0r8x+mpsrnw8WErx6wpuYMHPmbRCGgt2w8TBETtWkh3U3P8KUH2mV2
         /U5Ex1nnPRLas+oCqFUCoGlbvK71I2Em4sh+yh9EVEI3JnN0KBDCs0QDwduo9tXVr0wA
         b+g+Bka2cJT93YXPVIsT3lzDtRiVM/T1eMa2qzASQXWRuRPSXqc66HVHgrVHbwn7MNUx
         W9Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247120; x=1797851920;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaDH0Ehckhp6ff11vHcs93johRyER+3G6szKE3bRAfQ=;
        b=lAz1MGcmz4Q7d3FptwIG4m2EDk+1TwwnC7NtKZahK3qxyrTCc07o/DYYJ3fNcSP2hS
         +e0fbdIdUWN+EYlNAURJo4idppA2QTUZEYy92F73LQZmvEzltvoxifx0UuiYMN6icxsX
         yM73JIbPVyL33POAa3hQQYAN2MXS69I0EuBTSALd+iTPDPbib+/8y3W0LWwsil/d4EtV
         J0bG0mPOvTJuxl30w+m+3Xp2ybQIu+3ktqi8Lh+Jb0Guh9IjODW6+l6L1Wehtw5Z11TC
         DtlWb4kfk17ELJoTHZG4REv+0tPTHX5MqUhI2HDLt3/oFWylq/DTJ7gWQSqEA8zSEjKT
         qfUQ==
X-Forwarded-Encrypted: i=1; AL+hErHEBXRovRnupg3To8inRgt4wFegcHXwNQ517nxXoAykulN2lQrsbMqfnYHKk5BKu7EZUMTk6FOqqvMWFWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uErLLD3C8bPd+UIbl50Q6/wF6aZ3wm9D26Z8rGpzRVLEhOYHAqU
	elSI0MMu0shHV1hfw3vVmqnJXivke/e6yzrwCIAO7Ilx3qyIdnVCNC7HozoSviJ4vMh0L7Q0B1g
	lhRC2uO/PxP4ueS1/l9x3YDoRLY5K9x4uUC+13yjYqh7yzeCn1XGjd5XSZ16jYkVqHiU=
X-Gm-Gg: AZFdTZcjjDCYyx9xP6HSGX3Ry44q68GlIgkK/CQXOacOpJ7fIyEMVKsOoWktFHnJDrE
	VORujPCOm2DSYvDZTlPgWwJhmJ9+pSkh1FjTTq8tkofI4Z4fbWwFwNADXJj+CuNEqHjqcG8OIid
	VW5FVX/R5CpMsM+QcDMf6hCnUd7l/cv18oRImR4QwfbHDi7sxYt9HV9zXTHYYZ711vXYYnrLAru
	fGqMfxEob3cvsrNehKeQ/rkT+EPIA7NCK0ysx+j0eAuN+jMKiCCOYaKHn7qR7upOYkDOAtIzN4R
	LnIZjBglkvaNhLEVe+AZXnJOXHLM63UylGikM0Ef6vzu/ZRcZgzqJD8gYWBb6Yq0OhzYeYj7PD7
	txORMnCcNvFOyW7dxKHCZdybf11VoV7OsuP7NGAwz5cg0xs4HD8TgNp9UkKTo7+UUEtUR998AyD
	45YcL/FXcO
X-Received: by 2002:a05:6102:2c8d:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7db890b62d3mr2818247137.37.1797247119679;
        Mon, 14 Dec 2026 03:18:39 -0800 (PST)
X-Received: by 2002:a05:6102:2c8d:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7db890b62d3mr2818237137.37.1797247119064;
        Mon, 14 Dec 2026 03:18:39 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:38 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] spmi: pmic-arb: bound id before using it as the IRQ ID field in spec_to_hwirq()
Date: Mon, 14 Dec 2026 13:18:21 +0200
Message-ID: <179724681406.601956.4670668749805470663.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261103-spmi-pmic-arb-fieldprep-fix-v1-1-405bc58b5565@oss.qualcomm.com>
References: <20261103-spmi-pmic-arb-fieldprep-fix-v1-1-405bc58b5565@oss.qualcomm.com>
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
X-Proofpoint-GUID: _QRw1necrBwUs1YUjbPWkV9el8QoeoxV
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd090 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=tneeOE9LGEv44RvnWGAA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: _QRw1necrBwUs1YUjbPWkV9el8QoeoxV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX5QVEpX23ny0H
 Vt5sKQ1UR0+zTQKBsHz/mBNibYyc6pXffxVTckHB5zjprFw4eXZxh4njc0B5ZZJiZiPYjxBDvwp
 1LivJm4XrQY4rHiXp8j2oOq289rYb4piNfdt4JJDmirAmel+SWRwxp2FqshEpUqVu+2CckArgFQ
 tDoe5D1TfjPuCGz9ai8xw+OCgXopgtHXcUPtCawvLdMYlefLCg45Gqe7ZPAlWLTGyZD26s3eif6
 /S9fJGsgApLK3RgAxrqc5yxI/uQLPymoBuve4srbock0PtI4Is7Oh1wuiEW3Vy/3dFQXsJKfTcy
 FluR1udQV3kTuknDEXdZHUX/U3MjaE982EqnXjSWXgFyVTMJsMPoE0BiAg+w9uMeDbj28/wJQ2f
 NEK6TkYrSvYScyVRd1E66WYNJqfRIUNvxjl7O1+i7wCzNZeOLlruzBZIbXPKQ8zWwkm0wpU7DQ6
 rMmaKvlXUCkfvIEURUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX/ap2VEZWL59N
 TTU560OmX/g0aSnUM+5f7c/jehqGUGpOX+8IFwdzgp68QdjbqbEGISkv2TaWVajtHh4OBfVn8Bv
 NLX4KDMqiAtA41ljv+vPrggZ++z/6O8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Tue, 03 Nov 2026 15:35:16 +0530, Jishnu Prakash wrote:
> periph_interrupt() derives id from ffs(status) - 1, giving the compiler
> no source-level guarantee that id stays within the 3-bit range of
> HWIRQ_IRQID_MASK before it is passed to spec_to_hwirq()'s
> FIELD_PREP(HWIRQ_IRQID_MASK, id). On targets where ffs() has no native
> instruction and is expanded in software (e.g. MIPS), the expansion's
> internal handling of the "no bit set" case lets some compilers prove id
> is a literal that overflows the field along that path, even though the
> enclosing while (status) loop guarantees it is never taken. This trips
> FIELD_PREP()'s compile-time "value too large for the field" check.
> 
> [...]

Applied, thanks!

[1/1] spmi: pmic-arb: bound id before using it as the IRQ ID field in spec_to_hwirq()
      commit: 2851500a1d37446a531835102b6ab247c4d0d375

Best regards,
-- 

Abel

