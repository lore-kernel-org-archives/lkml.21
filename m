Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046486;
	b=ME/jI6ECrK/pKRJ95MkyH4cOpvD0/OOiJ2rawXYF5LDZA1OLKjEmEa5NT8zpxi+liDxB
	 n01fxjdM4wdR1mnw2RAWih6iGppXpHbAcolQhkfDYemkM48CDIDT/CiU3IIl65/GCzeQi
	 N4lhoQ86Ehii0CwLLupKb8lUCw3pA/lqzSDFsTD0Ul8CAJIOx2gFyR5FJti/QOO5QWATO
	 iZgivWt1zKGblqCTTmwY/U8geRuTFWbTa5RS4lLQEMBr3keBUTCe0qVTEWW8tc5VEYtu9
	 UY1EQs1G8aDqw6ZiCR72MQkmma8SM/k1fHVEU2X61DuIkV8JvWHcTG41w5D8BMlrBGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
	b=wDmXVe7cYF4qG6kPNBnjBcuCfdokh1X4VIouGXrXBnpEdAbqcpMdVOqgWt/pE7HryRZT
	 A6qlYenRGQ9gp96wSdnA4KuSe+N55kBe0e4+QHpn1r3MET3dFV1eRQEk0/rdCpfIruUDp
	 4ygwZy9hc5iJChQ2dCh2gvnHWeswgDCHvm8OUrmjENMINWXdHPkyG5TF/q9JkhHJcbczY
	 gR7nzQwY6UPSJ7RRGoa+9PQvKGRp31OcpO55CY48im8L0h7TRFvOE05dhsfxBpXrQmx/y
	 yFQOMO80PdzqbVxh5L2KVP6meVoaKAg3mzSayg7Ax2yE9O6E0Yz6tY61a1AyLIbDlCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKiwX5n8;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC524606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC524606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKiwX5n8
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1056097a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046485; x=1797651285; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=KKiwX5n8+93yYwY6r2sDqNEm2J2+PX20Ui3yg1nnijykY7qsXEE6nTLTYVNZzqnYNK
         IMxlZ72D3GP9WByVw0GwyFJmvxrhXvsgtLPkNLxjNe9Dg5UxQkvzVnglEQ9Wr17eI1Bv
         WHzZPrBZ7IXouMg0A6PIHnrmWkaFQFSot/uWY8OPQ2lI4rKQ8CwaBxt7nvyV72wWquj2
         mdGrg/0cR5TtK8O33mh9A1hYScaQPFAUjsleGYYnc5kUTuzVEq9AL0c06JjPvqiynIxl
         ZYAgZVdYkp9VkUeZ+DJi84mlLERzQPB9hxTRI2HwBKv+sqTx+T9MtznpUbHq5d/7ky94
         dYHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046485; x=1797651285;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=qOTZ49Og773LlFqzROwgL+n71TrOJRuoZKX7TRU6pnAxQLJ6WoEBHqYCP3KRfF9Oko
         Dx/agdf+a6z2Dl2QLOn8P7G7FffTSaqEuLXjBocxq6xxMNy8hTxbj49qXY5FsCvIBrpH
         T9T4tw7yiT6hE1/8jNcF+4REdtLSFQ1JI0t1CljOYuZIPPKYKGikVO2wFXXj6EytHWug
         TmsgWYnX22IKg4H7aqtYgedbO5X/ActcUePmCOTOEYnD6gz/fzDrATvpI/hRfDhuCd1s
         72Ou/lSl+qTZUxhNYIxXP99X+j4lEidElbVsMeq6Ey1oHNnBd/3bDXGBMJIZ8Y8QFqV7
         XiwA==
X-Forwarded-Encrypted: i=1; AL+hErHaaJ545Sj8cbjGs+Pr9fsnVCXPx9uQFZvE5vEYBtoWfAfwdGU37aminOjPov0ycXsQi/1j6Zo3nUFRMQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmBrdvgAsNnrGizGuwjxCV+RvbQNRWevxX7pFX0gb6z6A5CAOT
	SY7ubABP/SlEeC/kaVbAPxerOtgQNXhtcJCUi1IaLDS7mmgMRjEci4AjnPBozMmx
