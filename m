Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656045;
	b=wLg363iVOsQc8FgJf7FgAQTHDagTPJb5IMmakZ6bE5td9+5lpd2WDdNkFlun4vfKTo8m
	 NbtZJyS4soNv1sIgwmmchefNLvGmHmYmY6mIJdO4hrQnu3u9VFr4P00gTfZxHmkmIo1ir
	 wn57hpOokB5vFQv3rVtZIJuBk9UtlRwKmj4E6OFAWDXTNYiuewpeJIC2wbwvxS++egugn
	 5OTEyF7pKgFTjcpXrmJ+O3LG0zd+QwNjDJ1SJSerbKSTcNP2qq58AHwOjlxXjSWrock3m
	 MlRcHBcy7joaBQ8He4wMncCuweR/wfIcg+M1kQZCGAowhzsXV8rrCkvwSHv1D2/cHsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=WZmPkvw8bI3HBYgdcjpoliqA+h4vEOn61UHW1DP89jw=;
	b=yYf8QHLk4zOekuFP2WafoZORW1crLLKZnGZMTZn02AU7NwwWm716b/klkjfXjU9ZIyeK
	 UbNBfdEVGgdbDxPgaZeSqlTpx7/n+0m2/1B9Xnuoled+4RO946dusXyW5ZUEMQijrEbKJ
	 XhzBu+yvFCEfmBlWL8oX+FminvNCv7cgv2qCbuiIOs4gbEryJ+wt+LcAQzVnZUoQVG4zD
	 hVEj0tpfgassSmMU0s4ecMn1V9fwZ5ecNGuhrLVtHPdNyn+382lJiRM3WSJMyAutOOwFT
	 AMEpbGUzn6WZhWSK2TExNgeHGfljzfIsUUbDJRCLhu345Ja0u1Jfql0bFz4BmGjCmWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VL3jTF3P;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469BB606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469BB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VL3jTF3P
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9a195718253so1303210241.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656044; x=1798260844; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WZmPkvw8bI3HBYgdcjpoliqA+h4vEOn61UHW1DP89jw=;
        b=VL3jTF3POkN/6ggSZvtpc4k2UbIY3HUOObyQQMtnoLkhbP5Jfjl/8D13SlGtka5CDb
         s2Ivnc+dxlJGmp6iYOVOVMg9/i9g2z2R2IP0YOTRbURubhWsH35ZYPqZ068r/MGwo8ix
         n/JtmDY+YNd/35IYyzYgxMGoni2hXLdlgoh9M7IWCA3Nzy4BlZUVIdbjnk0VwGUGF8do
         x5AsQBTCo1Wh2bsyZYvjJnIVkydu76QgTNizP30r3UTZa0mNP3dtJfKotnTIhrlXhNiK
         rcJPM7CTi3gi/7U0JHnu7fFkB/8zVm53Pgs6aZoczt39r2Zbf9QPp7GBx489U+sppZh8
         t9sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656044; x=1798260844;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZmPkvw8bI3HBYgdcjpoliqA+h4vEOn61UHW1DP89jw=;
        b=u9zFb7YUK5r8cX97dzD8xhZVGcnf9jwy4LU9CoD5DLoKXrfbNXSANgAYQhAByIT1i+
         YE4JeGYSoGWB+n0/pdIb/+oC0GoOpnquMFRFCDtkHh7t5s/YrFeZbaftVpNUnv7NzUm5
         FlonzGmLLEmcrLb4vxgpPJ3NDKGHNnhgqQ+CR1Sw3SW1pQbmmhWiFpp0qTU3xDkWelaS
         QgpaZ+zpy2gsj80DlkFJC+n68pQ6DFTL6LvwpqzHJaE+mEYZ1zclPg2+ner8rpdtCbdM
         UTk7SRVuaeP5Jq9Xvd4TBn0h86N/VqHkoMvHdSVfoFld2lGtzNPPinb/Arn0NGc48Ekj
         kR0Q==
