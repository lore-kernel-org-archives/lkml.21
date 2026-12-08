Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751161;
	b=3E3shSHgxzVfxr5m/FW/RE/+M3xPoVk8Ie80SmnEGWvSsWuCz0abm5IHBwhAH+M+B50G
	 8iu6DpuK+qHeAioUDed4Crr82cV64tIG3560u8xkWt+4VEGf15dosrDN4zBX8hGUONg1l
	 Q9YS9UthVsRo23W82ufmkK5vgCpcq0Ht/fQV0f85Ixzq2CcIqvadgakWe22D3OARIow8A
	 G4h/ekvI2Rcoly6UX3I5wa6hLahx1CqlgC0kLh/6GGM2JC7yS+6FPTjL6skAEzq4Gb2AA
	 jo3gtJdmnG1lpnvkP0Y2h2170fxeRXcYmAXsRWWpTLW4FdLcR6Fvb8xprWSz+yYJE1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
	b=Ceam3ywA/1fTThICQYhGeZGArGtAiQYYppR4giy6NVUT6brGd0kOh84saypLoI6IsRQM
	 DBXMgKGQJgmo5elE/GeolIZgL976L08yUlViULpKYcHHXQlactMeKdOjJ2CmbZi9eSHT4
	 bSf6aEpQDFatjf3Al8vmW6LZJQr61v2P9z50AJmuuJKw6XOmoExF7njQcJc0C4cWXvNF0
	 kJZWYW8JaPj+aGxNkUFBBi3FoOf1AJFy68OgprOFXcI/uUKTvQK7xr4EgLX1m7Kh52tls
	 HqtRVm/mfXwRkOiO5Ynhh+WlZuIA9z71mdCQIflhkqX5qtpJq3buvN4Scz10xLxr1+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CzEu6t6k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EEA606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91EEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CzEu6t6k
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HKs3a108569
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 09:32:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=oZNXMGptXFV
	Jmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=; b=CzEu6t6kaXQacQz6hRE1kqT0mtG
	e+r588ph92eX23FS3DGwwDOtPzZgYMy9Br2dEHQ4Ss32U5Ra8OfwsfcN7JMNfR5W
	LLJ/685VJv0Lfj2i1tba78mfWMMtaFYmvt1Cfs03lasWsKYPFbnGFUC51wBdDIJi
	ZaBHFdIXaxyFPOX6dI9W5hpdnLipI6SANqFnJBdPSEiCocoRbCo505aSW59KCGU1
	GRXtZ/1ybpLveDt+f4Q590rAsuPMGUwKxMaKsM6+Aq8OunH1dKUl4RXO8E1/vHvZ
	ooSKfUor04idnHFqCfxnQV3cH+OkVM7rNJLsIJQlyr3rwTkLu3lFiQZ9pwA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jeehgk0ft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:32:33 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso736855ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751153; cv=none;
        d=google.com; s=arc-20260327;
        b=FTa/hJkTpdlYQ+qpiFo0FtLtiBf9uPcWTZ1F7NgKdafEyoYgfAVnW6aMhQTplVU5Iy
         ZENmVlUoroHOnt8/HwKqUkjkXW+IT7oLglQOSgxvf95MKofWWavMFQiVLnHFud4eN6Yv
         rouH/B9FpJVPsoUSHHmg5ZsWPhIMWM6wTOGzAGJpaKHleagaYty9AaSyMBzpbz3f9xxF
         LsLUFRpWY9IxEjJLIHXEfFEcVMMoVItZ5sf3Ej7nyGI5MP8UTzDhSxNko+ExOxBiirtp
         NrDEpnj2oToOweE9nETLkTUJtQtJrZY6yQRHz4FatJj4RMstL+tWQcg4bCaKjUsp0x/F
         aCLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
        fh=YWSgwImYtc/OGV5+NMx80QIM2ZoZ9nmCgkl6dDfpHHE=;
        b=ibwtboY6h3gHL8jCkdjh5bjFPj/MLH0OoanEasjyTLOOXbmZeYAVenb3NKbIxljYNI
         vGOgS2xVfeV0l6SorxbNY5IN7BRnEFvmlePzFd6koBvNw8aPeJ5Vls5GAulN3rrgIxCd
         8Uo4rI0hhSPqwtO3Wg6sZXlphc3iwhFf+xLnETmWSgC7D1wOTOdZbfFPM9WVkNMeq2PF
         xjTLDIsiRe/LUHcQy9ZELa7cElJRIzRidYu2m3Q2ggUFXQm+I6YhdpOny4dlV66FeCQv
         ws17wrSt/AhktBEeRO4OLp0WT9oCCkDaVIlyoNGBknLaTp1e0bUkvgs8XG9Wus8sV+6T
         1jrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751153; x=1797355953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
        b=Z/RbxkWpvWknuHzUrdIxvp3SBZvX2TuZVIZh/tYB9b71lY1/uQXIxGjVbji0i3c4oo
         TCFFA+yeeXAkgW6/E4Xfv4cVH7/ic9GCNQl9hFVDZ3A3xlWM6toauKk+RNMmQAWKGQpt
         5lADo7S+TeOmqIPYTgEZA8RRDEPrIr/ndwgT6E6IQ3qgR6Ky3Dcbm7xKlxonMDBaYn1a
         YW5aWXwqv+EkmadNcD0ZuBYarMvsxCHpeOQJB9Sv9lZjeA9kK9wq3DLn1q8EmVtc2GnG
         Gn1DIX4RbReRdLaa2BrjK0O8eT1Ai2VyYAQlGwxmqd7RTSJYz5pjgeG6yjCIQcgtW6Db
         S1Fw==
