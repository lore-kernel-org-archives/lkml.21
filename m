Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327246;
	b=LDFmsWx2qVKWVcgX5MgLRzFvm82RE5QwoYm0qROzCitQsassrSw6g8Cm6KcEUlzpxkKF
	 a6KtLJKYwaw2gqIrwV8+nyVj73lB3tZ7L+z0wpBCkJlxtbsUvVJazhxF9mk0w8p7Gc/PZ
	 OK18eX84NBpwLWPTOSFJNd1YXvUbzwc5BQRn0lU5Yp8j2mxnPZNS96eDkZfGMRfihZwVc
	 Vs8wHjH4mliXR5FCJzcd/y/08ACukrftr9FULJerp8dioAKiJSvCZrkMXa49/LmYSbheb
	 phEP7VhI5RU+cPl6TLl+7GM9L+5kCgG1+MfScI4+sq/x+HW9ruz7vsDz58PwU650dhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
	b=sOx6S/rKtZf8xljRj1kyXjaW6XLaCnCaTlxB7GS5vbyW8rn2218ByGRtS9GeMrN2Ql2V
	 kg5PFls8a3I6co6JrRD+cMtXOYUaM6jvP4msS7NGduaOmaeu3qrQkhsK+vULNLLiRQaMi
	 /43+YQMz/A9tgJKiOl4YGBjnnopN00ISaVkpgdy9xWYFssyYORQ8SpkFAQYhrCeBeqysW
	 GmyY7b8KOwDTpS9eBHWujPYde0qAnySVQfumaWjeQyJnH8JkqOKsZrakOlf6QajOFemvN
	 egLsh92WspIKUYwryxxLWX7gcVyZ/8z7ZJxgn/8207HmAiVVzAHV4Y9jiTj3Uu0Glcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nfz+vHOq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCCD606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCCD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nfz+vHOq
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4e04eda5aso4192667b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:34:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797327245; cv=none;
        d=google.com; s=arc-20260327;
        b=La/EhPIL1in7/icttfkCtfwwGDHtI30t5aRUnfySZg/cfhT/ZOPe65xo9TTHj54YI5
         7aRp/0GC5u0H4k/p5Zqfpjo7nijKO4qi07+AyUF7eES6gBSLGdGhe1Wpcvi9zTs7DkXK
         RMAXBpIMzVXQLD12kCjvBNFVWi/V0U1BEVA/prGAjEH3Cxsph9Zt5pSTw/+hB91kkYTo
         ikxdwLGDPHjVJxZ85FTTu4eQ+oS1R4fJsTrRMobZP7xMIXDt399ep8Gh2WzELxc0TZ0G
         KABSCMctKNXgEVLImRyfhVy400WkuWUZQiVNoYtYVoOQOlG3oSNSPICjmPbKaLV9j4xk
         NVRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
        fh=Ao/eoOjw/odah0TCMGPSoQoyKPBz5dTE4kYpKk/uasQ=;
        b=MGCIXIYZpQwIzl7VRTV04VFELM7J1DgLoHX/k3hzv1vxrEZukRITkgA2AHl4QPZX0m
         Qx1ZYltTduSF66YNfEFkRUG6LtDHRpjWRzFdFw6wk8xTO/fPHezKQxAbhZ98KTzzPKth
         yboO3M52K+hbXT/wRywaCyLXBupSurbOXJTSyJUtVqGu8RwjlEZDhFMaA0vRNvZ5cODG
         lGUwDG/xl5gMFsJvKEGH+GIgfGhz5V+FUCUG0UP5AnoC3/xzlYTi2D9cJszNc/RQ1Crs
         u2q0XSicwquVVs9lCsHwPYR0P4naIB+c29urxsYvEkxCAmQCAeXJibw+x438x2ZI116N
         Lztg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797327245; x=1797932045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
        b=nfz+vHOqP92m/BnmjeIr+A3Ax9uBtMjg8Dz0UGoCvPSELMBxYKxEF2A5LjzRLUbXvU
         7PM4HgMzLMViaoCXJkPPlm/57Bn5GQJrFM5VBVYxSRMTZoAYqVJtJRUoYPtgvAD7KOEg
         b2pBXOAh323l67QnZ6XC9ldMv4/qDvmSEigD/VG/Wd+7VsXb55VoBCN5ptogV7ZdFbFd
         dCLPGOxo/YwRgqN+iPoegbngqODh/PQA+zi6GQTPKKAt5GzCH5jOFeyJs9dYOdkOjZao
         f5W7ZFOHB+D3uF1ZOmB9Gu45PQhYjE11KrGV/3ICrflaw+Io0mUwHjbDL3jJXvBr2E71
         ADhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327245; x=1797932045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SrfKmX1Df801EG4JM5RdGxEtq61hOakA8firG7T+AL8=;
        b=ID8Wp+L1W0QL+oNU3Qg5ayZaz78i1sWy+h1AKiJTDGAXkQOpwG/L4gFnwO32rmeRbl
         ENv+2I+hw5EjOEM5F67y8lx6wNUEWLHtlHQYkTXbJzwl93OfjQDywJhobCAJ2DaUt4vs
         ytyGyKWhAwlkyIWTwJlV9GkzeLlxgEcMA3a7EByl5eTMt/+K5JEuJoCwDP0ePHXoNyKF
         HBvVPJWWtj8DKuoredWzIhUP+eOrJDPeMLyW5ZEOzrN4ILSUtZMzYrpv+mPlDzO97QKq
         yHZFtvvq0U6+jzpgHsbSZYq13t1ONCfnfREzrwSmVTbRK1a/Q+PcbxoY0MHVTr1ivYN/
         RkVw==
