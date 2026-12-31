Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712507;
	b=DEBV9rdbLIKhsHWbkicsYvmlUg7EMT0x5yEZTgMRF6b+YVaeQKTrClKHSVNLrtMoIQtO
	 WUGlEq5LFwAPzgLTUcWP/FmvDvEruH4OCKtGQmXTAwsNIwtgTVmzOtCMXwYKAhb7WBUb+
	 LkF6ln0QN4Rqmps9xesD/MDcoIzrFjXypFJhWoP/MKoJJ9FOIrBX9ka0h1fpO6HHEbCCZ
	 QDD8ZAdWE03nityGEuWc3B5E/voV16ThkYPws1uq5W5CIHY+MNArGlsS6EC7d0H0cBZTE
	 QDIV4vnZxePWiq2oDGot+9a1zkD0ThAxNpCtahWEljZFMTF0jlJI1GhGeNA+SLFtxvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712507;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sdqZhhesrB7TAg89/zmMWN4HiP5+QlSajXcvueiFOaM=;
	b=3mqW5hP90kjWRBftT+hFOZyZm27P25etSWikmXyGu1mzLIm4HNfNV0s5Bu3rD5ZtrMbp
	 FOa7jm0WBBHcqGka2P39RibQbY54h5c9iRvu5eNywnaG9hp7beMbVDoH+arA25QNNqNIC
	 qC3rRkFOwvw9B0wXhPhPBk1cdDc4RxwqDak+7EftD32si2WQz9E0p3JZh4WKPMTAPDOLn
	 SjM83cEBDnun2uLp/hxi9qb+Hu3aoh0JKHhilSfSLP4P11i5jWO4V1ox0MMtcCt1EOQIt
	 RkzWhlHcCSttb/SDbEPYcDd6dIjNqpXCaieENY0O5jq1iC0phBi4FRAFWxlEwq4SqsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8pEzTMp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB23D606A31F;
	Thu, 31 Dec 2026 10:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8pEzTMp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A09F11F000DB;
	Thu, 31 Dec 2026 10:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712507;
	bh=sdqZhhesrB7TAg89/zmMWN4HiP5+QlSajXcvueiFOaM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q8pEzTMpPoBPM17zwhqlN18tXruWyNOnWCpAjvdR0VxaHtJQAzjCXaxvmHzw1lR/j
	 JGDRs/s0MWVdU88XFRqRn+6AjJMdqi6lvRXnoD4lrHkLip4bclCBmTce1LxAqhCCHf
	 ogexz2/1sbSNPHv3xV4LrV6rjtl6GCpJAwhIJkLeFZn1CygTPwVlrQduy4vMJ8PVjm
	 WIpGOWxmK6CjSi32iSYjV5bSRYTOafnRpUOztHa7mnDSjr+LHXQKZuvBjs8tKa7fmU
	 bkj8BpeMQYWK7ZzF+RailyMm8pizPbKKtuD+YcRmY+9nkoDP9z4YyWMBXODZJ3YqrT
	 r+IFEL26yGD0A==
Date: Thu, 31 Dec 2026 11:21:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, ChiYuan Huang <cy_huang@richtek.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, ChiaEn Wu <chiaen_wu@richtek.com>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: mfd: mediatek: Make the MT6370
 indicator optional
Message-ID: <20261231-brown-cougar-of-painting-02cafd@quoll>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
 <393d7461b7cdc2d3d85d5c48e870bc937ab79643.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <393d7461b7cdc2d3d85d5c48e870bc937ab79643.1798619643.git.erik.inkinen@erikinkinen.fi>

On Wed, Dec 30, 2026 at 10:44:38AM +0200, Erik Inkinen wrote:
> The Volla Phone and Volla Phone X use the MT6370 flashlight outputs
> but have no LEDs connected to the indicator outputs. Requiring an
> indicator node makes both device trees fail validation.
> 
> Allow boards to omit the indicator node. Keep the existing constraints
> on the node when present and leave the flashlight requirement intact.

The indicator device is still there, so I would expect node to be still
present, so driver can probe and shut itself down.

Best regards,
Krzysztof

