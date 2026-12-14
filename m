Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260737;
	b=TobHzbuFpxUFZ5TmIZxnZMUFe1YIpdE7lO3OHebNgUSQ76Vygw/U6XLJJzbBUfNzeQSW
	 zHvz//lsM66SMlgj5ZVjP+GiLYQBIz2v8rduVFrF1rT/7JS0IIEI573+v+Qnlq1Y+AzLj
	 K27QbbCR1hnY0067kFPPn2nbz2AxW+4utesyDJhDQlkqwzH7WEYTPGny2rykwqmtRNSdD
	 MZDrjknFIxb0sm93nwonFemBP3MMrPUt897AmjxtHLBtH62EDqwpU6IsNQwSkHL5+GxMi
	 P0ywtsw7fg/WX+JV5/0seMqU/Bphyslj+vx1yoKZz4LA4qmtypKU0EZFlPaIDfvsWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260737;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=BYF7MzLo7lE1NkuGw1dV/SyQyOgolfu675LOxndg33s=;
	b=Tt4Zfoyrd6BNYAjHSd+YDb/C9ZBxLwFMgnPP8waLodvac4AnAPoXLD4P6CnBoBtnwGkB
	 XlyLkyiVTef3FgrR2y6q86os+NkoWlUHumMcc8v01A6NIVMpEhN3GwJDcjIEe4PKGMrBQ
	 1eUTrNR0DFHGhPPHgOHrMC+UfiCmi7x7Z09GResztgQdvpdRZgW0F6ppW0IdSDEWYVoB1
	 cFe/O7BbuKp/MuEGSFcPyqvBEGB2HXiBKkIlDQjC1yO+ykUiBF8l735uCw1klL8dR+zYs
	 H8ij1WfCaTZvgTQq5ZtjFKm+5fXKvsY6cO+KLUtFr5AP9ZiomRqsuBM3hWCYCZ0TDQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF39606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF39606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4b28d7c729fso2114290b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:05:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260735; x=1797865535;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BYF7MzLo7lE1NkuGw1dV/SyQyOgolfu675LOxndg33s=;
        b=kP8bFtW11qtXC4kyD+KTtxLcxpoRIQFS/prpO6io3kRd6oEfY44Ngd/po8KyqqiQJu
         f7xJ3zu6hmE3MBJd+X5elX0z84sukqTFsmDYz2rG/I/lfDOxFQWf7LYHWnEG5Cteshrv
         sV/lkpaOit+bNZSC8HCZ7siVeJWcT2KIGO5hx3j5q8zQOgD/4Lh91hvcjybXL4UhL9oB
         ExacQew3Y67Setm8809HrVnUKH9znUTb1rRepQ465RlKlgVpSMMmZZ16UMxkx9+6MYDm
         deaB8uAqkX3e+KQjgGc+bZBKDl04q7oLTxdXhTRPtXm1xxX4ggbEfTO9fg+EELwJRubp
         2E3Q==
X-Forwarded-Encrypted: i=1; AL+hErHBoE6B6cSozjdUdz4ISB1NX6sQtHiyL2MDWoIlMAZRmvzSRvoBOHkID1mP0HU7PWtS+71HcFF34adHjEs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I4o5Siv0x8XaqMxfUL7JOSxr5zRGL+bH13J7XUFiOuMjJYZjJ
	yAAHaOmw0aWICUHR6sJDPmzdMaFPrK/wlvo2/gcKUoTaMZRmFKJJ2dHigRPNe4ai
X-Gm-Gg: AZFdTZeZWwUwYNHkZhQeSE0U8iiW2dniH22LobmQD3o2J8z2nCIOwo0Q9wI4NYYdHsi
	egQ7abNysRYHzsqPaFOwiKhLkEeRbnk2fJT/tHkydSxfLFJzwgqlFn1yZob2A8nH9indXgVoJI9
	wJ+EhaO8KxzpfGpiMnXERRBT5RaNqZcVXnRyuykaza8ke6AxNhgVkBOR8NDS5NVKTehRjYEVaSL
	ZiUyr71eaFlQGj4Nizu063eMv8j10sioB0ka9aT1a4F9jjRh/9BXFtRC0IoT0n23/E9I8xcp4IF
	Bx/FNFtHNsZYUm8s4IRckPlxlChkN3fZDtaPLi2C1Pe4+BfoC6KYmnfF01ECAycvTcIr5lnGDxQ
	llFsuhL+N4ZLLmAhArDZF0ip7EmMQIKUfr800eelF3Fz6Kdux46A1m7HH7kPud1yD170TM1Fomq
	0cM0l8G34wrZjvVv8mfzXs0pA3vtO2CQoJJ7wjRXpwBnNZ5iMrouMLgkKX3ajF/dLu3p/BW2wOn
	t9T2lm9NeFIOmPzC4he5MuGUaC4kb4iaW0OBW70r6CzsZluxzdtuSkzit9e3jkS6KrqsRMT/9cC
	0gVKCaq08HO6rkHTRqFcvRbq+YLvP7OxA4jbYLnkoo1pyT4dK5GAs/RpG+Q1mdbwaauo+locLv5
	BLmuNfzjlQ4Q5ZGKGA1hUSyFOdRZMKH5oIQ==
