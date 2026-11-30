Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067681;
	b=tC4msSTFno0gT2IUelWFGRFAhqLMwHFsYtNnZFm/kl2Zl8lheID/4s1Rlol30UIZmqpU
	 S1dxdiHUtSKSIStoMLA+0r6L2tfMXgA3mSO+iN/vKtiVOwSLQCmYk77K1xlI7R/foPevx
	 /k3FdWwFJFrzI4IZ3P2OYBjZwXX37qoTLOYMNCV3JGh1pBWHQqpuyIR/pHEpCWLcmzXet
	 /S1Z6QbD5QPDJajLXUl0gY9vW/AjDdX98KR2ks0Puyqn4HyJH0P984A7ICxC9EQesIQCO
	 xQlum9/xTgl17cZZ+kd+WFav6/OkROQUEGzgm6zd5ug/d81Ve9QTOX2rRi0AVmWrRcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
	b=D2/8LPVsNbV23YPdv9mf8Uil76qUNTS4cgzJw4RXohykEPW1VVU1uEGA1VKW3jNCME3S
	 cXXPZ+F/h3fBPW6qaSvf8qrczKyTEOWfzdZI+wdILpywOPsFl0TH8687eO3DQSUaCuiFk
	 iAEKaGlEYIK8jQXX7pCtoJuziNUAUy5jzH5ZO230V6vaGLvKEipUrNhoqRx9IxsTSRSQd
	 /Vfd12wPPf3mrYsoC93rG3Obw3jodxTmr0vxtb9AUoYd2PhqDb9tI5f88Lnt0n4MZhRDr
	 I7t+BB49bDaYyMv0gqIpQrhz80asAfSOsvrGUal/ryluxeUJlj0SFLKiT//+LGCj6ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn+l5BNa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9225E606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9225E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn+l5BNa
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so112568285e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:41:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067680; cv=none;
        d=google.com; s=arc-20260327;
        b=I1eJRiLpnwG8A7ww4q+x2K5eaGkmubU3s/DNgtfShiUvCyJRc/t6bcbDeOgke/O5ki
         CXxFj9MTimYZvcPH4K7VxPO1xYpJkg0tWdWreOiuQFABbWYX6DhvONeBFymNRudTgunh
         7+3YEVjS2Q5pxUcXdlGQVUPRZ1YE3RcRBHeheodanNd3cMYGLYPnbizgixS92dFBxag9
         lDAbDyUJ6XrvEfRrPHIp91WWPVxgQEAuXJiw/qikfS5aEs0QmeeiAL8ZAAQKSxyteuz7
         eQKOC/C0AeZY8SVcXI3hsKhzefmWWzJNzwEcQ0gnPKo5K2CjvHkBkINZ1gFRY+8DQISo
         RJcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
        fh=3ZTMuYKoiRliti6GeVxBwHnIXcfalNJdu5T3xeMjdzE=;
        b=PAUqPyyYsVHpspLdQXf4w9HEKSfTF6dipIgLzV21m8aJb7Vp0Y5cTBFPhze+XxSYCe
         26J8X0ucveGgB6/TOCSVIvb1TAnUDtA3mNM0aCEYSyBAUjAIS8aoxAFxilk8XT7rOdvL
         Nnk4qA4ZdvQfZkmGh5grbekdrLGUVqYJvQG9MAUJ1hEyLiiTc6rqFVscOhBIC/be0LRG
         WBzjGsmT/9WTQzP/wDXJDOxvcVk5DgRWZL8rPB6nqEtnK7Gkh80IoryaF72VLZMlFry3
         SU9cgZypBQ9xmidudr1NHl9bSceOdkJDAqEZuctG0msSm8edygO7TY+Wo0n+PnjJwlZM
         ItHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067680; x=1796672480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
        b=Dn+l5BNaF67/ragAPuP2FOuxigfGlXMrTeE+CYy194ukuG+ojdPfnTHz/c+nydIa6J
         31oB3Sgzb19kfo5Zc3AOeMitve4mtJ99V3dXt3ZDuUFsSyO1pyLVHJJRVhEjJvxk3nFY
         ZTOoHSKdbfSzGT8eKNi4/+lG4V9cQHCoWO7jXDoyHUgAISYtbunW3Eg9YezQsmq7ic57
         vPdY9Ck+WZwFGuVuFi560xVHsV7zYTC2TsPf4GuUPb8ubPAwfsugyVlBUbEMekt0J2zF
         9VMEQe2NaQGDKNuKkrmIq6geTKPPUVhOVAXjbWecZ90q7fgb3rcCvgW+SePnSNdbWECO
         v9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067680; x=1796672480;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
        b=vsDUh3QuIegvL9epFrncwHB4y+IAxUWha9yJSPAzeLmdnciT7yGqVgDIw+K4tY48Aj
         eBYp/yU12aKDKlcQ+asiAoPL/zmjVh3yz9GavtA2/+5WCWSCjDeflxNnm3RwAsFFLCYD
         FHI2sm+W8E6LDyZmj/7ezfngiKT0BM8De1ex0yi4ZnjPMRz1PANBWV8BR3IZVis7jHpg
         eZ3AWaWhN4rR5x9EA7reFxtDqetOoBrAmB8fWKRBaOdXhkDfF7KBQw5OMJNrzLWYeqYC
         adVMS11RSaFTbpNyY5n2uBqhv5K8ofN9InXn51RItHIk1IXvCXj6E2/joxa6nfv5yMlX
         Pf+A==
