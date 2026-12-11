Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005181;
	b=ghk3P0/9rwPO6XKwJxEmp6y8Nmia7vE+ymLMBL9lVvnFyIynzQ3W612ZnU3T38s7B9zC
	 bkj6k85ZLrbChpfwrDSTqeihAerllpUap+6rjecCmB35bNsU/aGg2q4zwvn5K0soNOf2c
	 zGg4jNloHe7sYT+MZoApMNwmEOQ8vPq0P61+eFZyH97l4t4dPNLhwwhlD7Ga6t3cVAQ9G
	 rykQ+AYdaRpLWLM33HfJL6pZqXp6yMhYwIFqP5QIWN/6Zg5gpW1EfHCKKKI/Bt7qEajxb
	 bPQzRy8JWlGJg+GbvjufAYJ61WtIC0SuhLSz7lFEX1swxVayAbd5AedErahJ6KwqHIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
	b=uZPMI91F8MsS8kiXZLom3+/FYaoh6k6aPluW9teeqZX7GbO2yNOVPSps3DovA/4514MJ
	 kn7owkyjZUMWNrRlmkEY4aEtQ0b0qHE9UkFdMqgX/tJ1iNMqvP2XE467IGiPo3In4Ueqx
	 FK6+uzrLEYCWjCmS7H3+rWQHWZN4jhQnIZJsttwnYrgZiH7ExhRpQAyw1lZzD0zoVH+rS
	 m7vSCMzkC9JiaS36KsG25xN1MmwSeQje1HlP4hTzWnJgyymTt58M7TWZINA8b0VTjSxVB
	 jblcSkZQcytPapeecpatWAZUNvmhYsJzZQZ9ghvUfDlM7gBtDlo8dyW3kyUOpp32L0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n8NF0s18;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBBB606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBBB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n8NF0s18
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso5071315e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005180; x=1797609980; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=n8NF0s18zcPSplhtnfAbI58Ehub55bB997m7RBIyYbkqw5Bw9CnSMSmfNW74LK+SD/
         4sGSqELTVxCaB2KDP7GXLFATC+KZIO/2m2bu/8xDGd4iid8oNh3Ec1z/Z8w7qq6LE7K2
         4k3Xi8jRB2YHN8nJ/hLkjK/QY5H8PkghEec2DNOi5AIupx0fPp9fJZ8qlUO+k2P5Z59m
         YTHuH2z1haVl5e3llNiH6A11AOztOmLnn8ODNcQIrIriweyqNWeJDFNtqlqibzaeDlit
         OHWbDpy1HAuLCnk5cp47kdluqYyV/R01fpS74G49xYFfsjVA0DWdtR0PlKkuCurGiwLg
         K1HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005180; x=1797609980;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=gUsjZPKJUvqaGSpfyWza2f15BxO4q93l3C7EZnfP76zyL6Ul0tUAddZRqBm14NMG0L
         3a24umV/xUIjESTV3ZE3fe57C5bRqucyLFIdu4qf29FIjmntVkch8MRx+cQHn1Lwhoeq
         9qyBnuLjtT+6zukSHsIugJt3sRGdziX3KOJS6Y/4ZydAxGXDSzKjQWhaYg+cm0yoewxB
         wMA7Xsm5Hz8WNWkhWZTvIV9+3HJLTk1/tieta3fA3OykoCHnNPt32y0XUIV0vjq2tq/D
         39J5tbGUuq3DfslZthVlvTKgCCQBV+FN7rwhfh4pkN6n1k/77hm0/U1B3GaBx38hIAu2
         3smA==
X-Forwarded-Encrypted: i=1; AL+hErE51IHrxQgPZFGJYQsDoZebEA5JGyMHn9dlAEdj+7+Q1ZyBALbHOi2jAEsg/Jpd74NVCL+bN5eQhlrnKnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ujcQcGHc1rNqTR46T7LABf6SCnJh4zA0mznPhV0BPqt1GYR39
	xppoh+2eWUvO1l42D34JQLVITG6vgf0Q6p4BNu1mMayAOrHruGp4wWS+KR1prv1Phq4=