X-Forwarded-Encrypted: i=1; AL+hErH5BViZmQuWT7lDO321TVCp9WX1tQPRc/cj4SepBvD6HfzMPp2mEfdPNU7DFWozmHgJGkrjRRs7pbXn+No=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4K/slWUJ9igIySOB3iErao16R92DSlNLydTlerqqf1CdVv4Av
	YQwXtbiGdX6HASStnTRUbaIWd+sPegNUZjVTc53DRXis4AGz8QPz8zzlzpsiwCRkIo/mmkM/tkO
	auMSZyS6HuT3vyeFQOokHb3PvvxQOFac04tiuw3d5s3WDUqHPV58zvBqIFQQIeoIQ2nXfxDX3n+
	oe8R8pMwXjFp75tlCSYWhZRdFuCcfQwUYGNtzcwMk=
X-Gm-Gg: AZFdTZcfR96e4gag+gvE9kauBGqLOFmUQJzMNJFm2MwEonjCDFvUcNf1y95OH2u5gyN
	pxuYsALgR9hdP3BmBZkJXKD5wBT84dccTeL5d/7qYVH0ayxjAcOh9EgSbJ/dOs4hAWI28MNaTqb
	etpQDUzykxed9wPJ1VljiqpRcmKgH56dsXvSxF2E3OY7Ac7Avd+MqdX1nkwxd2/GzhB4/i2Gn/7
	Bkc3EyeQhCS5XRKGoiOoYnYA8RtqAMR
X-Received: by 2002:a17:903:244d:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f3f6d30b4emr48648605ad.45.1796751152922;
        Tue, 08 Dec 2026 09:32:32 -0800 (PST)
X-Received: by 2002:a17:903:244d:b0:2f0:4ebf:84e5 with SMTP id
 d9443c01a7336-2f3f6d30b4emr48647935ad.45.1796751152352; Tue, 08 Dec 2026
 09:32:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124010601.3995693-1-toddfreed@meta.com> <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
 <DNFEMH96QA20.K1JGIG413420@gmail.com>
