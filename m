Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810527;
	b=ZIpyPEk79WehmU3eeNmmFPKrqJye4wJ+sWhEZU1CqFZCTysMRPK988oteSu/zGbTNkoc
	 AJT1lPpjmp2trq1zeYRluDxmFfXpSJRaY0LtyxQwnW+zzuI4QJnmVdnbyGho4AQ7E95m+
	 87GnWvR965/JvoYE1kOlLiCQqcz+NTFmwXHxp1y7P605mmxamI+L+W5LkQpdsVgTBZfCn
	 2k+6NT2wI2SI5jiP6H75MD+JUAoxOCPZLSJkAPBAq2vudcwFmhN8IWRK7/cnGBWH3KTo/
	 xTUvixncXizx2xlkk5WzUeTg8WTqKf/ZFKKfqai9yrBJB12aFgt63qi9xKITe09rBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EtcHoaN4BCoxilF73eRHg3v/BOz3dkPW6arMXi4fSGQ=;
	b=O795wI7PhvAmWo2tX85PGBbb3Tml/OSy8KrRRki0JmAQ5O4ceny8h1mGxBLSiLfmZOtB
	 NYkRNqkcHZB6ZiRnfc9MAA4POTkS1citC+qo89xRoVCPQGj1hQ1CS2wVWJ8XrI/jru+2c
	 uozWLGqUvovehJdrN/OqSJ2ng/AJlWLOqywGK1WY15NXRaOjUCIQgEjfnExPHDkQXtQ0e
	 goiGUbRI56zangtZlyrP8EvdGASrD06NzW9609lk5BlfsE83iuSOU28190/eCE2X3lXLO
	 +vg2wLarksdrW3L2KVfkgiVUrqI4lxRz3cFmwKnhvZ0XtH0NcDBGG0P9ce0c1Rsfy+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVD2wrgB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVisnvYM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F5B606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F5B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVD2wrgB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVisnvYM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97asV02697866
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=EtcHoaN4BCo
	xilF73eRHg3v/BOz3dkPW6arMXi4fSGQ=; b=AVD2wrgBoWHsYH0Hmoq5tR1hS4Y
	hek8S8DCLTNXyXgWGzj/Zib2oBYL45Hc7z1m2E523JY3sgDjwUwy9VqKS7ZPbjfI
	SQ9UhPT0NXHqR7alOBx6Hx9PZLOS6kyX3wV6MjB/DH3BN2ioVMHCoc+Utj5kEP8/
	LhIUTb8KpLdLp2j3x0EgivOKoHw7oSqIa2rLM7x5pVK7xUlAIgV+bc9Jbb8j7pQU
	xjPRzUtAcMqxmhn6ki8mzRJxh7mv+1NwaiFCoNwowDffXjWK7dWdQPSCqLLpH6Sa
	jTUUkRbiZSyQbl6ZXVYg8+mE+Ptlmkd5OPqk4nuQNy2opVu44w/U9X6+tQQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rwcc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:02:05 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38751f8cc15so614572eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810524; x=1797415324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtcHoaN4BCoxilF73eRHg3v/BOz3dkPW6arMXi4fSGQ=;
        b=YVisnvYMaYM4ppo5nU+PSP1enAXpYVH6grGHgjxdBYuOB5w4XPkXHS6XDEhlOCSJwQ
         YO2qJkuj/DV1P3IRlpmJlQeUqgfT5h/QhkYQQ72zBvPnR0a9fB/YzsSLzD5YHTxCWbpQ
         498QctjAYwSLp5eUp+gWn7b+BN5OST1LV5XHJ7SsgcFquE607DqsRdUw5/a1ilITLKyU
         6PnCqoEPknwTWq9kQjAebP8GM1JTgFeGwT0rJSBG8OHVdRmvnqXnH/NzfW/AjdJUK8z2
         wWfjRsYhrdJl7YKhEmedXA5Jdixu8rSUNdTf6JQdlpkUrqmvLLuMtTqfOgIqEMfTzXVS
         U7IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810524; x=1797415324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EtcHoaN4BCoxilF73eRHg3v/BOz3dkPW6arMXi4fSGQ=;
        b=anOYD0l4s5wxDh7nrcyxF354xTEPIG4dz8N3OuEpO47GI+gM9vFx8wNietwUcFoisV
         +ObV+N+pLEivmMLc14aDVcGu5r7qEs0fk4JH3b0kJKgeY6M+cK0ieV3a/jRMIdoQZqPT
         qb/cj/yerojbE6MvM8GalsmFUMKaSw4GiXcL5cbcqLSovR/W2l51fsuhKOhDiLXL7lKZ
         B3YHjqrheqQfIQj13MRWqr+ZFBRwfvxnSRUHN4iOfvEOzZ7Ey5eMiws/lCDGB5H6ctjq
         v1srDNOKfVn6g749ryjgzUZMPwcZHb57ir09G1kg89xsdOcOyXfJeEmGsVne+tAFCsdt
         gfXg==
X-Forwarded-Encrypted: i=1; AL+hErEiXMJ32a+/ct1iEbGVEtmlHtxnWSj46fU/7yBhr7ztKJvCoilfIEcW7rGiB2NDwaFEncuw3UsLcP2PXNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpkE2H9PUJ1XvF15S9WRqbnnqe3lu/hqZxdWd5rvHhsaKmqiS2
	6HqSy4FcKgFfLSL+c+x8pu6iaDDLMKLzp0rTwnmVnrMlBmkQfsrUxQshH5yzPU4hoa2Xh9lwXjx
	v4d75r4vt6U/5y9XX4WvZBER7ghA6bilSmjG8I7/zTpRm3QxkNXM2ux8yuRzBMxFUHq4=
