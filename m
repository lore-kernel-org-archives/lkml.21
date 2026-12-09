Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821756;
	b=HwhVD89s+Qd8KofTGcdzDkAhHZwdUiB1zcJIlEwjdb/OWeXW9CC4D38y/cCagO0qXTtL
	 nrINQ/AP2cpH+Jg+umMW4oSMujCRvYvv4eOhxl5YafI2c9gn6tZ33v3pDrjoidWXvOaO+
	 Nxhl4BUZ8sCMsC5+UeXoeSW6S5Zs+vJ4cX2TfZR8lZnVrHnlp36i2kc+/JbRaLJnDS5Ge
	 tNZz0tMKyNa7wyIazEyudHax6SgjfuOZQlXwzycjk57JM/xoxLPXGAO915bQbVNTzO7Hi
	 YVKdy4bc9GMg1oy98BYUueBHSQQHqjVFdDTOuO41Hi4j2kV/DwXuaT2p5ytKrMAWtCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=99zHxT2Pm9KDwEJw4mkhuH/VvC9lwP1BQj5O/b+F3ZQ=;
	b=inDx5XY2XwFsvJUdIcY/Qz99iaX71ojZ6gAJ0JFHMeNPSpV5bkZk3usS4eCBli3R/nxa
	 U050xcxj2W4790ciIy5L9oICfRGGKzi8fCG14JyJRZlylmt9eVxOC/JCjO7iUQLzzDSTS
	 UdIxVmhl1n9AuUcXJje/HtQfQ7DPqQnJBM3U/V+tBTq/AV52NB5yH8EYu6R7kKOU3+nDU
	 cMEdFDm2SHwp+kAIgfxNsGd/0shqnQPDfWEXBNoOvgD53PlDG2Jmeh1CbnLxnUVy75YOd
	 wSBDZMcw5EGKO6i4ykbLlUijvdU3Zvt8KI7elVSJsTFGxVXxLe/uAqxILH5qK0aD3qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kn6DW1E0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8D4606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8D4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kn6DW1E0
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso327357a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:09:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821756; cv=none;
        d=google.com; s=arc-20260327;
        b=qxkoepie2OnEgYIGa+ieAjmWS9Hc8oIZr5aEqVv/kdg1sTrYI/77c0ybbxQJgglhpy
         pLzVxwa3Nltsx2gCWkvq+EMpzo0DlRud610sQPpnvY1rGGQaJaZS7538D8/S80942/VC
         RrEt8ZF1QkAxxM9VKS/WV0prik/vDQnzZZ/Ir95Guv+gm2M80CefDfCo2UqMebQMYC6U
         sxrQpmUQZizqRVWFzBx9FDmfTad2gYlLjYrqkPW9tKUBkLs1WnT71PVM4R8SZhUn2QXQ
         /9b51xLgVCh3lPsrhlMYEAQZKh2jR9NDDDyrIVN5Zw2I4RFPfKzqM+Pzh1CA48a1PXLg
         S5gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=99zHxT2Pm9KDwEJw4mkhuH/VvC9lwP1BQj5O/b+F3ZQ=;
        fh=s8Z0ED4Sfyt8v40E8fEEy4kbQK14a1GnpWOu3kuFGuo=;
        b=Wj55W7aGQahN1uE34Nh4qkHQD0N7Yys2pjtZK3pMPAvQ/vBFabEMuyVGwCU/bY6Bae
         araEhkjWqOqOoWxse7xvBUIyayY7Aoxj/A5HpTY/8qrQwCTO3uQXnd40ko9+itxC8l+M
         Du0o2D338pXKLRbK8Ge5hmPPVCHtgIahijdzEftS39ZEXTdGiQitf0tek7WUJyLCxdEK
         qqIqM5oD/TQ4gQA/T7MrkF2ziAUqRM+RWRgI2ujTkcrHm42CqS33Kb+9FPGN/GbUL28h
         6VvDHanhTWAdcDE82fWjmnyZUF7U7Q6AvG7FUzRanCEoboJgyCZGipIXoq1L2r4xcrr6
         Pv6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821756; x=1797426556; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99zHxT2Pm9KDwEJw4mkhuH/VvC9lwP1BQj5O/b+F3ZQ=;
        b=Kn6DW1E0LSZ5MMZprWFWHFMZRwpaqdBi3sGyOGwwBZ7rv7hK3soeLXmUcaD2w7YQSg
         FtPJKOqjuSmxsoUVZOXq3d12rMs8uHNrCcrf3m1GpsvA3YcUYwAqdfALBToz/F83YO3c
         FwYmkSfY1Nl6TM5/vThQHPqtkQfQrpf9HFsPbamI/PNB8+hbdhK7RqOm+X4U+5DW1hCi
         KtNFf1Ea/Mg0VC3NVJvE2D9UL2SmRR3JplbQ4x5qOSXU58uIW6LGLAdOGxprh0aZX7hJ
         2B+aPsE8yCnWQNwKvdCiWKBVgswxpbAllWKZtr796C8+d7Ip/ou2aHXgkaNQuN/99koD
         BEhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821756; x=1797426556;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=99zHxT2Pm9KDwEJw4mkhuH/VvC9lwP1BQj5O/b+F3ZQ=;
        b=sAL6x6yXTP46i7419hZvvKKDJfKxs5Vfx6+GUZxytM7zd6yZwVKwOPeSEd6RlmFae7
         9vTnOKHiYEwtRAvnhndchh85hEDBTobSoGt1cTNAqF0191MAMvQ1/+Ek1kEidEmiAP+e
         LDQpFw0dFXOZ22cyroJ6uwmj8lp2Uo5HiMKRhP3L6Omr4pbDPUcT9sZrWKw+73WXFAoF
         5Np9U9l/wGyyU4YXZZ+8EVDyHm7Gf9E2ljESSTnmhuf+Uu4+S/rUvMKHT/oDW2Etgdl/
         Rp3JlajIdkyNw45KQZ1cK1Dhmuu6Ksdi0c5IEeK0viKgi9ZBlFwWQE1CKMk7D+f740O2
         UBQw==
