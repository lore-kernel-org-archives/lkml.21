Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028646;
	b=OsE1xVL/TVVn23QZSd25oBmjm5AT1YVll0i96c6y0M4EtazKh+c8o/tdAi+KrWyfziHE
	 JvgaRcyfsrt4i0iwc3lVcgMByCeNIizd5tjRm0BYNla+2ACOpebaaJTnn+tunrdp6vyUQ
	 ZN4scoCHKL0f5zas9ps3euRpztRhOoWoC0TzCsKGaYrVvteDyxcIZo4x4nQmjEslU++CE
	 gZsWwFoa/lObchXFb8bvJo97Edm7e/BVtPnwRDHpE3nSjFgRTEzSfcCwylWUbJOLzgaAz
	 Krgf/OOAmmEaSVTHnq3mHQ5mA70LI+s8gAUF5Rr3Ivmcu2WINwLCQ0wXmqU4VX30WEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
	b=TQDXA1METznOElbp5dnzi3oJP8EEaVxJJb2Q8lo1ybz5kw46ADaEn+LSC82vAmjDFKzV
	 2dLo1qg5WRWDkkd/cPJV0pgrsiyKaMQfIOgdCCG2o/rzk0tKsh5s0j/OSC7/EUqRgaW11
	 u2lKvFEdADDT68x46OcNWdvA+Z8wSw52jLDrOuDQ5SK/LRhegL4Y/1/8olA+2Td/KjaMk
	 FnQJaNR/l+GKpmNDw9v2E7fVBRfRGLc27WlM7H9XiVCNWyxZV4PhQ+LETng6kkfK0oi5o
	 FvVnSgc8B7sq3vemkMd9Oh5QYqBxyFVtkd1C8fRLbBU8BRWHxN7mVuBDlBZs17LVXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXRes26s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwNlaftt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87B5606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXRes26s;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwNlaftt
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhJx787207
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:50:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=; b=hXRes26sAeR3phW6
	rAK//XEl6Y2HYdb/YJDtSqghxRzuUThhUEnzwT8cUc6Et/9BCHcf+Rjdgcq+k60N
	73AOUMv6uL+1Wlwtn+VPHYM/0K6RlsLbc4Qt4RayezEUH/oilo+GW3voGvFVyVLE
	gI6KaMkjl1wQ58vLN0L/phOoJTwJRb12Yz1XI1bMYR6HGGDZ0Zbp7ilfkCeoH2ey
	/CNIioRnONqLVNt7m/4112pJAt50gM4dBm7y9J7Xqv2XCIgeT1gQKsuJiQwoZKuX
	+k+rZ1yiu9trcC37KPCzieqAjRcp8w5f+vAsyNNFLABboYXFHxcTGcnd2xhGTaZQ
	CWL97w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dbad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:50:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so1412431785a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028644; x=1796633444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
        b=SwNlaftt4ZZLvbGdtGMlJEDoLeAvmI63LE9KMxhVUODVEIMUndsTvyhLfToP2GzlOA
         52rvM5OtvyKlbttws76I3NWQuOY827ufFFZIbkAzV4GXQG499ZxMjpkS0iCrjEVM4f2p
         8yLK6Dm+nhoXf4CsXGCvFxnNZWy4CDswvTrsDoh/VpYWpSScnxqtrG6FoUHM6YAGdoqR
         TJ0xxodm+U8qlBRiwBuXBnjPmWBrATz1zENL2r3JATY9MEVmiSOunZ3rQfLlVUF9DCsG
         T7jObbVOXAl/wui5bkxEOgCXLcUQu39MfHCwr8TW5qnuxBgznqukevsPJiEwTOZ02HxV
         PI2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028644; x=1796633444;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sRODwAkHyKzKU2fO3/XvqQdTJ56Z4J5PnIE+Taa+CIQ=;
        b=V61KWk+oiiOAQn4A+e3DOEkWJ20zudfzP069qDxd07PkADxJVyCp68qYHTlKetUkdh
         6A7zDRnRho67crmt+dhVpzkPEqb4CDdnFjQ6ywtut0+HEfHlP8ckBoUHR+bil0kUX16I
         X64DWbnv5U3fuCduSpJsEDq4U/u/H8sAy3m51Osp5Sv959kryFielQ/3POA6FxVAU0qj
         rUfhd6J2cIwvnsuxbTvgjMbKVClI6IInFxkcYgLMEefv1tyFy6pq1bzDZCQqOd7iJ9Le
         M2pHblgDrs/qpTIZ2PCVj0SioKh/ucFYg3Y61KKOfhe+iL878ULUr8Diuwva3IvizuKm
         eipQ==
X-Forwarded-Encrypted: i=1; AL+hErH6+/YjOHWYXqKHYiEJ9GNZQZH33I9kWjGE91O4K7dQZ5MWWv9+lMWz1S1Fecuxo6d1BxfBO3ylGgbcG3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SuSZXAhJaTxhoHvFCk3q9e5F1Q7UlPCclDPbCU+kr8rAIwbbY
	tEGaq6itlnCW/ugpHWAV0T1PgMtAiWvTBq7Llmx1k1DWPvuSQ2XvWgqhqq0LOdJ+wwhIxLPWhfr
	TmTj24dDzm7T5UszUS35wkIMCgnDQCVL6v0Gjxurhes3iTRRS1B86JlsqIW7+RaszOBw=
