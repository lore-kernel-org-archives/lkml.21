Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921561;
	b=vM4g9T9O8S/yOvQUMZEvHd5yCpcQV/Wt4taq8EHjOrHumAnUUMpxNcxs7YYJ5cizRa3R
	 e67zwObllnlM+86UmhcPeCQ1LwlO+BcomoS5puj7wECyIh46RV861D2vJvwSUskJcEOZH
	 23+k6WvgmxrMXRfoL45WrccIpHLVTmFx/HZ0sL5BsELlTTZgz/BIoMHIOjI10XdHQB7u1
	 Sle6+5/ScqpJkv2xKt39E6GC9Kx4FU8pgr2b/Sy7mtnVM/8yt5xnnVnvuMtXzf+UBchzS
	 ciwDXs0V0tN4gBEyOrLXLSlEryhmFJqSPk6DEfYpoCfxwApH4ov5gi8hn0SiWy87NGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nnZVKAM9L1Gx2JU63hFzM09NnuJdOHhctBepu0M9M7I=;
	b=uMP632URdcPfp0xbdcIUw9PYhkvpcxTqBfY3Bss+VXWshxRb2wMH7xjhA+HGcQ+fThHf
	 Jy9LUf8NMxY9npNtty28r0TcA2AVRHHUGp2etMLpriD4jqOgf3D5RLyRGgiXJYRBEEb5X
	 icm1cuYfp8LsmCfY4sZn6Kk3LEElJfw92lG5owBNI/XQfYg7EftZrVHttGLttCqWI5OoX
	 wH3P24Kgd6iJ6CHVW/NnHD4YvSqf9ZgcssKXvFOlY1y9jZB5bfcV0r3hc8PuKkANL708W
	 VJRD7j2Syzbfod55c4kxJ8TpTf1EIe/KarEjYwj5lo59poaWNIoIxRnYkK/4oMhmNhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X9oX9TPy;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B57F606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B57F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X9oX9TPy
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso144936c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921561; x=1797526361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nnZVKAM9L1Gx2JU63hFzM09NnuJdOHhctBepu0M9M7I=;
        b=X9oX9TPyKRSZOC6F6zjhnScDM/HIY6U863+c/8d1Ji0SJJLCBNhe1I61iT34D0iT1v
         HAR8a8cxHOf3pEkJ6pf5l8Hcdxc17rL13OBLhW/Ofii5ExDn6iHDpuZOGOpZQYoVYpnO
         Anns0/Nm31FKz0aMQFv5Nr4D5PRaP/T7iE9qBGhkz/R8MyRKxV42c6X/uh7wFURwErbE
         /t2XpAIJajwfTVU6Z4/HNKSJVkEPUeNrFI6Y3w8J4fmA7YqCR4MbwUMdEHs3lXTJUXuc
         UAlUQJHsdZ1HtZILHQq7Ya8OWM8F6w9I0spuoUEmR0s2r0Drimh0U8URsHAH7jqBz3M9
         aYDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921561; x=1797526361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnZVKAM9L1Gx2JU63hFzM09NnuJdOHhctBepu0M9M7I=;
        b=sKh6rps7X0VsdH/EquS0tBtjgg5on0x+zcCJdf2BWGLmttd/sYHzF9QVKZQNmksQj/
         ll19A5jku7MKhKW2KmV5DiNWoT8cvYr5/ILTIpywPoTAzUTLATmdwBnZvn4p+b+mVFdR
         oCAjJTzDh3UeVo5T9IjXjsACTXiJiSPWOYsRgrWLAh8s9L73BUMZFw3CZXHqqJzdattd
         2SbKwMConPWrINMvSAqcOxAl9H0gOnJ3C4pVEBid0ZU7UfsaMGy7E6xRPJRhgXsx1Nvf
         5F2NwJXpnOPDPrHKS++kdDnO4WP8psmWyv9KWXKsUfewrLfjR9tIfnde7FgtMBmQbxAD
         RNRw==
X-Forwarded-Encrypted: i=1; AL+hErEGKnJAMJWeKzdobOkgDs0lNI/CbXwOP92/2ocLC6WE66CX2RG4Z3lGvzs+BYkc2sr6xjbfTBCO5Q0s4HM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9g341QuhcE4V4cFa8Ms1aTn3hub2yeJ+dBSkOlwimrOFcnqOp8
	3bLFvEbTyAaeMLOrbnNikyQt00KxdSLG9IvFfI3vAuEsLbT0OJHmWPf2rFMSFPNqips=
X-Gm-Gg: AZFdTZdkmJV9h5onl6Aj4orE15sFUlJgmtkxePLLqUNX7ujOHIsTxIf63CmRDbc+BHa
	89mH/Bhqod7CKhcZ7BnA7Z1qMA8Q2g5adv7qzX1iGE7lgyGC9T48Cf4TVSCwSsNk6n24NZC/bvF
	7QjZy38bJ/efiu28szuNHPByVFUL8szvneWBjtOE6K4cNg/119NzDZQ/VQm15d210WwQI+XkYSj
	bZ3XZld4mjs2OQERlf008jAQqh2hUdP/v2ms3cEYYxBFlZVdGNOjbbO//nnVE5E67GxANNPGsSp
	1O+1HV4thn2iMHoa9QO6g3fOwsptY7b+7mrxE5ciFRwiNXmOZV+lx3hEZLSv7dohzznsRgBVqJW
	tdUkEslVygpRY17HL96NA+vlqGxaDtR/lg5W/KNB06xuS8pNZHAR59CxaW0ObHgq1rcAOVK7Xm7
	c3ZwbUQ/c+9PcoFjxRuMaZvJak/SyiTn0liNWzZsSqBzCQ3B9fEHEw/Z5vJe5Mt1K6B3ob3vOz2
	JeU02p4d8npZZ+lG0Q1jUOvDFTNtNJWELE/91+Ic7Me2LxsBm3jsym4jpCIGhGgNdkx1hhD+AFv
	CNHBQ2TvXQea+tI3cn+nS0gT1RDxQT9lJJVR/vyKx6IuHQfGRIXv
X-Received: by 2002:a05:7022:ec86:b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b614e02728mr187719c88.40.1796921560337;
        Thu, 10 Dec 2026 08:52:40 -0800 (PST)
Received: from nagraj.tail8a2ac.ts.net ([2401:4900:894c:e10f:3b44:3f7a:4fad:eddf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b614b11af1sm627888c88.1.2026.12.10.08.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:52:39 -0800 (PST)
From: Sumit Semwal <sumit.semwal@linaro.org>
To: christian.koenig@amd.com
Cc: phasta@kernel.org,
	akpm@linux-foundation.org,
	kuba@kernel.org,
	sumits@kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 0/2] Update Sumit Semwal's email address
Date: Thu, 10 Dec 2026 22:22:25 +0530
Message-ID: <20261210165228.111290-1-sumit.semwal@linaro.org>
X-Mailer: git-send-email 2.53.0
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

I am moving into a new role outside Linaro, so my Linaro email ID
will stop working soon.

Update .mailmap and MAINTAINERS to point to my @kernel.org address.
While at it, remove myself from the couple of areas that are not of
my interest anymore.

I think we can take these via the drm-misc tree.

Sumit Semwal (2):
  mailmap: Update Sumit Semwal's email address
  MAINTAINERS: Update Sumit Semwal's email address and cleanup

 .mailmap    | 3 ++-
 MAINTAINERS | 8 +++-----
 2 files changed, 5 insertions(+), 6 deletions(-)

-- 
2.53.0

