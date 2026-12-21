Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851336;
	b=NotaHCuIP2HTcqFagZ8tyd28IRC25Z1/7khnqPI2Hz5Ds4kojV3qWk+PdgTy2ze9S6cY
	 1BrAguE1d4OJMD04M71j5FB6J8YVuSb/QrhNXvacS8iIb8Ni4oHJ8ywODSkjLjKSLeUj4
	 XNx35Q2ACu1ZJ5Y7ZkNENjTzFnMgtsutJ3i4q5tRSHYoaVToD05agYXF524uMKCXtyui4
	 VTDwdR/82556PapyOEt0hSXcCT+8razeV/AZl05XtAuPcT83hnPUFVE1yEcKVTO2EwaAo
	 IjgiePtnjQvTPEhfOq1gEJBNFCE5XJi8GAitF6VMRxFco6l5q8r6t+i4BZJvbyAyZsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851336;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xD8OQ1VFGuBLPpq6tX1zMITSuF38og8bW6vcfrqUWvQ=;
	b=yrdgSlAV01mviLcUozZ/63iKQo031YBjoRMVtwc2MPceYArQbM7VNI89CDjQeHjF+sTG
	 dRf9uAgF4nEZI7dtEWCnRZcJ/HGZe0QZ/5S8oJRP4EiuTkuXnb9aP09qTyarPbzhCpjF7
	 pGZpjI7AsYfIqPFLd0DcZU7kUHqDKHh/QrJ4GHGV7LsaD/CotDw2v/AOGUh6qdcoAALLg
	 ZpAbd+1x/d/0TIToBZJSQ3oob/zJO9pvwrXKy98Ls2alZL/0IzkaRMiDDHiD5+jjOx+s/
	 VJ0TzQE6nPP0oDmej+hqJ50Akc3L96+5+/CV+/Osc1BJDe/BCQPupQa7uFWoGFXXPmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o13IbkVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE97D606A31A;
	Mon, 21 Dec 2026 11:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o13IbkVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41961F000D9;
	Mon, 21 Dec 2026 11:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851336;
	bh=xD8OQ1VFGuBLPpq6tX1zMITSuF38og8bW6vcfrqUWvQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o13IbkVqSK/qFzSyGCC5alpjrYKYN2DhJuhxBR+6dYbD6Bnh4PnBmdsB/LjKlVIlA
	 tYi1o3wL9CxiIb4iP8eVhaW30mt1PlSriz5KWzISxMTl6bKFd+qmI0fo7lSAKCovpe
	 Fmw202Yo9o85/VCC9i3MMYD8ZOtF1Mve96o9xcvcm83XYr2L8ABcGHzE9QiSa5/9+G
	 9L2ZVcDcltbTs4p6+1ch3JgqQPDUYL8zeTv3isKcz0VdqwMBN+oSBcvJoJSdjaGXcs
	 oKLIjeUgcnrVsfW8S6x5HBLyc6hMKEq8+mmopD+pGmVzuMVZOA46e9I6fn0SrNIH49
	 EUKNBHmRdij7g==
Date: Mon, 21 Dec 2026 12:08:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
	tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, javierm@redhat.com, devarsht@ti.com, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Dalian Good
 Display Co., Ltd.
Message-ID: <20261221-vigilant-macaw-of-imagination-ba7de3@quoll>
References: <20261212224815.548589-1-pmazzini@gmail.com>
 <20261212224815.548589-2-pmazzini@gmail.com>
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
In-Reply-To: <20261212224815.548589-2-pmazzini@gmail.com>

On Sat, Dec 12, 2026 at 10:48:13PM +0000, Pablo Mazzini wrote:
> Good Display makes e-paper display modules.
> 
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++

This is already on the lists.

Best regards,
Krzysztof

