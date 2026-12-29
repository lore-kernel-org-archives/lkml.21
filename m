Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798529552;
	b=xSXp/m/MG5XO/Y3E89V2nlGKA/cvNlyRw3m5eIHUewNXj3Tls3oxDkaLJWckfTZWrmO1
	 e651YCJBSmm2Y/JZ2PgUAbtMzSRA+hVhRdxTGcTcfYBhH9LWPZnys8mUqaiVRaTOdPYm7
	 bum3z/WY2JVARk2uBFo/jwl4S54PKyHYpv+wukoIdPv7nBTJa8bo56paQLVxhTV6KJ3Cs
	 VwPbdq2oxL8A3js5Le9TRFdDSqXUUcdJ3/RwLm6AtXjWvfRXY4LACcfLUHqFazH9zohzZ
	 7JHI3vZTL4PjQ7JC02D0lxz/F7xr8WyPIpipgH05aKqrCDewrWQ0UvzkuxnQcd0u5ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
	b=p4KZpb2I/mtrZbBtJj38MViAy34FfJ9iLPMqTsgJSbNf5FhMEVoSbiFK+i72ZTdKf69b
	 0WgO1BNXB40+xbSzZEIqlwwbUx4KXOCsL/LaSmKpU5zOU3Xr1mMMhNpxnVJySeXoQvNB9
	 EZvurnctldXInQMxMxT1gn4aWihu6nVM+Mw7YwPzYtpepbiDshHk42/RvHrh2kYQMdcpC
	 6QZvOrAeff+fQr0LGFwm5jHj6Kw+EUL/DNFpO9jjuOsNhD+Vzvo7SxV7IENMhwAATkOiB
	 uQT0EB4Myb1Aqc+kSK+hXK1LSNbDGTDXaQK+iNuRSTp5J3LNMc3JROhMsGwa9HqTHYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4XLvpCB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CFB606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4XLvpCB
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a37c38413fso3253466241.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798529551; cv=none;
        d=google.com; s=arc-20260327;
        b=hq++7CQtdaRukwLl0Keh56grxRBw1FCOJFxC0zR5cKeOjqHNiOF0+DuyuBbmjKTvA2
         iqeLViNp04SLTIpdqYMsBFZwu0WT1JzbwTaQd41kTPn1zabAzPIvOSLFrmpYnCW/OmOt
         s3U+DqNVUkXq1o5X4IcKcGSFKlkgkUB44eI0h5IbYvuzGVMj++qZsjBjX7A3I9s04SVu
         p7+ACvbxFzLmU36Jk1D0D/wmGWJADUXucKjEsMrv1mjTaV4IoT095D3SMQoOSI+Oiput
         6GjU+sqiVUl3f9MCG4fppAOcKGRXfZ0A1xUqgF4YC1iRr280PldZ4z+C/PSVnHjURdZ0
         6GsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
        fh=dtnsHNTmeNq68WST6g0hNHCmTnYk9SDaIWkFRWV7tUY=;
        b=gpO+cjLMeFaq5jVzeedb0WrDRLqFSMb1jy8urYx28lEDYankKDB1Nz/FMrwkLY9ZmP
         6eSgV2B6V1wlQli0Q5oVtCPNkxEWHNePtkeLqGpQ+TTOauXr/SROUOZyqB3Cim8gjGkn
         5lDEUy/0uJJUQ9SKB/AxClumoj4HbPmR+tJPlsEMeBtKcPMDW+If2dk+CZzjShqeNnu9
         vIeR2FqGTuSU5u+4HlVRm0zgDWawFW++h5ByjzQeUW3GrnX1gwsme251eeroc6DjQngH
         PNYCmbTEErmzzcac64vBxg/t3AvpoAMLlIgPw0axouMGN89bwqFKf6loueDzh7iHR/gt
         IEeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798529551; x=1799134351; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
        b=N4XLvpCBp0MdhvNjr/+nvlneHGUQr2MkA4ms4w6pdDL77MgHtyoNP6UdF13vIV/Kcr
         XeTl+Coh3HcWCtuUlX8pAyUsK2ml7SbfciZDDBpQ2Kth2D952PcQMr0NQ6h3XZdapvar
         P2X1snE+Q4MhjhZuvpsrcCT9T4b9EuhVsUuS8VpQQ9L+Ny8twGaRNRMHk8jJtaVbxMTt
         bqFudaAd7fsRihwXDqyMQA5Q2AF0dymfPLsm4DrkUTHFnu+QZCu+WPRpJRLenBwM3bwg
         r0byDSiVqN66xbnOHLK/AWmUA4DLmv5bEneQI7vi3Q9NVFV91FVssKfraNzFVVWTYwJP
         etbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529551; x=1799134351;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
        b=S8coupejsQdACPn5NshpIhsdTgeK+qognjYdR3yN95xpnGEjQzOyvimtvBCnotZr1d
         kHRRwoTC6Ez6eRsAre0voppS9TaBDhg6AeI6SPhtdIE9mwTUT8oA+WXBQmxxRxuxMKlP
         F6+Dzh0JLDCekJUee8xyYOsLJRrjjk+B9oLvZi8O2FxWI6xRBejyp4mSNGHnoYGme3aa
         GBfS0Zr7GEFO3uztOLVwAFCp3x/pMcDPc/wquvBqnbdLhbYlOKdgp9rW3ppazu8XSnAf
         u/Tg2uAPPknBgkq5eUUqKSAiA5LflzwHmMt/FcEsSJo9i3TvmaLKzmXVk932HVizNTaW
         X9IA==
