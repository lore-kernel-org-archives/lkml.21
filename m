Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797176853;
	b=0+WCl6r0Lu9MMviuUJYXeBVjNbzAsRSNCmrLIgAnDs08OI6sGJx5fb1nX8h9/fypxngD
	 SMuLO+jryO2rL4p5iWrz+PLsoFMMBeVlNAQZuAVQqxGvUdZJ3OoNMRl2YL8HMS9o723Gr
	 qMwuTUJnlmPqL1xvS4Ee58MM2DmWMhuOKuFa03DtgeV+PGyTY38fkZhzgpvJ4H/VZYbNE
	 Hd2GcTpgWJkMFwYbp6Jxprjqh8FYen0oLwEMQuiPbc48TfpQkGwCzdBFGx/RP7MZUuhSz
	 4K5J8KA7LwyCExBr0/hxR3AryD/Y/3FNIPe1ohBP3/CBdrbY3kkcWRa1vhyIw9/p/pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
	b=f+a5NuRCLxRpUVvj2hmcPIpWvk21neGKir3/53LXVLSYwb+p0IrT6GkMElK4QZ+8H+j/
	 Y08FxCQ95MtlmHikB+JqYaA46uknD4Vw5gJB0tY4CwVF0awwKU2K511z2Fa42N2PjU9Mx
	 Z5ae+0w1ggF7iHyGEpg81kWb8TJNrFjQQxExcFXlYlvNwM52gb/o+MbarjiIzYIAjkezr
	 3nH0JzTy/BpzaPuuYkYyIfjJ75i79KsfXLg+LuiWfdoM9KDoZW0m6UfCp8B6MJdok52v8
	 N9k4FTSsfHOCh1pajJVEf2pECFfgCJW+JolZcFJwhCPUJyUPtR5wxIvkWXu201M1w3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu5t3E8C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3813606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3813606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu5t3E8C
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b2d14968c9so19992287b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:47:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797176852; cv=none;
        d=google.com; s=arc-20260327;
        b=k7EwgzveFpyJWJM73sHSpfGXfJF3psJeSvIJmrvgIU/bSd7O6Pn3O0kWzXZ5suzFDK
         Lq/09k8EXLgI65lHZVuBy0xz8r3zq/9tLsQ9NKXM9gOJ0SpIEs2MHnO2tuBr1NXDzTry
         9/yR3SawGtseFR7Foj06pzZo91KntsoqxkdpcrDlgv9e1UuMQEhmPFDmTjXSmq9R5JfI
         5sroRsLqihT7F4XqkTSMqsu4MyEh6MW4hOHfTUuBwS/b0FFNXpti1REhy2vZnzD3B351
         w6OsU8W+hhh2xD5M3rjJuzIk+eg8UTURY3I9A2hXWIYxPI4XYoyMFUIxLjAPG0k0nQUa
         nMKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
        fh=r++cYq7esUafRj6ZeEGfaJ4mBK4kt7lqDZO7kc8x2Gk=;
        b=RkV0PedlCN5AQ+1GaC+tzhBI+e4NRhgPA/o39V32CcwqzlEjQadzmG7eBB2aZxcj8S
         VbMIUXW4x1NlgKvI0zLr0bcmrgs7k7OLX4dQP3ZmgQU3PT6R5vMOl9si/rGkOK6VqDu/
         VRUlpOcCSbnnLCdi8yPvtzf90kOV618WBUcpMpC1zcURrQjhPrFnKpZK7/ltaMOd65iV
         KsWaOv6XhKn7+3V94bj32gOANChE3WDwqHrWW0bzS9uHpJLb99SyouLH8atq6prepvRt
         5gdoCHxgg5FwI9xow+kgeltU2UJCJxADvcLS9hRBy+gbaS8fnXkNxEj7OgtwYeFU7zgP
         W9Dg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176852; x=1797781652; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
        b=lu5t3E8CJwUDXGiqB8MCCauFvV47EiF/KrQupjutG5k/Nd697MEIjt5n6Jkl2vbQO0
         P2dschBEwOMn58QVOrDLp7tyO3sPReadrOVkTTmsCyNnKFFWNvSkXmuepbGXIWlzoXui
         a0R31ycZfKrDiBrE6xBYqZF18iB+jul+Z/CmVxGCZkKI+/b1kSZoRy24C69YltBwwfMg
         b72AqeniPXgf12bLDTDSVBfJ+dI6UhdciBCMLLfVp42k4lG2biJz+QU7Bd951pbh2uDA
         TQvJE/FPsBvKIUv3BLspsQBTG/x+59aaJtxYsxDwAuHrYkDuthAmru4zls1aUGnWjtWC
         K77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176852; x=1797781652;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
        b=QgA+J5RboIb8cE89YvTZRsCcC0tycZTF21fA0XdXzE76UkksJw2efonkW9DDf5PgT/
         6mzFQ0LgJjGVYdPzWe1jfxzCi+FKAk5rKDgVlOEBp/b+Qellk5adhJ/UZqGJVsOTh4Kf
         oh+V95SgwfZl784yQSH5Z//zjS/4KU2oCazOpx+Ru22p0ogOOufDDCqfI81/ItTyp5DQ
         i8NO/xfP2r6JRGRaUDAmDOmLZaZpeJ+R4ol7kpn0aW/4oQ9Jq+YoykLVLZM5ROTC/5At
         O0Oq8ybn7kRvNafXVoMIuaQ9szMxbufHdqhxTvvSAQa+AENpguZXOWGd6mS1Ep6BtyXU
         zdmg==
