Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521480;
	b=FPZ1JzvXnFmR6VV6Q4Bgaee8m+WD33Ey2Eb8GFz6k0nMOhyjhIoRSKiWZB5fhUqCxoXd
	 JrN2GYO8pemM6GUEwOSXGNHWOTUMOO5XUvsprgmrPUfb24ay1AUYteE7zswKlB9ygflqL
	 Ysh7N8HwIwdd30SgBCt41upTUEv89QkJRet3+Mj/Gfd0RVFWmBGKt5BM6P2VzbADV+zOE
	 NYlW+ImorMlQM1ruRN01OTZkB54JyZWExPxDiPXxgDn2+DUzcfCVFMcvp1GIINzsc04aH
	 5FUWMJvnOi1HAnjhuSK8pJMZs5WKh9yh8uW/Sy/+kLi7e4cywZaX1fcAR9kczoe/AaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cVnjz2L80fC79iZzPh+gdyVtv3S+OJ/I9XBnKXnzZEo=;
	b=3UePnltCyWn9yPCobZr8iGIlH25IQc7P1v7jyCG1ppx1o00yKL48VJoPia8b9QoxE3ls
	 i7hy8oDtUUaZ9ovQgLtMcpOL4SpH4HxueRzDA92eO6CykUkZ+jKgO1ofklSPQ95KdlElf
	 S4oruAZ2Q+HAk639qEsn13JjWScP2FuvdI75tKbzbJKe8qGjVzUwNUrglRlkI6qpv14zW
	 qIXAkiYvQuqdGjHgw1+djc40e5Qal59QTqWedIJG5pZtnjiOSF4Scy0O1fGPKBwscNeG8
	 IsZlt/11WgpjUrdCYHdKub9k1U9aPoH3P+FGMpvp1tlHB40WCy4fLmAD32KorZ8TQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXvmgGvR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKCQ9NzZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DFD606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXvmgGvR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKCQ9NzZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Na2ss2669546
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 01:44:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cVnjz2L80fC79iZzPh+gdyVtv3S+OJ/I9XBnKXnzZEo=; b=OXvmgGvR5/m3I1E9
	D1h4z3LqpuQvUqsOGM1Np5h090JzIJaGSfqwuQIm8x8DjW0T8VqqlWI6MBA4JwPx
	6O94nn7tcJTLRNtXrJp6swfYp1/7ZRJgKMfQKMPhMy041W13avPAKOWOc1cwCLYo
	OKaF+XEiE5bHk18N/nPw5j1Vs8DYOwG6Z9VcKa2u351hLUBfX79VelDXMVWSolYt
	WS20tzJlNafVYQNlT4mLvTAQg/ZeP5Wz+CHMTzjgbYPVV0V5tFPhogU1pNuugTKr
	p7WIJzedd1bNUyhWVqruav4sP6xbhnUN7mRlpUOfnYj31PiiIBEVFRuvcJa6+Cbx
	2UkO6A==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj2het-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:44:38 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b0e878f574so35858927b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 17:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796521478; x=1797126278; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cVnjz2L80fC79iZzPh+gdyVtv3S+OJ/I9XBnKXnzZEo=;
        b=RKCQ9NzZ8UsQQO6S0F1qUedQclXHo2ZOPsq+hY5k4HmAMVgA5OZMylW2rboReovnQr
         M6IAImOwaaHCosiqGoXVaB8aU22nkTdNFMq+ekG2xJ0ZN30j9tXREusKilx2C8QgnkPv
         /1r35wderpMUMPmi/JxJ2MTf6o+e2P7wlRNUPntyAFpojuWjgC96AOjQ3fPK9LV7DOHQ
         cd993/cFiLLm3fPhHrt2mfp5qM8S38suex/rKQkEMEkDbyAhzFsvC5PLZGeH3+QF8ohm
         L97OC/c6Al1vL1FcpQsQvALkIVtDXaHAKDzwBSHsr+R7jeIFgRvjLWu7Qpjmf1ljiYfV
         BKJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796521478; x=1797126278;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVnjz2L80fC79iZzPh+gdyVtv3S+OJ/I9XBnKXnzZEo=;
        b=sDLak+doUEBSo89bW1xDRilARYVZdcZrOAdcvQP39+GLj6ZSZtS20jNCiyDCqoYr4x
         WXkmNecZlkHlTXmMuFMr46Kcv7YfhKVcxO63eL9HRmqE/N0cpuE4Bn+urOiXPjsd7fuM
         QoB7L4l22VpjOXpvGa0vH7S7G3YP0o5+UoAJtafel3W4I2OMUXV038arcX4bPDlZ+Mjt
         2+P3QsVbMkUOPOplXbu3EpWbedzFnBYWcC8XKzlLQj+ex5/diINWYgrpR1novlCZTz6T
         dyGK2SYvGx6GXR0p9ka4a6mRk52w8BaCb62oBpl62TdJQp1u8ccWjmfPKkOOUjfVIESc
         Csug==
X-Forwarded-Encrypted: i=1; AL+hErHb4YgqYjkfyyO9a114eiPJpsiKyXrj9QsuGuk+E/9gMv+TnjMAztlmIluIOoaHY1mQQF4dKe0eGkH+xaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZmpI7huVZ9Wrq5rpxYzUloFbKIcPHWl3DcWRkJ9Rqu3Sf9Li0
	q7gK9m25x5EjNr5m86CERtF+rfvl/NyAAFC6X37YTb4ncBXDAHy4XiHc12zL81HoPTuh5hMEvLW
	pLIIWZKf0xtFBWeNNfMM/muY+/j+UCdwQKqDQ3wfP/DhsgGGnuiiLmdXDeZW0Sbi57sk=
