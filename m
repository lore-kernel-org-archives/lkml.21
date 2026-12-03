Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315798;
	b=1QFDJNTGjq9nz213PEjPXWaXWKR8GbxkzC21nviYmEGwL6SQpyn5G6HpWMoOtLP25O0U
	 Tr+UBCPg2TQu3fWa8N17CKbmjFsv4pqBerUhhZ2nqWT2/lZORoKf8gQZ82DXh0ifDfcBZ
	 t71cUHiagGUw9vNInp8VUaaBe62CRIzP/t+GX+4Fz3qk8vqPsT6XeXaanPvPv0bNqzLV8
	 vqxZfbFcmjgRMYcji3HWMum3krgUMJRh79IRLEi32Y5hCIHsX86WlT3thvdrjK6VK+f4r
	 RmG/BY/8udd6rwuCaIa6Iary9KYpEIk1uiGDt6QeW3z82Gvt8kgYUzlXlAEkG3XHXtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=cLW/tBTGzLzPHqqgP2MiMeXbItRX67fMKAiegZc+Cu6oHyaNUM3SF8o0JAVtOgF2Q9Cf
	 7QvtnJ2wCUFmQMivBrbKKJ1M371614PMEyq9j0inxb358REJyPd3gase8RJL7PSXGo3Vl
	 fwQYCivAdVkjk/jhIWZhiGG/optcguLuWAb/VllWoenZLFjzQedsrYylMybOUqFc7kfPy
	 BoLi+Vo40uxw9Ce3hLqC/ngmBw9lgdp1DMmEazGxeXevHvoFQsf/GuhDGHgXz1+PA3BIb
	 lHB1LW4XPw4RESqzwAxInXdotUsyLr2sHmOp6aUJaMcbPD1IUSYyUL/TPOPU5gnCPeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=az79lxwc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2785606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2785606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=az79lxwc
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86103aaac12so693817a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:36:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315796; cv=none;
        d=google.com; s=arc-20260327;
        b=Vu6PNyl4ep+HCDvQZyMl7aIHISrk3qlyjwnpWX9aZr6JSntd9mTKReqkdLS9qExhD+
         GJgWY8iVct1fz4tER/MTFon/kMOceYnCMre0Km92GK1J0QF+Xp584z6oeP9nsmESUfwW
         hvPHmhrhHLHB05oGVAqW/JmvHszlvm82tUT6axwEXMRc/eyfS666Q2iFLkDYbkoY6Kka
         C0dMw4ivEEMhUtoc0AHBtkSKkunP/hi54xszJMfn8mgF2iO6PFojQBvKBIMx0S4qylwI
         gMKAABlkZeIGANCKHo+rv/NaLPIIGHVUN6CGxxidwfwGPKmLUUTXPK/jJJ9ds0/dPUzU
         Hn4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=sn5R0fl9keaL+MKatNDsW8jP5PG8flrNs51osB/LDUI=;
        b=YgvUlWl0juMBLpyYR6LglJeYvUsejpbkZ1PxnG4RijziUGKq9X2wsNlp413Tf5SPK6
         mP0rCICf7HV4b9LEjZQZlggCasGGnk17BskBgoMdQ6tVg3EKiP2mcIpQdwuMLcJGw9yX
         Oc8O2dLXu7kxYbEyHTCGco530oorHgP/oaZwXAqDc+14OQkfGCRY3taSVlp53AMB/TBW
         Lk5v26lXBb25IIJYFSXrnNwQURPSIHa+t1i6JJwuALFbRLglAbddNnphqEDvQ25Jj2Kz
         mVC5G848FBrzTeQXkVtOxYmjw86Kv9GpYcX5noaDVxUd06TCqeLgfdwQc6yJuCjxnhna
         1JnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796315796; x=1796920596; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=az79lxwcYAURsl/iKs29azMQnWPPM1v5y3tHZYnOWItKW/8mIC88tXPeqP3MSvh5yA
         5j8XKji0bT31vyDewxwbLvA+xOyb0dfQSIK0zWm6KF7T1LivFdHzlzQB/FCY94uE6Z1Y
         vYgAnT9lTiTl5ZG5d2F7jpdKayxCONkQnf/lGN/+AYUSceWK217RZT70+J0yMsEyEVKR
         Ln6SDJyWQu0SIMeIWSrmJ8e8p6JRyPUFsC+1q1W8McXc0FOSekURrohnkxmJobITQXVW
         neW7c2rgOZa+KNonZ05rkqUv219F4cKWmYzsYMXTipTXFBkZyH4bCRNlQGUn1R9O4+MV
         OGEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315796; x=1796920596;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=VJN8BFh11AxpvcilejpFHhCljmTwSnFHusbDkuv4wNFJYwBHd7K4jm2rAYZVG8vvLN
         yoMqJWtL6J0VQ/YTWIt4zLGXE1qVjfrimYPTpP39Chwt0LyTTVgGaMTAjN/O0X9rVpgg
         OqUthxMR90BlJIONm12CELAnCuIfhFHs8bUxZZGsgBYDHGTGMGPjLa1FcNkIt3LIknzW
         gPQhpsz8x1KEoWoyLw6/4IozS3uCh2GYtD1Y9Klez515YU789sK7kCt02Pril1g9LQZe
         3RrXPIVCo0a+h1zTjO/X9BvOkcgmqtTtFnIv7TTffg1kXOK66Yt+55Z+QiEYZGKqI6Wj
         U4zw==
