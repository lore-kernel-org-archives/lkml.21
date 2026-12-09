Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805540;
	b=qYZJwz9T04hCqW+YErk8K63f+wo0makaKZ1dgNPFbbVvXBCtQ2v1PscDIv7oxpp002wI
	 NhTTyPMlAzZTeXqV7XxcKfMOSiFj9+ymzMkCxSukj2pmQTHIofCNtQ3KVSQk/CEc85ssR
	 PFzBIZGhjHS5qKlA2T1Xy5Mkkj9lffByx+VGffNuafHQYtm4nAoYayCMpDMxHsCY5a2oU
	 7ZGFNgacQBtmyGz1//ibCqPP6ZpPZ7PiFVJ7MltQtFj19BJV2RGzOF3rrHY4lA2kBXXAq
	 ltBfIVFTBxf9rdfaKQ7DtZ/zfLKNZ0P8O6sEE9m4Ti1R9/N2FqZfRpU8HqtkTkkVnxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
	b=pPe0SMTZvrj6b9ftlWJ5CzsBp+SsX+XuhoTQ/5bdZSSq9Y8XhvErsvruOi8rvcwFfQig
	 FIGa5nHiguMomTN3paDL5xG6/ZaYzZFnGK1sOrJicuwyKiCLHoV9NaoFlBvrj4wab+S30
	 AoKgkhCZUEB8BRsYUsQ3nOyE2P2F0sEmROMmtnjB+Yt/Se0YZ8HnOQpJTlv/WZFEwFcyh
	 4G4z6/4ibkt7dCh5d2auTIcUiR+bjihOdAVWoxrj3UbU2bhGDDqydOwviphJGdpyyXDML
	 LNPDdYdPIzKoTRDyV7DUOd/R9Spm6GoyXtQaca0C2aP4xgtc4cBznAgbppaT50XzXBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4882C606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4882C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L35fSEop;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1PR2VpE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aCLM502687
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 08:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=; b=L35fSEopk55bG2t/
	1iqgYti3gQLD1Vs/aoktbNLNnQ9E47KCz3WW68o0oiDLC+pkiu5kK/rEC8RhB+Ni
	1FfK3uODBwBcLFaA3SXhbhwoSUrFNGCGoMBN9Zcx32XeeQSIC9BItuGH+A9DcrMe
	tP/kEJKSj0n+SS2xp7M4pcL6p24iHccMwrKv/ZKfSIM35nSHZaCAzuURN+kUxsaS
	/1KzoLlHu+Qx6nLSVcguy64FH2hu4StaURNERSWenWJgDjOnrNuk1XuSfkqHjpuG
	zfLdNFQRpNMh2KTwJ0PjNVuskKdQir7xPrzMfQhz/bfX6xODddEaZvGXxoATQT+B
	sOtOdQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmsa53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:38:59 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dbf67a45dso8240231cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805538; x=1797410338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=R1PR2VpEcvQlCsp8cisM470cJILcy+rLlbN3DOU2giLJJ+VEedLuIJ/ZZlkkH3Ncd4
         63Qce6tJ+EQX2GMB9virpbiEcTGqI9T885setzaOdKcrLVVBC+AxNBHAqc3cdmgvrQHj
         G+5AcqqWuy89v5I8hbZCC6jJMGD5po+yPQ5Ur28LjgMksBCbx+Ju9/FkQScsVkMcTNGs
         mDJL8q2BKK600ipJtFunZfXq+MrV7NLJIHtRIUUhwwHb770K5iDQp0jzklmR95H0tor8
         AqY/COVgJ/WJVDly7cEK0tlIKzukLHcXm+ZHStTapRZwARYSGL1UQUUAAG3BM9ypBI1u
         xSEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805538; x=1797410338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0cnGUTXAkmXPeynU3vuFt7Gk1kF9vtH0WTyZxbVzEA=;
        b=yKsxUhXglZbpA4xNgEMllM6RMIlYLZTj3a+3PUP2w0ENRTzkTew5Rr7W58ISScOtut
         6ic+5MLXVvdtuVQU14DvZtja/lz1BEPvJALi0fKycvsMpW/saObT6wv0lT+l4fpx3l1/
         v5fphKy102xnT/qHODgyNM5IpqdGXSkmGotVZU/2BXbtFWA7jtl1xyLOK1/ntbp1SPxK
         4t8I+2wFe1BQCQC80NTrXxUFE/m0o5nWDiA+wgti7fz5ksK6NUjVPVEooMU24m3blB3Q
         v5U67nX9UljiHiTDX7rq8OKDjKrMXkU5TwK2tyFyZ+2hrjUkKQlI6LoR640UCnzVqXoM
         GS8w==
