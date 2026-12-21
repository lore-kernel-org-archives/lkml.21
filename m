Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838605;
	b=l+3a+2ygrbliSDyLuVVXwmL25fBOf+f0L2Amod2HkiA5BTeKgcHttCZjT+UDG2nvSkKP
	 AZNlRWFu9b+N62P3sSn2KAI0ZSG4j8EtjvaclK0ni3i0ZgeVeXe4ZnktEAk10cRcpSf8S
	 GW3D1JejkwYAuHj5H5+R5ccL3wVTASgZR798RAWYr9ZvxsemNDaTUjLox92dWH3GSiXor
	 9EMeq8pz8bjsD0K48Agr7jPXbFLSq1anIscokNu12GuJ3gsuntLyj8a811VqbQHcc6sK/
	 zfnfZgbKFHydY0Oye6wfJr0xzbgzCzqUYbjE69shrq8JrL+IsTKzhii8d6LaQr0qrmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838605;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w68qBdm0zQJHjlAAbY/pJi0pp1MobtRj1q+CwQwV2f8=;
	b=1LOR2KGaUCa0amc2zeTumfN4vLXCnksOPcLq6Yoxbej8R+Ez5siCOKaewCWqI8hSdqed
	 mO7knIrNvMqIZzwpyRGVCIibBUS2KOjRuiDLIUq52d/4DzB82ypeE6IVbAqr2SXU9m+OT
	 5lsqLRtCX1yBNrmcN5K6weUP/MdP2CPDviGZEgcIyKBTJjUJjhiw2UqtHHAdVrb2309+y
	 CQ4Fhk0/r5+lkIW8uVdmRq9XbclKtZeupDBbGyi6u3cIGUOQWjBy508CniWI8FBYBV/ct
	 DDt9q/cw0nvyPq3eawvbBzEN/QaBt1fZViMs6tC8k0bVBzhaNXQWqLnOAhn7rYW/1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/aBv8or";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D5C606A33B;
	Mon, 21 Dec 2026 07:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/aBv8or
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781421F000E4;
	Mon, 21 Dec 2026 07:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838605;
	bh=w68qBdm0zQJHjlAAbY/pJi0pp1MobtRj1q+CwQwV2f8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z/aBv8orY6Rj3XCFe2/w5+gimtDveNgA4II0ClfHmBAIvGu/pP3MPhtG3sXZHYzqu
	 j8GsjPP0IQ4dUWz5686dKHERxOv+UZx4C2k2B4NZVQAbjj9rpx0mPk5bFcW2zRC0+0
	 dBHqNN7B6RKbsnPo6MxAiEiya2iszBWyxYoAQNZ8rRMpxRLMkWbmaiKTQL3yvvdglX
	 hLAHPToNke9V7QpqKVd3/hZ4+vSlEBwrpsPtZ80GgloNcWgQmyAQ6Hgxwcgr1PxSce
	 vDD3JS2QumCcud6kSBerPPzwhJS4chYw8LIO/pgthlo5FIxy5elDAyClyFlpH0nfyX
	 70j0st1tIyFJg==
Date: Mon, 21 Dec 2026 08:36:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Eric Chan <ericchancf@google.com>
Cc: linux-arm-kernel@lists.infradead.org, Rob Herring <robh@kernel.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	coresight@lists.linaro.org, Mike Leach <mike.leach@arm.com>, devicetree@vger.kernel.org, 
	Leo Yan <leo.yan@arm.com>, linux-kernel@vger.kernel.org, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Conor Dooley <conor+dt@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, James Clark <james.clark@linaro.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: arm: coresight-tmc: Document ETS
 configuration
Message-ID: <20261221-complex-serpent-of-cubism-fccd88@quoll>
References: <20261215132233.3017967-1-ericchancf@google.com>
 <20261215132233.3017967-2-ericchancf@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215132233.3017967-2-ericchancf@google.com>


On Tue, 15 Dec 2026 13:22:31 +0000, Eric Chan wrote:
> Document the Embedded Trace Streamer (ETS) configuration alongside ETB,
> ETF, and ETR in the Arm CoreSight TMC binding description. Like the
> other TMC configurations, ETS uses the existing arm,coresight-tmc
> compatible and is discovered from DEVID at probe time.
> 
> Signed-off-by: Eric Chan <ericchancf@google.com>
> ---
>  Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




