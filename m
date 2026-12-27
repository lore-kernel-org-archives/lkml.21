Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376382;
	b=ym5aal4o1z8jEXqse0P2Pm50g8FhYHt/VtXYHkH0xt/6Tq4hC5iKlwu1t28Sq2o487YG
	 Gq8MXE8IvyKJpf1TAgJbNgkNC3DBDR0WS/5WJauyGA6qvMhWtYoNnWor+/6rNwVrTbMYh
	 KFQ5ioXX+a1ksp/MJeRb5AHel3KaDiw42UOLIcGWfTWTmvjfTQfdi80C7Z6JP6gtpQLp/
	 DNWzpXlBecOtqP2Vfo0PHa1NWPFTBBUhjUcfxg73V4SzhjEIvUI1yBqTv+POHJf8VJz7P
	 axs24kwMgpAFaCV4raXZt7xEiJLGLnd1E1OufZfl3l7vInlMeeUlF/GSunx9HBvsTew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376382;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=iM4na4mh4wNomb76Ie7YzhlQgDIKe9yFVbI76k2iaRE=;
	b=VV3mMBN6QwSjmn14TW63avUtopxeXJ0Kdr/NBSaDoBUyTQSaPCWTX2yaLC7oa+We7vDD
	 1L0xFclN1QOFu4yNgWlIaq2HtVTAViVt/qk2Q/83zDHabwIyGXyjJ86BDSRo8jpjjtK5z
	 kx7rTaLSiTtfLHHyCxKSTzFY82qh/ITPKtN3IbdmjsoK97LQS7Hk4cIBC2oLRaKAlmoSv
	 yFddU3TcvXuSLq/ariS3EjzYmHy+5+f9Mf0+NB1OV4Ay7N2phvjOoFg3o1SYSiraSUZ8Y
	 pmqkfVsLWSxDlsBRljuuMRCn8OeY/c918NBZuhGk0QqfWWLHQQ9IxF5ziekVoY72eng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=OLBris77;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36238606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36238606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=OLBris77
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798376379;
	bh=yzl2lXckt+6w4VHG2xnt6nLxsRMplji3VRU1rEpMIRc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=OLBris77ybXSfB4751mGpzw3gNVJptEnkMjtcz5T5DzpHvf1K1XNHgCFYTz5EtNPb
	 suOzahxe2Hj72qJlaMSN20feN5bRMny2JTL/PCHB0Z2gDwAP7RUBkeGzm8u4i0zKPU
	 I2/UHcczyKxm4C9dLy0vynes4mRIFUURZgdkZLO8=
Date: Sun, 27 Dec 2026 13:59:39 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: David Laight <david.laight.linux@gmail.com>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/nolibc: fix the multiplication overflow check in
 strol()
Message-ID: <f8a2e0ca-49da-45b0-bed5-be453e14a4ae@message-id.t-8ch.de>
References: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
 <20261220075925.47b4482f@pumpkin>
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
In-Reply-To: <20261220075925.47b4482f@pumpkin>

On 2026-12-20 07:59:25+0000, David Laight wrote:
> On Sat, 19 Dec 2026 15:05:05 +0100
> Thomas Weißschuh <linux@weissschuh.net> wrote:
> 
> > The 'val < old_val' overflow check does not properly handle
> > multiplication overflows. Depending on the multiplied value, the
> > overflowed value can still be larger then the previous one.
> > 
> > Switch to explicit overflow checking functions.
> > 
> > clang for sparc64 emits a libcall for __builtin_mul_overflow().
> > Add a helper performing an explicit multiplication overflow check.
> > 
> > Also update the testcase to use such a pathological value.
> 
> I think you should test decimal values near 2**64.
> That is 18446744073709551611 (ULONG_MAX), 18446744073709551612
> (ULONG_MAX + 1) and 1844674407370955120 for the sparc64 code.
> There may be worse examples in other bases.
> 
> I think it is enough to add the check:
> 	if ((u32)(val >> 56) * base >= 0x100)
> 		overflow = 1;
> to the original code.
> The multiply can exceed 2**64 by at most ((1 << 56) - 1) * base
> so if it would wrap adding that plus the digit will always generate a
> smaller value that the original one.

This is still only an approximation because it truncates the lower bits,
which might be the part which leads to the actual overflow.
We can't err on either side of the estimation, it needs to be an exact
check.

> I don't think there is any point having two versions of the code.

The __builtin_mul_overflow() is the only actual version.
The code generation by clang on SPARC64 is just buggy. Especially as it
works on SPARC32. But I'll see if I can coax clang to do the right thing.


(...)
