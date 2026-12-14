Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270934;
	b=JpkXJ1KzACmMOyt7dyIrV26ATYpOqFVCPk5yjSMBloeJwF/rG2wekhtj3uOA6JNiooFI
	 JYn5JoDaC3kOTaTavmM0Iv/NibBT7XB8eXqwb/+EPrSECyge2qphBsz3UPhwKtwaR+4Pg
	 +nNFvVaQZOzF8wuj6K10MQ2pFIfkbw4RkJ7DLgELyjocrkCAYnmolO5PL5qVTodHAwiHj
	 eIRzxnsMBpqclba6FVgaucXeaX3zyO8pkLRQHZ+tLLzHbc+HviQKEMioYtJwjyR7M7+td
	 22hxcpyw0Gk8yX+NsnEJzCCQijCDwi0SSMFRIMOpq1vVZUSn5W1YiFCezVG+7muX1Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270934;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oze8eWGU0DNCAJvJUrlbjJwqwUsJgDjrjFynIOnDFkA=;
	b=3IgK7H301cfxQxe2KmS6i12w6J0Z+Yk4MDL+/0NeenwYAHqcuKefwPtVr40rQhnIAz7W
	 S7yTYVbNgw2aAl5vG9txud68mUOO/ov7FCnF6BLyoJSUYE7fwsHJSQvbAqWY6P+zgyV4c
	 vbQLHm+ovQsgPDHRRRgJTR6tInFC3DPEZxOHPJCfJVA183tEcnI8JSBu3ETC/cTkC1D8y
	 RP5jewAKLT0ec6hOd2RMe7qRznxvJt8jR1jlXPCq2kDgsPBmf6S+wBCRRhYKJEb37ofz/
	 Wy2reMG8ai/88n+XuzWUwoAVX+E4tWMoickf2fAVJIb8pVGH31BI+/VFiP9mlYFtDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hbwaasqe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE487606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hbwaasqe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D95F1F00936;
	Mon, 14 Dec 2026 17:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270934;
	bh=oze8eWGU0DNCAJvJUrlbjJwqwUsJgDjrjFynIOnDFkA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HbwaasqeTJI/KNgGQecbuBsz8CPP/aA+rdl0shVm1lwOtqCcyyyfJtT0UB051lkgt
	 3CbKTw3VynGTuy/n3V8X5IyXmKFNtnYYMRpxNZxXaSRO9PtnWpHm36+WM8ZuZBGXiU
	 NkQVFYf6ydJ9ruiDjATUpdRdh2xeiNc3YqWsHmSaYkcbiSKFTvBhxkfYGUsJ+Creu+
	 VuJfP8yQ3gf6SKib02i2ovOVfDhT7+hgFMTDDUGXeg3DoF2P034gayWLHHNGyWBjmG
	 Xn9f2HGTzbv7Lhh0UlvpmRh4GCtLupohJO4+cKI6KRO/341CXI76LcyEvVgUnLAF1g
	 TSBzAb8YhJkoQ==
Date: Mon, 14 Dec 2026 17:55:28 +0000
From: Will Deacon <will@kernel.org>
To: =?iso-8859-1?Q?Pierre-Cl=E9ment?= Tosi <ptosi@google.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Peter Collingbourne <peter@pcc.me.uk>
Subject: Re: [PATCH 1/8] arm64: Clear PSTATE.TCO when enabling user MTE
Message-ID: <ayAtkODWAwkXwpq-@willie-the-truck>
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
 <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>
 <ax79WYTauqjMj790@willie-the-truck>
 <ax-tl7QWIEF_1otq@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ax-tl7QWIEF_1otq@google.com>

On Mon, Dec 14, 2026 at 09:51:13AM +0100, Pierre-Clément Tosi wrote:
> On Sun, Dec 13, 2026 at 08:17:29PM +0000, Will Deacon wrote:
> > > Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
> > 
> > Can you link to that review please? I can't find it in my inbox.
> 
> Sure, note that I have reworked the commit message as suggested:
> 
>   https://lore.kernel.org/linux-arm-kernel/avNjcKtuQkZW0_Sr@arm.com

Thanks!

Will
