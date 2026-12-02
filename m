Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204195;
	b=1zMUvvIjN5E2zXrDxHmmPT0SWGCpQyvUJ8hW5pNGIKJBt8ryb6kQM2MOa7nS9p51hJAW
	 85WxCaU9tu1rcf+IxOXmwFjFyF00SS42RcNRLu4DAOfLUtlyYjI9ofyFiZr+AvhPA5AgK
	 yHecjRLHE5WxWZeU5y5qrSB4P1Ol5jD5qKkJkytorZjs5wOlq+zXo4394uYTSSbchwaBh
	 UVmxZzv5onUm/Cti+12G43NZPCqRM2a2MyRuUVSa0vPh3Scm8F8YGXPnKHCNnG/9ScSy+
	 gupRIkEJIOllTURqMKK3oJKP4GAWrPzPdqFlGFV0HI8a23FWx/uq5/Oa7GfHJJjpy8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zpMskU9XrOhUkHfrKRVBjQiXnHG8YLD5Oei+tu1DySs=;
	b=0ZqgbS7bzA5lHZmNMeDUsM0aed3dHeE6VWcwrXaCvO5k4aFZ2zZCua90qajfLMOtmSYa
	 vGnVzTTrs2og/9v7Jt5AMyRAzUZv3fVL9qnoSb1uQHE9Xhhg6C4VBd8i57iWsZ9xLJ3gr
	 rtwBwMJ/EVfyFC0k504NGN4cO72TK7cf0EksOVDdclDtjYErANdauxJFiDIIYB+5OWXVz
	 WG9Rg7RHjOZPZoOnq5mfx31RS2o83jN3eYP6OfB1sorS6s5yZf9Urs8C/JxllLA0Us31Q
	 KQVkabe62+Q7rE9wdXDwm+uBLn1S/twQxFH2b753I3KDBDuEU0JZh3f+yid8CW2GjZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BQuw1yDZ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF35E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF35E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BQuw1yDZ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb61185057so80749765e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796204193; x=1796808993; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zpMskU9XrOhUkHfrKRVBjQiXnHG8YLD5Oei+tu1DySs=;
        b=BQuw1yDZvae4OO8fPXfimAoS3R7CbH80yyGpnoKWTnjxr/eOeIXnhXRK9nFNOGDDOa
         BpyET7hzbgx3lQgSdfCPyeA3MIzTSwFTAGiSMniGnhUk5jjVBIgzoI1eamEU/PimvyE+
         uaHeyjiV2IHd7BK3kX/95bIMuVWth0LPyl4kYr+XPrgkSUTke/il1S1zuHt4II7PoCg6
         zzxyN0nGjTp7VZFKBENQxiKz0UtAMmrrs8LdoD8ciUEhwp5Uyd3g0EFQd/jrVD/svwoD
         p/vIUAdhD7AslUmZONh7YZPHH9k3aoPhFFK4Xm2w3J+wv69na/GskHnopUBY2Nq1CBGa
         pinA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204193; x=1796808993;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpMskU9XrOhUkHfrKRVBjQiXnHG8YLD5Oei+tu1DySs=;
        b=PgrNw7fx11Qdvfv9kdVGKPxeTQwWin2/tq1gO/cNTpPH+DvRszGJ5ou8zmffFd0mJG
         p7L9KjXb7rpYhOn6oXaR1CtM1foDvMINhkJzOEGpsXs0BKvNl4+z5Z/3sync5LxH1O+Q
         jLSUDQjgEi5jNl8SdEihTJFvmgDnR8c26ZQgA7gIwuD58bhRXAc3nRS57CszvKoAqZhq
         wQYGJNX30Mn37EcUufBu7tgzBzKf4ERXkh282WgRuuhQYivisvCu9DfdgnLHzfNYYnjS
         cXDGoGtBtt1obqPmktgxGrX9U/fSgNb5AXwfJtyQrLolbjFYlthJzgXgaqeh1U/gIev5
         j0Fg==
X-Gm-Message-State: APuU4Z9NcIRI1w3Nq8hT0F3Ka26GbJ7bZrlRUJntMFuJEDjj09stSSih
	1do4fplxI7pEQaWf3pgWWaIj6BY9WL0WkpT0bw9ITVpuyK/DYK8vakZWrHyLtjk5HCVd
