Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818627;
	b=OuYWd2DHmmEgLjqVIITFICAA2XG214U2QGqUnnXbk0PJ64qFG2fI3WFUrnIXO2AYGVuN
	 4l2cXuv6ttt5TCApR+ZHKx5vV5O4ZXnK2JuZFzBUOLUB0HwSesr3K0Oz7Uc9B0HOEiY9p
	 I8LSOIdvNgrGpyyPCeQg353vpU7ykod2Zc6KmPcM6sl0IjcEYzBTwH3xr5MQAdE+K/C1v
	 FN9Ncs5M0bmLkWJ6gDNJe+MMv0dZLBpVPAMmuA6TCyP4EuGrS/6njjhUJhogZCwt3/vI4
	 TzWAl2e1vjuG/9Rne8jGuo+Kj7s2lQB2QC9K7xnmsUXFb8FFKwDATqLDSjdPWBYBNvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818627;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TatCLH7h3TlnRLruJULuTK0oy/y/ne1iXNakMjLAAVQ=;
	b=OK4gm3fL1RHCZ0vm5AbTKT5/Y3/KhKa0P7IH868Ry5GuTCChrshQwQxERR7xiubl0aAX
	 3k+GwIHfWrPnfl6K3lhrW4tPxUaU3B4WbEmSSLwoUOw8cC3MNgaj71KhcbrOkcwo1MrRD
	 Mw5KCVKpWCQuVWJtarCGvhy2Pxhr+EuhjjV435BigSsD9Omu1HR7JX1LlthHBIwdbHE11
	 EOfIEN4ZLlc6E7/TfWWFGqATKQG59QyCIoCpNjfMbslH3h9RV81plEYOPT5/iAaA5YnFJ
	 Mnol6SmDriIqa6V0m+oe9IhEAeX4LbD9uy7Ky5Bg705ahH1KUJjD+ejkfPFu1AukjKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsLtBR4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A9A606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsLtBR4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219531F00936;
	Wed,  9 Dec 2026 12:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818627;
	bh=TatCLH7h3TlnRLruJULuTK0oy/y/ne1iXNakMjLAAVQ=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=EsLtBR4UCR+Zioyn544YRSZsC/tP+7YqEKv89UvJuq5/tLwFRNifTJPVIpfB6J3Ct
	 3O5OX7pC2rD43uKYh0si7wuo2WJuNgA/h3Z6O5wFTQkFEFLEu5CRDJAYUxutrk8q06
	 yEDtWfK76ws2ettxeW9qbADVAGN1HnBKWCnIakUnwuRaLf1rCfMuTRfJU73Rf6nnSf
	 eWUg1rYa7tsVVzYQNWhI+RnOosYL+ocqgLiBio047Da/YSnmViq3oX56P0Ij6FgylQ
	 HOfEDBXb4wt8yApU7hrlxt+7miKUTHXoZ/528bVv90AL/bOFs8fOzKJwvevcxnV1tr
	 0ytQzwMWkQ0qA==
Message-ID: <9da637cf-05c1-4c35-937f-8ae5118c190b@kernel.org>
Date: Wed, 9 Dec 2026 20:17:04 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, stable@kernel.org
Subject: Re: [PATCH] f2fs: fix to use atomic write for strict fsync on the
 inode update path
To: Seongjae Jeong <jsjlee1020@gmail.com>, jaegeuk@kernel.org
References: <20261115093413.118399-1-jsjlee1020@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261115093413.118399-1-jsjlee1020@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/15/26 17:34, Seongjae Jeong wrote:
> In strict fsync mode, f2fs_do_sync_file() uses atomic node writes
> for OPU to preserve ordering between data and node writes and
> prevent data corruption after a sudden power loss.
> 
> When an inode update is needed, f2fs_do_sync_file() calls
> f2fs_write_inode() and jumps to go_write, bypassing the check that
> sets atomic. This can lead to non-atomic node writes even after an OPU
> in strict fsync mode.
> 
> Move the OPU and strict fsync checks before the inode update branch
> so that atomic mode is enabled before the jump to go_write.
> 
> Cc: stable@kernel.org
> Fixes: 278799151646 ("f2fs: fix to force keeping write barrier for strict fsync mode")
> Signed-off-by: Seongjae Jeong <jsjlee1020@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
