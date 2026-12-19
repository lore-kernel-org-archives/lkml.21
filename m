Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715715;
	b=Y0DJmPRxVC6ENgOxGm0OXIv9ILfG5+Jn4TB8sTqWWBu3g7bwOfJXzdlRkYV56JRNjvvd
	 ODx2rr9GjsybOzhKo0zAFE1cccdwsCjr25LRR4vyRZopIZ6rwjljrV81gANDIG90ljTQb
	 SSTCEp2rstyLa9b8ge6V1sjMjxOjMMyFzu6wbFb9j1CAicQt/AQpyzcvwX8pqzoNOTWbc
	 5PPRL7t251L8s2Rn1LZAvZlcbSTKDyHiJ0zfYYvXGUlJ/lm+wo+m48pIJgp5sRGlKrBoL
	 +knSssbxBlM1mugKwQ4Q96HhUqf4GZaesErC7MnxXvYnYCv71eC3g4fe4goz8AbBtww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
	b=H/fmQ496O6LZRNpOeEsXlwfbLqbLvErCntGSnxd7CfUPIJ3WwbJIgnYHBiLEnCOyQQJN
	 JKXE7w95yi+0gwIFIzzpd+WjzEdqIx3vyAU38GoDTkrpB7D3LQe/ZhYc0NgaBXEY3xdXw
	 a7qa8QF9zieG8ZKauFvx/nEOAXXgcf5HXhWVt1kE0Gt3LtXQxx/xwLhW+CaPxl5WJyjZe
	 ZE0c6yWxmY7IH+KqHEfv/fiO/6lS/CE4Fh1jmrg6xMdeYU95kgWhNZGVneLroyMLHoJbk
	 AlCa7V5dYW4jHQrSX3gezn1P3WGKze61uOleuIwTkeB0nPLQKDLEyMkG+ikvbtD6Gbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ij2/x2MN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZeQ/oTUy";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27FF606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A27FF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ij2/x2MN;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZeQ/oTUy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJanZG1015594
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:28:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=; b=Ij2/x2MNdWPX67PF
	MLsZYLlNAgnbRjJDfeJ9Yu+uXEjHC8+Vnn/AAt3sJgKJ05SJ9fJBMzJbPWAatjYl
	Nwmvo377le48/d/LEHm8CdOxFWDwJKI5CX44Q7fXZXsOy96iqbwPFceNBqm28Orx
	pyqr2pqVx41rwh9PUBd9RQDSct6Yn0MrhH+wfFe+j/dDuGSFPSmz9agkGnMh5Coy
	1XkD7HzINqRn78JmOXbirID3io3IpbYx3sCELB+muAnnvHFlHz5Hp2BLc6EdKntC
	TNf5ObnsSdmai5RoqEbOgxVCQuhI5Bvjcar4iPKHujXUCHQaoy5E3/Nma8xKucJW
	Lq5EWA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8hs7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:28:33 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7ebe3b548so37725277b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797715713; x=1798320513; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
        b=ZeQ/oTUy5GqWLq8ibO6Oype5ZpJGrT9iZPG4T6T2XUdWQMriqNiFWQPqu/4SXipXb+
         3Oj/z50077GA7hCqGQHTT24TBgVhCqxYtJK49PxiFFZOsuU72v+tVMX/l7RiD8sOT2VO
         3GxcdJGJ0SQG+8c5qs/qNCcKMBlIkA0WO+J8PMtbFp6/5CLpx54oKu0HLbZ6FioKusB1
         e13ZVuOiKBkk50UrT6WxCZThX9crHMx8dOhauFGoFcZMvq5yWD8HOVP2QA9aE5Pem8J5
         A160MbtijgdbuF2iBln4BVnii75mpBDqw13iqr8XA0Keu0fSMWX8Y7nuZh5RQV6EA+lX
         AEEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715713; x=1798320513;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
        b=0xCpnfYGy2ZDSztuDUERTRHB3dKkRww/bQg8moIgFovmRyppXfGVQE2iCgFgDBZlI5
         8cJ8VMd5eXMggvupN0631ZodPeD7W8boS8of4rPbFYLwBgi0TbsArmGYz3neamEIgfxc
         h7itmXFmffq7/SMpK4VYXptWfEj+W2mDxFBxCSQizgEOeLnO5LNzfPvY7hf+k4ujaMCd
         dUcMRB3M99+cT+tAlV0hYwGqfIw5UHJzVD6C60BHiUBCKxCHbqufiBRIW1ENYFdhAq5S
         T6ibKpz18Q2iZvlm2GZSsP89RFohwZUYo7+c+uy07aj/V0q6zpqpPK+xm4Dxz+Q6i975
         8jsg==
