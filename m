Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229703;
	b=PeIR3aAGzoxEE//qaHIMmq+m+08ndHyOwWCK8RWyqVTYrrWxEhYNXHtZyxMtgJXcBVHn
	 b9v1R6fqsplQKTWfC+98noVGJ0fD7zVSQLT7htgvQj7oUd0l+s036SbBqnSNngOCGKKem
	 30ZJ4TcTQr2YyILlLMJQNwnCyPY/jZCgbNq10IiM8WS//uDM18Jdv4hlrV07Eovhz7WQ7
	 Uhz81piEBGwb7g1sFGhEsDhCT/nU9CpgI5A2RH6lHUHzWh2bUxj9qhn6SKAz0ie/C9Hhq
	 EZo1F9z1i02+goV6uGqpTF95rUzH9xne8xkYN13FKNnOhBmAqw+S/re0+N4blDjj68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229703;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2C08hsuU+439xG0oUN2kKqojtTM9yefCGe136S+WiAg=;
	b=ic8BrJIJKAh2xivBmCe2YQLiFGy+gmO7thMObtuUz3RHefELU2Sj4XYq1vOjaNRyiS2f
	 doQ4UQOE6fOJ9kDkMByF5GBvIaTKozJUVUMunVNN1GWjJeao2PBws8hsqrega3Yth87zb
	 H5L888G5qSalNE+Hocbonbq9iNfz4mxhzVay7Yg2kfBvG2IEidaWvSY/p+/+s0ddHQ0rv
	 nha1A3I5Pb3fBq7Vu1yY9Fp6s3s68NogO35sHF+YcQPOVaKMOf01Bbyv5b6b4LAQl2daj
	 Iktv3yfP2MuZEvYfNvQ1X4WMG67KxdgGU27gf+yJegthM/5Ur+u7gZpCtlD5mXF+YiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfT5EMYj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB94606A323;
	Wed,  2 Dec 2026 16:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfT5EMYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73E271F0089B;
	Wed,  2 Dec 2026 16:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229703;
	bh=2C08hsuU+439xG0oUN2kKqojtTM9yefCGe136S+WiAg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HfT5EMYjmHzK174enEEqiTmiflyXO/tuSWWo5qDg3hHRdbGeaQe6DKD+M/CFZ1G4K
	 He1AUyJKixXweRlm0uuUrNoSm/rs7CBmkPtCdHPUobUa+fEqtf+tEQtuqBYcRV4uvX
	 we82Cc/ZyMyN/1SaPiayWcdd8gtVyzXwCiXeT6/AZLVRmWvshs4YM/2jOH+DGfdlT6
	 60rwG6jxIPgTNTaoKYOFEpNy0JQUgPnXPhkIIUAiTEPfrAvxW3FYsq9qv6hdfkDNHW
	 uDe2VdLALdJHMHD5AnuN77zDKdJ7xDfkXvdHvhwxOO84KSdn0RzUlG0lf7F7Wtjxa3
	 QmG5nddExkaJg==
Date: Wed, 2 Dec 2026 16:41:38 +0000
From: Lee Jones <lee@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	mfd@lists.linux.dev, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v6 1/5] regulator: dt-bindings: maxim,max8907: Convert to
 DT schema
Message-ID: <20261202164138.GM43081@kernel.org>
References: <20261123150224.199601-1-clamor95@gmail.com>
 <20261123150224.199601-2-clamor95@gmail.com>
 <CAPVz0n1GzY5BJLUZrdCgJHrkZ+45Kix7VP05EJeiY5FVycwKBA@mail.gmail.com>
 <9a9cac1b-edaa-429e-a5b5-46adba2841ab@sirena.org.uk>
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
In-Reply-To: <9a9cac1b-edaa-429e-a5b5-46adba2841ab@sirena.org.uk>

On Thu, 26 Nov 2026, Mark Brown wrote:

> On Thu, Nov 26, 2026 at 05:52:22PM +0200, Svyatoslav Ryhel wrote:
> 
> > This patch is prerequisite for MAX8907 LED patch. Since Lee is quite
> > strict to what he picks maybe you can pick this, LED and ADC[1] device
> > tree patches?
> 
> Please send a coherent series that can actually be applied, it's too
> much work to pick random patches out of independent serieses.  In
> general you should try to avoid dependencies on in flight serieses, it
> makes everything much harder to manage.

This set looks entangled with Regulator one way or the other.

Would you like to take this patch and:

  regulator: dt-bindings: maxim,max8907: Document LED support

Or shall I take all of them and send out a PR?

-- 
Lee Jones
