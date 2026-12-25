Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176595;
	b=u4ASW6gwTNytVeN1cnPpM2a/rzsMYngSWi7YNKB7TBinJY3uROe0DceNREHJT/ErUM/4
	 n7EkmbzQZYkVz53I/lB+08bazas8v7koKKK2D9aaJd2Mp+ZhElDRNGca6qspJXVpgE73+
	 lHARIoUNxhT8Z2aJON0CkDFRXz3wIrqraOeNv/Yd8MFwseXcmZeyFJPaCPRsv+0YRPGtf
	 BKhSq3i1N+xo/xEoVFUbbClGYG/MjiNtR7BMbRE4LSwPi8rAv0qlNDYctPm1kRuahl5bo
	 w7Kt4XduezFrxCXrIp+OlYUkIin76zz2tpu/E7OEdaxgsmRLMLOSXt3W9K1wjIRj4Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
	b=M4B7aAbvq0yETFrBqDHZiKKtyEdPBryn2lHcKjXaap+5m9txfVg8zjQdwZikUc4c3pcc
	 zvfAJsc2wIijsQiTHFqkQgfGbOKl3l/3d6YIK+51gDD+k7f73bdZ3l+Snf1qMphXmktE5
	 zNsJDEMMIHuHKBxX3HRT2XjWmwF0xHZPizbaeeOuhtd7LxWl4utPiA88FyxU+MUX6fcD3
	 3L1DNuqFbdZOMEImsC+RiS7ePvR4c+pt18qdb9VjRkpctJOXFkg7S92dn9371AYg0Oco/
	 92q3eOkQHoXdIFUOiNlx5/QzKjv/2LFpZS9kAQavDMsHknEMAW2ZDjx5EuEbphAhI0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GuqCfgHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki1HyZwC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8724E606A323
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8724E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GuqCfgHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki1HyZwC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41YxM211503
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=; b=Gu
	qCfgHz1DnajqOLCo5oBM4nDA7RsZUJYBbnmlclsVopeS1zAcza7A0h0ZZl7Kqk78
	na9LRk2LaMyczbATnaKFhfO8Eor2uQiUDRLC2d5RRKIW7xNSv4Vib+72hWyNwBtl
	uRoyMNGQbtBOiAV2bhDj5Rp7puSYbsYGE397sRgjYtCzR9ii+LIuGU8JOQ249Drj
	qGuqlKnTjSdZ98HHGguYBcsYh92xcxiunFCQi1T6OcAaRsdZu+f3IJOa9VTR3px8
	WiFahqXslcPaoldCjXdTPMBWjhrs7Sm8YE0ybloqxq03l8nHHu5aoFtY0KuUNQMU
	3C44ylp2MXAT667DXQ8Q==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpdc8r3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:29:54 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-681e767362dso5663520d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798176594; x=1798781394; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
        b=ki1HyZwCwTxvQD5wl9wois+1AvlqvcbyVVRRsd0GG+dlJz2AV0kpd/6Yh3uVEZ3/T4
         FtntRrgIUexyphw0c9wOUzPABM9jvWQoVQ8P2uy4KtJEcu9bqGZgu71T/v+X1xnMx0sH
         DejJVXdzQQpGia+T/WX5RQ4Pj7iEdR1L7hWUY34Q5zGrZcJp+eE9y30+ldE+YAOJUt41
         5CLw8B/D4dXBiNcq9s1jrR/6gp5ZyuUn63BKk6bAaj63bhCHRugeyBlg16RUoC5Y7/Ux
         8Dj9Kwk394SGjwcHiKv4TAxEEr74j92VasXpL2l9P4WgaipMtlZ/RgtDx32o2NElX782
         KOWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176594; x=1798781394;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XaNMq2YeudOTWHf4wQJKiFl73vwEQber8qYuiM8lE9A=;
        b=Kf69U/k+0+YKSu7Tz63Bm/yaM713fPfHUA35kkyb42HXUa6M2YYId/REZ+EHSNe9zB
         XGrUVrs3qtst8R2MjAxXcu5r9eiASC5vYvS1loGr8wBcyNgEE+LbJzNb9+t6cKuzaXn4
         8gAmAUA+LDUiRokwHGLCgmgIe+lRwcuIlJCoeGeFo6x3i2QK5KHmX+xZhWmhoFY1t4Cc
         Ne9RUhXykXdREneeuOSJtfKjnkXUsGdG1Oq586VnLejb1K0Ug5m6NaMnuN0Bkor9RsyS
         eZWbVlqth1rNj0w+Tl3TEZb4aSbPUBdlu0zezt4HNJalmqtP8cAPQHWutCC7JFvNUoZV
         bE7w==