X-Received: by 2002:a05:6808:6b8d:b0:53a:ff9f:4d84 with SMTP id 5614622812f47-57fed816b3fmr7751780b6e.2.1797260735430;
        Mon, 14 Dec 2026 07:05:35 -0800 (PST)
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com. [209.85.210.44])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe70ba26esm6011158b6e.5.2026.12.14.07.05.34
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:05:35 -0800 (PST)
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86448194350so1934899a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:05:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFjdUm5fjJN+NOACNcq67zuoAlIabbf52ZSsKdCkeYRHMnP+MwFi3ktu6JzgN1gvuIvP+RrTN8TbELoO18=@vger.kernel.org
X-Received: by 2002:a05:6102:161f:b0:7db:13da:e31c with SMTP id
 ada2fe7eead31-7db8e184f4emr2582471137.35.1797260375599; Mon, 14 Dec 2026
 06:59:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260508123910.114273-1-ulf.hansson@linaro.org>
In-Reply-To: <20260508123910.114273-1-ulf.hansson@linaro.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 14 Dec 2026 15:59:23 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
X-Gm-Features: Aa3M54qcHqbyMgKnC6PlCIu3GY1K6Es7q_VM3RKNx88Jyh-jpf4nzcK0BdZs5Fo
Message-ID: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
Subject: Re: [PATCH v3 00/13] driver core / pmdomain: Add support for fined
 grained sync_state
To: Ulf Hansson <ulf.hansson@linaro.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	Sudeep Holla <sudeep.holla@kernel.org>, Cristian Marussi <cristian.marussi@arm.com>, 
	Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abel.vesa@oss.qualcomm.com>, Peng Fan <peng.fan@oss.nxp.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ulf,

On Fri, 8 May 2026 at 14:39, Ulf Hansson <ulf.hansson@linaro.org> wrote:
> Changes in v3:
>         - Dropped tested-by tags from Geert, due to changes in patch2.

FTR, I had this series in my local tree for the last half year, so
Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Unforunuately I have to drop it, as it conflicts with
"[PATCH 1/2] driver core: Fix race between sync_list flush and driver cleanup"
https://lore.kernel.org/20261209132530.168320-2-ulf.hansson@oss.qualcomm.com

>         - Addressed the comments from Danilo and Geert, more information in the
>         changelog for each patch.
>
> Assuming this is accepted, the best merge strategy would be for Danilo to pick
> up the driver core patches (1 to 4) and host a branch that I can pull into my
> pmdomain tree so I can take the rest of the series. Danilo, please let me know
> what you prefer.
>
> Since the introduction [1] of the common sync_state support for pmdomains
> (genpd), we have encountered a lot of various interesting problems. In most
> cases the new behaviour of genpd triggered some weird platform specific bugs.
>
> That said, in LPC in Tokyo me and Saravana hosted a session to walk through the
> remaining limitations that we have found for genpd's sync state support. In
> particular, we discussed the problems we have for the so-called onecell power
> domain providers, where a single provider typically provides multiple
> independent power domains, all with their own set of consumers.
>
> Note that, onecell power domain providers are very common. It's being used by
> many SoCs/platforms/technologies. To name a few:
> SCMI, Qualcomm, NXP, Mediatek, Renesas, TI, etc.
>
> Anyway, in these cases, the generic sync_state mechanism with fw_devlink isn't
> fine grained enough, as we end up waiting for all consumers for all power
> domains before the ->sync_callback gets called for the supplier/provider. In
> other words, we may end up keeping unused power domains powered-on, for no good
> reasons.
>
> The series intends to fix this problem. Please have a look at the commit
> messages for more details and help review/test!
>
> Kind regards
> Ulf Hansson
>
> [1]
> https://lore.kernel.org/all/20250701114733.636510-1-ulf.hansson@linaro.org/

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
