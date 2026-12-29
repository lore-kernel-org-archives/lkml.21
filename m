Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512261;
	b=x5JQHaKPg3Sdi4sBUJWniMVZ0JlWkbx6072YWIqCtoMI0PK8SPZgQC2L5WOzM8sb5Gg7
	 OFeFsLJrOUqlRJuL2alisrUruJUKtWgSMFwpBgBAaBtvpovwA4URFsFk1xvzICeYW4juK
	 o7tRHyIv/R8nibNK29vmgKYoFgboGD66ztg7tFTTDXy0hGj5jzu+f17NsFPXTwz6L+Vu4
	 L+SbZf7P0F8MDUWd24xvgLD0sMSCy7smp0/zuXtOGG3j9o6f5rphW62PNVEhGi0vbhV67
	 41frCTZFydxEltg55zaFYpFr1EZB4s+qHS3q4Y0owmqOCJuvXVY32vyNKsJpB6f4Rxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Mime-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
	b=OE3sjb9hBm+EhV1j7fXebH7lkAWrZsPijIsVNIxrqNL+nzYkqix0QP2svCcmiMbo9YDk
	 mOoJxomUa9U5nPyoFbTCXpjHrM4W8lTJPi+26EYLIU8qnkyy7NfvQYug6EFZynbcJtsAj
	 G5ctUfMVnezLvh49KINWWu8DS38dTPQOtKUeZ07w36Q4vtf4YxMN24XNUo7VIY10E0Gpv
	 W4vNtm5PR3XTWI71+rRgaNe1mUon848P+CxxQd8+QjQiEGWx9PwHI/dToemMEytNBkB3d
	 QnjYEHtmY3yqw3Zn6sQ0jz+RRxm5ZOMOX/v3ifPHWgW+M3LmWL7RvK8f/4/ap3Dbgmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EI4UV9kE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386C9606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386C9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EI4UV9kE
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8fd3018cbso49950157b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:44:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512255; cv=none;
        d=google.com; s=arc-20260327;
        b=LPewvVVm4d/dYOm8z5r9D8RtxT5S0Lyn4gdM88sglV+ESaFka8VbFjT6rlEiEPaKOO
         FbgFIDODxjVvPFRUo0u7Gi8M+TS3s29lS58qASHWOV5GbAFu2Kcg//z5QKjHGvcKqyKZ
         BtLnqew88R1DP0LtHuocfh92PImr4QQtQa5y46u45k5KL/Kh1COUhRUx35HriHnKl+HY
         sSC0c7YscTPN6/eUekBlLYKPUpc+Hx7IcSssYqnfgqL5oR3k+SqmyYrTZqYYUyi9gGZe
         JJl/lJbgEo0wigd6ggvJMR9Nj7UIzeQbMYXeVGdIdHsPpIvT+rCS5MdEwxk/JfVgpxKL
         AuvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:mime-version:from:dkim-signature;
        bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
        fh=vN3NPz/OvwlHSVxMKjfNB9/P6A54niLEiCWd6c5/TYA=;
        b=Z0K0O3VRQoBy9EUwvgAu2kgZney8+W/H5GIfbVHKBsLuP6eOd15/2CMKovcsrM5FUC
         X5LpBL8mUAUGpreKg/Sen44y0CGieCaZWTpvGxiwAQnK9Bu/hAidBv8WUmBgnj7/L3MD
         7TShgH+nAdeMn2SFy4VYKS5dsnGMC2tTuv/v9PHpvO1bucfo3SJyzgJO3X4kXalj73KG
         YN6bVBcsD6v9MsNN1Ti8o/Af34ml38YJxPsDY+OWI6s2Xr3YS3ugb+7xrlx7VFuORqCd
         WMufVxXR+bTsoHtH/wkk7c88uOHSktFYxcoy32clAGFt/t6c1cM5p1m0MxU5t2l5kbIn
         CnCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798512255; x=1799117055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
        b=EI4UV9kEbiz9jhy4RuVQjIgpcEa+XUF1FEWzIFNx5lavnNOlFdUSmbG6Yk/OgMizgJ
         /9mhk49TbbgPvaGyzQuh7JJ9Dg5wNZWunJvTOe6C2tD4dDOSqOt6wPzKCI6ls23Ch8hD
         tAX4QrLIl1ZlXqkEnfJLLdGxxOS9IR31ptZE3dYGvv7Oo1qA5Nlg4Wg2HNUX2QBvQveE
         DEzqgRt9aJ1rZaarpoaBqujQnZeFNiekBF+F9mQ0o7bfyokJgMGppoee7FV2vRMAEbjU
         5K4E/aoZKJ3o4gCSjrejV9BjWLFxU3wlNHpAmjm+Lahn5CuhO/dsjD41sPFF3fs0ozj0
         c1dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512255; x=1799117055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BP5eaF5vwqo2+/s6CNSH2GNAfKQkSld5Sgj1aX7I1qs=;
        b=tlxho2K4qjn2/N7LYzmRHfpBXZ3oE0OT5JlkAwb8vjAXQEt79I+voEOfG1Iv9C2B1X
         +NiPldNS9sPE9SnFU9CBHqTIyiPt1ZE0Tr7d3UyEz3IherIb4kLDV+zWmvClakkrISw6
         OpFGTigJetbW/zkML/gVf/a7wJmH80e/Z+3qjszNzAiLRIw/YdvRL69HSNPR+uN/hSHt
         NVPZBz4mbOXbhfMSDd2vxwQiD/J+t2n00IFb7V2tfNOy8sBUt23z5zH96pRmbDVQTK4X
         tf52Ht/Jr6BsUoYw1lWqlayqweRQPYRjcX4uUjh+eD6DeBdsTVwzvfQpvn2JbdrSzqSq
         4BJw==