X-Forwarded-Encrypted: i=1; AL+hErE02hTPl+TT1qrFEh6FTqQZN8zniB8fCJwukcFG8Vmb5qHACRTd8eOi9qb7cCBJ+F9i5YrLkfboS0HNms4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP27qlBBH34FPcFBV00Jg2fNtpxTsjYGjpvM/SWaONOjFsvp3Q
	DlFH00mS5nNFOT6K3i8mW+4w8aIXqFGBa9/SaG1cLezF95IkBa9xx3+InjFsAsasTMNPhIUQwg9
	adMw0lLqTmNjrM63LVYurhNgQ7UNTImg=
X-Gm-Gg: AZFdTZeDqfQmjhEbljxkG4ehZMVEZesniorAfn6yAIOMnn40fWL2nZRTpUuboUTgUcW
	ArNMXGNBDah51o0aTb0tCJmsWawejX48nKt9/iWFVU1taTiJV8DTzmKkukhGkT7vnKU6MrTYebE
	sNLDq24F90RUwFvwwtpsJw2MYQaypquYCkGri4P+yJVB/i/N3YBSHH8xXP0NQIcbBBQHpJjyNda
	2Wlhy1rb0ULgbQUvBo6vtuRbsAUtd3/t1byHFCupSbdjxQQm8UKv1QCnRV/WnQ6fyWbb8KpCJ9u
	k8rLF/8pFwLcG5yk1NtlgJOQaiR172R7TjuNmF1EE3jjnhaP2ixJM9uZIdgwNooL8CR/7uKMitK
	EtC4vRlv8gTeUHhzhJOSgTYJayYB1pK0G+mQhECf0GlC9Xv9kKDaz1TRwP3d4jSHUzWyHEXFFxP
	0Jr1PWFDq98fZlEKUeVe1JiNRuXelJ3dWWupMh9Ev3ua4aBC1MpoqQrRFceVKMKEKeMtbz5CJLh
	asR/z1f5XtE23WQcBlyHCiPDA==
X-Received: by 2002:a05:6102:449b:b0:7db:867a:ef76 with SMTP id
 ada2fe7eead31-7ddc00a5dd0mr7414584137.24.1798529551389; Mon, 28 Dec 2026
 23:32:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 07:32:30 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:32:21 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 23:32:13 -0800
In-Reply-To: <DNRBZCQDDPDP.8TZW3D0LM7IP@nvidia.com>
References: <20261218-perf-nova-pt-prepare-v1-1-9802a38b1cc1@gmail.com> <DNRBZCQDDPDP.8TZW3D0LM7IP@nvidia.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 07:32:30 +0000
X-Gm-Features: Aa3M54pifI5FHLxsJR-faGIOsO7yzX6qalcg011_B3Zo-hYOD3NIR4NMOtVkuLU
Message-ID: <CAKHwh-E4HXPhHY_DqcXOYgfNn4b06G1E6tTbDXyqHW6rAwm4tA@mail.gmail.com>
Subject: Re: [PATCH] gpu: nova-core: mm: prepare one path per leaf page table
To: Alexandre Courbot <acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Gary Guo <gary@garyguo.net>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks, Alexandre. I tried your suggestion in a local v2.

MmuConfig::leaf_tables() yields a LeafTable and the range of PTE
indices covered in that table. The preparation helper takes a
LeafTable, so passing a Vfn is now a type error.

install_mappings() and invalidate_ptes() use the same iterator.
They walk the directories once per leaf and write the covered PTEs
without reading them first.

I checked both MMU layouts with a mock walker, including ranges
that cross a leaf boundary.

Eliot, should I post v2 against drm-rust-next, or is there an MM
branch or series I should rebase onto first?

Thanks,
Peder
