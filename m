Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172199;
	b=GOXkuguClYLcOaXH3rb/8pe6TCVc5rXE4htlDJjWGdgW+cMOF2UGjwz3P4yKCykpZ3yP
	 I11pOTVNkR6ocx4DgJsm6P1uDpcnhR19vineASdfoPyO9Hg21vypFNPNgjxF0gcwO/xON
	 x4Il5OWVzpOu4SOm3a7AlPj3TViHREIXgu9I3lTmjaQZvpK6mV+pmGPaJ0DaadkgjFvv+
	 64BGnTIJdpusp2e2lraRMuwlq79RokWht1hBbuN6cUZrsN3KsGYxVf5LVHm6N2bWxw9TQ
	 C4H7BKF604GT0yVDngQWdBlRamri3In00QQ/uNLPjXiOIvtIs8hPgSSe0EcH420wPmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=ZrMeLTokZx/+4406euuxnma1+9qjYH/zMwC5RsNeJkk=;
	b=aNY0MWIJ3zmlwwOW00BNVFzvRnAMURH7fJ20AYaCB+ppv5fm58Ln/Sl/DyJQT9TYPgEQ
	 X37dcKYhzL6eXi57akF84ff3x+8JCOED8Y7ax/f4VpGGYzwhJ4pxbQ0iGXu6PBma9N1B+
	 1TlMO3gC8i0ac32wiFtijZpU5a7PByAzHuoTfp45KlMXgYovRddRys5kEg2FnKMTdX3Xg
	 ehC5m5ct0zaUtrqGGeWaEVPEW3lmPIYmIunQEjTNiiT0wzJiXEc4xjUvMHHjod9kHNbwV
	 ogmlLGI2CxH7xtD58ovrBKxmrE90r5gzQTeZKiS9nCi9AjHIkgZ1s6NbC4/pIyVA4ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwm6a8Y7;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B435C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B435C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwm6a8Y7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9521142f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172197; x=1796776997; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZrMeLTokZx/+4406euuxnma1+9qjYH/zMwC5RsNeJkk=;
        b=zwm6a8Y7fJNKnvOLNyh0D0vRzOedoFYrp3n5jdTsGrdx4ZbWqp0R4oP7LPkEuedls6
         FXhtuP7SpeLhCRgHhCgvInHewYV1dLVc52ChynWo3ob8j2H5g7BXuDjgxWNdl4m+os/M
         UUE4G1eXxk/hRSq8mt0WFawWvPCga5++7GDyo5eAVdvgseAKVoOLyS0c0lVNJGW1qTMT
         cdxJR4mrmfOHij0msxYnWBGkXnoTiyFNnqFrXbTs+BhGdcSygxGTYy20wQZhWLD8gYkq
         uefmt+DiN4RMjnoiWdJa/GYcVqqvzz3QY/Gd2faFatqgDwF7SKBTr7hJM80GaO3PgsOI
         wMeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172197; x=1796776997;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrMeLTokZx/+4406euuxnma1+9qjYH/zMwC5RsNeJkk=;
        b=bb89mzdIi6361Frk7waSnBgubDXvLRaT2RTYG0D9+Dbs/eB1q4vxKSPhYSY32I1guA
         wxPNJrsD1QoChmvDdiQtIweSBmppT1PIQcyurp8nvbbHEIbap/E2gc4k7zzcHVuihZsx
         15odN1l3LERzgKPa5dVw6L29DHqeOgu/eQZdjDxefA3oCRKyoIgbs/UWXTah9jyNHhmn
         c0hmD2rpHUhCMVQtF0dkC8iFHDi3OkzsDj0wuii0apETqYTqmsi1jmw2S8/N4KX8muWA
         BD8bRXIDUll0DgIuV4Y2XkDz5UK0Epm426ZePMZxU/pjuNRLj3HfuPjo/wqodZ1nkxE1
         iTig==
X-Forwarded-Encrypted: i=1; AL+hErGDNjA3YbSQvmDExKy+Tiw5u9ip5UfJqYKWaGYb/xeaC3r7IBPFzgvI9i6Q5jcBNRzRcek+ZcmnOeBG9LA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WjK4bYah3hgJG/o0HmOAF8DTWIB5YC5wUS4nMYR5IrvbJoI2I
	8w+nQ+yEWE5OMkZkpRkpAWec1PboH5cMok9c4KjORkfnvvkhSCi6baxA
