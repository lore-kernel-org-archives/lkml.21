Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203155;
	b=w9VwyMXJy5arpH1fzaB9p8lbOhvojfbQU0OoDGXMICqaqr5i2PuV9O4jBlWqfuPCpMmn
	 QXrEGujZIo87HoAXE5FI/TrKrOPpARnkjG/2bhOCsYP4/0PLskof9au17POTD1i0+jCbF
	 mXt2xod3GK32pwuTKsuAKTDbHOPMVASUCuiURSAPgQS+y62ko+V9OZaDMdHyfw1vkQGu5
	 b2I1Y7NFETKJ2f+7Cu9prk/VsAeLuG5cIXVUE499OIfxi7bV2Xm86IpvDaXlGndZ9WqTT
	 V2OeY8bb0M+JBwXQCjBjL/EDpNMmItmNFESxG3WFufEUh3XIq7nkn36vv0ToY4XjvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203155;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XfyaBpgoR4yLV9WJiId1shLpx0x2Mhvd/glI++5jRqw=;
	b=Mvv6U6qnIXBRTxiWGqrMHPzszNWT3u+Zh/aBblUGjyU9k2NXq43d80N6OIPka+KTqep3
	 DW+X9IBY3aqIi7lk42I3MEOINAlye0Oo33m7xAjoA5WyU3FegeBu0OwPoqd7WAcOrVQV4
	 Jkvue3zsBxyWBk5dgjkt5G/yrYD3ce17dk7efYaa9URjdKwlptcqDIx1LoUrtW3JFcOVl
	 yWKzJZ/y0Fe0eejuioP9zus8SrtIQemM0zss8U556htUqDeYij4mYOTWyCSAcxypSPhi+
	 6BTmDnIBpd65jBXC+07eTNJcajLLOZTD1udYTT4vtSdb8NJVWT6Bj8zgYPjb+/u17nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yfVBuNId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4714D606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yfVBuNId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4BB1F00896;
	Wed,  2 Dec 2026 09:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796203155;
	bh=XfyaBpgoR4yLV9WJiId1shLpx0x2Mhvd/glI++5jRqw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=yfVBuNIdDd1DPGSNpgoJXgKHf+0hOoIHIbDSLwnfhlxiaj19qb9KEjNeyu6f9621u
	 NmE+XBQANOwKUIlYRgNzmbY7q5kknBQG6CzTZO7PxhH1cUbp7RYtQEcRwSsw9oAKdH
	 7IKTjJ+/Hhr52mNy0iGym8xuXIqdUfvGGpBacBI4=
Date: Wed, 2 Dec 2026 10:19:12 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: srini@kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/1] misc: fastrpc: fix for v7.5 (set 2)
Message-ID: <2026120257-shopper-slingshot-c921@gregkh>
References: <20261201232434.537327-1-srini@kernel.org>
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
In-Reply-To: <20261201232434.537327-1-srini@kernel.org>

On Tue, Dec 01, 2026 at 11:24:33PM +0000, srini@kernel.org wrote:
> From: Srinivas Kandagatla <srini@kernel.org>
> 
> Hi Greg,
> 
> Here is a fastrpc fix for v7.5, Could you please queue this for v7.5.
> The branch is based on char-misc-linus.

You mean 7.4-final, right?  Not 7.5?

confused,

greg k-h
