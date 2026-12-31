Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680520;
	b=SHqrCUrcOq+igaWBtTFl1xmk1WLEsQ7cO0LkberYLbYaecNpKVpVtqWXIgcbGNFaue4K
	 DZWOToUwO5oBv60lHGjYgw5HQqP9j2ZfrPprNYv97lLBVojVCnydVPgHNw8C4m2IOGLK3
	 Cy8/WS95LTJtSZR8LqWmeaZX/dl9Pns+DD2ThMFwa6zdVLw0vXZ8UfCYQ9jTv4O6fRTtJ
	 78oSyQXqg/39vAVxMWp+4lzOoAhy3JP1dv4U9UOWBs9GJW5MD3glRfmcfh6Hmhm8C5Y4B
	 dxdovkMJk1WqacVF1WGz8f2VoBw+d5dI349fRP4E3EL9C/WJQF9jQinR2mVyf212CIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680520;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=unEtmhqph54Od3me3fOBmiDFFZ9qajY94vVrOiOOiho=;
	b=5Qm224/D126tKlw1caP5BENlN2SOXu6CQQAc+6EFKsrkcrnQXf3B2ZcXbZNX1P5o5/ly
	 0fYu89v5QkLrUDswT6YDT6ArBvaIFd7NFW2RQg5d4mraILytcBQCtMyBE/RFolxDkeoW4
	 BtaJGIa11bCHxilJaXHaeCx4FoPvaCB5UtrV5u52XmNSe+ZqjagizBbCM0CUzEB1n19V/
	 psVRCD0OCNhoDNJpMRmG6P/ydYC/4+B0mxp+uOx8IA6K+ayAscxD5qstHm75TvOVIOD3v
	 xcgkleFKLI8IOxOv+rm6lshovRV6aWTBionGok7lWzbj44siHorVVw4O0U9pmPTuSgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1sDUY9u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2496A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1sDUY9u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF681F000DA;
	Thu, 31 Dec 2026 01:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798680519;
	bh=unEtmhqph54Od3me3fOBmiDFFZ9qajY94vVrOiOOiho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z1sDUY9uL5ML5dwjVJ0OJxaF7/CESjMJpvjV8Azw/SX0SfKeGERps4+BIrJ3JrKBv
	 3kUijl4f9lcufhvvV7XicYeLCxwEEeZCfpRiDQ9o6GYfjEg9aEBOFsfPIBEnddE1N8
	 03mrHPJ+y9dLMGdD5pH7rtDD38n/nLVjvGDUFrI05mtC6hhNo8sOOQcHtmNPckskKN
	 xiYoC47nH5gaawZDafU0PxEXv3XMF+kgVm6QSbzF4MGAxewdEqt/hI6rmSTp8QqNQL
	 NzGycK02VM2zgHSISd9Hr2L1hE2tt5C6/7gwcoc87CcCaqsd/iFYVkqTseE4C9bVsB
	 07NeHDp/qv1Mg==
Date: Thu, 31 Dec 2026 01:28:39 +0000
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH] f2fs: unify bio crypt context setup and merge checks
Message-ID: <20261231011657.2f6020747e57@kernel.org>
References: <20261230192004.2433114-1-jaegeuk@kernel.org>
 <20261230203103.GA2538@quark>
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
In-Reply-To: <20261230203103.GA2538@quark>

On 12/30, Eric Biggers wrote:
> ...
> > +	/*
> > +	 * The f2fs garbage collector sets ->encrypted_page when it wants to
> > +	 * read/write raw data without encryption.
> > +	 */
> > +	if (!fio || (!fio->encrypted_page && !fio->is_cache))
> > +		fscrypt_set_bio_crypt_ctx(bio, inode,
> > +				(loff_t)first_idx << inode->i_blkbits,
> > +				gfp_mask);
> > +}
>
> The comments in both f2fs_set_bio_crypt_ctx() and
> f2fs_crypt_mergeable_bio() should be updated to mention ->is_cache too.

Done.

>
> As a separate cleanup, ->encrypted_page appears to be dead code since
> commit 7a1cf2a76b710 ("f2fs: cache: use meta cache").

Yeah, I ended up this patch when applying that work.

https://lore.kernel.org/linux-f2fs-devel/20261120-f2fs-fio-folio-v1-1-c21f94f82279%40columbia.edu/

> ...
> > +	    !f2fs_crypt_mergeable_bio(io->bio, fio_inode(fio),
> > +			fio->is_cache ? 0 : F2FS_FIO_LBLK(fio), fio))
> > +		return false;
> > +	return true;
> >  }
>
> Returning true from io_is_mergeable() when !io->bio is confusing, since
> there is no bio to merge into.
>
> Better to keep 'if (io->bio && !io_is_mergeable(...))' in the two
> callers, while still dropping the redundant 'struct bio *bio' parameter.
>

Done.

> >  			if (f2fs_crypt_mergeable_bio(*bio,
> > -					fio_folio->mapping->host,
> > +					folio_inode(fio_folio),
> >  					fio_lblk, fio) &&
>
> This is an unrelated change and the only folio_inode() call in fs/f2fs/,
> whereas the rest of the file uses fio_inode(fio).  Perhaps use
> fio_inode(fio) consistently.

Done.