X-Gm-Gg: AZFdTZdTpty8X6CV/C8LhC7I2iyz64j/1rM0ygIw0TV/mQFi8pFdJRo1bH8ffKXvix7
	vWE5NhBBIkHfadbc1CMFsu9KifZQLWnMsQDu5Xq/6M1Lhy2G/O/3u/+n0ps5oX4QfG/GQBcC5R7
	RnH2AgUnwqe5QPIiE84S7vKk32rVJP675IAQDgzOyINgOk5XvqZL5WmObV/l/rs+r9TfIbBgB9V
	MTJdMkt8lXUwzN5A4xA4f/gB6f+vvP25ZykSqsn+zf39z4iwcXs9/QcG0KV9AZU81e/+uIjfNW6
	KPazLXCg67U03ZFYnhG9xDXlP7w5iAeiYcWuLBG1PBa0lSb1qEgjgZPHGiyIjkvQ1WVCNSx5zxg
	LuNS2kWnkaMNxOtnOHjvluo1gtx4xtZmfrRkEIlw8HKZZfjJyBsUva0lVusPF2yMARB10Te3i/w
	1jG6LEu00Z26v/G+8HmnMa992uei2BVOm+2FG2YVWM1a9YwTsdgY3mAHcZib2B6ZCHDikfWOhGK
	YsBnVcnEtss2ojjXTCXxhvsq6UzvDmUXBOledcZglFS9Z0645mIbURQxnTVbH/fcgryoQAvb+v/
	STFQXkwCw2itGOJ/uHqPZeQofKbBeW6XZxN4DSgWqJUdIImiu6pNSaJxqFX4V2lRkaqNXubwxO8
	FVpfSqatr1IyqZ/W/BB08qiQHnjvkU2+L0j1IQQ==
X-Received: by 2002:a05:6000:4b1e:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4abb46bc772mr71036629f8f.42.1796172197077;
        Tue, 01 Dec 2026 16:43:17 -0800 (PST)
Received: from [192.168.0.41] (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm70707026f8f.56.2026.12.01.16.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 16:43:16 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <51046021-fd56-48d4-bc51-25cbcd7a8a0c@gmail.com>
Date: Wed, 2 Dec 2026 00:43:14 +0000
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
Subject: Re: [RESEND PATCH] powerpc/Kconfig: limit the PPC_85xx DATA_SHIFT
 range to STRICT_KERNEL_RWX
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261201224535.1812143-1-julianbraha@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201224535.1812143-1-julianbraha@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ALSTYHyWblTUehtQs0CIGLwK"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ALSTYHyWblTUehtQs0CIGLwK
Content-Type: multipart/mixed; boundary="------------mnxk0L0xD0B5xNn0iSC9RBmW";
 protected-headers="v1"; hp="clear"
Message-ID: <51046021-fd56-48d4-bc51-25cbcd7a8a0c@gmail.com>
Date: Wed, 2 Dec 2026 00:43:14 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND PATCH] powerpc/Kconfig: limit the PPC_85xx DATA_SHIFT
 range to STRICT_KERNEL_RWX
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261201224535.1812143-1-julianbraha@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261201224535.1812143-1-julianbraha@gmail.com>

--------------mnxk0L0xD0B5xNn0iSC9RBmW
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/1/26 22:45, Julian Braha wrote:
> On PPC_85xx, enabling DEBUG_PAGEALLOC without STRICT_KERNEL_RWX activat=
es
> the DATA_SHIFT range of 20..24, but since the PAGE_SHIFT default is
> outside the range (12), kconfig adjusts it to 20, causing 1mb alignment=

> instead of 4kb. However, the larger alignment is only needed for the
> separate kernel permissions provided by STRICT_KERNEL_RWX.
>=20
> Since PPC_85xx uses page poisoning for DEBUG_PAGEALLOC and does not
> support KFENCE, let's restrict this range to STRICT_KERNEL_RWX.
>=20
> This out-of-range default was found by kconfirm, a static analysis tool=

> for Kconfig.
>=20
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  arch/powerpc/Kconfig | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index c3b6cd655606..09e6027389b2 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -896,7 +896,8 @@ config DATA_SHIFT
>  	default 24 if STRICT_KERNEL_RWX && PPC64
>  	range 17 28 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PP=
C_BOOK3S_32
>  	range 14 23 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PP=
C_8xx
> -	range 20 24 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PP=
C_85xx
> +	range 20 24 if STRICT_KERNEL_RWX && PPC_85xx
> +	range PAGE_SHIFT 24 if !STRICT_KERNEL_RWX && PPC_85xx
>  	default 22 if STRICT_KERNEL_RWX && PPC_BOOK3S_32
>  	default 18 if (DEBUG_PAGEALLOC || KFENCE) && PPC_BOOK3S_32
>  	default 23 if (STRICT_KERNEL_RWX || DEBUG_PAGEALLOC || KFENCE) && PPC=
_8xx && \
> -- 2.56.0
>=20

Sorry all, I accidentally resent v1, instead of v2:
https://lore.kernel.org/all/20261014125553.2280686-1-julianbraha@gmail.co=
m/

- Julian Braha

--------------mnxk0L0xD0B5xNn0iSC9RBmW--

--------------ALSTYHyWblTUehtQs0CIGLwK
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCaw9pogUDAAAAAAAKCRDElYPCBXNxIB0s
AP4nh3wi6tvllm6QPkvY/TrZxfpftOx9Rx8JtUK0wK+NpgEAxN3mUkb59uhagOSBdXCJoorAl0Od
U9XdToYObhNDbgc=
=zUBV
-----END PGP SIGNATURE-----

--------------ALSTYHyWblTUehtQs0CIGLwK--
