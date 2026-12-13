Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176864;
	b=eUA1TUkMlPJpxDGwt35oD8lQnWcCt6clqgnw4nZQ05Nl/x63Cl7AxcObCOwUGZDqHFIt
	 b3eRA164XP/Um3h7+qFcynknm8Q/K0bPDZ2xQPAS314prvMFb3E2sO46SaWK88Lbk6zZr
	 dluIgo1CLWyPG83ppeBSqdonLbmeS382BT/DZPGm6QJsPzgJaIDNvQMgmhvJRUXs4O6sN
	 5wcSqkVguVqT6wlrpoyjSJW4wmWDhATOi7We95IIPQuMWSzTuYtYjFq36RD3WpOA/hX2v
	 HrBu7Q3a+sxWLtGr9SBiw6668TagzKiLClUNHWWGahkPu30hSDY9k6ErSkm/5iYgJ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176864;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ViaTxv/bxzjvjF9B34Dy+kP/yMAvOMEiraiOuheTiEs=;
	b=kwttXCJ3k1qGuOFUErJNtlsfnQ2JQ4u2ROF+2WAoVeGSF/ZlAa0nSPka7L5PeriLrXf2
	 oGkNaKwKOLw5eJ5QLM4TJpofqtZNwKNvU9ydlTC/yaiMwrCSKuZRC/HdJzEnlvZ3Dh+X2
	 m1hzTeEl1bZPd7Hk9dSOGZGMkM57uwPt2v/K6Lq6ZWUSq14CXYbRI+GBJqbmV7ZEcXHXB
	 HexRixdLuSlWy1rol2cphzFyLfq7SGlCSOKqO4q2JBnRcSZHEoezNTSOlEZcqlBNny7Ec
	 5av8oiL3TMVmnf2gksIaURuW75uJ7y6u5f23/Bid0Cgk2CqARrfqw2F+++spz1Bfo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aj6jWiBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D0F606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aj6jWiBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591FF1F00936;
	Sun, 13 Dec 2026 15:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797176864;
	bh=ViaTxv/bxzjvjF9B34Dy+kP/yMAvOMEiraiOuheTiEs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Aj6jWiBHClaJZnkX3asVoukZ9tsEBLfAAKQLeqKoX0/FJCabS3beMKC+RObtptHzw
	 kxj7CKAY68FC8HUBFZXQCEytpX/8Vj7pWZ/7s8pm+oQGLL5VFu3Ha4GYzCqNkweudn
	 ehDBrOCqH2B5Oe1AIHedaJhIuWIM049kVv0YFUoo=
Date: Sun, 13 Dec 2026 14:43:09 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: "Usyskin, Alexander" <alexander.usyskin@intel.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"Adin, Menachem" <menachem.adin@intel.com>,
	Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>,
	Karol Wachowski <karol.wachowski@linux.intel.com>,
	Reuven Abliyev <reuvenab@gmail.com>
Subject: Re: [PATCH char-misc-next v4 0/4] issei: runtime power management,
 dma and in-kernel interface
Message-ID: <2026121359-steadying-hush-0a38@gregkh>
References: <20261202-issei_pm_and_itf-v4-0-70cc0f4613f5@intel.com>
 <IA3PR11MB906210B4D1EEECAB42E50E34ED512@IA3PR11MB9062.namprd11.prod.outlook.com>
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
In-Reply-To: <IA3PR11MB906210B4D1EEECAB42E50E34ED512@IA3PR11MB9062.namprd11.prod.outlook.com>

On Sun, Dec 13, 2026 at 01:30:12PM +0000, Usyskin, Alexander wrote:
> > Subject: [PATCH char-misc-next v4 0/4] issei: runtime power management,
> > dma and in-kernel interface
> > 
> > Pack of additions for issei driver:
> > 
> > 1. Support for runtime power management
> > 2. Support for per-client DMA buffer allocation
> > 3. In-kernel interface that allows kernel drivers to communicate directly
> >    with issei.
> > 4. Fix for power down flow
> > 
> 
> Hi Greg,
> is this series in the queue for char-misc-next, or it need some addition review from Arnd?
> I think I've fixed all Arnd's concerns in V2.

Did you see these review comments:
	https://sashiko.dev/#/patchset/20261202-issei_pm_and_itf-v4-0-70cc0f4613f5@intel.com

