Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272462;
	b=DXKNCBFQAoPRYjF5Wuz1X/a0FT5pSYuQD12ySGrbXWmAXMKY8b2TEM2M8VG19hJMwXHe
	 oyE9E9zAG1OUbaJRC7mrfNSW1MnTSIqk6XnBem7ucomucg2LIh6oTPQVAY6VyCZ4bXfjJ
	 tybOtZGOKzBPehIMJ4/fwGppRQX7WMnTBQhNhVz4N4sij0Pz5MKcJNHyX/Cn2YH7oAGDK
	 aVZ05wdFsSc0Peg0w63TRTW7cFmcFB5Of3/qfA1ckpw31MX76KFq3auA38VY4UTF8B01o
	 MycQKeAgvgDq202bANgxEaACp6AzFLETyvRjL0upcZ8mbwo/HpX67nU6N5P5xQ/Alkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272462;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=BBb30As+/eoV7B2dp9eIXC4ZEOJ9TEcoZWtDVLiB6FM=;
	b=mUpWg2fXwDV7nUnhxHsey90WtS+/7HWI8/XPmjXibq3EguXBja+bsbQgtkyvZb+6jW1s
	 84uXvfqVFyLaZm7gvNynR05V922mQBdTvCWVEAMirBNLZHc7+thamH5XZXYQ7NIHReW2a
	 0rj7bPzjW/Sn0Ieua+Ln2pP2M8vnuAJN8sccyuSjTxdDehi+neY3JjcE7giwan4u91c1i
	 bEMRyIrv4NiRshC8b+4oEcjIDHHy35vexYExRxzczEV1dkTBfF8/E94hoq8LEBSJ1UOWJ
	 Ab2789b/fgegCL/yG2+dCNUDfhEeah6n5k6Et9MJRSNQuAbu4dQ+/YDDyHn/XYzgsNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt8wZ5uU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0F1606A31D;
	Mon, 14 Dec 2026 18:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qt8wZ5uU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46EE1F00936;
	Mon, 14 Dec 2026 18:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272462;
	bh=BBb30As+/eoV7B2dp9eIXC4ZEOJ9TEcoZWtDVLiB6FM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qt8wZ5uU4Z8scdyhi9EedYo8JI0qxUXsoO0BxyF85ksNHpz9HjgXYntDD+CF6Jmga
	 cx+48auLtfNSl5B7etCI+q22H0mCwIden0WUkaKlJBnuMYfGLKk/ZmFRjydBPHbsN4
	 haPmILCPhDdQPFpkVhygTB8ETP2JnGHE0qR5J8Xxqc4HTbLScy2dIFcmX5lsWkOIYP
	 gCrePJfP/gAdobe4FqFbquXJS7CDfUDeNfhWbacGrLuFvNDWhtgbo3MKZxLrQ2juA/
	 Qq5J3HKNnStc3ETGzEwg4zlRXBlNSLLQnXdPBH3TAh9dEUFadKl7syBsF05F5dl11C
	 GN2foJXyQJVxg==
Date: Mon, 14 Dec 2026 18:20:57 +0000
From: Mark Brown <broonie@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Gao Xiang <xiang.gao@docker.com>, Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: manual merge of the vfs-brauner tree with the erofs
 tree
Message-ID: <a9dc978c-7a45-463e-91da-02ec42ad7b62@sirena.org.uk>
References: <ax_xuQWM6Wetgrqw@sirena.org.uk>
 <20261214180127.1845910-1-sashal@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Xh+ZKFZU3LVLA4lE"
Content-Disposition: inline
In-Reply-To: <20261214180127.1845910-1-sashal@kernel.org>
X-Cookie: You buttered your bread, now lie in it.


--Xh+ZKFZU3LVLA4lE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 01:01:27PM -0500, Sasha Levin wrote:
> On Mon, Dec 14, 2026 at 01:41:20PM +0000, Mark Brown wrote:
> > - 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
> > + 		} else if (file_check_backing(file, FMODE_READ, 0)) {
> > + 			fput(file);
> >   			return -EINVAL;
>=20
> The fput() should not be there. 69c0ecb8d3d9 ("erofs: open extra devices =
when
> parsing mount options") dropped it from this branch: the file now stays i=
n the
> erofs_device_info and erofs_release_device_info() puts it. 8a424a87b31f
> ("erofs: refuse files on pseudo filesystems as backing files") only chang=
es the
> condition there, the fput() is context in that patch.

Huh, I could've sworn I remember deleting that.

--Xh+ZKFZU3LVLA4lE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgM4kACgkQJNaLcl1U
h9AuVAf9HxiwDl1AjiYXFE0gYLIl+4h1UXPtSUcLcBHXFqPrdJhdjZPqyND7tpp8
WJX4UMr0KmoIITMFv5sZBrxHEINP/vO+jZGuBW8pxil24Io1VgvcoPnNbLWfwBu1
H8143I52gAsA8PiKFvA5RD/xKllpkS/UwzJgpzWR5+1Or4o1qLpvAo2n7cyzZ1Nm
ZOOWCQ7dqXWH6Edq2h3l2MqCX555BidCTXJsqq3j+SYVgET4BnPttil17d4M6Sfk
pbFAqypMMNmO6YiEBnzXtPnfriVI7VOBXY2Mn9TpfSqhWYPd73vjV5CuLOpY1XZx
rWr1IeC8Ga2nsFvJ5SiRjtnY32N+ng==
=dZ6Z
-----END PGP SIGNATURE-----

--Xh+ZKFZU3LVLA4lE--