X-Forwarded-Encrypted: i=1; AL+hErHIJiAs8cbs+L3cPk9PgRPZOaVu9vVVDjmvyRgCzclqHxQ3FpeoWEIB4yGi387LKT6aDYj2XxpXqAZKfKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmmLUyB4whXEm6rVWX5rChtKJtJlV7+HdFOG9KVBF15a1ZQP56
	F6bT69xYiyAnrL7P6WNRlXhctG0ufHR06awb/tByTzxvXTulZxiXRfHpaThEr8vZKtqa7xssp5z
	Nj/SJH7DRzGsOxd0uqMuGkhOyZJ6Sjj0fVUmP8LEwHA==
X-Gm-Gg: AZFdTZeuYo8I170vE0ZILu+jUFlkGMLsL7hW3C71IeV6eWHMfP7QqFSNDnXDRd5brrv
	MdFtxk8rCAy58DD5xiQU7n8UoUmTvzZdHozL5L+R0vYDdbmTH9y7kLxBJzOP5fwSo7FQfBuJfR1
	ty1y6bKiwRapNdIml8HPQwIW2rEayPwm8b0852j5tNBQwGSpfstr+Gc/X1XjrtP1ccfL0YOtuOr
	+tBntLZBucLb09XuZy1nhFmVDeYdUS8q2serMWv9NCoksOaATrBoOLRjMQKk6fm/9uSgTcA+zsj
	bESy+5PwskQwrM4jqeeP/ydoyXubSGBmavwSZz8EYl+1lG0yjFiZ2wC3OBgvRhGuoe5a1Y/K5a/
	xPMUVf9lkCW/u0b5FDqUng6ul/oVWWhESdyShz7SnLJ7QsUcFF1IE5TwGIfc=
X-Received: by 2002:a05:690c:c512:b0:8b9:45d8:e098 with SMTP id
 00721157ae682-8b945d8e90fmr35450097b3.19.1798512255082; Mon, 28 Dec 2026
 18:44:15 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:44:14 +0000
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261228183443.GF2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com> <20261228183443.GF2550@sol>
Date: Tue, 29 Dec 2026 02:44:14 +0000
X-Gm-Features: Aa3M54oocKfV9-z_zsmCW58FTam_HQYrKznfqhsT3_hgLVDhBILAG2gqBrJSDDs
Message-ID: <CACnXVncWoEQexdG=JRrN1Vh2-w8ZtiPNctS+jzL0wfFqU4SCMQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] riscv: Use Zbb and carry-less multiply in scalar
 crypto paths
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto <linux-crypto@vger.kernel.org>, Jason@zx2c4.com, ardb <ardb@kernel.org>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, pjw <pjw@kernel.org>, 
	palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, alex <alex@ghiti.fr>, 
	tytso <tytso@mit.edu>, herbert <herbert@gondor.apana.org.au>, yuanzhu@bytedance.com, 
	cuiyunhui@bytedance.com, davem <davem@davemloft.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Eric,

> > RV64 CPUs can support the vector extension without providing the
> > vector crypto instructions for GHASH or SHA-256. RVA23, for example,
> > requires V but leaves those instructions optional.
>
> Yes, and that's a bug in RVA23. =C2=A0Vector crypto needs to be required.
> The RISC-V people need to get their act together and stop the pointless
> fragmentation into two completely different cryptography extensions.
>

Yes, I understand your concern about fragmentation. I'll see if
there's anything I can do to help address this at the RISC-V
profile level.

Unfortunately, there are already CPUs out there with scalar
crypto extensions but without vector crypto. For now, I'm focusing
on making better use of what's available on existing hardware.

Thanks,
Zhanpeng
