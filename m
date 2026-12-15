Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341951;
	b=ybocHkQ7wS+r4On/W1cRyWiaAdeBdN5dyFEN+Cj60yKLTJfTEbDjQvkPwpqfVZ7kQ2N8
	 rNGh7bBuOCfnF6zaxb0qIR4uXFGRdKNEHMLGAYLNZZGQzwi4SFW2CWOh58ojBR8zE4wRI
	 CzZruP5SOPWVL7tXa19+vjlir1yGkQgj9+EhhSPWrXAiR6nPV4cPdiqT9Jr2R0jHHQDHD
	 KhC49BigKRboaAYk+Jl+Hd5q5ItQr6xstw5eP22Loz8JXy1Q4mqu4jSh5JwJdSEs1CMth
	 0Uq05atpZHejRgoSK92CxH0MmNmOyT7c130/zRMtifSksd+KAES/HxHfo5umDPG6guQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=;
	b=iImMxDTMXotyxBBtVYvEnMNR85r9zuPUvmYM75OSkG6NrW5qVj01En472q9PieaIaRP4
	 siqevuHarEkBSzd2iJ1SeAFGufZBYXniZb1iecKitvlhfBD02rKvwGkAY3h60k300dwkO
	 IUxfRPKum/eH9BMJDv67OT96VsudTraeOEjmhA8l4xLjZ0k8HFEaAFR5NkHorhRseQkiQ
	 j9pc9WPacdWzhCjh1zDiQl9m27T7LQnx9haUOdtrXbtf6stpbv09u6nFQgS1f4eNltK3x
	 FU/m/q0ihrjCi522M/kbKbUMiEKJihPqzXbHxfzRU69pX2wvZgzhhqKULtncjnIwvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YcvasTho;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UuunV0A/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A423A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A423A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YcvasTho;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UuunV0A/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DIs2602859
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:39:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=; b=YcvasThoMSOsDafR
	3TMDsZg21+PdJycFM2zpn9cFxKfghyXyFeCwccDDb1qoRMtqm7eoCFzZPxYtLnHA
	5GFTAKczKU1ZC2D9TBa3Lq0o6ziFFtU+VFdreV37kMzihN3WJdH7szlVoaWQEguy
	u7V9dcPlUAOtuS0n7v3fnTI7vfSw7ANe1xn2hlx5Oq/8QNpFAI1WOPW1c+pMo5FC
	g05PiN7mn1aPwYOsiWFz0VXUUplOvu/YCCANov2z+F9pt091xYXi/H0PXqzqyYpj
	ngPqHdl7ohqygpmS9u+YFGco/GwEP6aHDY3dK9iKzh/qgU0CdsW5FXew7V/GXk2j
	lbp0+g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1t6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:39:09 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so1050703a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341948; x=1797946748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=;
        b=UuunV0A/RyKRWK3posot1IIB25ISkPd/QQPa1jOYFfQPqrViiByZXI3qcL/DrctUqq
         fXyjjQX8YViyFKN866pzm+L4U3PA4p16i12onlX1vBzYsDlj/Uhp9yGzuSkwTGsy80DG
         S6RAZhe44c+QDuOw9FDSIgWVWC5XyP2BoJPEuFDLK7BqD/WbYqjkWdC6KCaNsz8IuGyD
         2QYy9U2umQ/IzzjlAhZFm0juf3p21PRRdGTko+lVBSwHCw217Cvtov4u74VIl+ynlLRs
         tT6Xl+vuInHjSOYmSdQqUbgd7ZnHhLgcG6OT8NzIl7IlqfkBdpDp9Qt1CV2zkXBC+DeR
         p4Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341948; x=1797946748;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=;
        b=dp4xDjf0ZJ1VbTK1zCVSmRB8LGLkV5aTD2useK9QirjaSukv9/eHYw8DhXmINd4aYm
         zFB1f3Lf9hKuK2RgN5haDSghBtzBzsckNCMkrotO0PCuiZCE43Biyi+1MuyAdNwDrZYx
         tNBQILCv7QHHCmA7Hykb22vDqggymyMy2nDgqpasGFovgVlrkV09hBqh1kLauae9efr5
         +h8LjbZz30h0EU70llGxSu38Mfbuzi+KIbkapzsnifTeoAG2ahrzuTfIoW3BZ8rwOw6e
         VhZI26VHFqWFKNpLGOKdN5Bmt0ZdHE3wqV0rKjKy6toNyy+qQsc64WeKJPlevPxUd0sQ
         uMTg==
X-Forwarded-Encrypted: i=1; AL+hErENVU36wF9xJCngCGbPkm2A7bgAlcEEXQ4P4GC6Lg8RoOC/ZOnv13FpH6xsNGlxAj3vrqpbFAAVCry3fQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqerq5sGNtSVxSANepdJ3O+IpKQym9abWkepFj2spFJXpotlmh
	9/bF5KMv4V3HlqTCPFC2fdI7+D3ppwrU5UXAz9aw07/Awwq0fgE3nOK9E5TSmKyddQeIFwOwDmE
	s3dYxLhOsTU53rkh/LKnhz0e59LPMLt7/56liDOY7Y+A5OrEaHr/MvxxOjdZI+LGOpkN4/+D7sb
	A=