X-Gm-Gg: AZFdTZe17MsuplYxyViH1O4NsrdqQDZGgxiwmnGhHbG9bFNtmPaJ8zNa4BOtQntupor
	cEuKWAVhIf1zbt6ERQqja5heNiDnebONkHiG+3crC05B80sZw4kdlqASDmd3ywGbJYpsEwJEeEm
	gejCeLiz8kOF8AorPFEEOyRmz4z3d80meYYuoW+luT8pglPTbTEl5VbM2/86JYdUkTI/Q0dZcKN
	IwLe0/y0KFpdBCCVrtPYW/CL7AcrE6F8h18YJ9419M2s51S3rLNKanlYzPnDvQPY1KYQmAgZCTB
	EwogUL+oJWfO3/ciDO3JhYSjdInyaGw83417jxbunfztKecO7568dJKNEAXQnw8/Qecv54rtiWs
	FfIsKs1ammKSElOQxFdAoMUIGg8q33JX5ZzrhwdZ2Yycv6iiDzsxI+kipbPfffYvrsOnVSsXWPK
	MHcLCvhQQ5eA==
X-Received: by 2002:a05:690c:87:b0:8a8:8945:c41a with SMTP id 00721157ae682-8b5f596dd5amr44264227b3.3.1796521477462;
        Sat, 05 Dec 2026 17:44:37 -0800 (PST)
X-Received: by 2002:a05:690c:87:b0:8a8:8945:c41a with SMTP id 00721157ae682-8b5f596dd5amr44264137b3.3.1796521476867;
        Sat, 05 Dec 2026 17:44:36 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d57031sm28174207b3.18.2026.12.05.17.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:44:36 -0800 (PST)
Date: Sat, 05 Dec 2026 20:44:33 -0500
Message-ID: <dfb0571716996d88db4c6fd0528c262f.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>,
        Andy Chiu <tchiu@tenstorrent.com>
Subject: 
 Re: [PATCH v2 1/6] riscv: hwprobe: Report FP extensions only when available
In-Reply-To: <20261110175048.82208-2-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
 <20261110175048.82208-2-radim.krcmar@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNiBTYWx0ZWRfX57EVj7pWKVn+
 jWtimmY/Z+8a5r5vHSSNp5AggN0/v9PLpqmuPgCc/x5gw7JCgBEvQaHtpscAlv7nWgq9ZoedjEN
 eqI3iI2FewbTFAesVHhCmgxcRkDkBAE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNiBTYWx0ZWRfX1p7IwMLgQMX6
 qmR5RGJsCIKVroPvuT9wyQVBzH+PePW5sbchx5bGEEk9Z9StC2Q/85XDJTVN+eDU3PPGqgdL1d0
 qge1qyKvkE+3jQe3vCsG4144L36bqNLXIDITs1gpgWBU2hmGkqZP9D45bRciZRwtvfq41XSvKBn
 r6X2/8Bv8J96G68lo1/y3ATeGXJL6KzsoAEHaQTwSnzJ9xuPAbIhZ/h21L5gXVQknGN2ijRKkZw
 fWBhuVjTtt3tUuXocT75Ouz7KVCIChWyZyjZSmPk5ojmK2XvNqjiwNLyNFFRuenZ0MPDzbLgJAJ
 6uSrUKMw4T6X+o0l5gTiKuuwJgcJU8WVxAZ0+PPyFE51K94OqEj/ZmHZwNxue9Qu/KeRsACHVc1
 u0/kQBFUt2Fa+JhaCv+eiJ+mBrxdtwpacIjVv6lpfUpOYGmSb71jPt0vk2defg6O2ULE+OEiTrn
 iXAVuD8Q5aTXSqZt8aw==
X-Proofpoint-ORIG-GUID: 6pzHByaL4py6PTWZZQs7vx3_OCvMSzDm
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b14be06 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=t9496tuAAAAA:8 a=EUspDBNiAAAA:8 a=yKTjZOk7vXKTgSIRYZQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-GUID: 6pzHByaL4py6PTWZZQs7vx3_OCvMSzDm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060006

Hi Radim,

On Tue, 10 Nov 2026 18:50:43 +0100, Radim Krčmář wrote:
> User-mode use of floating-point extensions requires non-Off sstatus.FS,
> which we set only when has_fpu() (CONFIG_FPU and D on all harts).
> The vector floating-point extensions require non-Off sstatus.FS too, but
> hwprobe gates them only on has_vector() (CONFIG_ISA_V and Zve32x on all
> harts).
>
> CONFIG_ISA_V depends on CONFIG_FPU, because V extension implies Zve64d,

Nit: CONFIG_ISA_V is CONFIG_RISCV_ISA_V, here and above.

> but has_vector() only requires Zve32x, so has_vector() doesn't imply
> has_fpu(), hence we can boot on a machine where all harts have Zve32x,
> but not all harts have D.
>
> hwprobe currently reports the extensions from the per-hart ISA bitmaps
> alone, so it can advertise extensions that are always disabled in
> user-mode.  Report correct environment to user-mode.
>
> Fixes: 2e2cf5581fcc ("riscv: cpufeature: add validation for zfa, zfh and zfhmin")
> Fixes: de8f8282a969 ("riscv: hwprobe: add zve Vector subextensions into hwprobe interface")
> Fixes: 5dadda5e6a59 ("riscv: hwprobe: export Zvfh[min] ISA extensions")
> Fixes: a4863e002cf0 ("riscv: hwprobe: export bfloat16 ISA extension")
> Reviewed-by: Andy Chiu <tchiu@tenstorrent.com>
> Signed-off-by: Radim Krčmář <radim.krcmar@oss.qualcomm.com>

Reviewed-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Guodong
