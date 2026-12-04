Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796350252;
	b=khk3EPZrwHY0b76gWMd9IS/ce5THYWQBc53wsE4b3xThkh9Td/jadHPIQkveET0nWw01
	 tcOhv7g2QbJX3AKuWWa5XIibAAhQK/7Dfud4Varj/6ALSBWg52YCFZDEZCHxq6b4bWqfB
	 gTQ9cKhf9iW/nn5LPSpHZpcecCKHCAKWOIDG0UunjS7YYvfXIcXdcggwhZYFTxc+oCD0r
	 b66cQdF86yNyLC+75jWTH21vmuexex03Zuxq0JOiRh6kvoJItcSOSwYgl1uVe/QceMQFm
	 Do0p1RWiOs+i45Svbzh67wIt6+4wgV1qkbF/lVSm/RsanknQlczsNMAX5j/sdbnvJcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
	b=KW+kB3e6tfLZb+nxO/b+hYCy9xXCaECQuMfIqkpyYHl1pxunR9XavaaQfLZDH632tzCn
	 AXh2Wb1TYfFgqJcWrD4EoFhYLxvZ5QKfsMWOuukQjDBubXxn8QLbmgbfWhtNodJcnUaJB
	 zl7Hk848j8Q+C5AkFJWzx/n976BniHgNybvwJbZhBuLcJUX4t/AQPsxJH6XV3lnln7dbP
	 ktVW9Jlr+ashXxcHjbZwgyAyxKifQmU0ZCXhK87kMiASgM40aeOcaNnvjNI9lkt99xnP8
	 PqGBLtfer0OJip5Nu0pkQEgACFRpn0KQz3zBo06V0ef0ni8iEde+kw3D4xoSbhY+9fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GABiQTpG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA43606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA43606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GABiQTpG
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a5ac28e9so221081a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:10:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796350250; cv=none;
        d=google.com; s=arc-20260327;
        b=io/tNJFsK/13lghzOCSPbqB3sGANMa5H/Q0uWAJ/wKmpIcfCFKEAZN+hmR+YvWxPWE
         BFU80Pg5Flcv2VBJc0FDgNimJjB9CXPGm+NFv+YEX/usQGUufhaISNPgWJu5hwh0Nxoh
         aDcW08iO6Ba6K+9fYSfEjPq/zLAjWg72315Uxu9NQldtTtpqrYnYhsjA//54NtqJNG6q
         lpJJ64I2v1BSRGOf0sABuMxI/sstgTriStCRzTxKP5+z6h7pbniNto8dqUft7Kk+mJlQ
         CYvRyE0Gk8xVDXrgD2BXA7OYzwvThGaGuSL27Kqrn+dtVuYPdcqOZ7tHq/K57/CWH+p6
         kRvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
        fh=S5/Za6Jz/+UgP00gt7Rtc7wHmP4sp4nu5r5xz4ef6AA=;
        b=LbX6f7pILctVR2eRkmNmIwSrEMycubWdI1wIOLIRtAJFQpSy8eCxwgC33UDoUh1pjI
         77c3QHbtCUq36BAc61yGf3e96PGaPTDyphNRUfM06RHwepolk5q6/J4NdtpwUoT3fWWo
         BpplLzRfVgoFo0N8dMKRuqcJDZAg2O1M/QqncUNYSgkRJhqk2XCWNkAx+xq8PivC6QcO
         GAHmB86m59Df+eTJW1xcz60TO96sKnrUFdurxMCfytrJ+D1PfxgYuDg6RdOkmh3mySFa
         0v5wPULGRNQnszDgsFdpgLTeTvs8Fldg2vxs7GWT+E8cGRbllBUSPHXlVWShClua423E
         +vYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350250; x=1796955050; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
        b=GABiQTpGlxbZBwlr6wrUTnX566UHrlyzAr5HR58/Q0ivIpDofp6pk0Aoi+DrVqgHSZ
         APZNcQ+G7vhcpM/+Af0FjD/NbEmJcmWaSFMdxg1bcmLrMjSmIz76hDHk4M7CEVH+Y1If
         vows/0mdPZgKoJO90bcBlHJ77pxIT7cS6Jkxq3qfWdcOcT0UjMX5JDO12u7hgrzKEece
         r7e4stSixq3BfAqKL8OMAkVNslPsufEgDXaznXPQ0s7zv8kubBCiJOodgcwQVrL+G57R
         wKNAPbyA5ZqVJyBdpAGOqbGdURj5Nps/yWsi4eQKwMPl1SmIwnWg66WBs+8dzvYrJoNa
         6OIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350250; x=1796955050;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
        b=M/kEIKVM4k+Niqht7pqPELqFWkzJgOTTaclRE3iCfOAMTcwv994Gf2DMk5uGj7aI1N
         5pXtE56vhyKkt8ya2dIgf6Cl2Ebzb+TNGKQihDvc+38wjUwaknPF6qIkw7BOmbu2+xhb
         dBA/TYVIGuSNWcHXDPFgTEzyib0ZtUhf+uS54VfUKWXbZPXjLIZY9FR4TMBttUTtYxMJ
         uWs4fg/UZtBXvH/E5xut1rWcUqtjVa92vh9eB08fpFrl+c8Fkd1vTij3vH/M629vt10f
         Z8yo4JKXzn0oswd0duMY00GvLUzjxSCSbjPQF4Mo564WcShrkwsWkWa8hUjXi/3d65BI
         DI0w==
