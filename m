Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476877;
	b=gJK0isaJ9/pPCGjbXG/rw6gq3O4UxmPwbwzhjIc3/7wuVEsrcPIhLS146y3FB+kFhht2
	 5dMhhEtfHMsbLLlspYlGhVDi9VuZX9HGsyIs3uVuCitg7PQe4vUw80wYTyt0iOjcCJ+M1
	 k/A4g1VwDOwWHOZhEbas3t2GEmn7w84HZs/DI87nn43G2KeFdsQw7Uln3/Apbnl4Lf0Zq
	 5+2J72X3KJ9Sf479qozuLswdbXuMLrWjsabxZuENbyGbgEd6T39htSCCzuVidiv8sp8lU
	 yn/iPCTLPPg1hFfnNcmMZo/XEoYKAzGC4YPS8+4v2NCd2UwCbWifzvrPnWNh+Hm7deA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version:X-Mailer:Content-Type:
	 X-Developer-Signature:X-Developer-Key;
	bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
	b=bMd7gnOpFkCGnfRLriSNwftMzWWFQw2Y3c/Q5mA7vlfvlmBOk/HRDHr0uX7GmY3d+Z+M
	 AdN8Wqv7YQN8w3prNZP9LKK7Wnqz/MQJ5MReFwP9I/X4k5OqvxiNNlZbTm+2PjEG5nyKm
	 rIkItz8MiTpM/gzHFGF3ybapk/7EYTKSKUmh+WfLLoSDtijQBygJO9NjDB5errK+fbyDs
	 Et4g5yepAQ03DtzpzYQe3JLEnbB319AAZ61Sygoe+lCkZRymjyykyrwExDuWStZN89D5B
	 uG60D3H//4mQa8G2za9KJ/8s+8Ka0lA18CohDoZDF6QtcMVr2NxrHCUfvcldtnzTWIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyjTobjW;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A58E606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A58E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyjTobjW
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-930c0f9c1b1so756466185a.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798476876; x=1799081676; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=WyjTobjWGWySgbanwxUD/KClI7YMBhmSMOSds2KLxJ4jzchiGldbPWdN3IX73ICtau
         lvc26BJb8WwAIGrDbz1HicTuZNgtmtWHOZqwP0c7bZsTD3dOndh99MlhvnUulZgJ5/9I
         AZlgXSDU02WCT6BwA5wqQMdl+4sb6YvZ0IM6DOIhIBStMG8aAKadaRkg7JmgNqr0S9Nl
         6CgtHYZAcH/Uv2LI1twulQgEJPxiCEg9VwNau3YToHqsE+fr31YFRKZjTqJ+sAuXPp7l
         tdOT1hlItwWqnVS65CCvVJE8VDUAHQPm58IF5rbeU7u5VeoG8VrjdkL6tNfx6NKHdquL
         FSWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476876; x=1799081676;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=P0ryC63wON5Kt+1PvrOtFERp4YO/A5TWu3ubwIzquaVcS8JQDivLraC7ju9Dl5ueD4
         ftjiFTDjCMEKsVBwUBB9jLAbGrVIh4sz3mQiZObblBDYI6LazwX6XzjktKP7eEOSsqhk
         OmgyU7tz2J7mpZ3jSctEInsGTImMb1Giv7jRZxM2yYvg13mvojg6OpAEj0mgNxY1WtGk
         BO4CztZCie4UxLQt5QNmwh2NLsVdaRf0LDDDQ/n7MjIFG9EM14R6hEJb6jR/XBmenHs2
         9Rzv8E1K936bIfZhsW7ADy4Bi4qVMUG59/f5JdkAV7ybZ1H0q3yd7rJmE02kp962X+M7
         m27g==
X-Forwarded-Encrypted: i=1; AL+hErHYUscjEIU/mcOF0dPg1qsQ1+yyUXTZTYQPV1pRuoXpfLfgHl4EhuKQ4RBnxBFfKt4vZVeM8T6CxlerhUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9U9z9K5P3tqAfraq1uVb0yTOOgeaT8QXVEFOkiXQAVr5IbzKQ
	hGrYmMLIHfIt5YidScQ8eQCtyud1Da4MZSSB+Dfo0r4YqCUCK/Cg0xWn
