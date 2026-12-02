Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206693;
	b=elDk2eop8rZ61htWooQKJRsIELC7e6M3sQA8v4OQwU9E3idIeCpdWmFG3V6d7MHKaLT+
	 sFxv5L0Phr1tOx4hgsKo6kKWLj7591XHC8dJZIxKmPIENLp8iWVnax8181oQp9LAJi51U
	 ds3WplDbakOCaTcJXYcMbLcf1g3RgUPIZHGU88KVh4hR5MuMxt3QOs4vHsez4LFKy4cu9
	 dHE87l/DyL2ITWdGXsFe7EQh2Q4PBFWq/EUbpNoJENn0FyBtdD/L2kstACCC17Fn8Aa8K
	 BusMl52CUQHWOXtQuxOmE2sbkXCN/QFbOR8e/0vTaB40q5HMLS2PfGaZjAxDzvhoLiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
	b=BmeQHT5H31MnrdCT8vAEFhREVXeF3TbyJbKcagWpe91LQya42KGeK/Yh1oysQiXnMpRx
	 6dfVUXu7yloWMduEQNItQeATwZ2ktwiBQwnhuphqF8Ob3ZVI942HxK0ugJi2oS7k5nDN/
	 F55KIyV80SFtML5T9nsEW8/YAhDteFE0SnpEpXTl7MIZ+qaRa3wMK1SrkPQPyy7alfwll
	 Uwy8Am3DnlZiKmFWGmXyvYpMl/CMlUyWqo0wOx2ZLFsq79RqOXqxXeHVFZ3Q3IGKvcZZ2
	 uLiCjU1BWjy+gofSnIn6sHYGzbQt3rC2wfPO2eTL6ikV65AA0/Oco8jHkEf+yoz4gRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5IpXB1n;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E70606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E70606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5IpXB1n
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so65543775e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206692; x=1796811492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=Q5IpXB1nOqCXAiFpcA9Ip+G/NyxP7UmnL4vuI8M+guxgyEvzTAGSpZitPiP8DKK74T
         sfcfZ6BQA59d2zW2ZQzDEc+3sC3pmrfSFpozU5Xkyt8BgZV3WXB8Vt5Vy0ehR3CISnj/
         V62rq7hKeKZY3K9Rw2rQZlX9Fow8mfuLJrWfrYAPjHR4UsjQ8Jy41114YJGNuk9E2WDD
         9D/HvryoXqXS8cicBVKQCN1JqideMWOovhXuW5NG/KKPvledTKLVqc1J5uNOVdz7TjCU
         tYZxAT6i/okMhoFT/JpIeAZMgcQAfFeL7DgFWrH2KjPjcobLfO1Ac9EwGwzV9CtSY1It
         TA2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206692; x=1796811492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=xIVcwweD4KKK8ivZuTaNA68fp7wJCs0Rqe4disiS2Clxvqj6A6eCGvlWtXdTigqIKe
         tJFwTTHXsKpzWKcJzFboodycGvGewNvs5lKr/16KRHtgY/B1sdJ81tdytI6G2bNYtGj3
         W27E1U2hU6cpCTKYE6tbAI0wajXprRBHdFYw7jenBGJHoHQPRa5VnX6613OPwWVQKWH+
         FLaWPmbiK7J+ZwbZ9LV/4utg1LuKsfY4okKLF/ZbzXwrMvE4ltDCwhvGFOE/0aLWCMmk
         t4aWtpLuSQH/awBlnnBysN6ZwkAHcCaYY8kfFDfWb1GRM+QnOuj90Kn9mf22r3nLiJtI
         HX8A==
X-Forwarded-Encrypted: i=1; AL+hErGHlcvp8yisl738jt1wfRlnEzIqsxjeJgdsX1ZnFGH6AMsdVuUIBrsRB4ewhCLClBut/Lyp00JDNM0LlBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9KEhG64IgBBj2aNYBxKqab3a2dZiHAdEXyLwH4DMGnTQg0WiL
	AwJeYbsgeMjFNtwZWDdcghUzQ8tbMr4nTwdc3b/WABbU7s4YRL8GOgdi
X-Gm-Gg: AZFdTZeVhqDL036NT7gEXZ7HUDX2aBJJHZOIdQXVfCyaJiXIgy1SMuy93ybijF0Gt1J
	2iuHFjK2/D+0AJLVYo3u8ComNkZ80+NSSSLlzqbT17L4lEo7u9S6xJLOzfOl53tr9GzwGVj2V1B
	m6hdcgAqp9SlMGImUHAmLPzDG1wH01vfGsQMHct5mN2IKDaxfbdPxr6mQWK7V/1BJAp5Y2OvLQE
	QZHMTxA4oe8g9Mxr7HTPlGgwldN16PLMo2A/YLzVXmEEsM/05Vhc28OSPPIKD/C67LOD1lZNgN4
	ZTyu+4b8FKWewFBMN8JpgPaWxRQ6AYxXW6jyPdG1IRaUbiwQfJu8qp67EUgK6IRkaJ3WAJvVbjO
	gZ0D85WtHPzcd61gneCWyY2xMgIfNIIaMCCfpj76OVKlVqTm+dhtrp8VjEjKUr3TDMrkv3eQWg4
	oo/6rpGEb2r4HM9MsVXVQVINQdVNKc9UoNM0lTzODTZ5d0w5ynh/o9mX7kDwgPZdFZnFBJZEgxr
	yiDR599R+13cfS5suhpNPhaZNKLVhqMveH9MroAV3ylfrMoY8f/WiJvf+iZlPBYB1rBkISSJ7GO
	ybhVXm9UeUztGJLFFkpbaDxWUbBpywsi0LflZ2mocGCODg==
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr856749115e9.17.1796206691699;
        Wed, 02 Dec 2026 02:18:11 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm430354255e9.4.2026.12.02.02.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:18:10 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v14 00/30] crypto: amlogic: add support for G12/AXG/A1/S4 and misc fixes
Date: Wed,  2 Dec 2026 11:18:09 +0100
Message-ID: <20261202101809.119906-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
References: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Krzysztof,

Thanks for the review.

> I see here two versions clamped.
>
> Do not attach (thread) your patchsets to some other threads (unrelated
> or older versions).

You are right, sorry about that.  v15 is sent as its own thread.

> Incomplete DCO.
> Also, missing sign off.

Fixed.  I appended my Signed-off-by trailer to every patch carried over
from Alexey, so the DCO is complete now.

> Honestly, we don't do this for each binding.  ... clocks can be after
> interrupts ...

Agreed, the "keep standard property order" binding patch is dropped;
clocks are left after interrupts as before.

I also went through the remaining automated-review (Sashiko) reports
against v13/v14 and either fixed them or checked them:

  - fixed: hasher double completion / DMA context, per-flow completion
    initialized before the IRQ, key/IV descriptor sizing, CBC IV reload on
    every hardware kick, per-request key/IV buffer, algorithm pointers
    cleared on unregister, and the bus clock is enabled again;
  - not an issue here: the reported key/IV DMA length (ctx.keyiv.len
    already covers the CBC IV) and the sg_virt()/sg_dma_len() coalescing
    (no IOMMU, dma_map_sg() keeps entries 1:1 on these SoCs).

Thanks,
Jose