X-Forwarded-Encrypted: i=1; AL+hErEk36TIqFBe48HaWDsW3tcjVL2/hY/2L7oZWt984vIdGsK1gcd2ZwaFN0aYFp0KWRzYFnjOTBFtWLCUSUY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z8OQRXhAbxhU3kURyv1ZCG664j+EVD5l0YkKl4MJVkHabNZp1
	FGf7X+8c124ZHb79am2HukwRU3xj5K6j5zgGHBUTuEAQ+PCQNiGSP6wXPahR0GFdWhyhMv2bUQL
	iCr0iiLvhS9mveEtyvQbQi/g+XaPwpDY=
X-Gm-Gg: AZFdTZf2wpmj68LC5Em9r42dZkEKvI7bWocQjXqva03dds+Q3V8wv13HFT4TYoIUQcQ
	3m8Sh4SHCvFGLgOvaiIk9L6efOw+9njiDXdt2uNjAzxzq+Qzghc8Dt1+o25aOEiPXE8Hhrm3hqv
	Au4dghYDgYTbmEGNNIYMAn8vBcN+IKg7cg2aMgKvyUmwBJmpEB/olT2tbexnBVSVFeW45FBzFzY
	q8XO32RwUdLARjT+rBzuJ8rqr5SnDdMnUMFGM2AAo/jVscTXamjdsdUYRT3K0fRuj/vbjVNyEAJ
	iEibsEQOfBcLdVqUWvthhpuV6s1/rj81tJ8/EHnIrQFCp2YTmpNA5fTUpvb6C8ZHHcyQTsewpwN
	v3Rt1VcJBC65yP645lPZKKxVg/nULcxe55qA5wGYDw2RC/dtDY2A2KrAWgYDIHXHBGFDLprEm7z
	9gXVfCWZ955bZmC8OTOhQfopMkYyuMU+6mri4qpN4XN9tsktEmTyAA
X-Received: by 2002:a05:6820:616:b0:71a:f498:3054 with SMTP id
 006d021491bc7-71bf206fabfmr510440eaf.21.1796350250756; Thu, 03 Dec 2026
 18:10:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113231327.22109-1-dennylin0707@gmail.com>
In-Reply-To: <20261113231327.22109-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 18:10:39 -0800
X-Gm-Features: Aa3M54rsv6T4_KVek_Yev5yp9L51pqZ_WiVGUridpc5wdm5AZRnIBFmqF8ELJNM
Message-ID: <CAGEkeHdX81tsXEa3_N3Sy3A9tn2Xz4KzFBQy3az-1WpLcVgoTg@mail.gmail.com>
Subject: Re: [PATCH] rtc: nvidia-vrs10: Disable IRQ wake when resume fails
To: Shubhi Garg <shgarg@nvidia.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Gentle ping on this patch. Please let me know if anything needs to change.

Thanks,
Hungyu