X-Forwarded-Encrypted: i=1; AL+hErFkS+dqQ6PGULzbTY9b661bF5T1opXy6m3kWB3G70X5Gqnccrh3MnqFdT4r5iM4bONoEiexlOJcxRdtcNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9c4qtPesHQVvVTS7ac975ebGr6YXZt/atGS+ikHBMBPUdJeZ4
	g8IkvxGFRNDMTn+sO3lnlA+bJa9KjUHyb7bu+kEjcWYA6jczEYzVNSAm6DM/+M15cGQxFNXmulx
	jPRGMwpN4B0HClu4H+x1AFvqLJhXA3NeQ7U0Ttd4/fw==
X-Gm-Gg: AZFdTZct1YMem5tmDuVnkg/KNmsq0+qRF0Rk+gdvpgRX0J0C0qFODN4Erjr4VVz8xGZ
	7S4GwjWu1CCXE0PANkqat6gW/J3xjhm5E724v3tBujN069rn9YE/xxYLg3KVx2lAmE+OJN/o3t2
	p+FY6+kKbV/T8/1WM7Iwwvd6e+FDjlFQb0cq6vHvhDD4Gh2zBdN1tf0wk5tdBK/xmVNjOHm6ySS
	LAxGw81OrOXnpBK5Zw+lLlxJRujlNJNazTB5csEMIudoneVm1UZspOZpZAhc2mOlLrWOQlN4M2T
	LFBVppsdVpXQ8olzgLpBh9hG00wdQRqUJ7CgPejcuC8ENAxcCxW3zhemC6r0S/ibEEpFLO7f6wC
	NgDxbFF2+c7oY08gzJWET9xMUUdNS3b37n5ZUdJf6og==
X-Received: by 2002:a05:690c:c617:b0:8b5:635b:4ec7 with SMTP id
 00721157ae682-8b7a5cdd060mr5892257b3.44.1797327244671; Tue, 15 Dec 2026
 01:34:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org> <CABymUCNmJa+9tvTtnJ1jP8=_sFYKJ33ZkowjMwmLUYOsG4GKdg@mail.gmail.com>
In-Reply-To: <CABymUCNmJa+9tvTtnJ1jP8=_sFYKJ33ZkowjMwmLUYOsG4GKdg@mail.gmail.com>
From: Jun Nie <jun.nie@linaro.org>
Date: Tue, 15 Dec 2026 17:33:53 +0800
X-Gm-Features: Aa3M54rMVvi9Lb0CzPT_R1mkXaybcJZvqxNIargfneROSlH9Wh2xV6pTkj0e27o
Message-ID: <CABymUCNN+F46Mi7zX3bivvp7f_gu3N1=cgjPUXGJzTsoBRhjaA@mail.gmail.com>
Subject: Re: [PATCH 0/8] drm/msm/dpu: Support dual writeback for quad-pipe case
To: Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

Any comments on this patch set? Thanks!

- Jun
