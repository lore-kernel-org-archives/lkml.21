Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.133.4.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192101;
	b=ocJI7OLcuYAyYPs5Nz+jmvLU6ZQXXIeV47+mQia/hsUtROZOsQuPWRrodLKWGRfiKJpa
	 aXC0SqdGT8Kl7V3LY74PdiTEeSGVhnkX2kow/o9YnUXFqPMdUbqq30A07c83R/+4Q0F26
	 QdCjhr7z4P31hscxJGz/J8CincrOhl8WF0FqPLduKk1PDJehW+39/L7fRzP05hGi8iqG0
	 +qdu6xCskfNw76CiucGHm0isk6wGj7X83sP6jlfP1gylFxi1mE7DH2NJs7yzCp4Wc5AAA
	 B4WN8QgYJWJNWnTIamwacjq0wPEbYH8XIBg7kWsd59BJAVmqLABmRfLiZ9/4tASkZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192101;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-Original-Sender:
	 X-Originating-IP:X-ZEDAT-Hint;
	bh=hcW99BZO66+fVz1yLut6/6kFj6mDMZQ2ezlILwLVxgY=;
	b=VvEF5gIdma/Q1x9zMiVsTUwNTTZbcC9y4J3X64bkqqMzhBrZoohBv7htr8Z2vyv9+Nsm
	 NcnEoyjakBSFzjRLHxqGC+Z/u9oeBOID6Rwm6zKUIpzskg87UayhwpwJfLW92QvRgDsul
	 HqfYmxPfoPENfflkcB2TAHiyNlQS2xK5kWMUTVjzokEum20gGX0FoK4PCR/6UTbFTAJ2R
	 Q9MiNEFYCiY96hTw608KsTQSuKg8IVUJww1eeE+RD2+7W0mg4f44KLc4dWOriS9cmH3LA
	 lsmM9nHpurkmlsMaL9WAKZIXpL5NFvQWo70YWqR+ye93TSAdTVQITelPhZYA1veK7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=physik.fu-berlin.de;
	spf=pass smtp.mailfrom=zedat.fu-berlin.de;
	dkim=pass header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b="Yh/+FxP8";
	arc=none smtp.remote-ip=130.133.4.66
Received: from outpost1.zedat.fu-berlin.de (outpost1.zedat.fu-berlin.de [130.133.4.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19F6606A31D;
	Sun, 13 Dec 2026 20:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zedat.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=Yh/+FxP8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
	Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
	References; bh=hcW99BZO66+fVz1yLut6/6kFj6mDMZQ2ezlILwLVxgY=; t=1797192099;
	x=1797796899; b=Yh/+FxP8R0AYtadQAW8Fcjx0ivzQ1Y8OTzSJfKuXAsreXfBavJ1T1Vn5VmFuk
	sGJ2j96Qni6D4sIJvkXEdtnHkaoYIFyAcqnPtB/wEcZFRDgpUBoMYvprazVB0JrwoWORIXayvLJ3f
	MKlC+hNnm/i4FJheAHTsEJdqBkg1odqfudQhqUFDh4CpjRfdDROGy0rOM6UVVFobov1ICHO9nUGzU
	bg+926Ug2Wj4ZzP394S9tQljwgLkxmP+oFHaeie4s3Np1gUgj75c8utXC/CYw5AypApBQlU6Pe5NY
	ZwayywwyQcwPV7CEL3tpN34Sb0Z7rltqM4MtWD8u3mqbNRZYjw==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
          by outpost.zedat.fu-berlin.de (Exim 4.100)
          with esmtps (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@zedat.fu-berlin.de>)
          id 1xcplD-00000002rFu-0PwN; Sun, 13 Dec 2026 21:01:31 +0100
Received: from p57bd95b5.dip0.t-ipconnect.de ([87.189.149.181] helo=suse-laptop.fritz.box)
          by inpost2.zedat.fu-berlin.de (Exim 4.100)
          with esmtpsa (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@physik.fu-berlin.de>)
          id 1xcplC-00000003Owx-3b69; Sun, 13 Dec 2026 21:01:31 +0100
Message-ID: <d91239d7b9ed692607dc38408c4b16338c00be86.camel@physik.fu-berlin.de>
Subject: Re: arch/sh/include/asm/uaccess_32.h:204:1: error: impossible
 constraint in 'asm'
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: David Laight <david.laight.linux@gmail.com>, kernel test robot
	 <lkp@intel.com>
Cc: Florian Fuchs <fuchsfl@gmail.com>, oe-kbuild-all@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 21:01:30 +0100
In-Reply-To: <20261213143449.48b91d53@pumpkin>
References: <20261213142050.7oFDbKNU-lkp@intel.com>
	 <20261213143449.48b91d53@pumpkin>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-ZEDAT-Hint: PO

Hi David,

On Sun, 2026-12-13 at 14:34 +0000, David Laight wrote:
> That 'retval' is a label, badly named and I don't understand why it is bo=
th an
> output and input parameter.
> I'd guess it is historic.
>=20
> It might be enough to assign the pointer to a local.
>=20
> But I also think that the second user access can fault - the address migh=
t be
> n*PAGE_SIZE - 4 and the second page not mapped.
>=20
> You are also likely to get better code if you don't force the 64bit value
> into a register pair. Pass the high and low 32bit as separate arguments.

I did the implementation of the 64-bit variants back then based on the
32-bit variants, but the code is certainly not optimal. I'm open to
patches if you would like to suggest a better implementation.

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