X-Forwarded-Encrypted: i=1; AL+hErEPmLqeeQ0iEBEtOd1IugDTpD8ndAFj/DbVqQd/fjQ2jvWat8rl4DHapjMucEN49wcgoJd0owIwsPOiWhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4UcJ0LQbf+mrS+FAhGM+pEgxT9+vHHncQWSKzKMbysIwtpbPB
	mi7mtNP0AlICAEdwIi/H5Jbg2rNBacHI7yZfY+UQAeV8aJDwneMe/KoyvjA+HeD/cVLbJEQmTIJ
	1S7sQyiflp1AU3doHaXPVJamkkp2ae5B0xVUupfsydS4utmvdXBq/93n2X17WlzLrJOA=
X-Gm-Gg: AZFdTZcXYyChi0vpvCKApLLH8t6SaBJDaPRt7lQKHGCdPfehCnnl9EUyIg1+QR8P4QT
	QvRb30mLN6aSzW+trcgJRYiLt7Acrywpahyjqbi7Av8rBd/eu7IKVlQ4kgGFxHChEROFf/RXtLf
	L+I8YGWvnEr4/3+7F9CAERBVIh7fEnf6vVJxWDY5M4mjgM1PPLLJ2FgDh2VfhbHBlq73guMU9Wt
	agkLU0pM/EYl9ksz5+C15J4FlRoBtPKlCnI0K+6iz2j0TcQhN6jWUzHchaa0NB1DEI3+0jnPKlW
	Vi+pxAm0iBTml2RjaJ9AL9E75hYVvDTu705Sqq35wkSnBW+ed+7C8lbajzUR5/CQMqYTD8hr8KL
	TPv//RLp3eM2NuljTBDjaGi8RyVdS8d9e3xACjmGcO+nHqAximq70CWEno87hJOMb5t6dOblz7s
	jmfqJalzi+duMtS5B22G8i+hOYuiA9CAeWttUe0d+PJPK6OBl1BDlRqTw=
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id 956f58d0204a3-6820eb44feemr4095919d50.51.1798176593815;
        Thu, 24 Dec 2026 21:29:53 -0800 (PST)
X-Received: by 2002:a05:690e:12cd:b0:682:418:4207 with SMTP id 956f58d0204a3-6820eb44feemr4095898d50.51.1798176593046;
        Thu, 24 Dec 2026 21:29:53 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681ee1bb648sm7097036d50.12.2026.12.24.21.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:29:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com> <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 00:29:49 -0500
Message-ID: <179817658984.88008.7536500238491000394@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: lH6aBmWyWcZh8DN2sOjkO-wOGi9LMFUF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX0Y3crfqN5Tvx
 u6wTofHhIxcRBGBOPTBcfDe4e3y8NW7VWNvyrYVy8see7idcyzsCdPZTNtk7IV7Y/ZTGZe5Bjd0
 BpVrjriHtvzfzsbV5/1flGAJw02s3a/MJC6x863B03gMShKQ7dZ6ycgnno5h32dVYVB+Zwtk42e
 jBG7koIEuP2TEfzxN6OCAQXMxtBQ+FdFkHP1wrIgU+H/NDQD/tcl8s6cy1/Z6FDlWaaQP9DQKhO
 YMYfcJBe3aBv+J7q3A1cqvIx8t0SONkLY1zBlR/EKjiAYyH1DfvrP4WwDd6tKUAFvmjd7ddtaU5
 wtpOu9RmeYikWoHQ7hlAHVUwyAxnFqQW3/X94gfSsclDC5j3CjkTkX5EfRYvOQDofita47FU+yv
 CDkh5InNrEleEovI9wkljZhG1v9wtZ1lN36SUMpIv3ei1pUhsX+xXBi1eWAb3y6I3DYlXQgqPRP
 D8y5xKGkQK3kcwVr0dA==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2dff52 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=fR5yhG-y66bDnAyuGj4A:9 a=nd2WpGr1bMy9NW-iytEl:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyMSBTYWx0ZWRfX3VaGMRgUU1Qu
 Gkm8lGSY4UmhswiM4d6XNmWyhOaCh1TSm15+4qtWjHN3KNXs8PZxmbgZNd6A1WotkLvhOH08aQ/
 6cc4Smc5DKLaEw0gBRWb7t0uOEDuJAE=
X-Proofpoint-GUID: lH6aBmWyWcZh8DN2sOjkO-wOGi9LMFUF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250021
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 15, 2026 at 07:00:41PM +0530, Akhil P Oommen wrote:
> [...]
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.

Without this the Maili MTP shuts down under GPU load [1], with it the
GPU throttles and the board stays up [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/749763#L24303
[2] https://lava.infra.foundries.io/scheduler/job/750723#L2885
