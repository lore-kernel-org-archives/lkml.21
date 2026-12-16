Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412136;
	b=Si14chpBYl1ASV6wkgZSYS9Th8MQJKTYo2WA7wsbJYzglpCjoBFU33yPAppGeoH5Tdw0
	 6lLbh6PpaJ/jBHUajb4JCccT2q/r6jpedQVzX5Zar2q2BO5Tr3DJe4W3jblUb4d9J9mHA
	 MYCy3kdIysEQNqhPCltW/QBFBBUrYeJaqxzKe2HC5RUZ8xLNyLRpZJd6zYsbEuBblmrbJ
	 ULizZL8AmRJXsVI3+Je8YZXCd/PgZ0zfW8SN9WmAlLZmcLV6y3BIwC6GL/xo0drcuPXPy
	 yyfx3gwBObNwEnDUM6XIcRmmtoM8weD0/y7AoV7tBzm+O2YoON5fD73b7KOWI7N8IVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412136;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=T+w8YWtjFonWi1o605jMp1rxZlthVNmRt+ClcSjeEJQ=;
	b=GEJbfHiARofmED5Rq7w74faf/XMET8O+rDfbQe6noohj5wp7VfQrT1uGy5U/tBSrrdfL
	 J8ClVS5XczdcI8br26ujcTIP5VFgt+XUNMpAXoh1hPYHtWFuwe9flgooBS+Zr3nw5zrfF
	 j7sUkj6ezTt2VINi4lbJcdB4+ovbvOU056E9JF3BX3xDKt79WjPidhcW+lBk+BBMmpPOd
	 gegGsj+9OG6lF37Hv0tJmYF7Tk349yNdMXXAtcsfMSQy81PHAkZaAUgEL3bV9CoyEFtJN
	 +bpbOxT9mE/rUmQSPGl+cMLlNfxHE9/rtukzJuaBpX9j2Bzdg86gIbnj8kGxQ6gD+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlfazVQo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626C9606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlfazVQo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F8B1F00936;
	Wed, 16 Dec 2026 09:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412136;
	bh=T+w8YWtjFonWi1o605jMp1rxZlthVNmRt+ClcSjeEJQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KlfazVQolODSgQVaOG3iviujKJXplS/1+QbPyLqN46NLYrdtJxNAIeemnYc49yrbW
	 HR3OPsnN091vfAbMo6dYWcyr1e3SRmixnprNFS/zNBYU4Tc1BGB38cX3/c2iSi10bl
	 TdFXbH+jjXK4HpKygs64SQbG+2QfMuSp9rCx3VWeaa/hA66leqDD5nM9cyaVW0NJ/+
	 B0NfJV6SP9IvFmGvQvjwoQvgnATETXnjIantmpvT8hgG2OEXNQCjokZTDCa+HU/3NL
	 x8UlGwQwff4nlGBZzNv1d3YMIDj1i9Uq0ooYk7T9eZgCgaqvb4gRvSRgU7BRoTh+BD
	 l814keDOME1SA==
Date: Wed, 16 Dec 2026 09:08:52 +0000
From: Lee Jones <lee@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, Esteban Blanc <eblanc@baylibre.com>,
	Jerome Neanne <jneanne@baylibre.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mal Nadar <m.nirmaladevi@ltts.com>
Subject: Re: [PATCH v3 0/2] regulator: tps6594-regulator: Fix external IRQ
 handler and devres binding
Message-ID: <20261216090852.GH87716@kernel.org>
References: <20261213173630.3569645-1-lee@kernel.org>
 <179733589657.5619.17326323757772805152.b4-ty@b4>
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
In-Reply-To: <179733589657.5619.17326323757772805152.b4-ty@b4>

On Tue, 15 Dec 2026, Mark Brown wrote:

> On Sun, 13 Dec 2026 17:36:17 +0000, Lee Jones wrote:
> > regulator: tps6594-regulator: Fix external IRQ handler and devres binding
> > 
> > These issues were reported by Sashiko.
> > 
> > This 2-patch series fixes external regulator IRQ handler type confusion
> > and child platform device devres lifetime in tps6594-regulator, split
> > out from the earlier batch 2 series into a per-driver submission as
> > requested.
> > 
> > [...]
> 
> Applied to
> 
>    https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5
> 
> Thanks!

Thank you Mark.

-- 
Lee Jones
