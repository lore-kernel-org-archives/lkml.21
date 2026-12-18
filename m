Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628639;
	b=PHSS1zEsUj9c8dUFztpR8agX1jzCSZ2IIrP1tBu7x7ow5RIH24i1HJcwtMlim0LwBgi0
	 W+oqwZaUSXlJAdEPMFxiSTdEyksRieQydsgPaa8LmOik7adc+D5IlDaKf4LGDQpcRHKY5
	 Bk0Vd1oFYfG+LRPvvvA4FjNd+6yTjPwpxg0lX3FMLr4tU5MD8t32Gnm2gSZ2ynbfq+d1a
	 vDUR9bA9lkapZ+Wqz2m1/KvCmBPwX5vqK3geVbpVDt5wUf/3yrQ2pn0AJjHPlm7Vl26i0
	 1+9ffftXwlqlXMWWxIPEBSEoX/8/hs6NhOiVAzFJtQN0fgrVGgtw7z8l3/OyIco2Qxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628639;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3mwcnSymJj8tNmLvHEY2c0dF0au5qw4Jlv65/gz4Ejs=;
	b=hmC3/se1DNQWVQ8Gpa7MnVXvoeAEcAASj1Zl4r3UGFUt41lEH3jKCxCQR0emhvX9/VPs
	 k7GPUfA4EjuKT9MSfiAL/j5UD7IOBZ53f9h4j/oAAC2kUy5qk2ncPKgas2tTtWdanwv2N
	 Gf+LU/1NHoc7E6WlA4PNUL+GguVm1RI1HACaEIkefa2Q6Y0TJEujlGwLJ0N8ldXmSpHit
	 Hn8xl6u1K0oKfZTC3IGKg5NbdoUSFU5e6YGSYbxVKe7vfHRabqfWRjzOGx7RSzCTpkqSO
	 RpMeGUystEFEeFfD7U4Y4kqnvh+FW7ycYY3IfrPY/onniiCkpBfmvHVwIVchojIIkFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kdB/lut8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13823606A32E;
	Fri, 18 Dec 2026 21:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdB/lut8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 512651F000D9;
	Fri, 18 Dec 2026 21:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797628638;
	bh=3mwcnSymJj8tNmLvHEY2c0dF0au5qw4Jlv65/gz4Ejs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kdB/lut8AZGPA/6ZssbIbxaO2XtxUt+bwzndd75A7Vc0j3gEJb4IJ2K4JhbAX1xoC
	 ZaCkb5uToilhNE4VJTryRCg/G4v0ys0FGCw7WIpikYsbVVdUkitQVYnOK9Fai+eB7e
	 ol0LsK9iqK/a/spESJeIkwL3siuG75pJGS3JCyEoUiV00toT1gXzkFV8W23otzKcCE
	 VE6+YVV0HDNJZjhS69z/VBJHd7oeRMF07mNdMGDXkue9MAhUspeXS8ia7aTQN2MHAt
	 MMpj6iSi4vn3h573/4dlMJ6j95MqFFeMNnVDriyxvARu1zIA8vPfAgv/zfhm+ZsLRn
	 ICiSIsGdOD+sg==
Date: Fri, 18 Dec 2026 13:17:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
Message-ID: <20261218131717.198a0fe3@kernel.org>
In-Reply-To: <98d324fd-9c8e-438b-9ccb-e3c4598e4b6e@intel.com>
References: <179670319189.1332326.8872307673988752534@gmail.com>
	<fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
	<20261218114849.7e7887f8@kernel.org>
	<98d324fd-9c8e-438b-9ccb-e3c4598e4b6e@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 13:08:55 -0800 Tony Nguyen wrote:
> > To be clear - I don't think we will directly take patches tagged
> > with iwl-* Please take this one to your queue  
> 
> Would you be okay with us asking the submitters to resend acked patches 
> targeting net?

Yes, that should be fine.