X-Forwarded-Encrypted: i=1; AL+hErFkM9WThK9bSp6aSQDi6qJ9R1s1cMgHzakpt57o3j0Cg1voiMDXlU3Px2uy4puB5A0mKJrIPxrP7nKVOdE=@vger.kernel.org
X-Gm-Message-State: APuU4Z97tLjSv+aZOrf+ZJvkEyNZnkRQSh+S7QSBa9Xev5B9NWkyzDfJ
	IxRqAfBQNUyL4BeANev6Kw9Aenp5MLZ/96JGoYFFs4KUYj75i9EHSJe8WzLvP+Dt3T+FUHbaZ/n
	z9lRmIyt659zTGtBWqe3MMptiYCXlu54rB7UJBe+bma2Bd0IDBCrrPCLfRS6CHjdT7d0=
X-Gm-Gg: AZFdTZfD+AzSFO75remZg2qNPM/9X7bGoZSJ7RPu8akbIo3hUAEzB+w2ciYxL5awjAL
	pdW1SKIphxAUemftG/GBGsOpJhA8o/PPQY2r4tm4wMOLw2h3lmSkaw9pq/q27Zf25OyKGjYknqg
	07eRLmasRKvGB3BASqK6jZi7X1Dpv/ELmGub1wL8ssUi5GCZU1N2N1K6KbRp1JcedO0YhCRXDMr
	miqzo5bPfalThs3pHlwtXLSUOvEjM5OpsQbEhTp3Uvm8yb4OwB6f69ZdqPw99B08ynhTrC3Gu2N
	QhGPVR7jhsLAoiiCrGzyFqa1SSPRnTr6IZeGrx5wC1vIvrd4ao7/c+XvptaJBlXLKqYK3mDdRXP
	jampAa1CfI0zZkqoVysjlUBq4F4ZSAisl8fGC/AHUlS2Kua2xAYvdZKvslJiCsxiuEaguflkFiD
	Mh
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602701cf.69.1796805538225;
        Wed, 09 Dec 2026 00:38:58 -0800 (PST)
X-Received: by 2002:a05:622a:8b0f:b0:535:a5fa:ee05 with SMTP id d75a77b69052e-55e7da5ee3emr24602321cf.69.1796805537611;
        Wed, 09 Dec 2026 00:38:57 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm16173835e9.15.2026.12.09.00.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
        Long Zhao <longzhao@ambarella.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Mika Westerberg <westeri@kernel.org>, devicetree@vger.kernel.org,
        Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org,
        Conor Dooley <conor.dooley@microchip.com>,
        Chanho Min <chanho.min@lge.com>, linux-acpi@vger.kernel.org,
        Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org
Subject: Re: (subset) [PATCH v15 00/14] gpio: add Ambarella CV75 PL061 support
Date: Wed,  9 Dec 2026 09:38:54 +0100
Message-ID: <179680553136.4962.13902875440366903540.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
References: <20261118-cv75-gpio-v15-0-e3c563673fe1@ambarella.com>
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
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b1913a3 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=aD3tmixSahfXdVE5_dwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: qHbWpjlSne_kxVHh6sfZIb4y2C-3kSN7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX1jt+F+OnQyQU
 XtS8s5SDw9ea1/RmElk+wUetYzR6lbzdr+JPkqho6jyHrZsnO+3e1JecqGQSlZJUjt1ELOKjPoq
 wl1oYg5bK0AfJjoWmudDMx7cNyJm960=
X-Proofpoint-GUID: qHbWpjlSne_kxVHh6sfZIb4y2C-3kSN7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXwaVdFnhTxkQA
 JcwjOFMJhTqGmDsbg4MoAvD1T9/UVk4ATDAXxKBnM7omYhpd8xz/LN6xKdolO2rdHyBHUJdFLBj
 KM/ak8AlQQFDyzXeHcjLGMmJypObE++AnuFMGbWHd9xpiszXbQ7JxMlW3XTl8N+zhUxDTiBnh5P
 oDOTEuv5Rli4t+39SVTJnjh7MzmiHhUZpT1/y1/bVLvhxmvA5vfR8aLj0rCSc5FL20xaTpxM/E2
 F6o2QoMM8FncJVJl/G+9ampZvdnAcsgvIxsLbHYLEAZFi6Gz5uUnOZBhoKBJuBXpkSr2DeKoZfw
 nbvtCmmlFeaDtl9WFwBKoZXcBQHy6s6FnyPyEpY5hm2l1xsfx+/GRAl7LJW/SCQPSJ20/kCDgND
 iEy/n3N6lqV187fSwaA8U5l/nwb0n6Fw+zpGJEf1FbU+0vvkfS7bZHLV8o+PVH+CE7rWcyIDkLX
 1ped+5C0X6arsuErx9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030


On Wed, 18 Nov 2026 15:42:17 +0800, Long Zhao wrote:
> Please take this series through the GPIO tree. The quirk, the PL061
> conversion and the Ambarella layout belong together.
> 
> These patches convert the ARM PL061 data path to regmap, then add
> the CV75 layout. They also request ACPI GPIO events for an external
> irq domain, and remove the gpiochip before tearing down its irqchip.
> 
> [...]

Applied, thanks!

[01/14] dt-bindings: gpio: pl061: add Ambarella CV75 variant
        https://git.kernel.org/brgl/c/c60131b775b56b770cd7704210aaf788cc2020f3

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