X-Gm-Gg: AZFdTZd2qx2rAzJ1gwLfuv1T+oi/zKYTnUShm4548NqX31v75kJvV1mK2aEsEuQIuju
	76QpZ3pNs84F3beLdwrAf7YRXetPK6Y6MKNfOw+3bjhr67eli6ViFJaji/0XnNQjqG0z4vjzpYI
	xKFRROITOTz6jpYTAOgo8WAQRNiMwZFMGiqjb2BabZi0IN6CIKX9OjU1VsFWlDXwBQ+NapOBaAf
	7gJ1nUp3NjUm9enZAl9i+sQgRHXUlWyPlAMQQKKSNeKB3EW2hHw/Lihp1NCsMSiIAp/detOiC87
	JaZmORf/hlgnTOFYgZgJykIY/u/ztOGEXTV3X5FBfE0jf5hsYDWbLEqraXdroG5DYlHgSMhjhw+
	k54aO9C3+46tg0oDFeRCe5FwsZPUtHZ6+aQS1qVy3J+MRKZ69pKNbB1A6ptNG95jATUz+9uUTL7
	TTmCJxNLIKTh6ER9xP8NiOohlHPLFxjEX6hoLfpbAfzvyLTZR5LVUwzGieMM+xqaMrBygsD363a
	qcQBV1LWQjU+lE6Vm31RPEljUPeI22skI0ZqR+7iXOtHRCfceB0dBDRFpRBkVgZHKx2510Bw7wx
	WHv7yTYdoW1OpOcnB/32N79QaAZi8yNJ1VrM4hw+NonfnfAtAHgbgHuu7h34aPkxqw==
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id 5b1f17b1804b1-4bb88817d91mr818411555e9.23.1796204192297;
        Wed, 02 Dec 2026 01:36:32 -0800 (PST)
Received: from [10.0.0.233] (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm52020106f8f.54.2026.12.02.01.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:36:31 -0800 (PST)
Message-ID: <bba1b9f6b74f08c6f68e8b617a8a759e6810a04e.camel@amutable.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: extend the namespaces entry
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov	
 <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Date: Wed, 02 Dec 2026 10:36:30 +0100
In-Reply-To: <20261202-work-maintainers-namespaces-v1-2-2844db1bc43b@kernel.org>
References: 
	<20261202-work-maintainers-namespaces-v1-0-2844db1bc43b@kernel.org>
	 <20261202-work-maintainers-namespaces-v1-2-2844db1bc43b@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-02 at 10:20 +0100, Christian Brauner wrote:
> We've covered all of the namespace infrastructure over the last
> couple
> of years via namespace-<release>.* trees. I usually get all patches
> but
> some I get forwarded by Andrew or someone else. Add all the missing
> pieces. The include/linux/*_namespace.h glob also picks up the time
> and
> cgroup namespace headers. Their implementations stay with their
> respective subsystems.

Dear friends,

>=20
> While at it, add Alex as a reviewer. He's been working and reviewing
> in
> this area for quite a bit and decided to help out. Make sure that
> fsdevel is Cced on namespace patches as well. We by far have the most
> overlap with this stuff.

Thank you for your trust, Christian. ;)

I'm very happy to help reviewing stuff, especially taking into account
how much more submissions we have these days.

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

>=20
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> =C2=A0MAINTAINERS | 23 ++++++++++++++++++++++-
> =C2=A01 file changed, 22 insertions(+), 1 deletion(-)
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ca6d3e9846a6..7ac6f8b878b7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19253,10 +19253,31 @@
> F:	drivers/net/ethernet/myricom/myri10ge/
> =C2=A0NAMESPACES:
> =C2=A0M:	Christian Brauner <christian@brauner.io>
> =C2=A0R:	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
> +R:	Alexander Mikhalitsyn <alexander@mihalicyn.com>
> =C2=A0L:	linux-kernel@vger.kernel.org
> +L:	linux-fsdevel@vger.kernel.org
> =C2=A0S:	Maintained
> -F:	kernel/pid_namespace.c
> +F:	fs/*namespace.c
> +F:	fs/nsfs.c
> +F:	fs/proc/namespaces.c
> +F:	include/linux/*_namespace.h
> +F:	include/linux/ns/
> +F:	include/linux/ns_common.h
> +F:	include/linux/nsfs.h
> +F:	include/linux/nsproxy.h
> +F:	include/linux/nstree.h
> +F:	include/linux/proc_ns.h
> +F:	include/uapi/linux/nsfs.h
> +F:	ipc/namespace.c
> +F:	kernel/*_namespace.c
> +F:	kernel/nscommon.c
> +F:	kernel/nsproxy.c
> +F:	kernel/nstree.c
> +F:	kernel/ucount.c
> +F:	kernel/utsname.c
> =C2=A0F:	rust/kernel/pid_namespace.rs
> +F:	tools/testing/selftests/filesystems/nsfs/
> +F:	tools/testing/selftests/namespaces/
> =C2=A0F:	tools/testing/selftests/pid_namespace/
> =C2=A0
> =C2=A0NAND FLASH SUBSYSTEM
