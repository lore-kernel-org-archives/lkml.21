Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467407;
	b=cZN6k+QM800KlUfT50at03H6yuFqTnMlBs/b9Hg8bUFJ9DGUpbW2g85KKPtQe2yBJ5e5
	 h4LcXXjQ9NaJU4YyuQtTgFNKk2Sm7E01CzsEuiAPN2m9aqcqP2ZxJ+n0//7IkNvv3UIgk
	 AsQK3iUOH8mSLXzFuVa+Xlr+ExTYnuIi5+/OPnabL+uZboHgCh3JxAvKvObBf+Z1qqndj
	 70TSCOgo0MNxzwSLIrW1o2FZYlwlqeaWwsCNC+3a2vvjBbjw2QmbO25SNCjmHQgc7Ar4S
	 EdgeTiO8AZ9jxCQ9gjt7poLAESub0qFma556ekvUJT5QD3O6jVOX2VndiIWSDeELLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uZp25qg+JCiQPFSUTIe+rlb/sfor49v5ULhnz32VKIY=;
	b=eVSxFEHH8vRRfHqfm1msbQ2xXrhfBeqizPDZu4GIcmMXKvzL/NYv7K5qEV3HnN85OlYl
	 SbQJhBFqhps0vxfYkg2JL28WzHTHVOIQ6fD++0YxeYbwJvFHCoBEjGpZr2QML//idiRkh
	 soAIoCEVjMoror1QS0yfkd1yOmso8vwTXKol+Rh2xr9vnz06PxXrzMHsanKyfOqeSeJtb
	 N/wdlQuZQUo1NbTtA24xUmh8oZjdsEF/FTr7qpt2P2RdUqer5uGlTDzDgxke9c+/ZH9yM
	 TA8RjN7bbBH2IeWGlvTOrizftYOjA5Dk0XfBgtMVI63oirHfgrGqgEEbtc+y/YJoJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRoeeKcl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094CB606A697;
	Thu, 17 Dec 2026 00:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRoeeKcl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879171F01567;
	Thu, 17 Dec 2026 00:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467406;
	bh=uZp25qg+JCiQPFSUTIe+rlb/sfor49v5ULhnz32VKIY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HRoeeKcl+QRkeg/8m8oMLv+fsgvl8U3tMjnDdaN44rcBgshQDF0Y8FEpsBNBaV0Ig
	 AnuaoJ1tOlDJmjdjMsH5NKNS4CKbScb3vvH5oDW44nGNYAD2hd0TGjDZhDnviifP6h
	 UfHOeG07w0ILPjv8U6zQUk4kDpxwOox3ldxjVpL/O5XtGMICUT3WwhcWyEM1DC5ekM
	 02jKHGGY34sS3d/Wx9221UW9u+9+ftcdl0AyVG/jGxw1K16xKyHIlkeCNfTE/DvbUn
	 JCZGJx6UEaMDtcLFshdVtybACE7v53NcQ3iz1pIWUx7Fjs2LkUqjXkx+cXTigPFpq2
	 BCKT32IE5cadA==
Date: Wed, 16 Dec 2026 16:30:05 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Chris Mason" <mason@kernel.org>
Cc: john.fastabend@gmail.com, sd@queasysnail.net, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, "Rishikesh Jethwani"
 <rjethwani@purestorage.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tls: fix length underflow in tls_enc_record()
Message-ID: <20261216163005.02aa58a3@kernel.org>
In-Reply-To: <20261209193735.17030-1-mason@kernel.org>
References: <20261209193735.17030-1-mason@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 09 Dec 2026 14:42:27 -0500 Chris Mason wrote:
> The software fallback for TLS offload can panic the host if a record is
> too short for its IV and tag.
> 
> tls_enc_record() subtracts their sizes from the record length without
> checking that they fit.  A length of 20, for example, becomes 65532, and
> the cipher runs past the end of the packet.  Lengths that are too long
> are already trimmed to the packet.
> 
> TLS never builds a record that short.  But if a send() from before TLS is
> still under way, its data can end up between the records, and be mistaken
> for one.
> 
> The fix used here is to drop packets whose record is too short.
> 
> Found by LLM code inspection, and confirmed with LLM generated
> reproducers, which use a module that emulates TLS offload on veth.  Fixed
> by LLM, and tested with the reproducers and existing kernel selftests.

This is a Tx offload, to make sure I understand - in your PoC either 
the fake driver or something else in the kernel intentionally mangled
the TCP payload between the TLS Tx and the driver Tx?
