Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829086;
	b=SLtSpPwJU1hp7CbWBjdkBtBaRmVwI3gfBfv1Al6kPABXU58V195XmlpaCq9iXgGA8xTj
	 e7x+KEsi2jaloQ7xGK93ajRgnZHMxo+qD8c4G4W3xE0PrxcCUYooCIHi/VvnL40zJBx0M
	 Mo3h+RJ5PIVtf8SPWsSiF8qd+sXMZELgGZNbGAVWUzQRQa2DFeDEqWjWwdb18SGWsa3PY
	 h6fQ1I12ULqRKpdDabp/Mf5HZfA9+qVTqHTLhqs6OPDUpTqAa85sTuaVd2qwaqimBTWB2
	 hji848aV4WpcLIu1PPvd5T76T10GvNsV+AJ0f92skW+C4m6B5bo9H8pjL/n9FQWnw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
	b=i1yeN5L4Pd8Kp/Vd0r5/m6tQvuED442Z8OxKQhZcuJ51I9ENZZqc+KicGu2Zt8jtFGNq
	 b/XMcfUy6Qp7emlC0pBlV3/En1bcjPIdhruLQrOwyYBU8/sJ7Uis/zOqpMSPUdbeffubd
	 z88fs1VaJFX7jNRavzCtAFMyCYXVJcVL+ThG3HlHV0IMepEUueT8Xui26zl1BMyoegKdY
	 48ADY3ZCL9NxZ1J1FqGKgNKJEl4fw5JI62NhFnBPVawmDEpwQvXelC7uCPtLO6VRQ6OlH
	 tkS785aTCLf/Amm7i0SINxqHu9QdJXiX7lMmWPwv4Uk6bUdclV8MKm2+F8tvC4BS0LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97985606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97985606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ac0618b8fso880703eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=R3cYDJg9knYkwhEqTlJbeLvn7f9XtaJAT06ww7iWyT09AV45/6/QSWo8jkmOo+Cw57
         NVQROwWLxwGjXgj6o9pXTxpQ+sK7rQKSpKJyaiTHvRY57xYN4AfJYiUgGfc6v1E+0aje
         +zIyXBxkS2EW22gsTTrxcJ9BHeIjHJafQL4ONaF9YHHH4xpo7XSjkpqZCHr1tzmtMfg1
         VXOG0hDe5VqQy6YDL4AYAAO3q1o12jlsORUhlKcPIqUtoG9EaHw/u0hU4M5609CvXURc
         dCbzPycRsGo1OdNYZ5PjwIZbmLVHVaNbH3YyNXRBpg8deEqzpd0B+qXtlMPN+jMvt7og
         HghA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=Ihr8nvzSHs1rb1rDrQIcYAsqz5auUJom1rZs5oGNGAooB/BehFLMVx94jDRkEMC8ox
         b3/7ilhb028eomrAew+LGSbSFykiZffQMrHqOaPuZdP+b80AlMVdZWU4mDXuYnuIz5gE
         hVifqbnzW1Ymr0JeZcWYYMGYdLabhUN8vpVipR7BbOkjqa8k5BUdKP6utyaNR7tEzKos
         CPdBdc4XOl6DCPeYcmIX13FUkFQ6J5CBYxATrR6sq4YoM7Y9CkjC7sA73759rxBzgfxv
         rdBV0uIfmZ0SG7crinYkZlg+aVmsB38cxMEJo8co0+AOpH/1kPircv9Bpp6/55DR1pPX
         Q4SQ==
X-Forwarded-Encrypted: i=1; AL+hErH+WYCWjBlv0mFTp9nHQF+YKyHItHOEfQPoXGy/zbZiUUHo/jl93G52lpmov7LN9tfLFfQ+eNSmH7fa6AA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEh/cAlTGufeVuT6q/vrZzwz6u57lCaJGU3exrpzUB6WGQtcmY
	sDPPuyjhNFN5M9EDrx8Fl8AMIOr9IOh02gCfbGA1QLuh7NtkdlKjvtWbJgw03Ny6jV0=
X-Gm-Gg: AZFdTZfSJcKyL1S+EXp0txilTQ5q8PeblJIDZ0jue01kpjKjRMFDW0vYrzuPEcStTUS
	WY/DDXgqhC2ZCYg8i4AyT1wGW0u25EUrSIIbuV4Ve8F2JYn77vydK/jL/3l7bVdeYhKZ3O3nvtA
	q6oomczJaOgPlV+pXyTTNUe4hY9XgkpPYoKmP4sxS9RM7u1Gx2VaBx3XR+lCyXiHaBwRA4Tdk1X
	+CN047pNj49DHiUgaCfZ0V23WZy2BBjW9oGCm0jClVmorD7XJKhGk1x4R3Edjo2km7tyMrNryps
	clBhXvD0/6qeqokAfgIUDEzrwvpgdA/OXsomuvSlXgpzLXvUkM9RKpiQYm8clRb8TUTeqtSWemG
	pp2QRG/mZYeH5692CrJkMGGUiPihCjXPpohsXAP7peGsSZvb/IrWyPGzIoL7VxsV/UUjeSSPn8S
	BF5W9a/MxR28ki/sLPcCfgE87NA+1ci4vnsFAFVyfck5ogG8y6ifxjpYqsSzIOLrHNI6sNKuh8G
	co+ePVotI9ohSKTab5XrkSWWfCQurrAT9kx/TMLM3Cr1a+05r8OzLFzFD5pYz0eBYvzRmBxNxhw
	tr2pSjhRSwOw5A3FYkHdyfwWeKGAi0FxBZWYLeApIA5nBtM28tF+
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh
