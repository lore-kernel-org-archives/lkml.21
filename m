Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373420;
	b=EP7nWqzOY3WmI8CVrSJ5MkTJV8RfS19GjBk8j0lgNMr5atTJDSUsfhat3EiCuwFvkY5A
	 /c2I3+RUy9KzTecxjeyIJvK4gs0J92dwfTAzaygHLgj89RwgqIGgc/Pm+AaygVP7gqBma
	 a82BwlRpsRBQaxyfzpoR4PgMVKOZPKEZ6y8Q8unHRjD8A8bYBYvdJHtjcIdGDRAfYa/w6
	 RbI05N2Rt4qQvURxFUlpledUNkJyyTVx91PpjEKTF0JyYKajeZGnwqwKch6koSpy5LfqC
	 L6MGSo9TnaFPDlDYiJu4Rgu57Ebkd3OoPjJ4TMB/H3YQuBJH2rsh7yuEJ0omjW+qn1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
	b=zcZMC25cCBXcCXigh5oZZtJ65+PGzsqR2UfLkuI9bVnwfz7bZuSjAnOcJk/a8lNFczeE
	 ujE7Aa+hXBxIyq5UWWtAVXqTsmnxMwznp95FQFg82rBCplvDfUK+xh4jfatrvOc7RtFDv
	 c2Z5+8S5BcrEGASG0CMgeoc25nM3F8LqU6cZIIPNTf5UooUB0doa7d48EjAUMyErVmjoo
	 M4zUgnj53tGQKT6KXAl1n/Z6XiJFNGdn9gkt4ewjg7y+1lpNlS2dhrLyPBrSNc2JTE89n
	 eQvRlLwlRmpZZm0mJxP9H1BmYP/wCs2rSge281kCeLvSiCUdIAe0ZLY8imHIhHPe0sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nb07k+YX;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481D2606A68A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481D2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nb07k+YX
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso4785385e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373419; x=1796978219; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=nb07k+YX+g+SCtN8/fgQRtyzg5bvPLpkaoNsFhzMlimwkhaSwrYC+fs0X3yLfV+f7c
         izUtHpGsaad7B/Yoaz+TDWKO8xD1y3OLYqNP3cvNkC2het9bz+btOthG3obdP1cRMQUc
         +xyQESxgGXNfET8FjzUlSGeL1rqqxH0VKxmhlEeQFuvcsnCG+On31YZkRoZW5LpR8Ln4
         HMu1KFbWlrsz8HC9qIVMeQTweqXg4zHIsJM4/+qZNdP9dN3tWAeDSf4XvV1QXXQPIC+q
         vP2iL7UiJPybLCwjBEdvNuBAZaaYu/ae80mRc+Ayt8H2AVVS9WcC+EAH93OcZmATT+hy
         3YJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373419; x=1796978219;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=PdIF4KbXi6AfNefryy7oj1uE5dPh+j9dQtGJbA5an/v9q21v+sUrU0fxxiPs3GvJcZ
         GkTMePn0NubNMNAdU4T+2vkO63JcdJLMUO1BuKca0n2xNyMopcuBeCAMisCS8NSRJ9te
         SMD8N7LDnr4JQNJNhHQZzOtGxH89mc9MgL4JF+5ZXuNEOVenORacODhhiZp/c1it37cs
         nO8M88AMrfDR1cGQNP8W1JVUDPweL+0OL90MLAADD4fD+KiXQDqiC4AzcbDvfKjiKQvT
         i+hTu2RyVbxB4XTZ+rUP+se4ehJ0dMsU4czTH7pT41pYc7yyiIZzoJNJ/LtkAnfEpIMl
         Dinw==
X-Forwarded-Encrypted: i=1; AL+hErER+Sfy5hU9WIxeoKwihZVuwxE9CvUdn78dWHovmznZQtP3CiDyOdkNcCL0gWg+M+2tXG7+W5a6wXrjxT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pHrGoXndLLlYx2Npq0tKmcfyzo9JZ9qCEmZOGTePnl4EzqSO9
	9tpOjWDLEwr6/ETG0utSLtaBTFvohhITaNjnMC+rEpiUDux+67ZYxi3PF73UBQYjsaE=
