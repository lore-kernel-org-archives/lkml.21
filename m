Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376251;
	b=GdIuzdnB4atTO/5+FILhdvHDFfMYJ9HorVGu0QMfSvcRxe5IIie+W590PAG86/6yM7aq
	 Hug/h1jAdLLrrY4P0JRbG70xWGnjIc5/SWwdg5Fd8MFmULxsEXvL39WFYih/VeXmovVCq
	 Ng+OnjiDOpCOtqE2muK1dDNg7wNFOGl6SgUGAXZ9amS5e/THpe4jZbAgoNuJLK2UX64U3
	 jdQYkUxQE7tFWVhcQk38BJV+F+brBtC9TcTs5uF7R/9kxRpIt1Gz1Hz9Zo3aBxm5e2PiS
	 x5YNQFzSltfhx+Qk9r1O4PzZz2pPt7NU5Gi2n6CX0dlziYj1Fy08dUhsCzmJ5OzWcpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
	b=xO/J3WFXI8cb1fEe1SZ0p6eQOCpsDa6TBOnxCaIEvv3opse3fOZ2NybxHZ2uSzc8q28V
	 AHVoa8YNRZHbdrNB9WW0DZcOzfZA+C9LsGpfuBITIcQrZ2K8m8hePaiithz2B0mrQGyHR
	 I3SylOzOekWEQnH0G8BhuYY/AkcUkKuWLH2oOORts+4d+UQXdNryhUEJRr2YjEblJFV7H
	 aCbaX1INgFOUVAU9s4qRp0lORXHAdtoHYo63LbDGfmUElkuD3ZeVGx1Svklsjb+WDghij
	 bbDa8B/LPOSVshxtwJIzXRLxVkkVarcAZdSG5eEDnCQ/kRWC8LMDG3r/M05jIJmV06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ae7qvcDN;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E752606A33C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E752606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ae7qvcDN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso5183365e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796376248; x=1796981048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
        b=ae7qvcDN0rpH/o/jm4AnEoHfr0e0laa5PuF8pS/fORCACHuf4mKTvREhFPhAcTw+qe
         n8HTfQUDk3fn7T3vFfwjX/i9zEwm3zkpDY7LZvU2lWDqfj0ZIyi2FQIp8exn+W6DII5K
         hMOjM/hVI8DsImuTKFSKUS2sHJoA1mzBLlgbx5waDm0eNSPBj9GLQAMdhss619XUz267
         VFZoNZriP5xjdxrxq9+nTqgS23lPkVY3q908WUA4HZezoMfqEwpEd49HWNXSwhoMAJV5
         OEy04nocD3fAQk/IbgVTsR2v1CW5RxI0uoAUv+vYIoonZaay4LWmOmJnTytmkmGY61g1
         T4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376248; x=1796981048;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
        b=oqsNMNpeqxzMDSgmrJzkDcZDpDMMqh5GinexQxKAurcOo8o8ZfY2v7RqIGLS9B4ZF4
         n5Ihw++abAsrjA4Zdo4aSneuNITP6r1Z+GMA26EuCyrsCm+Tw3o6PuqkOXSxjlUU6zk1
         vxUJgRV+kCR9eLAozV+opAd9s9VxSFVqc2EcsnckZlTLM90zK08ikE24Hqs81bUX71Uz
         J0OsrG8Xs0yZHH9HnBdf+hso+E2nTiS4PzT+J5nDra9dhVjS+O1HufGE2kvTbNM48YNK
         AP3Ad11jwYb4D5fkJuRXjLX0pNmV2lAJgPpUNcN4mv9FrLSxUl/NNXounP+t9n5hdSNw
         IXsw==
X-Gm-Message-State: APuU4Z8vNvk6xZHvyOp2Ktaa5viOWUz5WYvDl0825HSat2AfG1dlHdv0
	Xn/oF9JNAsMmh/s7oCwGTKkB4I6fOZ8ySNXlYqxayG7qU0u5sg/oCt5SiEpQujywS78=
