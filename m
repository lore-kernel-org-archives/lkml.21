Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982193;
	b=yob2AIdE0080if+cT7ZhEZRP3CW1aQk4+xXbqbqCe1KzUtwKgurK1z8oa1DYC/bxks8U
	 8SecANATRb9Nc/y6XUqAgkswMGGJ52oQyQM+FHPhOkjQji6S7uVgq4nd4/ZeznOYHvnqi
	 9opHKRubRYJHMcXwC8n5JhKTDnzdD90RvAviQn/Yq5IBSN3q2xvA9s/2GAa4dvy/SyooG
	 DMaAICdnkSgDt9T7BAHvEb6jiz5VNduzuia+BtMfN65QqVEWnBRxrzy9sRQu+r7LnU3K+
	 IwCc1rKWy3lkgIQwESbTgJjK3Z9pZREqK6YZeObyDU5o87oaUZ2uOzfyqotf+xVkvhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982193;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8WGEZtMjVSGQyYuIxjK8Pnd9YN1IOJbdPexo4pqn2D8=;
	b=E7NzcO0zKEG79SiO8q2VOdLBUuQF3e3hmALMObyDaJL1zX0frFclMcpTB97phVvZWrLH
	 JZ3xrnl/zxFW9R1C128Ouav4jCUTJQnU5yeEM+/ytMEJbMbO6z8lOfYnOcZALu5hiQyEt
	 OvoZbKN9/WC2uecCeMXB6jITjE83VsvIfPwABLyQEgNvqm2cKw7Am5Akp8ICOK0pMBpqo
	 ZloiwTrLmhXVh8GjljeTpqb7yDZ6ufP2O5BVA9xUSZyLMEQBFoZBsCfU//fwJXO2pPvga
	 YqHDuet4kNFwsHDptKnAurzdiRvRZ/5MGjiSzIzxDYg0PMdYGztKYsMiG65V5iqfl2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WOWKHjka;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C78606A33F;
	Fri, 11 Dec 2026 09:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C78606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WOWKHjka
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796982192; x=1828518192;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=8WGEZtMjVSGQyYuIxjK8Pnd9YN1IOJbdPexo4pqn2D8=;
  b=WOWKHjkaptd6M0djFOsFJSoHCJ7/h60mDGPNTg2iJ9VtWFgnYU5Snifr
   mzB7gBAfhV6lTw/mvGJrZ1BUjvcymgyJaLCbVAbQBB5vqMyt4L+ecqMev
   mZgDiSbdZGXqXjDuRlTjyAeZsRlUI3Uy+fYbREVqt/5RKj8A1hlblt6VH
   Vu1Xnhx20W6d1CUZiGJZcLaSUGUaq6LI1c9aVVpF045o42v809b+V3L6x
   xHZ+J0Cogl3cZFrY7kIyD5nrTpy7PCbMqFh6sfZVrXOckPYRmqhq31TGh
   8SO0+vvC2Reri/PDCW+/v114NHxN6ZPQFRufgo/Qn/UJf6OMED0kFGI2z
   w==;
X-CSE-ConnectionGUID: H/bttzp+ToiAELikuFoRaA==
X-CSE-MsgGUID: iAB2m5o6QsKYFJhgHMWt/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5902334"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5902334"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:43:11 -0800
X-CSE-ConnectionGUID: boB8XSEhS3awSJE921u3sg==
X-CSE-MsgGUID: YmL6KvS2QSiIgLBI3bWyyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17468449"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:43:11 -0800
Received: from [10.94.251.118] (unknown [10.94.251.118])
	by linux.intel.com (Postfix) with ESMTP id 4EDFB20B8CD1;
	Fri, 11 Dec 2026 01:43:07 -0800 (PST)
Message-ID: <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
Date: Fri, 11 Dec 2026 10:43:05 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/10] dt-bindings: i3c: Document generic bus timing
 properties