X-Forwarded-Encrypted: i=1; AL+hErHeZiG3YRYYfzZqVkRRXDh1q8gVBbSIjAvqxDMo45L7EO/icAlBUql6vf9OPvV1h9gaD+G+Xiy69qR7kXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e7nDaZ27M01abadWaFKepSrbmYJNvol5iTzTHwPEhJFXfoALk
	9/MtgA8gw4lJfhTG5VYcRBrJLDEPOfbjYTIOX/b+vEsHJMR/mNnH4UF1I3TgdaPqJf2LP0hlOyg
	uA0SyEdctdRPFEPe0tl904HmLlysV2fX1g/tk8/LwTPvENHP0RoAitINy
X-Gm-Gg: AZFdTZdsY/oPlHMim8VxhMxhTZT+/d8pFdK9r6emNwgxu7JXBimrm0D85/RWzp1/Ban
	qHyy6Jv/Top+jBzqzWIje4ui/1W/jnFrfM+CotFiKA6Wjzl+9gHmINtpqGwXjbrM/c+2+1x4aSG
	Rg/I91vB4W68GOohQ01GyNAOBrakeVGoR1apb2NLjoSb/cJqMmOkjq91ewBVoMoA5tKHBwEZTtR
	qYTvUe3T4+7G1BOreV6xPuOU9znZZkSDY7BZGgivKfrwAWlEkmKswT2jUuzL4DUw7N8AGF1Ilx2
	3c3yZdKUPMjlEOyDiOrfSL21AttfLaEtCWajfyI4ZUlrTuTtnQCU2dsGveJQrcXf7Edzx4/jEPg
	esRzM11WVfS+QBwa6NXUIbXsivkGyUStvGTjRgwB52cKm8iZ7LxFvOtZGXheLb/L8gHA8ZOPQCm
	CxANHSj2Oy9EvWLy5KK479F194K68lP9wIxw==
X-Received: by 2002:a05:6830:4c0c:b0:862:a5be:a6a4 with SMTP id
 46e09a7af769-863ec0d6031mr2229295a34.13.1796315796122; Thu, 03 Dec 2026
 08:36:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179626775864.1539648.17310868641558658819@jaeyeong.cc>
In-Reply-To: <179626775864.1539648.17310868641558658819@jaeyeong.cc>
From: Jacob Moroni <jmoroni@google.com>
Date: Thu, 3 Dec 2026 11:36:24 -0500
X-Gm-Features: Aa3M54ouDy5vaRDy4i0d1-D3o-ceXMBIqt__LSOCBNOeLPaKogSvevPl_UyzC_s
Message-ID: <CAHYDg1ThJ56J2HyZjFLtV+hh+MBhO4zs_q10+6MJa_6UkSugPA@mail.gmail.com>
Subject: Re: [PATCH v2] RDMA/irdma: do not acquire zero-reference listeners
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: linux-rdma@vger.kernel.org, 
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