X-Forwarded-Encrypted: i=1; AL+hErF5SpMCb39QkK09P3O/zxY7wA9xhRtS4A2I93C4taKwZwGk/oiHAI9m4rot3YnPS6zL6dM/UDJqEWPwWpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gl/+/67CNSkDEk1AQYTHbPzcSV3RmFpni+BwxxILGUFukApH2
	RuqiQrfbcJywO0v/2WvyoibCHTmH6SWOnqqvT7sQ/7uUG+JoUXgYKFoQXzfNNHHvC1QFhik7u0o
	DC82bucczvMRwhXbCLESv7tWZC9XAvv4=
X-Gm-Gg: AZFdTZe8kVa7Vm+p7Sjr3JfxLbXpPvJhg9hMSMORwdFCIR8y5Lq0S0cr5mIMiC8971u
	tzLrd9zyIuqXR0jWcX4Gk27qLDrmL5CL/7BNgoePYeVbDgllWYOvVN5sm4dk7/8/1PAdso8chmB
	y7h/0XDAhnv6MB6cAfRdxNdBEyPr56JE/QaybPRf1sU/S+RCXT7ZLshFRD5nmzRjEdLMPPLtht5
	uJAUNLB+khNgpYQJDH6MyEUYazAmxPR3U3SdXzSHKAdj+mnHEhzFWRZZGgrNFSPU0cNqsdCm7me
	7caQ/UcM1GyVNKirZVHmxGiUuJJ6JYJDXCvyW151RGVNTnL7SKwfeQCk+Z6WqPDenD+qAzPDW+V
	/xoG6nFMxase28+gwJ58HOJQnsyZmHHTorpKX
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id
 5b1f17b1804b1-4bb88820436mr711631665e9.35.1796067679885; Mon, 30 Nov 2026
 11:41:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-v1-1-4744ad5b9747@gmail.com>
 <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
In-Reply-To: <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
From: Alex <alex.andries.aa@gmail.com>
Date: Mon, 30 Nov 2026 20:41:08 +0100
X-Gm-Features: Aa3M54rTurDsdjRE3Yuv0BgnMSiNnlQPr8yRsj8qV8Iiz5hJU47yb4bb0hR_wiE
Message-ID: <CAJ=fs+THbsY=0V7MKhathsOhnncA0YZ6qw25Y0tujH08MzCKyA@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/dpu: use single DSC encoder when slice_count is 1
To: Marijn Suijten <marijn.suijten@somainline.org>
Cc: =?UTF-8?Q?Alexandru_Andrie=C8=99_via_B4_Relay?= <devnull+alex.andries.aa.gmail.com@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for catching that, Marijn, and sorry for wrongfully attributing
the "Fixes" tag. I mailed a v2 of the patch, pointing to 7e9cc175b159
("drm/msm/disp/dpu1: Add support for DSC in topology") where
num_dsc = 2 was originally hardcoded regardless of slice_count.

https://lore.kernel.org/all/20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com/