X-Forwarded-Encrypted: i=1; AL+hErFm+c01IflLWNk9PTkR6vrTgR8C5EgY4swOIoQoZe3bA99hBC/eQ1o47IVv1jyvOk/+yeuwpiwNVcW/sKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkrivuiBREmeFQk5cn+A4XZC0joQ8oZpfqIjyqvzvJG92vRAVV
	+HKAvFFC4aI/aLa6WKFLvOsIwWp7h5w0yy1N8AgQH4X5adOQQvudgIJZ3m5awDPsEtr8DYMEdPB
	MkOWUG+xC9wviIVTkFA5nPpX+YT7lHLo=
X-Gm-Gg: AZFdTZf3beWhZLc5oEAIh8Qav9HBtSRlDHqO9DCHwXB2P890HOYKF29A8xkdKgmvvzG
	W2LJy7/hhxlw6btqKeV8vcEOZBQytC5BpgmaAxCP9LEP+DaefDJt+dwknFT6Xj1rYJHe9HVYcig
	XKxyc3s+Lm9MfVjqtYxTWPJ/IAOfztQNZSTxkoooawky/tdBZQwadBaUjqnaQCF7FWiximKoJYO
	H4GVgRpt49g9/oPOigqmiY5IT8P051meBONeWRaT1bR5Ud2Ur3xIflpCLGCoK4G9zV+MAfcn8Dl
	53kvxzEw8/1J9S0CU22XZENjGQbvLvUkHNp11RustaWj9evCGtHCHIFmlEM+FAbEir55V51ei31
	VWe4Dr1p/U3P38pe/7eqAnSucSZ772XVbYZO+RO/rkymNSsBbugZi3yBpzv0BdQSzrH45vZbKDU
	+WSvBURfmZlQ9eMeKf+QThMt4pLnpzOpiVntIh6lveLGFjzjenv8b9UiuabGGzLOmMxjB76zEYL
	MtVIl8G2oVNVlOiJR+OFvmo+aMAyl9TPP34o70DJhxpTThbg99Z6E+r/tG+SIyi9GE=
X-Received: by 2002:a05:690c:a616:b0:8b4:ce75:d141 with SMTP id
 00721157ae682-8b7776a56acmr5805107b3.57.1797176851429; Sun, 13 Dec 2026
 07:47:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
In-Reply-To: <20261213154414.98684-1-sidchintamaneni@gmail.com>
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Date: Sun, 13 Dec 2026 07:47:19 -0800
X-Gm-Features: Aa3M54rDafMFFbcFvv4kxGr6t5qBqIPDx9m87-a6M24IfkLnj-SciTgJVHt2gTk
Message-ID: <CAE5sdEgx5H90ZLm_KZANrvbRLnaYACrzshuCqiH5aZjwVLUd=A@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: tegra114: fix PLL_A initialization for audio
To: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

sry for the duplicate fixes tag. I can respin the patches after the
review. Thanks!

On Sun, 13 Dec 2026 at 07:44, Siddharth Chintamaneni
<sidchintamaneni@gmail.com> wrote:
>
> This series fixes two issues preventing PLL_A from locking during
> Tegra114 clock initialization on systems where firmware does not
> pre-configure the audio clock tree (such as the Microsoft Surface 2).
>
> Patch 1 adds the missing 564.48 MHz and 552.96 MHz entries (with 9.6 MHz
> reference input) to Tegra114's pll_a_freq_table so clk_set_rate() can
> satisfy the 564480000 Hz target already requested by init_table.
>
> Patch 2 programs and enables pll_p_out1 at 9.6 MHz in init_table before
> configuring PLL_A so PLL_A does not depend on bootloader state for its
> reference clock.
>
> Both patches were tested together on a Microsoft Surface 2 (Tegra114),
> where PLL_A now locks at 564.48 MHz and the WM8962 sound card probes.
>
> Siddharth Chintamaneni (2):
>   clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A table entries
>   clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A
>
>  drivers/clk/tegra/clk-tegra114.c | 3 +++
>  1 file changed, 3 insertions(+)
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.50.1 (Apple Git-155)
