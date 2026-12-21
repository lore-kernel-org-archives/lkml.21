Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856924;
	b=5S2zhZS9VAWa+SmAYM9yTJgnrVleD0HCO0G/DB9RNd5xpgvCa1twGXa/VX/84wzRrQAw
	 jsGZmoNy+8S4AtZZmIOEnPCvFkyoKqdGs0fK4cROasmYX4JFHFxFvAucReliUV8+6hRiO
	 3a3gGN0nhmxxpgM1iCY79bqyxKx/sn7gGTkQ5a2JshniQJGQQKeJa+iqE5gXXk7GqOI9F
	 EYgerds8+zAh/PFfwukhfyNZjEiGBljMVexfdyTCYbeLPGIWMNjvLDYEmEF8xxYhZg4PN
	 VdV3AHPgKr/zgEg5/ZTuWO8RqRamNG5WvD9HdgFh4EdiBGLcozd/Tik6I2KrGTo/uqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
	b=l+2YdCLdAXuM+cZvXnnlTC6Gkikj3mEZS9GnoQdVRochcWFM3On1HQEPvvJ1vkYthoCv
	 JPybsQh1fS+A70UPG3m+QN/E1Ou89pSZaBtYtZZMtWadmJe/uP1eAFINQQ+vSmqXHMvoS
	 J1UBwWDzz7p2uQePndjXlTCa02yvcMhMsgAG0zoFubJRf5i/yfSX+09U3wyoIpl5LxlT0
	 C/WMRhwcylhTErXHVKh7IHsPTBS24PuGnGPVI4yb2eysf4Idtpzm0hoYuO5mPI6lTHrs5
	 TxX3ZeArORqZWOpchTKkrfui4qF6f3jZJ22DwXvZo2lavNMdpWdsXSWNUJ6/hE7HV6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceM0Sfwb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3168606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3168606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceM0Sfwb
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9247fef930aso2015406d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:42:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856922; cv=none;
        d=google.com; s=arc-20260327;
        b=Dkx2UlNaSxyP+eGRAG510T7yUzS2xtZRlXHtUq97y4voTYhMqNWUyfK4ZaeiUl+rsq
         buGlTcTKVVGciZsUeifn1jZhrOJSCH5mFpXl/NptTHL0KW3CYAFqYOwRiuCuqryzheRy
         1M++SHQ1wvakB62ETAOFwyZqw3x3eKrtVCJuyh0i1XGqkuEJtqTwP739/lwDvNNpA+FM
         q21JJk2d2HDFqH1MjTCb/aYnhjqU6gmRxZjoCMkjlpWaYM1mFtd4GEKn1mTF485F2+47
         owZhEPOH1tcK7WR0+d3EBaPfGG3j2n2CGq+OLgEVBX6GE2Es8rqOe0hSuISaPkP6FaEc
         Oywg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        fh=1Vm3Iou5aJJrnG8ErREU9PPEFHAMDEXFrvzk9QqXUm8=;
        b=O63Kua7onWPqEhPrbNErYseStWe0D5H7S/itAD+BMFLPotqjJ0orJa974j1nmNpNNp
         C80ZB1WKtZe4xbB69DRj1wqUbomBG0GP1bVW5Hiu8YTSSgc7AOm7V5Lna6gpzTrr1WZv
         mxKeNPshtUHtaxpQ5jeze3fWPPr2ojU4J3HdU7Bx6aHSGkQ4RQAEurbRH1IetmFKCpFl
         5ktpEcGxfrdVBTPDnsXUel7d5q1MB0zdY2Tp32DeuIU2J2wGTndSZ6eJqLhjmPr79qXB
         DBiE7AmhkYydKPrxQeZCB3/EyWwdKXqGvrt1ubb8tBv3yaKNs+Bt8aqN130U/mw1jryX
         VQng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856922; x=1798461722; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=ceM0SfwbrL0hmLeB4DzRbTtmLuTWNeyh+U5MqqW6LsueeLYNXQb3G9jbGMdtjVfVPY
         Sci9ooQPEd2RYt+vPE2+JTQv/Hz3VqzywltscuM6/XUzjuxW1/6DtsmESgCj3cfE1CaY
         gUsgAoyjv5n+POTrX867tBTLkmR2UoFslTU1XBM/e81srDheNVYzwvNY3AAyhndD/djN
         jzQ9EJbT9VkWgf0VaNCcazueSkpbokmOROuakS7YlEQraJdfYFVmOREEmexbpPFx6eUA
         LalvlAWRyT4BNKcfRXk1xzDh2/LsPBhJvuyFZVuTfnLQjjLiHb1p0K7sfiPHdFVyIqZS
         GoEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856922; x=1798461722;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=NWQ4FeCUuMu6DXtF3YLrbjQYnZ13i61OLFXc39qa8VLMvjSJDGHmHewMT5YGtPvXLR
         v4LmxxOZZf8sY2aJdmmqxppkTUHX1P68wfmAI2nGwbPl2FP8EAvBixuX2qnI3bHWZXRI
         oaG2huSCUx0I3axNRFOHMJbsZMdLDJ81f8uqck9cYCnFm7bF633rVMRfY+05OeQAtDQm
         B3QXt2ju7b4bcja8Q/blhlImemjPnMKk7deZ1X32M5fWwOv23HcRpZsniNlEHGSA+yKX
         vX2K/is+T4WeL9mFR9Uc6BImX07+swvDXu8ddNYe7joMbinhxuuG50a7cSDr5Rp/R4s/
         p5Nw==
