Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611781;
	b=BTh0i3SdTQu4Kx6I+qV1ikI8sUapQlYm5FbNSbi58lK2EGPuejAPP3gRyILLvPguJURx
	 y3fxCwbDY1aRruVT+YvUB0oOebniVy+/53eVgH5PsZobGxwGTfPHyVVKV0pehs2pTY1Ph
	 5H3hut7UUaW0Ux5xXNuajHM4Xz6C/8Fa8Gn659cu0PVhBU0zuTvE/JZW/Cv+wYIK7OQ0p
	 qe9PdxvC8FirCmtX0vwCuGP4nRhkvocjL8BdfBcV6WGmmIdBDMDEejJ6bnqaDBrOlZ6ah
	 WS1+0wU9397NscXpercx+N1jf4lXdSQ7uIRV7fpo5+uSThdYsQ6iB2BMt2vGwbezEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611781;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=toqxU4vAP8m5qt1MsND+YKD9elRiFli+KcnotiRi/5k=;
	b=wB0tbDAHD2b0z2hihq5QwZ3WslgUNyi+/MZFZmcOF2brhPpKmv6FfiIa6eGdcSeaUoeq
	 PkpeLCWf1RcuzmhlKHxTK12ZvSZXOtYS6IUNJ2UvjNDasvlcHRWywU9WLhd426UEf3aVg
	 asHKSEwBxC/0rNzhuPMuaPUrKR5ohlCTgDHwwjR4cnl8RsG9aN+EYARuJZKbCB0TRMEgj
	 k4Z6gJPMaM65Boa3XZUL3V1zlFTcLCRMIZNHyZ/9yHV0cuzo5QpnmUKOaO8vetwoNd3tM
	 5RbyxF/tVPGucYVE/bQxmurXm2kkSo8W05w5byCBfz4dPST4ihsWV2Q0/9FrQPtbxrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahCfc7fL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484E0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahCfc7fL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672E71F000D9;
	Wed, 30 Dec 2026 06:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798611781;
	bh=toqxU4vAP8m5qt1MsND+YKD9elRiFli+KcnotiRi/5k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ahCfc7fLqNjKe7foGYWD/jG8KU6B4kg9TCoq+xi4q2NsKpHfuKYKH7DvEuGCe2Ser
	 nmYbicndBiKwdK9Ni41HzcgDDUboeFkJLpXEKc98oMrpsb/cxpYDdJPjo8npqArsMl
	 vbUGnecbWJ1xxIFRCW36BG+9Xqq1FGUIOX0g5swx73xXpKkZUUvMQJIUKOozj3necO
	 8UcrswdqMW6saUaSUCcolC98SrMqGqfRxGPjDYBN0bQ22U/DGX41PzlNRf/1aIUtzR
	 pyjDwn2VXBJi1DRXE2GTW87+Iy9fKcNliz1ky4NW0bCo17ZGsygRuf57ShdWF7Hh3M
	 DoJdE6oFs+v9g==
Date: Wed, 30 Dec 2026 11:52:57 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Frank Li <Frank.Li@nxp.com>, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [GIT PULL]: dmaengine subsystem updates for v7.5
Message-ID: <azSjQe_Fy4tmAgST@parshuram>
References: <azOCM0QFScSQPCC6@parshuram>
 <CAHk-=wgiK05gPZBURxCoJ9caGETZHB7fb12Le35vSgN35vDz_A@mail.gmail.com>
 <CAHk-=whGPVoGi94-iiGWDiv_YCUPgETRibuzxj1W4f8PWxv-tA@mail.gmail.com>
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
In-Reply-To: <CAHk-=whGPVoGi94-iiGWDiv_YCUPgETRibuzxj1W4f8PWxv-tA@mail.gmail.com>

On 29-12-26, 17:25, Linus Torvalds wrote:
> On Tue, 29 Dec 2026 at 17:12, Linus Torvalds
> <torvalds@linux-foundation.org> wrote:
> >
> > Don't do things like this.
> 
> Side note: since I noticed this after the merge, I ended up re-doing
> the merge with that change dropped.
> 
> And then while I was doing that, I redid all the other merges I had in
> my pipeline just to fix a couple of typos in an earlier one.
> 
> So now it looks like I did 7 merges in under ten seconds.
> 
> I'm not really quite that fast in reality ;)

And I thought you might have used AI to do it quickly for you :-)

-- 
~Vinod
