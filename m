Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482620;
	b=tAMdKaYsHj87xbCSS78erCkXe4GaADOfRe+YM/KbD+RJPJUYNbVk9UJ3SnYhvZYt5woE
	 69LNXpDgxDmDcf272HsosGwzVBJ4aZUQezmNGkJjuiD8lJ0EyWXJn3LcyeLLcO9EYMTtV
	 GQHD4WIPelAhNAz5amvz+GYUW/CmZ3WR07IOEepN0WcNJDHZaIseSI6HN2qMDXVk2V1ES
	 PJEMk1vBigvY7HvqLsnp+rElL57vZKtxSQvmSBoimJG+WlLvmHscTbSIjKuwDYjI5HPYx
	 SU6958ULHPriSg22HNBzj4EiZuIyhLQcQNsatcKFlDCJhZQWrLJI/OQu4UqE7KguVkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482620;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=3Qz52iV25p5KquqZDvu52Ud2H6nU7Thy/IzBhmNP//4=;
	b=wNfJz1YRHMvj4Lamr1195MDfsI9jtrOt/MyyN0gGHaAVwrha5vxDWOieGlSVbFeirmJZ
	 C9PGBin1Vf2u1qp3S4B3N7Gj3Faos9tWkRgrv4+p1RkNGzZPVd2iN3yOcYjmOlda8uW/R
	 srzIz9ptQ/uNetWSj/e7XpHTf0miDvFv3EplXlEG752Ma764Cqn5ZlbvcXM10+6TQpNrB
	 +6P+TWjohLroZk0FUW6WCwUgAJs4FBnextmURigdoTLx6eY/ZdthU6cpsC92FWoM//AcM
	 xrxWAt3KhYX/z8i9eqBKJz59YQh7J3gJ6+y8x6rI5ekzyGMa7QcqjaUQTqcDWbEgb6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=j0lJO+fC;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C5B606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=j0lJO+fC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796482617;
	bh=UzRrmh5FXVxFdIRGgq5rBMMB5hmNxSU0xXbOLVY5LlQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=j0lJO+fCOikglK9itDBE/3D09xNuDizu3WN2NTFLfumdQicGsGjM0Nlr93g5NhD73
	 MuAYF2bRv9ijUR/rbpBEGwnBD8KngW1bEj3FT6g03n8PcW8mTGxBb1PLNwp8SLWxZ1
	 IhU54yrTME4kFfMkVBWstD5oIvBLxhDEJHdgx+ck=
Date: Sat, 5 Dec 2026 15:56:56 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: Re: [PATCH v2 3/4] tools/nolibc: add support for fcntl()
Message-ID: <dd586655-474b-4963-afb4-cf83caf51cde@message-id.t-8ch.de>
References: <20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net>
 <20261202-nolibc-fcntl-v2-3-651ff5781baa@weissschuh.net>
 <axQe4K48XpLYKP66@1wt.eu>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <axQe4K48XpLYKP66@1wt.eu>

Hi!

On 2026-12-05 15:25:36+0100, Willy Tarreau wrote:
> On Wed, Dec 02, 2026 at 08:29:48AM +0100, Thomas Weißschuh wrote:
> > Add the fcntl() function.
> > 
> > Special handling is necessary for 'struct flock'.
> > The definition from the UAPI headers is not large-file capable.
> > Provide a custom definition which is compatible with 'struct flock64'
> > on 32-bit systems and 'struct flock' on 64-bit ones.
> > 
> > Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
> (...)
> > --- a/tools/include/nolibc/types.h
> > +++ b/tools/include/nolibc/types.h
> > @@ -32,6 +32,21 @@ struct timeval {
> >  #include <linux/time.h>
> >  #undef timeval
> >  
> > +struct flock {
> > +	short l_type;
> > +	short l_whence;
> > +	__kernel_loff_t l_start;
> > +	__kernel_loff_t l_len;
> > +	__kernel_pid_t l_pid;
> > +#if defined(__sparc__)
> > +	short __pad;
> > +#endif
> > +};
> 
> The commit message makes no mention of this pad and nothing here explains
> why it is necessary nor if other architectures might need it in the
> future. I suspect it might be that __kernel_pid_t would be 16-bit there,
> but I really don't know. I think a comment here in front of__pad to say
> why/when it's needed would help.

The pad member is necessary to match the UAPI definition. If we leave it
out the kernel will overwrite unrelated data. None of the existing
architectures will require this padding in the future as it would break
the ABI and I don't think new architectures will require it either.
As far as I can see this is unrelated to __kernel_pid_t.
I'll add a comment.

> Also I must confess I'm a bit confused because the same patch seems to mix
> fcntl() and flock(), and even _sys_fcntl() relies on flock definition.
> There might be a trick there but again it's not explained and the commit
> message only says that special handling is required for struct flock,
> which makes one wonder if this is a single feature or two distinct features
> with one depending on the other.

This is completely unrelated to flock().

> My impression is that this is mostly flock-centric and that it required to
> fix fcntl() first. If that is the case, I think that the fcntl() call should
> first do just that with a test on its own that for example does GETFD/SETFD
> or GETFL/SETFL, and another one specific to advisory locking because even
> the test_fcntl() function actually essentially tests locking from what I
> can see. This would also clarify small builds that drop CONFIG_FILE_LOCKING
> but which still have a properly working fcntl() implementation (which is
> already not trivial to get right especially in compat mode from what I seem
> to remember).

GETFD/GETFL are trivial and I did not deem it necessary to have a
testcase for them. My goal with the GETLK/SETLK test was not to verify
that the locking works but that the types line up correctly with what
the kernel expect.  If we have a simpler fcntl() which does not handle
'struct flock' then that version is effectively broken if anyone uses
the locking operations. I can however split the commit up, the first
commit introduces the 64-bit 'struct flock' and the second adds fcntl().


Thomas