X-Gm-Gg: AZFdTZcL2FY3Yf7OnVuEylhHVjJbctasbCUIdrO4c7NDkKY38+N9IDn1IpR1ytFalf9
	esAjigX8pkMk0p8IEGZoIrbefjyUwI/hRGLLs/I8VJ5rF3aeEtStSf/km4Ox2TGRmVUHGgslXc/
	Kmdx6rh+Mfy8VPCbKjZkEhwrQf/eVIQlsm5SRNUw7KLoZW0Gtls/Z9IVv3M5tZdy+/XwndxEs95
	ZUfLHstJ9HEIvRnNkd7Q1pyOfM+Wl0gMJ7IIZ02kyY3MNTPV1AdIUu0ZYWMFqVlQZd/zW/D/TeM
	Qa4ZpT7czG5N/ioriev94sZ4jGhTXPcGa+5hJYxF+R9o5xlhFwdc8VazFuKC74vFEoGXIr5+Hjb
	El/Q5/OJ8T9yG5h6tXyDdnSztZ9mCHYaVcMD/yBsLj5jZ7YkOvbeHQ5SJf4NRwZZa2i+pRk9N6a
	6LYb/6VjzDB0qKh8T56d6wKR/SZqeCBz7Nxb7gC3ghaAyRel1qDk+/wV9ILz+wMQ5xp0N+D8ug/
	nQrXYYKoD5jC5BfhtfjaVTn9W6zoP4yPJ/cfqKk3w1N7c5cNxjQC8+q3BJPfLMExboaEHskIj6P
	CRFZMvvpwtIcIrzmeg5aqM7mFbeW7jXmEvGbQM9Pn3GT2cfqCUYWL3PmPHvYPW4+n8w25bJ+EJk
	cgg+c/u/+8gMt/ZYYzZmmlGUuQ7YM5O7amYso1OK6wTHoYKcZJgiX7aiUyuKontuvZX0oRcl0Vg
	Q4lEerJTDz7fxY+IHvmdtvTk+qbqViEX63KbxM/XVgA2ZyhtXnw4Y6kk937COfios6yPdpZyDi0
	+81kcTr2v+m0HlyoIz8eA==
X-Received: by 2002:a05:620a:448f:b0:939:fde0:a71b with SMTP id af79cd13be357-956248ca469mr3417450885a.0.1798476875867;
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
Received: from [127.0.1.1] (nat.dr01.bb.hop.net.rochester.edu. [128.151.150.104])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm2130065485a.19.2026.12.28.08.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
From: Xingjian Du <xingjian.du97@gmail.com>
To: Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@kernel.org>, 
 soc@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every
 CPU frequency change
Date: Mon, 28 Dec 2026 11:54:34 -0500
Message-ID: <20261228-reply-pxa2xx-pcmcia-13df5336f141@gmail.com>
In-Reply-To: <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
 <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798476874; l=1187;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
 b=hwhm9PIWS+pYk7lsPyzAvbma65vzH+/aN6HJfRb1YiVfzAbtu/ykLbJYTjgJTn4RzVg6Xr/nl
 MOsixI4RRggBPghEHfXqxhU6LFlkI9Zk458/4+z3MSF/9Zoy9GAHcxD
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=

On Mon, Dec 28, 2026 at 06:05:50AM +0100, Dominik Brodowski wrote:
> Shouldn't pxa2xx_pcmcia_set_timing() be updated to make use of freqs->new
> instead?

Hi Dominik,

Unlike SA1100, PXA2xx PCMCIA wait states are timed by the memory bus
clock (CLK_MEMC, queried via clk_get_rate(skt->clk)), not the CPU core
frequency passed in freqs->new.

On PXA27x, the core frequency and CLK_MEMC are not 1:1: for example, the
312, 416, 520, and 624 MHz operating points all share a 208 MHz memory
bus, while 104, 156, and 208 MHz use 104 MHz. Passing freqs->new
directly into pxa2xx_mcxx_asst() would both miscalculate wait states and
overflow the 5-bit MCXX_ASST field (at 416 MHz with a 300 ns card, the
assert count wraps past 31 down to 10).

To avoid leaving a brief window of too-short strobes while scaling up
(between the clock change and CPUFREQ_POSTCHANGE), I plan in v2 to widen
the socket wait states to the safe hardware maximum (MCXX_MAX_TIMING)
during CPUFREQ_PRECHANGE when freqs->new > freqs->old, and then always
program the exact timings from clk_get_rate(skt->clk) during
CPUFREQ_POSTCHANGE. Does that approach look good to you?

Best regards,
Xingjian