X-Gm-Gg: AZFdTZftNDpafhbc/J9T4VugKaR6xL+azdK40WwtB5lQSGrXeazcbF319yahNoycSfz
	iaRnRB4FRZQzg7EvA6h6j0GJS21zsY7vk6JGr+FlBQdVB/Z/cZncOKFuDX7FVSIeTnCWbEml/Lf
	304r5Olvi7KPHfvGiaAW6r7v06m7OLW951w9mHMX/X3blX79XGqy+b1wn+bgymB4ZYN8xfPNvyi
	Wcdv8lJqFS2cPeb4+wX2s7uNBpBf4sCMNV/VUKsamnCdNB8BDU1f5eU7CiO+naeo96ktRpWrStj
	GDOWXBxnvlQMAOOKzeh5GnFgnxxINS4ImDRP3h/hM9rtZseIiNFVfp4pcobdkrWpY9qfPWYxwQH
	iStkVmKbqxFqUb7fJmgb3OLBUeZdPtprvfqAfqHzIHoIbRn0MS+YfijTSQ+d4u0KopMsWDTcTxy
	J0x9Q0iT0/Jff1R6/qKfqCUqnvXjpxJx49+FC6ZP+6kFLnRUG/HHLs/OJucAgmA/CGi785R3czu
	X/lwI26OvpCJ82GlENHzp7ce/s9Efdo7NmADWBx6YGpmNXmdafGZ6XhISv5ckha+SNbzfs9ND83
	EO9rRGW5mimV7f08D6xrHT+/1K81Ko/8qUxlejebsJw70pBCzoGbAJIPGI9s4XawOIuuhRQQkYe
	rY2uVkbJnkVmHsnimAkcDlP1wHNrIV3tCJ4fy
X-Received: by 2002:a05:600d:6504:10b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bbeb8f5c3amr14296405e9.31.1796373418874;
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe008d0c8sm148663235e9.6.2026.12.04.00.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Date: Fri, 4 Dec 2026 09:36:57 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ6qLFJPySgt3mT@monoceros>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
 <20261204074328.3741080-3-jeroen.trappers@gmail.com>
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
	protocol="application/pgp-signature"; boundary="uemn5qygu43v35ps"
Content-Disposition: inline
In-Reply-To: <20261204074328.3741080-3-jeroen.trappers@gmail.com>


--uemn5qygu43v35ps
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

Hello,

just after replying to (implicit) v1, I found this v2. So I'm repeating
my feedback here to make it easy not to miss it.

On Fri, Dec 04, 2026 at 08:43:27AM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

Please drop <linux/mod_devicetable.h>. It's not needed here as both
<linux/of.h> and <linux/platform_device.h> already provide of_device_id
in a more effective way (that is without introducing many unneeded
*_device_id and thus useless build dependencies).

I plan to drop <linux/mod_devicetable.h> soon.

Best regards
Uwe

--uemn5qygu43v35ps
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSe6UACgkQj4D7WH0S
/k5awQf/fKLZI1rQNt0/iQfSA18Nz83w3xdUGv9PSVONfAOGqri6De9g7RM15LHe
tJGsBd4ovAxL9NURvR2Crc2T3LMQKxEp/jovKMhhZyEZf9sNJRPatz8AnaR+WIRI
wDV0MFg8IkwwH4N61Ky9YzQPmu0z0sqok7RpnyillP9OUPs48STbUNAO/gVjppxm
bWSVpZvXDZzJtRNrEh1+pxb6VC75FPpynZlSG5LOZsDKJt5moJIA9FcMpgEiEOL3
NVH1zdP7uFfXM3npb/hoNzy2mdOD159re6SpoZS2IMMXMVIPXUrG/hFv/urIv5yE
CGJBdupq9x5qJ46NbYcWJk2q5135CQ==
=BwE5
-----END PGP SIGNATURE-----

--uemn5qygu43v35ps--
