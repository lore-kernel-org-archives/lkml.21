Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831926;
	b=w9WhE+kztdnNv9SZCY2xhGCV5Y3mWDiAkqgR2ENbvtQMYQ91zPi9px8Kx5GSlERl1mMk
	 h6KPx4T3lIicOIjyztdTL4wfh2CzNzmMVqca2TOSbLOMPr1jlek90Inqn9FDW5bLvFlRW
	 wVjMONA5UNlwW/qT1xSj5TTEF5HPym7INkxDDsUn6G2AoOErL4RSjCxxrphky0VLD7wUy
	 OPKiwl7TSaWaxfGza1sJNb4yZIhiSQnZS+zQ4qV9lB3k3B55tb+ff8JOPwTfaLDnKEsPG
	 WbZ3izZwnpqxSMnCbjGz4dQ6SNc+WEd64f9r0tDuoWYNSZwwbRLV+XkMNySPpQP8nAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831926;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PRIOzAgWYpkszKub/MkXx0NNSKdS08C4TzBd1lFlou0=;
	b=aw53IE4dZnjWfasGu3CyZStRFR2CKcs9k2ESv8Gj59bjpwMCezw6h147tXQrl8Faw/qM
	 dMSozAvvcel3/gy6/+wNrQb/DBv85ZB+pMN1XYgzASeDObkGHZRN6YK4LX1Dfj1VfAXzU
	 FS3aSaCYSCMpmqSvkazyLYUhDbsG+f5wTJYHcYn0TLK3zE/yveWd/OCfaNzGIxViSvQW+
	 Xacept3ZRH2nRa2bQFJwvvt3FpkryjHYdSCJZhyIAaaTu6OJInnQrrp9vXLdgkE4KGOdk
	 14pIPhOzeS2Ea++nKm5UQpwBLrCYfrPL7Sn04Q+RyjUsukZ/VQFqAUqjk9CNHHMpkMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ1odEk3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE77606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ1odEk3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785801F00936;
	Wed,  9 Dec 2026 15:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831926;
	bh=PRIOzAgWYpkszKub/MkXx0NNSKdS08C4TzBd1lFlou0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CQ1odEk3MdHfBApFt/I9xncCZMWTIdrqi4TU2NjrACj9HwZY3Rtnb5WiLRfJTxXXO
	 OhRHDsb9wFJDrpk94v1rAL4YuMiJumgw0ogtg1oQBXR1hPIQdbaCUhGdcKanQ8uBZB
	 hBT4iDLM0mIpi12PakpXHC+dMiO4MO0R1EXAo9kgEI8aXqxFaMV5TKRbDBhZi4Be6A
	 Z4SdRo8PpPpTjRrxTz39J1tT2SI56nywgHSxj7cnu//5hoU5/QxoWKp2hziMfq/IpW
	 Ja2h9Nq2jAVaT0YGW/gifGkBu4QuABqnuVewqo1w+U1eGINnjhGmWtpD2gjaBNivP4
	 kJbWSZpsWaWcw==
Date: Wed, 9 Dec 2026 16:58:41 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
	Timothy Hayes <timothy.hayes@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Sashiko AI <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4 00/13] irqchip/gic-v5: Fix misc IRS and ITS host
 driver issues
Message-ID: <axl6sflO_1AuzuOM@red-moon>
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
 <877bhkjkh6.ffs@fw13>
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
In-Reply-To: <877bhkjkh6.ffs@fw13>

On Tue, Dec 08, 2026 at 08:32:37AM +0100, Thomas Gleixner wrote:
> On Wed, Nov 25 2026 at 14:40, Sascha Bischoff wrote:
> > This series fixes issues in the GICv5 host IRS and ITS drivers.
> >
> > The ITS invalidation serialisation fix addresses Sashiko's report of a
> > race between event and device invalidation commands [1]. The other
> > patches fix IRS allocation and routing, ITS table selection and cache
> > maintenance, ACPI coherency handling, and resource cleanup. The IRS
> > synchronisation change prepares for upcoming KVM callers.
> >
> > Since v2, Fuad reported missing cache maintenance and L1 invalidation
> > when allocating an L2 device table, as well as unsafe table cleanup
> > after a hardware timeout [2]. This revision includes his L2
> > device-table cache-clean patch and fixes for L1 invalidation and the
> > host ITS timeout paths. The L2 IST timeout patch is deferred at
> > Lorenzo's request while he reworks the approach.
> 
> I wanted to pick this pile up, but stumbled over the following:
> 
>     1) All but patch 3 have a Fixes tag
> 
>     2) Patches 4,5,6,8,9,12,13 have a cc:stable. The others not..
> 
> That's confusing at best and I have no idea what's the plan here.

Sorry Thomas. I think that all fixes should go to stable and the non-fix
either moved to the end of the series or be resent as a standalone patch
so that it can be queued separately - whatever is best for you.

The series needs to be resent anyway since a tiny change spotted by Fuad
is required on patch 9.

Thanks,
Lorenzo
