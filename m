Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211459;
	b=N7humx7WfYscmyLn5wjal7OVZtDZazs2a8x9nCnFsWeb/pCuEDXpdKUsPNg85ksrZR1z
	 PxJWNeHHHXbseVo6CkgfZ9nYy6YzboOk3CJlusOTu5EfwpMUa4xD7W2NFPODE/3xu0qRG
	 SXjR3twgdCa6ZCmyPkYJLUQCuDCz/OQM+rKnO7sR2gwy2kURkb9Ij5bwnqXsMnB58xyNy
	 yYEtvDcgvFmmeJ2CogbusS0VlNFdUeHuHdhIBSbYDmAUO2binqfsihnQkRJ39lkIqRLeC
	 NgbRsllBm1MRow6Pdwt8U6+skFDNElPXVGJbqpP5CpYRCRGKYLh0rkI+1zj80Q5bxlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211459;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=2rKWIJ+xD/a+9/GzsJCxl02Q5rxAD5rFlwZZ23YDmOg=;
	b=inlpMGFdrtwzalkMFDHA5ovuuExwxwlEt3G3lUIWb1YQvofe/BaoYcyfG1WBFd9zYaaf
	 7xXVXAQAFPgIDnEsaQziiyvdXrdEQySoQdYsW28rRM47jAqrYHBCNw2/9c0ZgGU8TlaQg
	 OySaK/IOfPW2iC03Z2E844pPqdMfwraC7Imb9bTw7jrmjc979ARzj+Hf7XlOcKZ36HclU
	 aBvDGtT1aulWXI7OXFzdnRBanZ49zKfomKiJnWG34yL10ogFPu0tXNCats8bDxedBfEo0
	 Y02v5FjzeMiKoqElME2oJV48DOR7zUSq5LuZFHremeM9zkhsHA9VWXd/pCFAKSiXgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpN6tSrA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8F6606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpN6tSrA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718AA1F01565
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211459;
	bh=2rKWIJ+xD/a+9/GzsJCxl02Q5rxAD5rFlwZZ23YDmOg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mpN6tSrAkK9jrIrtI0rkdzHSK6DpiEuO9Dt8qqbN0EYuveziWy268r3lk1rQ05+m0
	 GGpJxZpL+PUrBspGgwgxwjVzQvDMnME8AC/qpFso9OERApbAF4+zxX0F12bR4h8yyF
	 dNPGtB9kgmwe9gmxm49aukxFE5YZMZFCKyBFf7jBUqwf/ytppuMIxxqYI33YdLciF2
	 2oCaBdWNza9oxhx9wk8nb7AP/NUNDUUMuMyEMwcvdK6LzG6QCj4QlrbXl749o5nGuo
	 oUmsjk/+K443WRpM7bMHRFkzOYO9XA+EXAIRfsqbckhdIidE9uaoAzLRdHjo+jbqUY
	 kEwq4NyligN1A==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso1967874e87.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:24:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGcf+q9JHHXafujhCFov8Rt872qakAtioQ1fk/IZaPfVW2/+mUxYv575L7Z4WNq9j0AoWw5ESqrzboLGjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1FVKFRp+bCMkMz3KW/0WrwpScflLMP6jVpzGBM5O6AOoYUQsO
	g6c+ZdV4lkihec1K0atMSVbZaslEvHDbPyEch0FhzNVXcAkpXmQ2qN1fZTLV7PZdnv5vldIi7ba
	8FMuzOg4EbOIAu67MR/cq50qpOqA/O5E=
X-Received: by 2002:a05:6512:401b:b0:5c3:9601:55fd with SMTP id
 2adb3069b0e04-5c515f63171mr1123947e87.41.1797211458248; Sun, 13 Dec 2026
 17:24:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
 <20261213015553.GD114276@quark>
In-Reply-To: <20261213015553.GD114276@quark>
From: Xiubo Li <xiubli@kernel.org>
Date: Mon, 14 Dec 2026 02:24:06 +0100
X-Gmail-Original-Message-ID: <CAOuZWzzeOJQCy_DGf+M9Rpw2bAKrOmSax5vYVuRWuymdwXYzag@mail.gmail.com>
X-Gm-Features: Aa3M54q0H0ki5pScQLYR8IC2sm2vtXb7Ak7k0f9dM1vKArqDn7I2-YhVXS6pRDw
Message-ID: <CAOuZWzzeOJQCy_DGf+M9Rpw2bAKrOmSax5vYVuRWuymdwXYzag@mail.gmail.com>
Subject: Re: [PATCH 0/5] ML-KEM and X-Wing support
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ceph-devel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, 
	"Jason A . Donenfeld" <Jason@zx2c4.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Ryan Appel <ryan.appel.333@gmail.com>, Chris Leech <cleech@redhat.com>, 
	Ilya Dryomov <idryomov@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Eric,

On Sun, Dec 13, 2026 at 2:55 AM Eric Biggers wrote:
> So, the only one of the 5 that actually makes sense is
> SecP384r1MLKEM1024.  I would strongly suggest just supporting that.

Done for the kernel: libceph now implements SecP384r1MLKEM1024 only,
and it is the default on the Ceph daemons, so a kernel client always
finds it there.  The group id stays on the wire, so another hybrid can
be added later without a protocol change.

To check the design before the library API exists, I built it on top
of the first three patches of your series, with P-384 from
crypto_kpp ("ecdh-nist-p384").  That prototype is for testing only and
will not be posted.  Against OpenSSL 3.5 daemons, on a KASAN + lockdep
kernel, it passed the interop tests, a downgrade and malformed share
MITM test, xfstests quick, socket failure injection soaks and a
mount/unmount leak check, with no regressions against crc mode.  The
only KASAN report, under fsstress, was in the netfs read path and is
unrelated to this change.

The Ceph daemons still keep two opt-in, userspace-only groups, because
Ceph reviewers asked for them: ML-KEM-1024 alone for CNSA 2.0 and
SecP256r1MLKEM768 for FIPS deployments that want the TLS group of that
name.  Neither is on by default, the kernel does not offer either, and
I have passed your points about both on to the Ceph review, so they
may well go before the series is merged.

> I hope we can skip the
> temporary step of a public ML-KEM API + crypto_kpp as a workaround.

Fine with us.  We will keep the libceph patches out of tree and rebase
them onto the lib/crypto P-384 hybrid API when it lands.

One note for that API: Ceph does not use the TLS concatenated secret
directly, it feeds the two shared secrets into its own KDF.  Either
form works for us, as long as the public key and ciphertext encoding
follows draft-ietf-tls-ecdhe-mlkem (the ECDH share first, then the
ML-KEM part), which is what the daemons get from OpenSSL 3.5.

> (Also, if the memory allocations turn
> out to be a problem, we could add support for preallocation.)

Not needed for us; the allocations are fine under memalloc_noio_save().

When the P-384 and hybrid patches are posted, I am happy to test them
with the Ceph kernel client against the OpenSSL 3.5 daemons, the same
way as this series.

Thanks,
Xiubo
