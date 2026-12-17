Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536625;
	b=bvfT5g0XfbasSfWxQw2LmXXJzPFLEbKVVTStYjHH3oWO4oaWyYgOo05JOP3m8eIUX+lv
	 m7PZyqXMgR8r+FL5NMNS9TY9ZotRLT4V/jonxIRiu/K8bRwM2LXk0oGN2s8bOBN3oOjJC
	 14wTtt1YqBs00XsoJt99ayNm1E1wky2NE7phI+irjEj97j58d8AeKo8p1GgEh7rvJpsrY
	 NMf9WUHtE0y9R6e/CBe65CKZ+hQ8fh410s+TzebtMqMG/qIgMzV+t51O7TnMhl4aCCPFN
	 gQAvjZDxRbyo3EmugNUD/9P2wZbMCViNMYFGSUvOTeOGoW9ujsqKFAHECfsCvMXDv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536625;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WUJ3ZDWN39h6PECL0OwJUh9SWLPAFHEb4NsSWqm7YNI=;
	b=EhGWgKM02c28Qt3LOG+Rhtumpihgt1PnDDld+SM7kVpEcPZX2MMtwIh9fxm5kiOwhsVd
	 V8rBbM5pIJ86HPtzAbNaXatEHWWoaokoGXVQVi1F/KAyAucHdWJ7SF00m8f5iJWRDh8Gk
	 MituZ9eXR+EaXQzv+hq/TKG/f7IEstWWv9KHO/AwTadUCvJp3FJwtHbRcNY4+mWOgjJk4
	 m116P2fdr6SbzYCqs3pKhOye59shUfLWEaK8HTFe1lmVissn6LSdFU0YX5RSRvCB/Epvd
	 wprDYkyGrSZydutZ9M7/bZ/Z/Ort+WZC1WKP46SpltLFlVT+UPeDwBuERLxIFrrjCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aLeiRcGe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E922606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aLeiRcGe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520801F000D9;
	Thu, 17 Dec 2026 19:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797536624;
	bh=WUJ3ZDWN39h6PECL0OwJUh9SWLPAFHEb4NsSWqm7YNI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aLeiRcGeTn/evCqsPqP2fglmrAwbWuwQ2XTDktZYlYkPRWw75xZLvEs/9ZOD4TwkH
	 SXfWVVsGPs+x3E1c8CDkNBhXFLHaq24Mg17/EmXXmeJ5acqzPMFdnTlJr/3k8C8Mal
	 hD6BRqnSGTo1vyg3d0FNwExyV/7CjtedNtTetVNc=
Date: Thu, 17 Dec 2026 20:42:09 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, David Fries <David@fries.net>,
	Evgeniy Polyakov <zbr@ioremap.net>, franm@hrz.tu-chemnitz.de,
	Imre Kaloz <kaloz@kernel.org>, Josef Bacik <josef@bacik.io>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Markus Franke <franke.m@sebakmt.com>,
	Thomas Bogendoerfer <tbogendoerfer@suse.de>
Subject: Re: [RESEND 0/6] w1: Fix Critical and High issues reported by Sashiko
Message-ID: <2026121758-subscript-spinout-be92@gregkh>
References: <20261217193849.3686613-1-lee@kernel.org>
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
In-Reply-To: <20261217193849.3686613-1-lee@kernel.org>

On Thu, Dec 17, 2026 at 07:37:41PM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> Resending this six-patch series rebased onto latest linux-next with
> Krzysztof Kozlowski's Reviewed-by tags collected across all six patches.

Oops, missed that, I'll queue these up now, thanks.

greg k-h