X-Gm-Gg: AZFdTZeFRp0M6cAtxdZ8M/AGjUY0XL0W1JH40sGFENB94CjQuH7LbO+7f4lQ8J3kWAm
	eE4YE+nBVXjRYrXmQMmvQEmCQ2swkLGlQdHgucdxIRlAriReDILiZNy9mkmyL9p4R64NLYLtPWI
	nckKEan7Fa4g/vOd1sRquW6rGH5jl/IBzHEDAkp+uEVhxlM0DflVw1dM+Vp6xJ0StY7ullCSE+o
	NLA5BzVQXHXPVmr8asdglV1Bq1kj6T+SSePEsnx/DV2LXSzE0aucrS+PvQzhmFTMt4gQ2EaB9Nk
	OiYbdfOsVDnICM93pP32EK/At632NiWpOB1Rm6MdkuiXyFyRb4KLFo9+iE/K3R6Y36viXg7IaEN
	V7bHIGBPgeik93/aXq1JHHCkO6rZPTcCWM+qb8KzLKOYvQAWEhLu4MbuPJ02lSZL2zu/17f5MhJ
	aIguAjUK9+BuaUpPcJxuWRv5vyroRxzDMweHveuSVBDv/0TkoWop0pOh0GcDjGAG1WfEfd0dbLr
	Kg0TIwxVtCDS9/fewiM/UQEXSTg9cEbUarxmL8S9SOomLdo9Jj8qPISQLz/q183SxftBpzbxrFD
	JyJCRIe+Rqxa0Xx2Yjo6sjY029q8fpbBVQIgqqfYxr1DzPi7
X-Received: by 2002:a05:600c:3114:b0:4bb:665f:7e52 with SMTP id 5b1f17b1804b1-4bbeb8bc05dmr27776635e9.10.1796376248680;
        Fri, 04 Dec 2026 01:24:08 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm39809655e9.3.2026.12.04.01.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:24:08 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 "Thomas Richard (TI)" <thomas.richard@bootlin.com>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Dominique Belhachemi <db@domibel.de>, Doug Anderson <dianders@chromium.org>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Hal Feng <hal.feng@starfivetech.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Joshua Peisach <jpeisach@ubuntu.com>, Linus Walleij <linusw@kernel.org>, 
 linux-clk@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-tegra@vger.kernel.org, Michael Turquette <mturquette@linaro.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Naushir Patuck <naush@raspberrypi.com>, Nishanth Menon <nm@ti.com>, 
 Palmer Dabbelt <palmer@rivosinc.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, Rob Herring <robh@kernel.org>, 
 Rosen Penev <rosenp@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Tero Kristo <kristo@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Thomas Abraham <thomas.ab@samsung.com>, Timo Alho <talho@nvidia.com>, 
 Tony Lindgren <tony@atomide.com>, Wentao Liang <vulab@iscas.ac.cn>, 
 Xingyu Wu <xingyu.wu@starfivetech.com>
In-Reply-To: <20261127192620.3443537-1-lee@kernel.org>
References: <20261127192620.3443537-1-lee@kernel.org>
Subject: Re: (subset) [PATCH 00/10] clk: Fix OOB writes, UAFs, ERR_PTR
 dereferences, and rate-calc bugs (batch 2)
Message-Id: <179637624321.3916230.417624864974852305.b4-ty@b4>
Date: Fri, 04 Dec 2026 10:24:03 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1275; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=A+cJcaUZmXadE8evZl3wI7siVobWxxlb0DHUApQgbA0=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlCbduzL+9gffrJ07ZC6dXFwEnXTN4uvXzdNNMpKsCz6
 Luz1K9zHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhI0QaG/4kf1vnP3CnspRK7
 jeunllVsXsg0y7PMlnu3CbaW625lmczIsDl725RjdVt8Pc7fbX4VdNGjw2Xm0fdbTe+ckWr6Ipi
 dxwIA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-pile), thanks!

[01/10] clk: ti: fapll: Fix output clock array allocation and bounds check
        https://git.kernel.org/clk/linux/c/2a866acf9b7f
[02/10] clk: tegra: bpmp: Drop manual clock unregister on provider failure
        https://git.kernel.org/clk/linux/c/b473edca8fe5
[03/10] clk: starfive: jh7110-sys: Use devres for PLL0 clock and notifier
        https://git.kernel.org/clk/linux/c/e625469a8c8a
[04/10] clk: starfive: jh7110: Duplicate top clock bulk arrays per device
        https://git.kernel.org/clk/linux/c/cd2dd80440c1
[05/10] clk: rockchip: cpu: Allocate rate_table before registering notifier
        https://git.kernel.org/clk/linux/c/039aa70776a7
[06/10] clk: tegra: bpmp: Skip ERR_PTR entries in tegra_bpmp_clk_of_xlate()
        https://git.kernel.org/clk/linux/c/f7f4c102cfda
[07/10] clk: rp1: Propagate determine_rate() return value for PLL dividers
        https://git.kernel.org/clk/linux/c/9d15232e8d44
[08/10] clk: rp1: Reference secondary PLL divider clk_hw in parent tables
        https://git.kernel.org/clk/linux/c/f94ba5db0590
[10/10] clk: versatile: icst: Check kasprintf() and put parent node on error
        https://git.kernel.org/clk/linux/c/443452dcbcc9

Best regards,
--
Jerome

