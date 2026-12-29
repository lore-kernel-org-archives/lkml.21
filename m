Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553414;
	b=OZgjc1GEN9VkVoGups94PWRQcuhlkcZn2Rt7mrII8iJM/02e+P2eH4A1YzOn28ep0b8g
	 DhqT6d7gERAlPOCYg7eoPTp14SWQgmA1XfWaD0spzRyJ5Eo1OlQI2r+nmmvADUJ3qOPIt
	 3ehnAB7/Rh3Ivg5ByW0qLSz6B3Ubs83xXq9p1baTrTzzsvcgbj/vCK2O5196nnwfqrer4
	 Bm5rU2JnohAiCjtGu7BeL6BNIEwt4dVDE8fIxLMEamkwi9avtdsNM5G52gH/zJulftvwW
	 bCBl5bdZpB525FcHiSpFDR1eut84CL95pDngkU0cRXO/ZwI60uEvKVw1OCe+ifaS/KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
	b=wPywVEyJQ5peKfrf7Ky8KtHxRdJiIGpMYblaR2mmrkeKnibntyzIMKrS1pWX5zvrICQD
	 oVg2EBhISsxt2nTeRFXrzwyw/PIaLICqJNDifrP9Rjz66Ra+g42A9QOf5Lvv8hrSf/QQF
	 ApUbRS9ZGQVrc340oKyc5WHwoZhktkxCdFd2q6IiliBGayvJiFNhn0opd/9QYDWT6QCh8
	 iRNexzTIOLmt2kCEBYlifMkPU/onDbhMcygM5Nz3JJnklw+Bll6fAHOYYSsP0Lf1X5mNW
	 1IGNzqH9fKuW4hiWCfsXdtePAayHIhF9rajQ5bp2gVxsDbfBS1+cuVptlLUS9H/vSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pAURpEA/";
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E7C606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E7C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAURpEA/
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b8fcc245baso55917157b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553413; x=1799158213; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=pAURpEA/EHd848rdDsVB1UOSWcVC7/9qyhut5Dee7TZNxTW8EMXfr54OsW4qUsMden
         fPYhJWr2iO9x555xg8mix6i5xAZhOcwrpdXLJiT/sTq2ehCHFUwkpZ0NvLsRLMC2+Dxn
         XyylY8niPEhDpNE84r8Ci44Co9m3UeK0ly9zBkt7MAluKOiBnPH6vWs/QPDXO76a6/f9
         1O+pe9110JfEOLGYwS+Aeuru6VCTI3lkU8cOD7rV1QGhtkjngoVWEhP3RoH8Dj3Rceif
         1zsPqTvXC70eHMWOEsS0c/keU+HfBD8TbSoToWupb4v9ARDhSn5xVyojDR1PtAL4nJSa
         OClQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553413; x=1799158213;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=CqsvkfvXiMtlXXs3/UTOTCz22zsu9ayzNnGp+AQ2kPq6NcaqxJq5wLgx/KTELLUmgN
         LhQndBTBmWNOhfQ8zHnDwA7vdsPpdQYrAVgD1b3c4Xy6fOwJAMLyNp2hHl6l8PgDN2/x
         f18ctyiGScy2AoPJSddxBT2St0FlpGxsHamJNNrXcmPODFvr0Ngh1Q6Y9Ym3LRAdW1uY
         G3/9e9Wsd9NOAlmCN15gU/AFFKbQ16qFv7yYiIZo0YhRCkKTBkpftZmugIPlBpxRb4Ru
         psIe5ZWEhdENGJndb5gW7Amn9O+OPogbWaoh0qRX3UXzJMiHMgiCT4FejgMCet9CX5ZD
         8zpQ==
X-Forwarded-Encrypted: i=1; AL+hErG0Kj20Q2RyiFKy+s7nhBWbueKslpaPMsRVg8+xY1lnRKOFdVauxqh3FZtDPC2ayStQ1ng3jACorIdWXfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvkvwjGIvWUwqe5LnpjK8am0N2TWuTc1ycCv9QyA/e4/OOaiol
	aQAm3Bbxz6p+nW0vbpfNBiyfzoyYrUZuW9gSJYrEiRMB7AXyaKvg5CIM
X-Gm-Gg: AZFdTZd1pc4OR93sNltPTAwRMsni0n5iWGSjM3xJT/Ixn62rU0VkiTDfPNA5tPdbpdV
	Z5FIKOHZ3ndE2uFgpYXTjpoxRpvik/GcYxrddkCPmcg9/ZXREfqnkdD8AeUrKmBW5YItORH781N
	lILl1Cl2eyLouLirWeFAmjd9RbgDzPH7lhICjzc3l5+uEl9sbotLsl+tlGqhrIJ73lH08uuaMPv
	qDVh0gOEOPnbMixPFuuyDmnRm2JdHPVqq5ZKYRTyumTie9LJHhJL4mlmvm3sItKNpZaC7KvbsuZ
	u0mOEScjPbFsS31qXRfUGaQloujAxqWwizOSSqVbkTfxqllGXsEe9AHsd7ZCfxijCjejPYRZIvI
	VfnoxEZFhjNOJ5bQHywdAdR/8vKcngj4n61fL5T4ustLRI/3QNg62shvPVRnIyxpmVqqJm/s6HE
	810P+Wuk1DADtrHeO5H7VkwvBKqwOQenb4XMe1aOfB3eNTml55ic1r+XUx6KWqAtwydoxtyMKdk
	dTlVlA596Ir2RRjVI57tJZFSZ1pvWNDpazr6fY/1g9UU5a1MW0PFJ6KAFwk1EyrYiyjPPQermUD
	+0V3RPR7clQX74c0vm7+PM7qhLGnDR9allQ+u+BlL9oM2ro=
X-Received: by 2002:a05:690c:c609:b0:8b8:e833:e7 with SMTP id 00721157ae682-8b9192c0915mr48460987b3.53.1798553412430;
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm132383247b3.2.2026.12.29.06.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Date: Tue, 29 Dec 2026 09:10:05 -0500
Message-ID: <c42dd16fe1474f772a31a04c5e86203d.docular.xu@gmail.com>
From: Guodong Xu <docular.xu@gmail.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Icenowy Zheng <uwu@icenowy.me>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
 James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 12/16] MAINTAINERS: add SpacemiT K3 display driver entry
In-Reply-To: <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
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

Hi Cody,

On Sun, 29 Nov 2026 20:32:24 +0800, Cody Kang via B4 Relay wrote:
> Cover the Saturn DPU, the Innosilicon DP/eDP controller, the DP PHY and
> their bindings.
>
> Signed-off-by: Cody Kang <codykang@vsit.ai>

Acked-by: Guodong Xu <docular.xu@gmail.com>

Guodong
