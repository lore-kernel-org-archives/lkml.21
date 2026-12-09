Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806351;
	b=XpVNk5UHXS5SvvZuqeCCwWrODUU6Tf03Q8mAl7NsPPytVv4X2l0JrAc2erS/A86KL3eh
	 Qx3zCN1lLCV89OvWVQygyvItKwyBfjOiAMCC3edw4ANIuIPSdCRmdw2xqmoBy0qvuvFPU
	 y2cXQ+PK8QPTXlMBZ8+/mZRX4EGejyjtf93d5uwSYIcrDdrK4tnBz6wBj8yfU8U9IRlVy
	 E6Oj5i9+EcvEy5OhXk8wU3r1Ai7gRMqkOIzL57Lkw0/L+fwdkwO68ysoCz+nQCXkRV1+x
	 5Y7+Ev0mLE24P8H1Q4J7+VExyJ/i4IsL2IagmfIdatDgoReutDj5h3WUOjElpL/9PUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806351;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UPqBCiFzaBPIPpqj9zSxnTav2YWuGMzbdxSqoB5LXo4=;
	b=K3GNQgLOUVqcMA/ref+/Zezlch0nKpOuHnuWfpaknI/YfXU/gzgADSrls2lhNyfr2vUj
	 hib3RbFRTLDcUEY0qzyoLcK/zqDYwPP4Rd2yy2Pb665fC77idwEvbVR7lWbalXzsfgTqW
	 3s/WTdj4zbtsppOIIWN7ClV81rMJJzjMTmRtym5Z4taGvIw9yRWp9Py23mGuJzCa7qt9T
	 3SLeblxy1b8ElDs+wm2E95k6i0M8v6bjhZsW+RCS2RMwMzSHU54P5i/wyAVSkgulOdA8W
	 IkZ9emxWQucF8vN24C3RmN11b6E2kNTi8V+5jbj76eFSVg9gM5PVa/M0FGv+svjJrDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFeFIu05;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12E0606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFeFIu05
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5068E1F00936;
	Wed,  9 Dec 2026 08:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806351;
	bh=UPqBCiFzaBPIPpqj9zSxnTav2YWuGMzbdxSqoB5LXo4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IFeFIu05EYeruDr7g2Y1B8c4in+czF28t/2vp21cVvR2RXrPD8u2zGACpJ0zKP1AW
	 q8YpDndK+1mqBsIAjFL6IQpyG7hRWzQeYKQDKlG01hfvLNIqOtwSt52ppvhzAeaTAz
	 tobr9lwzIFwwRTwDxDIi/2BMmaVSQlCSS+aIBF4ZqWEXKT7eBgIhck6mZ555ek3Y6a
	 BBaKlQSFrDhN9Eg1Ps8y+3YSiYrRX/gk2t4Psj3g6+2Xyd6fqaYcHsCJXj75qDFCC0
	 DXVHlSikmY24zOZOVWK5CflVCh0yVsmBHr5oAue15CA0lvOS5vHWmjmgubz4VrLRpT
	 WOXXQRsffHsGA==
Date: Wed, 9 Dec 2026 10:52:23 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/9] x86/mm/pat: flush the TLB when only an alias mapping
 changed
Message-ID: <axkWx6adsZ1NVl5V@kernel.org>
References: <20261112-fixes-x86-v1-0-791adb8d6670@kernel.org>
 <20261112-fixes-x86-v1-1-791adb8d6670@kernel.org>
 <70ccb468-8266-477c-8bd9-deb0b50e4a87@intel.com>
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
In-Reply-To: <70ccb468-8266-477c-8bd9-deb0b50e4a87@intel.com>

Hey Dave,

On Mon, Dec 07, 2026 at 11:49:45AM -0800, Dave Hansen wrote:
> On 11/12/26 08:31, Mike Rapoport (Microsoft) wrote:
> > CPA flushes the TLB only when CPA_FLUSHTLB is set. cpa_process_alias()
> > sets the flag only in alias_cpa and never in the original request.
> 
> Mike, this really jumps immediately into the hairy details. It doesn't
> help a reviewer get there very effectively.
> 
> Honestly, I just don't have the bandwidth to review and merge a 9-patch
> series like this that fixes only purely theoretical problems and adds
> complexity along the way:
> 
> 	4 files changed, 108 insertions(+), 126 deletions(-)

It's still negative, but I see your point :)

I'll pick what I think is actually relevant.
 
> If you improve the changelogs, send the ones with net-removal diffstats
> one at a time, and focus on things you think might actually have a
> chance in practice, these might have a chance of getting merged.

-- 
Sincerely yours,
Mike.
