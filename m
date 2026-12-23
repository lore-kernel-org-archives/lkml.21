Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005788;
	b=MarCRW5XAMUT5uCniHpSh8Ewr28b2t5lI0X3OP6D6HeLfh0iVTnyUY0OT2qlmdnFMedz
	 lI6IY2Mr/rJGrO9771KUfSKJQkadZ8MOc917WIEZ4GuOMCYPUhqhBCtnh8kwvx7oQv6ZL
	 8WYQfX94EBoh/+vI0hPpkgPpFSQuKuylX4V98nIF+kEJpd4S6wth8cnYwQbXpEPkWnS+z
	 UXMfbk1iqvKKoit9uuB9qqyn+e0ozWWsVRzeq5OW8dfbaxgMgVhBAP1OEOUNI5WZTBR8p
	 HwMwVS3nAONeHD938VbfmTnQ+VozcWmaxDbr7AQf6ECzajdMtdFMSFg6HHD/PDhZn2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=3E97JptQn0d0Y3U2MDSKAUduKbcZHqm3yYZqjIgssTw=;
	b=Zzr6xVEKCMFFhRV3V3aq9DFmdsMr028HeDyvDHQuu4HYtHTtTgP7pemIhcV4atbb84p6
	 xWN2wQeynXextciHedObjHkiTqhZXlmce6vSsFn13GU/yeXjdVsHhrEYf79Jr0fmujCF9
	 ykR45ZPAbI8q2/lTvI5cbUMs7WEtUlrbboQyoxkjQMCbTdFecr8Z+YLIQViiO+63G/2QU
	 8qYcWSRzK9CuV8dIS/RihammiwwGemuWGnmpZRq3xN5Y9fFEuU9fuOjn8E0BF47ujyy2S
	 AITz1QdxSvudyQAvMqCg257KbHz2wLq+xcAx6Cs/gKwReBMH4IKliGjNBLfTA2gQ1gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXOWNSMG;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4700606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4700606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXOWNSMG
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so516086e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005787; x=1798610587; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3E97JptQn0d0Y3U2MDSKAUduKbcZHqm3yYZqjIgssTw=;
        b=AXOWNSMGp6UaxNtcnyiXJoG+ziubkgDXCrtjmXGf93exUGuYX57+67kzXG4kpahmRW
         S/+MdBjFUr8ZGmP3ROc6tWnG2BZs3w+SzCxUni4DAp/k67ky2+qz2eDTHL9ADRgBd0fB
         E2n2Ff+HeQ4M5q1Rb4waSYFQCrnxcC/D7LngdYWBeLsozE5vkEWck4CoRNtc3mta4DOt
         m0nkI9dR2XKio4v2+lhrKFqXmsDgARE8oCt15bsnyYFJFP0zsx30i5vUPurP23ODwCxM
         Wp5eYQjRm58+iQ+ZS4G9upL+78cuLUMsO+5Fr02FW16srafDxTO2fmDQylddqmQEU8mj
         kpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005787; x=1798610587;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E97JptQn0d0Y3U2MDSKAUduKbcZHqm3yYZqjIgssTw=;
        b=hThuSvzFC/G/+dSEhnf86RbseBObepCQuQNBOX6WQCvMlix3i2w/6QURF4nogwwJFO
         8iKS+Cv+s5P9KBHFYcwwJdnPF6BIIMMIRSQg4ibd8rcUyGfF9cucsXTHhiM40gRs+mox
         Pr8ua/xo37lImmGmczO2rDgm7iCMGXF52GDI8kW4s47QBQze6wr4GbCzrcZRzOOv+lWg
         Sj0bfYNairT8uCaDtTJqDKkPCl6JbMnruHoHWp5BFhyz295fKKMhycLwqoqSb5vCOip9
         osOrCNfok95EAf9WutuQZdrUFWlZXX/i616lzNzbLstwalnCiXCaTShFQ2pGGFA2Ms7k
         aYCw==
X-Forwarded-Encrypted: i=1; AL+hErGfRHerDaDAuRpr6PqbO34yvQh4gyKOloIrf79kX7e50IC4ozFZwoNImcWAK/jPwcbEUzPPG0dKdk6AkV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvWx+8mDgQuB9olLZyRGHI0YxBcJ+njn+HoiniHmUjq6r41kUS
	7UArJN/9fDiwVm0rgnDJPWHtySDfUeqKMBn2zMzIm8cirCPWjNhfsNvp
X-Gm-Gg: AZFdTZfZffU4RQOHoUc140coG4GNR8AuUEfQJkQ6j8gciqDs6NrSBjASmSJktDu3jeh
	aMhBc7cX5j+hWB0lslxif/RzhrA0U5kyPEDaN2CPOdyAOZV9w35R/uls6unvyc0Lc17otrk1W6y
	qMuviEv+y7UVsYOzmEFzppV1xb/d6+cd2db84awlCHeMWFqHQX3hUYf1QwaacFmL70N5i26h7ob
	4irwnmtgsjC3tKhKOl3B+Bei1tFV55AcLkyjIv77vO+YUOkNwX11EgVMUAKc37W4UwAx1oh9JGt
	FHDG5y+EcVkP3BAmCTaVZb76VfwEW6k6Y22jVEzPJ42aEzj/ArtafYcDCrpt/XG+/LHJRLDESXw
	cyl4keqPUDrJW+E3Jwz2GnYaPrr6gHdletmNjOqbrlaHzVnzpfwZKbNTpUpKYGKO7pP7tOtDPnE
	JLSAGNHS/W1LDkEsWPTFugUgQ6btPPXO3cA58Y3tBWw8wXB6Ns8i8M1IOIdfFzDlsl8jSxNN9IB
	zJb3a/wQUUyNMx/L07MyCdlKT0HwDCfMDiAFij33Mexqjq5JRilf8NzbkT3etUStXwS1WaX7zUE
	Mz2GLcN3pB5p3pFZkIHKi5SQTz8CEWTssN8GCrXvITHgxUNV3hVTX2nNlmaK87kbSXXcv/0FOkC
	i1RCJJ1T5W4PxTfHVjEuOiUKJ39/6bg2ciV/UX8SKEjk4xyZDXmlydfkFLksnr2NwdwUQ0ilnkZ
	xrPWkWT5LPGxLPJ+ooOOw=
X-Received: by 2002:a05:6122:8b06:b0:5ea:dbae:3cb1 with SMTP id 71dfb90a1353d-5f1f4bfdeb5mr1382766e0c.19.1798005786516;
        Tue, 22 Dec 2026 22:03:06 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3675946e0c.10.2026.12.22.22.03.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:03:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:03:03 -0800
Message-Id: <DNRVUU3LBF4H.1MQQWXQUOUR71@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "James E.J. Bottomley"
 <James.Bottomley@hansenpartnership.com>, "Helge Deller" <deller@gmx.de>,
 "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-parisc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nicholas Dudar" <main.kalliope@gmail.com>
In-Reply-To: <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com> <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com> <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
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

On Tue, Dec 22, 2026 at 07:40 PM Nicholas Dudar <main.kalliope@gmail.com> wrote:
> Done on bpf-next 204d9a62039b. Both patches apply there unchanged.

> movsx is the only subtest whose result changes, on both kernels.

Thanks for retesting.
I'll wait for Helge's ack.