X-Forwarded-Encrypted: i=1; AL+hErFF99xdcmyoYtPN8YqPQqpt0tRfpfvUEYh/yHSmicXYiviJy3LnHpeB8FDv+N7iXLpHY7XMcR9+kU6Gxg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uELhsSR4wnyYYdryC716ZTQHv+p8C0rZgDnkFW0rmHuQ5Zb3X9/
	ta68NQRF8HuUHgr/FPfaN6EoDiQ/h0raKvO4C7ZycEfTIxR4st82lWiqfXGi4MNjXy5vlR0EZIF
	+u6MiFJLb4u8HCPZ3Uik/zEbH2Csy0b6ZcArXIoqlLTQ4K206DIV+Gu6QXafxp9ovWLM=
X-Gm-Gg: AZFdTZdRjo0FzAS1bv1GrfbiiipaVh1KEQoGU91gCWsprtdFAINgMnZJpJN3KHKVEbU
	mHy3MnM30bi13ZWabq7mENwkQizKy8XldGYKnA6BOCtxyPWkTuo6LzLEVpNhXeT9GioCiOqpmlw
	PvmxYzmGY0LpizwB/IKlscQT/oZ6zA+5ERwYm5bQouy5w+NYElG1QKfTcFIH0a/sqXaaSbKenwa
	l1JAEwcug8tXt093oQBN2Ohn0qWbuooTWBxJidumvdWeNjQ16tCCcrmfSftlcZclAoHXZkkwSoo
	kfhe9Q2whu3cZepE3HZdUU6ZV7bhY+bNctiVGGOzeXWx3UxzfhrK76473DJulCzFeKx/6QJpHPq
	x7ENNfHegO0jXeHN4fB0XhBwsaSMjIygmLDdoQHq5sI/SVdX9eixBb1tCVlJW8HKHBy5x+C2dSh
	kA2MC50z1UlgTGEN06jbD2r/IKfn2RHmkmLnFOcLOhY5HypsDAzlAU1c0=
X-Received: by 2002:a05:690c:31a:b0:8b4:c3e0:e175 with SMTP id 00721157ae682-8b8e342d33emr8836977b3.68.1797715712909;
        Sat, 19 Dec 2026 13:28:32 -0800 (PST)
X-Received: by 2002:a05:690c:31a:b0:8b4:c3e0:e175 with SMTP id 00721157ae682-8b8e342d33emr8836897b3.68.1797715712325;
        Sat, 19 Dec 2026 13:28:32 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3d4c6sm12940627b3.1.2026.12.19.13.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:28:31 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across
 channel removal
Date: Sat, 19 Dec 2026 16:28:30 -0500
Message-ID: <179771571044.86765.13883014140548494683@oss.qualcomm.com>
In-Reply-To: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: VCA3gEbDdPOQi2zSMbuGc34i5MceD-td
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA4NSBTYWx0ZWRfX8VHl/GYYCDTC
 N9OGpTZGnv9FitQ8DA+U88ycAONAZ5cG2lU3q4v8Eyb7X5A8nEniBiR+BQLUFsTUgNrLwP0Gtp8
 ugimZLmOXgv1iGbZIWiRywOasAlY3wk=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b26f701 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=u6Py0tYC9dqGaUU-lAQA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: VCA3gEbDdPOQi2zSMbuGc34i5MceD-td
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA4NSBTYWx0ZWRfX2mFVcjhRHmdK
 wlnbvZSc++aImd6TtKGln98SERwciYfW2m83KNBMz6LkVZJYSK9pFHXdha1+gFQ6rmjzDvgvQIr
 HV6vUcKBm1DT3ySOmSJ8rR+eHUFLieHdOdLOwTJGuCMIvhZqLKeCOxUA9Zy80sHotEcqODKy57e
 ylSD1Ol8tNPRBD0VXKH94J+7U/dGs92mBZeD15C9PVbW28cev55jRtIzA5L1IGgaDlVXpYUfWza
 cuXVNO/N7ZRQ6ZtiPZXGXKx24fysnPwiEX6Ef8sAEZwbk/WrRccsVDmO7rhWUaxybm72GxmqH7/
 2TZHDA6PqSae8se6Jku2koB9/iydKo3RqwtTq3p/qXtMvEwmyQbagJ3OhAt+zXEr3P0kh4hiDQ1
 QZpFvTitANBCfi4Yhvrzf50W80pRVsDaWm5vgXfvkqLA6HG/MZUzIR0Rlh0cr1+3xUTj/75bA7j
 qI5RIP8aVddkIFQBq5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190085

Tested on Hawi MTP, backported to a v7.4-rc4 based kernel, by crashing
the CDSP during an HTP inference. Without this patch the kernel hits a
BUG in iommu_pgsize when the client frees its fastrpc buffer after the
crash, and the client hangs; with it applied there is no BUG and the
client gets an error back.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Hawi MTP