X-Gm-Gg: AZFdTZc/aUJoDtwaaJbAh6MmwSj9hcKe/LuLC/LyoqJfN1Y0X2QlOGTScoh6G7wFuye
	j5pfZNh3jpcIr4vSnVzzkh7oq3t153trXFxKEn/6ULrxUVSgPDuEjEYruVO+F0CY0CIVQs/12FK
	Jb2yLr46YS2PbYOrSlf/Z7+iB9uZplJ9lYeSN2ihcJ03eL3TSCdb7etATLVmnKyFpfAmb1d8I9R
	JSDHhACoORV76G1rsJmgKtgHwTOagRkCsLVL3szxjF1wvttGBpizWRkoIgqMVn1NGTav+0Y2XSt
	X3hgNLMaZ32NZ4gdp4T8UaYIyy3M0w6wE4ToTNi0UenGLo1qmFXx+9boeu1fH8V3IBgCx1X5FCA
	TWj6byjXuMuccKYFSczuhM47HP4HaEP60tOeBSCDS2OuH8QXmjJdaiIaLcJwQ7XvGTpl4CKhwhu
	xjmavYUWKm6BGjz1botxRrBCtDYMaqwL6pXXt7No9lPrCKcfpm0ugWwIP3RwDLwg==
X-Received: by 2002:a05:620a:4688:b0:949:b7e9:5d18 with SMTP id af79cd13be357-949ba9c4c88mr6056798685a.16.1796028644144;
        Mon, 30 Nov 2026 00:50:44 -0800 (PST)
X-Received: by 2002:a05:620a:4688:b0:949:b7e9:5d18 with SMTP id af79cd13be357-949ba9c4c88mr6056795685a.16.1796028643595;
        Mon, 30 Nov 2026 00:50:43 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm63166390f8f.51.2026.11.30.00.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:50:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Eddie James <eajames@linux.ibm.com>, Ninad Palsule <ninad@linux.ibm.com>,
        Joel Stanley <joel@jms.id.au>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Ryan Chen <ryan_chen@aspeedtech.com>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-fsi@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org
Subject: Re: [PATCH] fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
Date: Mon, 30 Nov 2026 09:50:40 +0100
Message-ID: <179602863897.5601.10739962559732993185.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261103-fsi-aspeed-gpio-nonexclusive-v1-1-1fb040c59386@oss.qualcomm.com>
References: <20261103-fsi-aspeed-gpio-nonexclusive-v1-1-1fb040c59386@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: bpKgErG_8UEqY9ZMSwg2Q5ABNfpROoac
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX7aHxY/iTmHBQ
 0n+fhziJwqXaBLsYQP9dZN9WPLsQuyNMacB/rng1TCk/C/o6II2lN5Bx5By3IvkdcINkeFxCF7m
 KScZau7HNLgVwZYJ6I4uL7j3lSBjNLA=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d38e5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=h9Jg0LL12mwih1ymCTcA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXxM+yw+EqTwhH
 S9jaCdV8zJ5R+kMqzsBr6nh29C/Ks9y6HqDsKNeKRHMspfbsUIpzXaGxXTtvCYWIrK1YLhVLdrA
 rfydMVH93b6wnNMzmfZQxMWp/23jEwjGj3qV/lNYu9h5lrnZGnzGT5WdtPK4UgdLNHNIu5/uAGK
 2FAgmEQ7gBRmRFFMGMnZDlPAMUSdc/uFGI9lojCVqoqRlWJAsED9N5rM/44WaoA4g+x/2cXyqyC
 0AnU0XofhA24dKzeRhAamspmTDOj8MDurvdH4Dw5s3o2wITBvg2fqX1JdoLqoQsZoBToGxtzfvF
 PHYTA8WYph20yGIzLMGes3xxSX+xS/dYEcEkb+9WsyYLEJtcSiV5F4vfppg8KSMW7rUI8JEAWKv
 TEwDJqra7DdEzWA/mSBn0O94G+lK47hSGS9j/oFWJ20MHT2NIiClOStSWqt/Dv3U1cxBNHZ7An1
 VkQSKBZ0un6v2q67nYA==
X-Proofpoint-GUID: bpKgErG_8UEqY9ZMSwg2Q5ABNfpROoac
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300035


On Tue, 03 Nov 2026 14:20:42 +0100, Bartosz Golaszewski wrote:
> There are no users that share fsi-routing-gpios in any of the upstream
> DT sources. Even if there were, the right thing to do would be enable
> HAVE_SHARED_GPIOS for the aspeed platform as this is the preferred way
> of sharing GPIO pins. Don't request the GPIO as non-exclusive as this
> flag is now deprecated and will be removed.
> 
> 
> [...]

Applied, thanks!

[1/1] fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
      https://git.kernel.org/brgl/c/05eb687ea46672020daf27ca7894da46dc15184c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