X-Gm-Gg: AZFdTZfV8HnebHTWd0+Zv9OfHrw2j2H0e3rCTSNN3+DFD/SPiJREf43J/jnBKjj5M4f
	RL1cuVK8gWMNhV1W5OPMtHjXOMsAwRUNOeEvh9R2+T+Lj8CsLQ/AC6WrpDLLF920E2mAmFXqMqR
	GlfG8lGGdiqNYScZRUCnaYyIt0ydsyNmvgx6VFzwsGRrf03ytlQHDE7kr4aKf4vrYiFvKs1ytnI
	VB+debS3h4z+kjC+SfcrHJJcrBKsVtg83mM5++huM37iedwP1+DkX+VohcJFfhjfGN9HfLqxiuJ
	132yNiJOMUaLW8BWW7JB32Uf4Rpm5wdTEE3hoZo9sclG9up5Dr7o+BSkvLldXg2C7WUn0GD+1EG
	+gnzFXmambxehe1XlGY9mjmAFfdxXC+nUnTI4F+Gor+F9HAN2RDh5hehoaIJ1IfbQscDM8ynZnr
	dXTG7/EEoL+aCMK7Cc0s7obzV9fXQbjXjZNWUPo4HKjW+PxNo8V4y8BrncxUWUlUnWyLWQdIKva
	eQcstVmLzI4fixIuVl4q8VWrqf1DhgEe7H6QjksI1q4/NgChMnifXZjs2+9TwrrptVwUbym7W+c
	2cYW+NPH4qa6blRyWbniXnUmU/rs4A==
X-Received: by 2002:a17:90b:4c0f:b0:3b3:fd13:683a with SMTP id 98e67ed59e1d1-3b8ba80c839mr4116198a91.59.1797046484991;
        Fri, 11 Dec 2026 19:34:44 -0800 (PST)
Received: from [127.0.1.1] ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa35sm6146910a91.8.2026.12.11.19.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:34:44 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Henrik Grimler <henrik@grimler.se>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700
 and 750 MHz
In-Reply-To: <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
References: <20261106054210.2893230-3-nirvanah@nirvanahyj.com>
 <gab995302678.0.1795335886363@nirvanahyj.com>
 <20261201094226.GA817@localhost>
 <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
 <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
Date: Sat, 12 Dec 2026 12:34:40 +0900
Message-ID: <179704648064.4008421.14136944693000746145@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

On 05/12/2026 15:10, Krzysztof Kozlowski wrote:
> I have no clue and I also assume there were different bins, I think,
> which could explain missing some frequencies. This should be compared
> also with vendor kernel for Odroid XU3 and XU4. And with older designs
> as well, because this is Exynos5420 as well and vendor kernel clearly
> limits MPLL at 600 MHz (e.g. arch/arm/mach-exynos/clock-exynos5420.c
> from Galaxy SM T800 vendor dump)

Thanks, I compared them. None of the vendor kernels I checked has a
VPLL rate above 600 MHz:

  - ARTIK linux-artik 3.10:          VPLL max 600, GPU max 543
  - Hardkernel odroidxu3-3.10.y:     VPLL max 600, GPU max 600
  - Hardkernel odroidxu4-4.14.y,
    odroid-5.4.y, odroidxu4-6.1.y:   VPLL max 600, GPU max 600
  - SM-T800 3.4 (clock-exynos5420.c): VPLL max 600, GPU max 533

In the SM-T800 file the 600 MHz limit is on the VPLL table (the MPLL
table has only 532 MHz), and the G3D clock comes from VPLL. The
G3D ASV voltage tables there also stop at 533/543 MHz.

So there is no vendor or documentation basis for 650/700/750 MHz on
VPLL, only measurements from my board. I am withdrawing patch 2/4 and
will not send a v2. Thanks to you and Henrik for the review.

Best regards,
YJ