X-Gm-Gg: AZFdTZcrKsVy6EeJdozdN1rchb9bATKdVZqfiPK3otURneDGHSPL1O7A8Zd7IoB3ikQ
	q2IzJefNMIOtfM30T5q8FTTqTJHcSMA+FtGt8IqM8r4XPM1iyFdpkBvV/+xlAOnlBJfblVawyXk
	+BCWAL/iGk948w1Fm4igGh84OxMVh9q6G2BghshtqgsXHvSLzkiDRrqi9x2IgFLdI2q6k0uCIDK
	oWkiF1p0j71CEYnPMjG6MI0gfliPqnb1CaPJdOCZCwXlZEi1dSHMT5ueSGI4c1KNpNIEtVQr6Z9
	S/qe2Xp+Uvurl8LU9C7FE/KCPxUErWYdxaP/NYiYLFKDz8G/x8vpflsIAby3G3DSlbI6GEsT+cE
	ki0Wm58g0zKUSTWFGEww0kJsirjZpwMKukJ1vqP/Y0QjQLp2DMf7//zppBzd/xlZCoiSN1QEBcm
	QJpdDxqheTVVwFDD5fuff1YC31ms1B/NYjQ1IEKYYXWM4KfCVgOIOKnnIrepUHa6C7UTYfLCdS
X-Received: by 2002:a17:90b:5784:b0:3b5:35eb:5e98 with SMTP id 98e67ed59e1d1-3b8e9d2fbfemr9219284a91.6.1797341948391;
        Tue, 15 Dec 2026 05:39:08 -0800 (PST)
X-Received: by 2002:a05:6102:a1d6:10b0:7db:c2bf:368d with SMTP id ada2fe7eead31-7dbc2bf3c61mr259128137.6.1797341479636;
        Tue, 15 Dec 2026 05:31:19 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm80829625e9.8.2026.12.15.05.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:31:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Guo Zihao <guozh23@xiaopeng.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Andreas Larsson <andreas@gaisler.com>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] gpio: grgpio: compare the irqmap size with the number of entries used
Date: Tue, 15 Dec 2026 14:31:16 +0100
Message-ID: <179734147408.45380.16209080109841402552.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215121136.1731486-1-guozh23@xiaopeng.com>
References: <20261214082312.3537528-1-guozh23@xiaopeng.com> <20261215121136.1731486-1-guozh23@xiaopeng.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX+3fNhxasV+Xz
 KO5H7Mk+3CilUzdHC1nv1/TPlGLTCwSchYP20pgUJWUXiRdE6be67b4HYECmk+hEfia8MGrzJri
 Xrv6bMYgsiBTSVIQNwPHKvg6MCaZTxs=
X-Proofpoint-GUID: fdlex7yiuBJUmselOUNmk6GuesB_DN4X
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2142fd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=flARMFLHyp-X8DGL:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FHB-i-210PcLyM8bCx8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX+fXBg6dHPCTK
 Pt5J6sHtS5aWpWIQnwvZnJqJajzReu7rt96I3Hbn92mfvqqBR3kW7EY97bfa7PuFx0lJxSOO0nV
 5ADeOtAWxe6r9aAAxzS/oo22sLrnvPoILeXs38PCrbaTfO0SWdVC1g7gX9CmmvLef5+PVXYjmhX
 odkuY/HCeTpRbTS7RSJav5gobaMHyLVMCJjnS1cxIoO6Y274KWJ2zFIMqQBO9Fh6BaXUsleS9PC
 uU4DG/gIKo4BaDmDE9uZ5wkhh7Vbc/OF0Y8ZStsgdqmyA39Yme3vF0yghVUL6/GP4WpiWKEu2JI
 Gdgg5A8lIa0dSch0/7ZRCc3t2SDzUxYtaBygOHGMRZbOZNif7GaB+ITX/n/pETO7bN5lTwgzWRb
 knZ10H9BdifH+PRwL+SLS+Bc2CM3tDq3N+GeIjWpBo/Ut8gh3aYNrFd69mN2BXc6KejSSyGVGsM
 mlE9GRHId+ZTStYC3/g==
X-Proofpoint-ORIG-GUID: fdlex7yiuBJUmselOUNmk6GuesB_DN4X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150054


On Tue, 15 Dec 2026 20:11:35 +0800, Guo Zihao wrote:
> grgpio_probe() reads the irqmap property and checks its length against the
> lines of the chip:
> 
> 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
> 	if (irqmap) {
> 		if (size < gc->ngpio) {
> 
> [...]

Applied, thanks!

[1/2] gpio: grgpio: compare the irqmap size with the number of entries used
      https://git.kernel.org/brgl/c/1538059fcfef8b81de9595a6171172b83b818ffa
[2/2] gpio: grgpio: reject irqmap values outside the uirqs array
      https://git.kernel.org/brgl/c/d001dd2545e790e3c193cd96899c611b7ac3ed53

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