X-Gm-Gg: AZFdTZdG47cHol/NpWR85DGfHNmNzq5sq8J3PoRmsYT1Fwhe/K31Tp7d4ftqepcxNZW
	xX6OPbTgm6dVuLAD8YiSOxPcb94UooDvohKnZxT9Iwb/lz2bouybo8PNuXDJmtD1AUdzskKV2RA
	BduntU/laxMM6dVhacoe6mAi3k4lagV1zv40dEL14j3lGj513GIG90vOqcZ/j4C22hLlzcjnXnw
	7HCCNZEQGzIuOJ+qIVQRJUxMnTFfze9AtP7UCjOOZszKZtGnwqU+eOyyJe/1KFqlyc+UnGD+ras
	MW9DFRVz6/mkkbWvhm36gnGz1s1VyhLsx+JylmN7j0XcOcbktME9/leMVw6jxxn1Wc4F8uMhPX7
	9t3q8A0rk0P++A5fLJ7sjBujfuHG1Ed6wrYfVh0hVguQQ7b80KnNzy1K6b3g3PvZW6Ku/8iyKFN
	YArAaaAYvCgdTgtAqvDaLepcvOLHqPCK1o24jXp4vhXfocAQmGfj+gsFLLSK3KZgF6Iw7iR/6mj
	llw7xZVq0V3bcQECwRgVLf39JkUHiueIsCI3QitYikz82hZPnkGrNoPpyDkPWPs3DayV3XZWu6O
	vMTAI+InHEaV7NtJ5BDbtwKt5vgfPkWZZnJ82sar9my28Nzt
X-Received: by 2002:a05:600c:354b:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc27b8eb0dmr61367615e9.27.1797005179746;
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3423487d0sm6050075f8f.34.2026.12.11.08.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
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
Subject: Re: [PATCH RFT v4 01/14] clk: divider: Fix a division by zero in
 divider_ro_determine_rate()
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
Date: Fri, 11 Dec 2026 17:06:16 +0100
Message-Id: <179700517684.4130260.7472757098928653334.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1030; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=gFywbyQhtvFcKxc3BGQ7HSOAp6kWq8bOUqXJTCN/F4k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lV8XlfeFG3ev9VJ/sVE941/PzRNmtavv7b9yWW+T
 h2ODKPujlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAExkLxfDP5vQVatZnO7Oevbh
 e3/kiiy2MPtHr34s4LHIPbS+zNduWiTDf/8khwXNn9a/X8NdfO3B7NcSkxI9etTZxWwk9sV1XZu
 fxAEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> divider_ro_determine_rate() decodes the divisor from the register with
> _get_div() and then uses it as a divisor. Nothing guarantees that the
> decoded value is not zero: a divider table may not describe the value read
> from the register, and CLK_DIVIDER_ONE_BASED encodes a register value of
> zero as a divisor of zero.
> 
> With CLK_SET_RATE_PARENT this asks the parent to round a rate of zero,
> without it DIV_ROUND_UP_ULL() is called with a zero divisor, which is
> undefined and divides by zero.
> 
> Treat a zero divisor as a bypass when CLK_DIVIDER_ALLOW_ZERO is set and
> fall back to a divisor of one with a warning when the clock does not set it.
> 
> Since _get_div() now handles CLK_DIVIDER_ALLOW_ZERO, the condition of the
> WARN in divider_recalc_rate() is always true; simplify it while at it.
> 
> Fixes: b15ee490e163 ("clk: divider: read-only divider can propagate rate change")

actually it should be

Fixes: e6d5e7d90be9 ("clk-divider: Fix READ_ONLY when divider > 1")

-- 
Jerome

