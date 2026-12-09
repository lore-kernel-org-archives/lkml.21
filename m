Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810502;
	b=PghjEW9v2FxhgaeO8/G7/kAZsWMrWOq6ZC9UziRh0qGIfH3NacR8Wwau8KRn3CWQlPOy
	 69WjRHxlukeBPEb2ylthVFLs18PL8xpu929pUZZoxH7ruFgIcQr/8G0D8EwASPxr6Wt+j
	 P6K4Wy+Hf49S3IbuOJp5EHvhK2TT/0UEtF7DXjzE27XOHRyHLqsEnmN3q2PR0VZIyTtyg
	 QGSzc479n1lsbZ4356k4+0QQ6ZDe51CgGhipCQfVc4qgq8TjlGYuNrnFuBNBce8jcg0Up
	 xGL41IG1bsdWBZ2hpuWwvZbms8N4OzMLA13zSRwKePlWCurVKUM/YknH5rOLG6YKiEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VjTalL9/wZjfcHCYZlSN8oHjizUM7JDKmGx88XcU2jY=;
	b=xR7Svotlm7+bp3DD4U6mOE7uOpzK3MoaKAcWKUQJ2SRCYLtN7B8zV1QeIF7wmuiH7mhg
	 zJO8V7vD+JUeQelplrWKQYVnRmUAp3aYGXP9RD5SE29ZzriESYT4rgRkT+E/g9nKi1N7U
	 KSBm79vxPf3qfq0o/g0z5ACcCJ/BxLcnqgDo/IJ3OFvozJkghte13ubb6lUCA1BnKG9Wp
	 X/UafHy/AMDmk2XihfIb67enzCpARHOnB0/lAvmYieSv1/nZrAghqT+sIU9m0VmG89vxZ
	 cE1zvHy7SRKrppIN/BlA5N55T6XE7J9bim/o5AQ9ygAZRGcj7Nkf5GaMqzw3JXYPldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SqShcGWh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OW/uHK3e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5F6606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5F6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SqShcGWh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OW/uHK3e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aa1D709119
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:01:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=VjTalL9/wZjfcHCYZlSN8oHjizUM7JDKmGx
	88XcU2jY=; b=SqShcGWhCdYAwxxFCFi8fgPnn3lhWDE2BueHzoNWHrfQ+obZPrV
	jrWRIOf6qXZHUONflrzkogC+AgYV2L51hchT4cXOydmigCjQ0x5tRxS0enD0cjrc
	kTSKfiqAid0Oui7CpiO6ECgNPybKu7c1U9p5WfJIVZZWpxvV9V3z9jPXNt/EeDou
	/HxKXAz/HD6ZIiVgO3o+Fa2nmgMQINBNvS+LfR4Mr8mqL37cARKYWjFpFt8jmLlU
	WEwbWAL4HBIf06MEeVrB40dvJfzXgVXSvJJ2zsJRULU4KYu/RDuSxNl23zVzLlHq
	lwA0fNC9rSOd27qVnCFuC1jt918k5fO95Qg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92s6s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:01:40 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so1533234eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810500; x=1797415300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VjTalL9/wZjfcHCYZlSN8oHjizUM7JDKmGx88XcU2jY=;
        b=OW/uHK3eztV8lVfn8lO4Pn6LZ+p8innJmsZBEHiilwDFsXbW2QfbeRbS0NGAbaHKuE
         805EqGTgSbLIM64fbGE6UmGH6G+jHJe7InkI4Us+KfhubUhCssUx1j/e9u6VGlHDrT23
         IM9B/MU777hi6cmusbclBPaHYcVJcnbFxjz32wtwDYSvBPH0NfaqTzlgSQK9/29bHS2I
         w5kPPOpEvesBK+0fkcIcLEckv1ZxF/4EaTUighNON8cOe07FuD29IHCP2xhA2uhMxmLD
         hfwOI5drbG2NKXkWaAa6CaklGzWdh40IbEplMZJGL9UJMB5ex/fnonLvT5X18ZKi2pCR
         0wLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810500; x=1797415300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VjTalL9/wZjfcHCYZlSN8oHjizUM7JDKmGx88XcU2jY=;
        b=cyTw6AjEB2yXX1tWP1XxstQM9AU/qlxjfdIjzVzoBkQKORl5FBYTu0dnRisVaet07A
         uiyTkgMHk9++VfNxnu1TYrZDXgfeV5hpjGKElJDgAKjY4P5AORU8Ht3G+MjnVXtjjS+I
         jZe+WcGsG9JQKv9KgZDemT/7erOr3BU1TS0H0kYV/G5XY1UQHM1FAF1T3mvUxKF8f0op
         UF+ZTzCUzTyQHGtIqVRoJRdHwLvJAj9rU5594YLPyr7pabnocu4EZ8STHom5dakFAaeD
         50tlDjJ0Lao4uPXntPcnehpvJS3H32H9yFmgrmy4NKZmaqoyFebU/oxDZUfdTZrdjrsA
         UG6g==
