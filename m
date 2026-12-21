Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826990;
	b=KyRe7glGZ2rya8ZlVSWXSkvBI/tDECIKFpQwweDvy3LspcE6Wiz3nPQPITmWNtrtEVpk
	 LuM5RjTohpEoNxV/6zOa/7reXnbvsojkP4qu3QfIAMCiFommMzkMUmdS/vQCGLcZhbrSF
	 MSPGaH3aLq5/calestfRA8WlOqsgWLiYm9Rnw99TJS8OMJs200S6EJRn6aInHFAxaIjMC
	 WcJyLGYEsK1SB4IquTZ7t++VuSSS/mngBCeqKkF/6TouinRyzi1o9zLzjeUpeJZ018e9v
	 +RxPapH8IvzX8UtorZJNn9qhfqFqui3nTH7Tw04xzOBzF3yu6SnEFhx9s2EI5JYZ56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
	b=qEhtUktyGLcED+bVC2+fCQyzr9LldOMk0VukJuZfroROEKr0hAZge/LL5544NxycjO+7
	 Z1N6Bq2dLOAE3LkRUXepqlNo4vjIJdugS4/UKXRJUwj7c9IGfLfH/PmF+58KexbO4t6Xe
	 uQw5jNHD/a97I96Mq3Jvd0zrcJBENxxlQvR+AGaYfEvBD5w8x+ajkKIFPYyAVWFCfh6Ul
	 JDVkdK0dHcMghjCBUvhS8Lt1h0IX0hdkcdOIZb15WCDWoZskRd31CxTjOo0fWSc3adrCr
	 LYLF+6AoqXzpH4JJXhIGWIkpxhRoOFt5gjdU9ExLcOHsq0rt+qbvw7Nx6ZN3kL0BHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="swQE/qrw";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E6A606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E6A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swQE/qrw
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so9763550eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=swQE/qrw0EOXUStq30ePXzwrGVl+ylcF6qkUXXuMtEZUf69mjGlxpE5/DwGyAcTFMG
         qrXu1HjOtrmuSOSwoSQvPnDU34RjcD3jq8HBunJ2lG3+nlPiEteRfCeeQUj8nrynsWqv
         4eOwyHDK3+2KgKtlWcStwb8JfWFudym41obuaW9lEBV0FilmoNxoVz3UG3c/KRGG6et+
         pxhu1HHuJFnLW5t6eTo+q/CWZxurAM1oJ62lohmH6ajniC2cnq8/narFNnW3VRwhKIhm
         CNjcxp+xZIn4Y/O3C2nZNK991NaPIA4q/wnm2ixkbcae6THZWkXkRUO3fR7uW+4wkATA
         eTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=hCTkNzOyfj3Es8hM7zbn09mR6N3MkK+t5HYbWTTjfE8ctpdcNrObiVdrJkhsrZLwNr
         4K/HugJVP7Lqj8IlpBOy4F7XGB0Qj687SPn5UVHbQIR2Aa0pa28a60AQRKuv8DQTklmE
         YRRr4R98mCB9GEltRLppy5gySDk1MBBjYI7f3pCoB+OiDD75SQCANtXzwJFNdxZC+coN
         cTseDz9Owln1fEBXQGan7Fu5MCSvuSY3krwfdmh5NlnX3tSaxc+ONdF3canPt7Ohjt2X
         d9jUKYePLC2NH7kTIEBzUM5amsqp8y1cC4T9MPX7zaTstH5Lpljv+BEazy67Qly2BiH9
         +iAg==
X-Forwarded-Encrypted: i=1; AL+hErEl8j3vDAY+49Ju94ntYG3LyWn6+Qbh0tmE04aaSRxi/HutF4FtT3IilAcjaiVVp+ssD3ml5igllc4kQ8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3JI4bQnTeiaFR+ImOTHZgFCUsyASCwPMcx4+FT8SuJX9t6zGw
	d/10f3PImjkLvXbi2yXj1ZYECtTfdH9kIVqPsH57SlQ2WA1+pHm6gXSNalbSRq3Z29o=
X-Gm-Gg: AZFdTZeBKObfBEpqFFRsz/NUb7kgCs0A71chlKv2rG1S4Y0tHmalQN7Pnw6mo+yBc4M
	aTm2OZExmHoFU+nJJMZYZRfpcBHqEVzPKlErrkiHaxfBMhaVwYTzC+qlWwkvCmjnFbnlW0dLKym
	S6F8tUcWlWuKwzV2HQzTlECJedOa0EbsgucoDPRP0Qcxz5k9lnatzBpDNbFqx1gpy05uhxg74T4
	nj6JsM1q5vWK5RgJecFvnPCjWakXT7Kwuy+zIIGeoD1FMvJzN7afIjBRpDYIrKXi5YSmhqOXPXU
	sD/ULHYRtlXjNTlXo3ORIee2161AOiYLZqaIMTCdpvqOAAVO2A8Inejr+ox/sy/9/ggwg0KjWjM
	PwYVnOOHnYnHgYjASvUYX5lwzzJXPrOV9xa0JG5505RtqFGDUvaywMNwku87oiaFtK+nKPkEQnF
	DtYgGzS8GFfK2MlfqR1REqQCD5loZ/vuRWPuafLYQuQAOgCwDkyPS6kbt59waJzGeDnxJ17SJ3e
	ou/3a5eQaC1jcyc4OxaUUW3u3oWzen0rEnCI04BcwoEacImn2x3+M3BIDoqL7q3hVvOcQBO2Xh+
	f00oUL/TIsL1fgu2SiZfsv46e9Knag9wMhMoMjd8foxG6xuI0L4=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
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
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