X-Forwarded-Encrypted: i=1; AL+hErG70ClYvGltJOUmRtLv9HF6Y/SIDVp1fEbeMZXf5pfpP6F25GUlsRCYQbkBugCOf2d2UloKQXUJYi3WKks=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqvHOptxA4LdoxePeYFNj/T/kv/pfcFlOBbDSrErh6tarXSnr9
	iw30SANumVw2ave+6sO/gc7Hs/VqVmlkVvMpfleVB5+4Pm6YcgMEetLy
X-Gm-Gg: AZFdTZct8h2G8RsfbV7dbHs1IlYvfT/A21Q1RFWZzYr1JTF2K2zvv1ur6igYjPm6B1J
	H2nEDHXt5hsgXxeKGN02qde9gLGfAzlzt+RuCKYA0Yk58aCneoWwz9/4+TFM/zjFMXKfRw86ZRa
	1UKLYaPx+o7K8RONN5m6SIVzDLJwrlNwGoyU08YY1+DpxMuWbx7PETkeiYISDucJXqb5GSMB0ZT
	i1Tzy5pmmcy0j6bdsgdjZNZ28qe/a2yxShJYdNzO2KbdAlnPh908/cKxct2euHHJZQvHaSXnhrh
	J01KYvvY1zOMmcTqSr+mah/iNO8nxYUCXgFwqmtf55Q+6+Jt1HsLRhnTcjdU5j2IGkHE0wSqngR
	79JWluKsPhs9aZjBI++z4K+YhDrOhFBTviDdP2rbSMLG8XJ3htMvVIPgE2f/ymvZFqnYX57w9WI
	6WKMc1JKwX4LzzYAXO+duIVt1UE02lDwGyobbyIygfwqVEnGq2DtL64bnHEzGtHcAnefuR0nDOS
	2fwsNw1GljK1DnCcG0mnI3i+CnCmUvxi4YRzS5WIFUCFf/mHClfX3HZUqxaDe+Dmz4m6Yje2IC0
	KmDehd7vmpY4TuPYAnMV2mBh9EBA/Sf8eg9m7vtWhshMNcqASWAYCZx6vWZ4LXYKnikxuG+A2Vc
	602zgz7lGPfywGu5QrIBJIh4IsmTh6/wO8cCU1oG6Z1Vqg8GuFadwNuY=
X-Received: by 2002:a05:6102:f85:b0:7db:1b97:24b7 with SMTP id ada2fe7eead31-7dd930b70f0mr106499137.36.1797656044087;
        Fri, 18 Dec 2026 20:54:04 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fe0sm198870241.11.2026.12.18.20.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:54:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:54:01 -0800
Message-Id: <DNOFVSSXPOK0.2YL4JD600P5OT@gmail.com>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Samuel Wu" <wusamuel@google.com>,
 "Shuah Khan" <shuah@kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <tweek@google.com>
Subject: Re: [PATCH bpf-next v3 0/3] libbpf: Load objects with weak typed
 ksyms on kernels without BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <gg@condado.dev>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
In-Reply-To: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>

On Wed Dec 9, 2026 at 4:24 AM PST, Geyslan Greg=C3=B3rio via B4 Relay wrote=
:
> A program can declare a kfunc __weak, test it with bpf_ksym_exists() and
> call it only where it exists. On a kernel built without
> CONFIG_DEBUG_INFO_BTF this fails: any typed ksym makes libbpf load
> vmlinux BTF, and the object load fails with -ESRCH even when every
> typed ksym is weak. We hit this with bpf_preempt_disable() and
> bpf_preempt_enable(), declared weak in a tracing program that also runs
> on Ubuntu 20.04 kernels older than 5.4.0-92, which have no BTF.

Sorry. I have to take back what I said earlier.
No fixes to libbpf for old kernels like this.
You have to upgrade.

pw-bot: cr