X-Forwarded-Encrypted: i=1; AL+hErG5p86diwrLOi7svy3vyhurce9GQyBrIPfzF86B6ZyIOnwJXLQBKhSTexI3LQv0dDuHlgiFSn7eKi/sbGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uElLSgld16fIsFxbJ/Sn74z8pXGHieyekryBJMJrCTHPb8AoY8K
	wwy8BR1Su/303gLNtB9Mp/pTNzJsmiqTH6uiJ5DoCNMXkyLV1a7m5DJyCEpJEYa78nhMCbg3Azd
	JdDxcp2qZp07bH55SGfbCTpPPoNvPDF4=
X-Gm-Gg: AZFdTZcEoajKg//1g8UNkFFhmmOtFakh0HTh2nG+z/dWF/nVg5cmuGJVlfQnKZ7HB7B
	K6dee7PYlGgG9N5H097eCQtTl27oKwVJTKSCpjvQ0gXCt9IN3iE7LLZOQAV2q4qHplPViLkaRzk
	GE38gdJ43hQF5JoKvkt0nF1QurZLBZW/8S8uExDnqGj3dmcckBB5or3rf4HRF575Ej47xTzRE21
	qeg/+zBSyUa/rPXgl2GOEP3p+OZCMbLuwZULiqaBQKiadOwoqZKzUilO1/Pj5ODrAzvpSFtR2Dg
	XDcW82DQUh880oW1+JY7jpu/lMgnPPdSya/B0/BVq5Ucf/3rDvOnE8/LaFTCO0s+NxpdhLGuyna
	UJ2b9eGrbBYRH0UFe5V+6W7s7kuXR8SQsUosq9Ng=
X-Received: by 2002:a17:90b:2b4b:b0:3ad:1b31:92d8 with SMTP id
 98e67ed59e1d1-3b86f7330f3mr2796167a91.60.1796821755722; Wed, 09 Dec 2026
 05:09:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204135754.639574-1-unsung0317@gmail.com> <63bdf0de-8424-49b5-8b0c-beb25980d544@intel.com>
In-Reply-To: <63bdf0de-8424-49b5-8b0c-beb25980d544@intel.com>
From: us l <unsung0317@gmail.com>
Date: Wed, 9 Dec 2026 22:09:03 +0900
X-Gm-Features: Aa3M54r_z9UmPA3tHOLEmXtCzyL7SdQeVjjBEE0UhB58k75TdnIr2nC5ZRrVvk4
Message-ID: <CAKKLb67ava3zXYccQzSv06YZL00gboYpbuGk6j4+PuCgoDviMQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] cxl: Fail region creation for a root decoder
 without a CXL window
To: Dave Jiang <dave.jiang@intel.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, 
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dan Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>
Content-Type: text/plain; charset="UTF-8"

Hi Dave,

Thanks. There is no functional dependency on cxl/next: the series
applies cleanly on v7.4-rc6 and on the current mainline, and builds there.
If a v3 is needed, I'll base it on the latest Linus tag and say so in
the cover letter.

Thanks,
Unsung