To: Billy Tsai <billy_tsai@aspeedtech.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>
Cc: tbevis@amazon.com, linux-i3c@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/2026 4:07 AM, Billy Tsai wrote:
> The push-pull and open-drain SCL periods, push-pull SDA output hold
> time, and the tCAS/tCBP periods around START and STOP conditions are
> normally derived from i3c-scl-hz, but board-level trace length,
> pull-up strength and capacitive loading can require different values
> than what that derivation produces for a given board.
>
> Document properties to override each of these independently, naming
> them after the MIPI I3C Basic Specification v1.1.1 timing parameters
> they adjust:
>
>   - i3c-pp-scl-high-period-ns, i3c-pp-scl-low-period-ns
>     tHIGH, tLOW: Table 87 (I3C Push-Pull Timing Parameters)
>
>   - i3c-od-scl-high-period-ns, i3c-od-scl-low-period-ns
>     tHIGH, tLOW_OD: Table 86 (I3C Open Drain Timing Parameters)
>
>   - i3c-pp-sda-hold-ns
>     tHD_PP: Table 87 (I3C Push-Pull Timing Parameters)
>
>   - i3c-cas-period-ns, i3c-cbp-period-ns
>     tCAS, tCBP: Table 86, Figures 144/145 (I3C Open Drain Timing
>     Parameters). These carry the protocol minima as constraints.
>
>   - i3c-sr-p-scl-low-period-ns
>     The SCL low period held while a Controller stalls the clock in
>     the T-Bit phase before a STOP or repeated START, per Section
>     5.1.2.5 "Controller Clock Stalling" (Figures 19 and 20). The
>     specification describes this requirement qualitatively and does
>     not assign it a dedicated timing symbol, unlike the other
>     properties above.
>
> Any property left out keeps the derived default.
>
> Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
> ---
>   Documentation/devicetree/bindings/i3c/i3c.yaml | 89 ++++++++++++++++++++++++++
>   1 file changed, 89 insertions(+)
Hi, would you mind submitting this binding separately? It seems to have 
no objections from the community, so we may expect it appearing in the 
tree and I want to re-use it to configure the properties in the another 
I3C master driver (i.e. DW).
> diff --git a/Documentation/devicetree/bindings/i3c/i3c.yaml b/Documentation/devicetree/bindings/i3c/i3c.yaml
> index 5603f2e7807d..7bbc6a66cf88 100644
> --- a/Documentation/devicetree/bindings/i3c/i3c.yaml
> +++ b/Documentation/devicetree/bindings/i3c/i3c.yaml
> @@ -57,6 +57,85 @@ properties:
>   
>         May not be supported by all controllers.
>   
> +  i3c-pp-scl-high-period-ns:
> +    minimum: 24
> +    description: |
> +      Push-pull SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 87). When undefined, the
> +      value is derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-pp-scl-low-period-ns:
> +    minimum: 24
> +    description: |
> +      Push-pull SCL low period override, in nanoseconds (tLOW, MIPI I3C
> +      Basic Specification v1.1.1 Table 87). When undefined, the value is
> +      derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-high-period-ns:
> +    description: |
> +      Open-drain SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-low-period-ns:
> +    minimum: 200
> +    description: |
> +      Open-drain SCL low period override, in nanoseconds (tLOW_OD, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-pp-sda-hold-ns:
> +    description: |
> +      Push-pull SDA output hold time override relative to the SCL edge,
> +      in nanoseconds (tHD_PP, MIPI I3C Basic Specification v1.1.1 Table
> +      87). When undefined, the controller uses its own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-cas-period-ns:
> +    minimum: 39
> +    description: |
> +      Clock-after-start (tCAS) period override driven after a START
> +      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
> +      Table 86, Figure 144). When absent it is derived from the SCL low
> +      period of the applicable bus context, clamped to the protocol
> +      minimum.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-cbp-period-ns:
> +    minimum: 20
> +    description: |
> +      Clock-before-stop (tCBP) period override driven before a STOP
> +      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
> +      Table 86, Figure 145). When absent it is derived from the SCL low
> +      period of the applicable bus context, clamped to the protocol
> +      minimum.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-sr-p-scl-low-period-ns:
> +    description: |
> +      SCL low period override used while extending (stalling) the clock
> +      in the T-Bit phase before a STOP or repeated START condition, in
> +      nanoseconds (MIPI I3C Basic Specification v1.1.1 Section 5.1.2.5
> +      "Controller Clock Stalling", Figures 19 and 20; no dedicated
> +      timing symbol is defined there). Kept separate from the push-pull
> +      SCL low period to satisfy that requirement. When undefined, the
> +      controller uses its own default.
> +
> +      May not be supported by all controllers.
> +
>     mctp-controller:
>       type: boolean
>       description: |
> @@ -67,6 +146,16 @@ required:
>     - "#address-cells"
>     - "#size-cells"
>   
> +dependencies:
> +  i3c-pp-scl-high-period-ns:
> +    - i3c-pp-scl-low-period-ns
> +  i3c-pp-scl-low-period-ns:
> +    - i3c-pp-scl-high-period-ns
> +  i3c-od-scl-high-period-ns:
> +    - i3c-od-scl-low-period-ns
> +  i3c-od-scl-low-period-ns:
> +    - i3c-od-scl-high-period-ns
> +
>   patternProperties:
>     "@[0-9a-f]+$":
>       type: object
>