X-Forwarded-Encrypted: i=1; AL+hErEuNB/s9orOKbgIrQ18Q8nwpdpR/HxkhrvcAEy+fu7ZjKzjxBOcD079ifI/VIcDOYcTn477OSR+2cywDfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGqc8vboKeBjqgGYSvPvjm2m1MijfD/GBsfwXo6U5pJn2j0C4/
	m58wcVKLe7l+cZAUtBc+PTr4h6He6Lqx+eZcgbQAzhVpBglxo4f5lcnj9GAbozQwOjkgeR4c/5i
	faF9e8zaabQg0lvk6NPKYF9GrHRxAtlRSBXs+QEcKY4ePjCEqfHnSUEHfVt9Zj+uL1O0=
X-Gm-Gg: AZFdTZfEnIItymnG9wViBFMR6nGITUby0EOmLiGpj1dTFj+GpvOTkE2I3+KzyvpVTsi
	oyDfOC3RlfMQEnzBWT3CPaAw/wgDrb+VyZA82Gu7DFQCurq7LzujRXbG39yp/cJ+auti8qChZyG
	a/JcXWLLw8mQ4HeZy6wZ55fP2euf6dCL0P2yStqATp4mNgnLkvQG3qikW48sJzmXRxX6CnaJTjp
	KabQyp0XG4pAjFFSn2I9dQ9Ufmef7wKvUZi9EFukYtpMuqKV/nRkBz1HxYyCbfR+er0BUud5aaI
	kWpsyoeG1p2wBYLAe30J4xqLDiOTbKUAUOyrtsIRij8e1BwO8R0chk44wQbTbL7lE3R/8+iKCN5
	4hbfXJeN21RCzY/pt9SJ6E2g4nt+vMO2/vZupmYRCBZLb70KPRPeEyS65fqpIwNDt95lmJagRgt
	HYX9AiG8LgP9gwakJJP4Nov2pAZc4WOGd+5U4j582d1ahPPCUkhZVXmUaz+2guT8gbvQ==
X-Received: by 2002:a05:7301:d813:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-389bc3777b0mr1667112eec.26.1796810499397;
        Wed, 09 Dec 2026 02:01:39 -0800 (PST)
X-Received: by 2002:a05:7301:d813:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-389bc3777b0mr1667093eec.26.1796810498822;
        Wed, 09 Dec 2026 02:01:38 -0800 (PST)
Received: from hu-nirjroy-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm7061063eec.21.2026.12.09.02.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:01:38 -0800 (PST)
From: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>
Cc: Gavin Shan <gshan@redhat.com>, Linu Cherian <linu.cherian@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, nirjhar.roy@oss.qualcomm.com
Subject: [PATCH 0/2] arm64: Add Qualcomm Oryon-104 to BBML3 allowlist
Date: Wed,  9 Dec 2026 15:30:52 +0530
Message-Id: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b192704 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=qwDD1AnVIYUKM1UVAUcA:9
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX9mRxAOcAGjee
 jgPMm3fAi1D3m0PPdrX5kT3xqImLsO07ORs5s46UnfxtvYCErjhEfhCxL2lsjstjfTlSfrTK7kG
 IJjOFYJgHYL8i9HNTN6NEjDtCr1ZJweR8uFIDMQntfPF83z2blEDGwKFxr6w8ApXft9qExISUpJ
 N/AGzt1xEASkwEKDYtQoSL2VntOVCcCYYsKJTZv8KHiyais9AZel+tdpxStUL5sd15U/Fw8XYLb
 /h5DOxrjjIRSMAWW1N1kBuh1dpScDvrc4UUHEz/TBHh4SWf/RfGRyExblGKDATpfGr2+61ithhk
 ZitrUT3e01CX71PGs3BK98pkSM2gihkMoPDeMiEiWMt5dZNfmboZAcWFT5n1IlijyRV4JkvBkiI
 Q2B6TWI0CGZS1YcsD9mjyEp7Esdp3paDzcAn6Akm8HiYm2UZmkb9MHk2Kr1sH+AFqxdxanO160m
 wToHdCcb8Cq9nkNZzRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX4PyaCoOZ0HKA
 KQOrHxa+QK/wC86fKKRLj7brB0y6vv0bFV7DQW1ww2eA1KHq3Rr6W2HihTrNHCi6rW0cxsvUQMf
 Zbya2kxW3GbZVOCKIt8uIIzqcXDlAWE=
X-Proofpoint-ORIG-GUID: YhFjiiWxr5G0pj2hHP9b2EYRxJCIB9US
X-Proofpoint-GUID: YhFjiiWxr5G0pj2hHP9b2EYRxJCIB9US
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036

Qualcomm Oryon-104 implements BBML3 feature. However, Oryon-104 does not
advertise this support through ID_AA64MMFR2_EL1.

This series adds the necessary MIDR definitions for Oryon-104 and adds it
to the BBML3 allowlist used in the C1000 data center SoC.

Nirjhar Roy (2):
  arm64: cputype: Add Qualcomm Oryon-104 definitions
  arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist

 arch/arm64/include/asm/cputype.h | 2 ++
 arch/arm64/kernel/cpufeature.c   | 1 +
 2 files changed, 3 insertions(+)

-- 
2.34.1