In-Reply-To: <DNFEMH96QA20.K1JGIG413420@gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 8 Dec 2026 09:32:21 -0800
X-Gm-Features: Aa3M54qF7lnbr_Zev0k97ghrkT_cIIB6YMI-3UXDG5nT2ymwW5ricejMsLUJYQM
Message-ID: <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in cleartext
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: patchwork-bot+netdevbpf@kernel.org, netdev@vger.kernel.org,
        davem@davemloft.net, andrew+netdev@lunn.ch, bjorn@kernel.org,
        borisp@nvidia.com, cratiu@nvidia.com, dsahern@kernel.org,
        dtatulea@nvidia.com, edumazet@kernel.org, idosch@nvidia.com,
        kuba@kernel.org, john.fastabend@gmail.com, leon@kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        raeds@nvidia.com, rrameshbabu@nvidia.com, sd@queasysnail.net,
        saeedm@nvidia.com, shuah@kernel.org, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX+xDH8W0xqw6D
 fnf5KSeFEfk7wJVMkYei+NqE+Lf0Qf2xtzLxvBAhJ2jGnwhiy15q7Ol2TGB9eJh7jQzfYCNpcYB
 nd+92xgjctMG+OaEJaMlcOGI8gEYgog=
X-Authority-Analysis: v=2.4 cv=Vapir1p9 c=1 sm=1 tr=0 ts=6b183f31 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=4wVEM_QDFT9MArZr36UA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 33CmQtwXZUnzPtFDxoICMxK2vjyvmJQE
X-Proofpoint-ORIG-GUID: 33CmQtwXZUnzPtFDxoICMxK2vjyvmJQE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX34dSRheHcNPv
 oIfiOdFPWVY5NLQPRgy28bxbQHdlFJK//Z6wAqhrGo4inbfbEuYAasHbcy8Hu660mRnQWoR01qy
 11lq4Xv7+uKrfj8TaOJZFyCEnRgwjLwk57SBq5MqAT4JyPoyKu63UpSLwwNHhZcbGZzLvpn4lsy
 BoyvFBYDDkr4m6IqB4n+X8Hz6Mgahl5XihpqU+5dMhqfZeStbqyMizHROJ4jYd9ccpsjkPts5CC
 wLHjmEpRYlNeLuPHat2hF4yq7CamstdjEP+rscq5BxT7nwx+9+F6EsvuqnHiyT0U97uFBIN1EhA
 Pwbe6q0Ic9Bw2+cVd/J22mfQzgBDr9BcIoQeN/n0GTO68Oh0LGRFDjjMSPohxWFMh4OlvVph848
 OhLfdPoDANbVWdwZi54ldlWHuwsD/rD7W9Mu1CsenobzAxUUUdqsTWA3JWQxKDFZktfwCWoKur7
 5r8q3z4qU+hJ1gzkqTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01

> I fell behind on keeping up with later revisions of this series. How did
> we end up with ip6 extension headers should be dropped at the sender for
> all transport mode traffic?
>
> The commit message says that psp_dev_encapsulate() doesn't correctly
> walk the header chain, but says nothing about whether or not these
> headers would make sense on the wire or with the rest of the protocol
> implementation.

ip6 packets with extension headers don't work with transport mode psp
sockets was already the behavior. In other words, nothing that was
working before stops working. It's just that such packets are dropped at
the sender instead of being transmitted malformed / unencrypted.

Initially, I thought to fix the cleartext leak by making extension headers
actually work. v2 and v3 went that route. But it quickly became clear that
this would require a bunch more work, probably not suited for a net Fix.

We had some discussion about it on v3,
https://lore.kernel.org/netdev/CADh2yMyGdz8XR263w9PbMf+pM1MvNh015CUX69NdYCMfjFnv1Q@mail.gmail.com

The drop isn't intended as uAPI. ip6 extension headers support can
still be added in net-next. The selftest(s) would be changed to check
sent-encrypted instead of not-sent.

-Todd