X-Forwarded-Encrypted: i=1; AL+hErF0k7dmI8eT+x4iwX/HmxW1KPh1744UBlhlN/NeLS9Lx/20RPM/40iKRqX8GzuXuaUdniKFdaliEg1UWRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiBCvLzLCKgYAofgr3Uv/Im4hntZuww8kRsSIIhu/wFYRqHKn7
	Nj7DO2kRQA55Mz7YhhTJ42m9pihwGsV/0CcpUvquakPVwpUC0Ys15wvDAscwKYsBlYNRITM24Bq
	yWZnptk2exc/epEEdiq64VBK7aro1FjI=
X-Gm-Gg: AZFdTZeIh+4z36w5mMnLQyKrWBxeneX56gW0XnQP828YK69OYf0iqprEPzPF2kKulVe
	pywTcKt2A4LQM1V+YzCSzxPSG9NSdisszjyx92OtrYE/gKhaiSXFqdMQg0JRlMwKxsfQEWAgER4
	OAs/1Equw+NnrSQICyjy9GTORMLwVKfofo4JkiTDOVtOei7BMVav+6+1TxzM1HEG50WjoWyDsf8
	0GjvGYWHVcg1xNwG2n3fsWwJXon7hRE68ag5EPID5pu4dsoPvPoc2Xw1PAkiqJeRNyDDr6vfR8H
	MoBMIjNr27noaX3xVV1sMLWOHGerda/eFbX/IGy6AmA1nFwBM58SQOpjy2PvzXiRZGQKg7IgwJy
	AqklhWRwb3qZXqUbjtE8r//sSUTFHMrr/y1PskbqQlvUk397M1gzKYzlOOg+D9OhNAKwk57TE1t
	ulTg==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr179632846d6.3.1797856922482; Mon, 21 Dec 2026
 04:42:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
 <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com> <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
In-Reply-To: <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 18:11:51 +0530
X-Gm-Features: Aa3M54qfZDU95bcczBQjJb5ElaHNudHy83JnWBO97H1mJjPYDZE6MS-h2YCT6JY
Message-ID: <CAEsGsFnzw3VU_bUnrABpxLD3zD8zVYiPEz8YSh-TyP-jb4EafQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jian, Jerome,

> So the two controllers cannot just share one set of clock data; sc2
> needs its own data while reusing the common code

Thanks, Jian, for comparing the two controllers. I'll keep separate
SC2 match data for both controllers and reuse the common clock
definitions where they match.

In particular, v1 incorrectly reuses the S4 HiFi PLL fractional base
of 100000. I'll use 2^17 for SC2 and check the system gates against
your list. I'll also drop the HDCP clocks from the SC2 table.

One detail I'd like to confirm: the SC2 vendor driver still lists an
HDCP22 gate at CLKCTRL_SYS_CLK_EN0_REG2 bit 10 [1]. Is that bit
unused on SC2, or does it gate a different block?

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.c#5432

Thanks,
Mayank