X-Gm-Gg: AZFdTZe9kjz03C0jYfkalJO2R3GQ+rRf6dOJ4b8qPBrBpsK4Dkw8Bp6NO+0vN+TiSBX
	rt3+iMSnyXlJrWj+LrTcX8oFugNacMKQ0UreHMfH3TqmYo0AEYoukDrfy+M9/mQgK6k92AeqI2k
	0PEZXlY9111xexT4kJS7PrOPnsbkAxqa0sZMRawF455G99AMLtHTULzlVZDfgIQdoi3obw+oS95
	68O/8Zf6FhnE150j4Qyjbz7n8joDMb2ZEXiMYBaadc5WIFVQFFXpKNcx4dsevln41bSiwFfYDlf
	QFeUwVWlQzy7vUQzR1PW+5xZXOenjk1uQ9VcXuve/fVO73mZMzYdRVlq0AysNpETnbCVtghtosS
	myyxNy0wTOY4QaDPNS8byFWevzj+lDVAVne8ip3M1VF7YDiqHiDk5VCVnm6Bvtu0sjvvpGUKY3P
	BS8WrIZ4XCniDO1/chiOZ2fvTkfHe/R5pIReIdL56ewf8yXTUtU0V7zsAlD0/ujsHF9A==
X-Received: by 2002:a05:693c:6312:b0:369:fbc1:89c2 with SMTP id 5a478bee46e88-389bc4fc8bfmr2372733eec.8.1796810523874;
        Wed, 09 Dec 2026 02:02:03 -0800 (PST)
X-Received: by 2002:a05:693c:6312:b0:369:fbc1:89c2 with SMTP id 5a478bee46e88-389bc4fc8bfmr2372702eec.8.1796810523339;
        Wed, 09 Dec 2026 02:02:03 -0800 (PST)
Received: from hu-nirjroy-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm7061063eec.21.2026.12.09.02.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:02:02 -0800 (PST)
From: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>
Cc: Gavin Shan <gshan@redhat.com>, Linu Cherian <linu.cherian@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, nirjhar.roy@oss.qualcomm.com
Subject: [PATCH 1/2] arm64: cputype: Add Qualcomm Oryon-104 definitions
Date: Wed,  9 Dec 2026 15:30:53 +0530
Message-Id: <4ee78c374c20e9c9f141d2e03733bd6f08d4b1b1.1796810195.git.nirjhar.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
References: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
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
X-Proofpoint-GUID: vs6dvF2mOJlvX1-A3b8rpK9Xh7-GYeBS
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b19271d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=5GrQGLK7XNvP-lp9pvoA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX39yAzkiGtrSc
 ZO7xQYMdOdjXjtXpYIaeF7cVns24ZTMHxWqKx47IAPj6VDgBiZA7MZ03BKRS3ZNZ6q0G8KxXFT5
 9DcM/lOuZ1GuprV4BO3Q3dv1ijLMG3g=
X-Proofpoint-ORIG-GUID: vs6dvF2mOJlvX1-A3b8rpK9Xh7-GYeBS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX1A1JyGY6Tusi
 yoYl8hs+O8No906JZYRBq4nWLyHeoL7fssRzU/JkS5cX2LmTeEAZmiMig7mSrJhY10tInCHJlLY
 2KxM9w1PGzDpl2W8xFI0dPxuEBaJUjvEQL+UuOAwBgaa9RdvRHt0icHe4hwvaZ80m0wzq4L3AsH
 cTp5i/bAG/Lb9VuVe7MV7EOAsQgyI0ybiQ7cwT7XP1s8EzgqVkpA48Kg+R0uuGkZ2qzjKiX6MGi
 fMapy2T+Z+MG3wSx1wtcvoplD3SuKK0q1vX/K401zdi7lBkYrJlo+l6+kxmvTv+MM3FIUA5nH7O
 a46Lu/VwewpNJYSI90KEkC1/o7WfgvxGNzn4cDvd8Hp/nyxows2k4gZUDTEKS5VtSj5+qWvOPS1
 qKFXyfb3tatzWcQIuOCS/ub5HZVsof8mtToBx3ij0ONdO0l0PRscxy3KISW5deAFa8Che4CfWfj
 ITMbLp2hg+pNMwef44Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036

Add CPU part and model macro definitions for Qualcomm Oryon-104, used in
the C1000 data center SoC.

Signed-off-by: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
---
 arch/arm64/include/asm/cputype.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index 6002d1d5f55f..7a2fd5f8cf13 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -132,6 +132,7 @@
 #define QCOM_CPU_PART_KRYO_4XX_GOLD	0x804
 #define QCOM_CPU_PART_KRYO_4XX_SILVER	0x805
 #define QCOM_CPU_PART_ORYON_X1		0x001
+#define QCOM_CPU_PART_ORYON_104		0x104
 
 #define NVIDIA_CPU_PART_DENVER		0x003
 #define NVIDIA_CPU_PART_CARMEL		0x004
@@ -222,6 +223,7 @@
 #define MIDR_QCOM_KRYO_4XX_GOLD MIDR_CPU_MODEL(ARM_CPU_IMP_QCOM, QCOM_CPU_PART_KRYO_4XX_GOLD)
 #define MIDR_QCOM_KRYO_4XX_SILVER MIDR_CPU_MODEL(ARM_CPU_IMP_QCOM, QCOM_CPU_PART_KRYO_4XX_SILVER)
 #define MIDR_QCOM_ORYON_X1 MIDR_CPU_MODEL(ARM_CPU_IMP_QCOM, QCOM_CPU_PART_ORYON_X1)
+#define MIDR_QCOM_ORYON_104 MIDR_CPU_MODEL(ARM_CPU_IMP_QCOM, QCOM_CPU_PART_ORYON_104)
 
 /*
  * NOTES:
-- 
2.34.1

