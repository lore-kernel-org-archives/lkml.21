Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446311;
	b=4vO6bmoy2ypFFYZLisplzEPymnTYpt6XdakwLB260VuDpoVWkVvdL3X9cvmfE1JJ5YW2
	 87tj8ote/G6AuoWgMQXn4IDD6aWuFfaueNWD6MSDpBunSY1XliG3AywbbO3ZTN0GL4nzT
	 GadQzQl1l/iRx08aeGDHQHrFxRcRGnUEExknCz2+ao1GC6PdaXvXH+uT4u1bQX131vViU
	 oa0IWTH5AetIOuRLRIk9fg3wJrr2cz9rz3q5aYlcnqGokYD2RDzOL7XZk/XWxoD9wwDS8
	 8yl5mLAZ+wpucPz3pK9rxtvaQ1ZKU/bwJh54m6jYWQYHRcl+hkeYwVTsBGiC3kailbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9kvZtwMNpAPLolTOKNLSwkrTUVP6pPS+miRKKmIwH44=;
	b=bTsgYxblC2sj9NQrhKPMRe7mp9UJA8WUQoqHecuAwNeFShvnlr4iKdVSYBzMrY2FLTLl
	 EqtSaD9MsHPrOe+VBetmXnBhDr5wk53W9Yt1femRAv/FB1V1hVrzqJoTWY+fbR/iAZ/pM
	 ArKK6E3BZI3egeppb/JIJo3OvTOy0xZNeNRelpK5XM/y6qIOIDbN3mPyLhQXntPgwIxSd
	 XzCP8cT+jG+GuyLqzu1UnDPIjBhC13Ou8k/KX6rgJUhNFPVBKeMLZrCKemZtZe+8beE0e
	 m5FaG467yo20BeyY7CR2BucO16Ho1QT2DOCzzu/OcTtfSaao0SMeh/v0UVGfLlIJn3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT1sSB+Z;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421A1606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421A1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT1sSB+Z
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfd7870927so68554b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 20:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796446310; x=1797051110; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9kvZtwMNpAPLolTOKNLSwkrTUVP6pPS+miRKKmIwH44=;
        b=bT1sSB+ZoExM3wU0R8lNnVnfnxi3PUv4bXev1JuBMWFZE9w7kdeFq3Q8wfkYhLSe67
         QjrB/Ufzd6jb5e9pgljh0gL5V8P7wcieJm2chxBqLv8g6+Ami2Ikf2Hot23x2f8bvHZ6
         1vcNqNOAMKiKlcRcHipBiijnWBlnXXoBr4x3aMtdO84zCxvT2fVqhmNp9m1bSIuzntdR
         0G1KYNMzaNBiEymz3S/BIvaCEt04+IIpE+gfU8DoSFKDaW6jwlgPFZAWoAD9946QGLC5
         1rgGHjL4f1rxRwTPeJIzbySRYsC5kC0VNrdjJPl65S/TQJUmx7dS4rqTl1u2RNeQa6x+
         nbZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796446310; x=1797051110;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kvZtwMNpAPLolTOKNLSwkrTUVP6pPS+miRKKmIwH44=;
        b=NtyYIPpeZp2jQJhw2lpwXrpG04uWnqBVCij76wAssUlHTxJTXVj5UCBhtyaN5R15UZ
         h+LwJPwNOYASeK0mRyevWA0wQKABUT9ByztYzik15w7xXHDEJM30Y9+qq6LB5K3KXP5F
         +2Y78nhJQZPS1IOMPh3Fy4LSO4JFRmd/sMT3S4AMzvHxEDqxArvc2QocWG5JnvGUn4/X
         gMjUfVzEk1em6XaflA/6STGcZR+D1jqMsWXxtXf1RvOQpCpq0gg/IJh4zn5wR4c260Zi
         R6eJ5qt0TyO44HkDD6I1GGuQ9ZeYSt1Ts7MJJIwvI7H9lx8AkrpQp5Pb4/aLP/Qq5Wex
         FfiQ==
X-Forwarded-Encrypted: i=1; AL+hErGpG3f0oXdaxJByQLlfsFaQZD4lBkgEQCnwK1uC6D7uzxsUgRvDVIyr+llyjnkliI0lv30g/Iyq62TdJj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sTIgNoeXC07HjH4uLuDihK0tWlW/A1sgNMuOMVKxmMImr4Quh
	JHYFkKo9aJCXDJ12VgTwgNFMzO52AuTWmuz95QSg8FHdT6sDu6SnKL+u
X-Gm-Gg: AZFdTZetuV4pPw+kpNT+Hpx7UCRnsjIOSeJTBaPqZBdjyMPoA924SqasNWgdOOMqgwx
	PuGZq6AI+iF/Xeux9v5dEuT17/5ezEerAMPNbzPgzdn/sRS96yM6EzAfbGdyUoWkS0YeqF1y+sl
	EbTR4DBmmlDsjVraq4DuCIwLBbvr+pH/HWt+g+xJgBKKCiNHLm8Ox4U1BeKOPLsN5vPhp5zgjvJ
	R1thWa3KGzZJPJj+SRgQamnQyyazAhgnUZFWiw+OE38hFsO4D04IPG3dorrU9KF6+GKC9Dl+nvB
	vQCCnlOTxcrGIeZXRV2EMWQbEt9p2TbL1O5PgQs5qlW/IfdfEAboCdJMyZtJv6UirfljWRAVvuj
	L3/fQjtHpm+/3oOn9APkr2yJGKVwSRgdGqdB9sIVNujp406WkUV5ggmet6Bhjh2caKsprAmA/Ko
	Mhu/7mH3Xabgpfiv6usqJ0E0LNp3q86zbwVGWM25cAJ+kqTNAV6m4/Z7pX+TORN20KgKAXnJ4MA
	zeRO6dbdPUA1xIPyQXHldMGL/0N4INwDYnYiAL26kDFmTJ4/KCCCzY+rTaM7AKe+caZrLNcjb6k
	e1GEFnFOAm16UlA+K31aY6Xg8GmCJVTpM/cduz7X8FEf0SNlhjQ/71Ca2/m/Xzz7bsjiLaT1Chy
	ZkLqnwp3fHlScUc/yfZJSk+WIJgQtO+OyKA==
X-Received: by 2002:a05:6a00:39a3:b0:8b1:3137:d78b with SMTP id d2e1a72fcca58-8de2e3dca71mr3600308b3a.48.1796446310261;
        Fri, 04 Dec 2026 20:51:50 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de135933f6sm2674080b3a.50.2026.12.04.20.51.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:51:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:51:49 +0000
Message-Id: <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: <bpf@vger.kernel.org>, <loongarch@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected
 failures on unsupported hardware
In-Reply-To: <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn> <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com> <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 09:08 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is not always set on arm,
> loongarch, m68k and riscv:

selftests/bpf/config.riscv64 has
CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y
x86_64, aarch64, s390x and ppc64el select it always.
So every config.<arch> of the selftests has it.

> Would you be open to taking these three patches as a separate series?
> If yes, I will send v4 for them; if not, I will drop them too.

No. Pls drop them too.
