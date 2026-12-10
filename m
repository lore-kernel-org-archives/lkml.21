Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920996;
	b=swOYMdN73j4znwapNjtdAmG2ucm1CyCpfQpoumrJjieAedB4bkrIn/6wxPvKExnng+ZJ
	 1k6y9CfhCYZ1QIAQxVg3lvsAY6U6l+XF6m8CDWTpuMPlZPpeGTvlS52GV4Xf6mF5ECxdo
	 +LeX68GD5QvlFYVJC8G9ajQux91Mff7ZTyjQVd3TwdEw/gSU1+S0/6qtQGUQn3dVYTcYB
	 GTDDkNT2m+TinOJ63sW4iYw4upJyFswVQ9IlnM44c7w3zMhDkOFaZ4gBwVQgtG2Pio3V1
	 VSaz/J+gbEBbdd5PRMaliaPazIPs9ZME27jNXnBunx1RVa35gi1cuNeHFOZJxheFXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920996;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=DSa1tjXP5kS7sRQL5ihKO675cpq4qqU22UbK1HO87bI=;
	b=gflzaNLJOYtdC3HLxGUgl4DMbuqrJuMv6O0lxdo7pETheBwqKTKD4Ik4+TToB3Iil/lS
	 7owfW4tvWbAjmEm3fNJpDOtgX57Y3c4zCacdc/TZ9dZsF6hWh338PB3BgA0Nbd7/sXMDM
	 Mq8rltL71wvToNMm4OPkrKNcLHeqplglLjwgy5ma5Y2QtrYAS9UQDIRyuUIll9iwI6TlP
	 PlnZJV5X7h792LWoVmrhnXqlepzS6aRngdJrbPQS9Y7tkCEGRK5Jtnb4VNz2NWVyHdHxW
	 ROESQlfH1Rb2Ml3IFrLxs8h5+opRiT8lERTvlRXFVr7lVvj9kIw2E3hobjAnDAnWCFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzFZpJVH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56275606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzFZpJVH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183EA1F0092B;
	Thu, 10 Dec 2026 16:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920995;
	bh=DSa1tjXP5kS7sRQL5ihKO675cpq4qqU22UbK1HO87bI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=TzFZpJVHQV/RPhSxrDTh6MDTM55y0Gi2iQnrWk8oGiVa9NExxKC+6hsznEmWLmWop
	 pBNVwB/WijSRqEBP6TW6GoRlLVGGXwRdwYral0nC4FF8KQDIyKVgwV0nmpCIn+JWuh
	 9lWQWBM5TMEB8AvcR1dpALG+bJLfcJdq/Lv4N45hqhBl0r+/OMmp+3+oAezqdeuoy5
	 5rU1Y1++yN947FNMF6W81Tea76nuEpWe6/QLlkGdTU090CFpvCburNj0nQsoG3F8FH
	 WVO2CtozjwX1olGUtoz32f3koEeNtF6wLw+SklhGIf99betZUTUj4UHGcAJrb9F7GJ
	 5TN9duEd/q+Iw==
From: Thomas Gleixner <tglx@kernel.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Sascha Bischoff <sascha.bischoff@arm.com>, Marc Zyngier
 <maz@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes
 <timothy.hayes@arm.com>, Catalin Marinas <catalin.marinas@arm.com>,
 Jonathan Cameron <jic23@kernel.org>, "Rafael J. Wysocki"
 <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v5 08/13] irqchip/gic-v5: Clean the allocated linear
 device table size
In-Reply-To: <axpqy3Exk62o2Utf@red-moon>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
 <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
 <87h5gmi27n.ffs@fw13> <axpqy3Exk62o2Utf@red-moon>
Date: Thu, 10 Dec 2026 17:43:12 +0100
Message-ID: <875wx1hysf.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10 2026 at 10:03, Lorenzo Pieralisi wrote:
> On Wed, Dec 09, 2026 at 10:17:00PM +0100, Thomas Gleixner wrote:
>> device_id_cap is a compile time constant and this simplifies the
>> condition and makes the code actually comprehensible.
>> 
>> Let me think about how to deal with stable tags and merge conflicts....
>
> If that simplifies things we can drop this patch and send it when 7.4 lands,
> we will deal with stable backport failures then owing to 0af298e62e5c (that
> went in at 7.4-rc2 AFAICS).

Right. So I figured it out.

I merged it into irq/drivers, resolved the patch conflict and used the
simplified version. Please verify that I got that right.

Merging that branch with Linus is not creating a conflict as git figures
out that it only has to change that kcalloc() update.

Thanks,

        tglx
