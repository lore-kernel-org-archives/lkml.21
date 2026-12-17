Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518772;
	b=BIQeeqGoffHYWj6bh/T1z7sJxVaLPBjZsLRcNem9B7LHiXGwUvakYONbjWrfjoHT7V1N
	 +082v5wGTymm9SWCQ1Av2s+zGBFY1b42eiN10t58P9N2O7yfVGx1UDxjjvrvba6nHkkvy
	 MjZRcsCYFp5i4RStkIBop9Pr5ifM13rb3SVGJujRuoJLbnK1aBk80PCFuPQaDUpC5jTm2
	 n1zU/N/n2DzWBBgceG3XFUy0Jn7kCTGHELd868ccKxX4fj0QlPEu5M4qY0Py9TDttVaZf
	 nfoAIlwI3GTV5NwRQcgb13jJba/Yc6u2bFsck9AD6LSDOV1/32sY72KiWCxFHnEdFEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518772;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=btcqHKBsVr7pWEGqd+rpxFbnZUiPR7ofUlP7r4s6KhQ=;
	b=4uTLTwoQKUw/EujkFBP5fm9/t6Ha5yCgiJTKg0I+BCt+pY2dDKMrDH6pJXu6lP4oH2Ue
	 gRNlBYGyye/nlwX1neVVLXSXf6yPDAM/xDg+Vf4YXsrsF09Tou2LWbKCeW1cGvvyFwuUE
	 7cqD6tAqKYMV/REeZmuiGDQ4R4+VwzzwTIvRp6fbs19ddfgiLTWnLXk5X8jHJU1w/UDpI
	 yrQ02yHt5OKGBGby+XAFjSwCVzQhdJP8Im7b2lDWjr7B4WzC6cC//EpbO0SyiDAGi+nlp
	 ktIAYtOGKyujR2oT9L7VQuLNM27vil84A/lxXZldPt2ju+1jmhhvrpwyDf3L8GbS3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=chPqr5lA;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA405606A680
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA405606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=chPqr5lA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zQHKmm2Ml4uSVn02af8ixGcIA8xa9i2PkfkUEUBw92A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518770; v=1; x=1798123570;
 b=chPqr5lATe/fT2qLljMdvv8zFZsA6dEfggSlkIwj0acLG7Z16UfRNW4aPCE+L1EyHDpxBDdh
 lBdJ33l9j343Qo4qZVaXmW8qco1PVnImHeFGeaLfp7geQI+AiwayjwKj5+rP2Jcam9Y4wM0wmjn
 2Qvefid/PNgyhAzPWZs6VVIo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 891c78a09e5bfbd7;
	Thu, 17 Dec 2026 14:46:09 +0000
X-Mizu-Trace-ID: 891c78a09e5bfbd7
X-Migadu-Flow: FLOW_OUT
Message-ID: <c6e77643-5494-4498-8078-b358661bb93d@linux.dev>
Date: Thu, 17 Dec 2026 15:45:12 +0100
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
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Subject: Re: [PATCH v5 00/11] soundwire: amd: introduce hw_ops dispatch and
 split driver into revision-specific files
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
Content-Language: en-US
In-Reply-To: <20261217111137.3576904-1-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 12:10, Vijendar Mukunda wrote:
> This series refactors the AMD SoundWire manager driver to replace
> direct calls to ACP6.3-specific hardware functions with a
> function-pointer dispatch table (struct amd_sdw_hw_ops). The goal is
> to make adding support for new ACP revisions a matter of registering a
> revision-specific ops table rather than scattering switch/case
> statements across the driver.
> 
> The series also consolidates probe-time revision-specific assignments
> into explicit switch blocks, replaces fixed-size arrays in
> sdw_amd_ctx with dynamically-allocated ones sized from the ACP
> revision, and cleans up a few stale symbols and redundant
> initialisations.
> 
> Background:
> 
> The AMD SoundWire IP block was introduced on ACP6.3 and is shared
> by ACP7.0, ACP7.1 and ACP7.2 with minor register-level differences.
> The driver previously used a flat, hardcoded naming scheme
> (amd_sdw_*) with no mechanism to swap hardware implementations per
> revision. The amd_acp63_* prefix and the hw_ops dispatch table
> introduced here make the per-revision nature explicit and provide a
> clean extension point for future platforms.

I initially did a high-level read-through, no obvious issues or objections.

But then looking at the follow-up series which adds support for newer
hardware, it looks like the hw_ops aren't quite right - the common parts
still have switches to select a different behavior depending on the
hardware version. I would have expected the hw_ops to select the
behavior automagically without explicit branches in common code?
