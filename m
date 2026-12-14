Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236448;
	b=Wn0rF4xqA3ENLcwkx78BhFHiyZ8r4DwiLUcqXzeVBBJUPi4XIELoRks6r7D7Uj0vIO6M
	 HAeRd97yehSwZUAUY/PDcjzCM7tSpSYbXLTuCYHFMpNVNuaiTs3Mm+Z5LvcRkrNP7WGLI
	 ZSm2rLqPmhgRN7t+T8arr1ZC52s6Ewvrqd/KdK/VFVpkks1QYV2Y/zeZxSDyLwSTv2TYZ
	 ZPDaTqvhVx2EugvWqBb5j+ZpeQTd2pl6QiypHL88FW1Mhk1VVOSfLBWXWtDcaDj9Hkzv8
	 7kJMcGwwaViivktzGZEXYVz+aPEjJrubCayGAs8TTT+mGwjY5dzK9nQfHpxw9sTDyYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
	b=KYRzCqx1Qd6Se5ljynrv5zW15vFRV5cYVGBUmu1qkMt9eFtLSowzTlLvxNfEb2Q6VWi9
	 tD/6JYKQymB+osqn6Ki9tgWn2FFvwQyJEvWgxHxX6TkgZZ3xSKFYBSETWF2epoJLD4U38
	 vhnkCzG6pPyJ+edlGkqviO7KzOfetmy/Div/OLBLKwtNl6PoK7/4bNn1FcgKavHBiaF4V
	 JUIxeZVx3Ap6eED9ViOG438NSJqKiZDGXzZ2LT2p4ib5BkzgHjOLJSChA6gKiPSQ/44TO
	 2Xuwxd+0LamzkEO803wfWoTaT+M2z8EB5ewDBrW7IV6GkIDZzHWJSVthqJQdfvhbVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNsfNiUs;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708FA606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708FA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNsfNiUs
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2300123f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236447; x=1797841247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
        b=kNsfNiUsMB8ZxeCF+hNaR0BaSHTWCmC0Ps7Gp/HEIlul+8J3SZkYQtOfcXak1HPPZN
         FqDtmR2/+Pl7iTdwDabX0lnGXjI8WizYJWKyMhZfMmgtDB2YL9FcEm3/ONtke1po1prj
         k4DBuwEjP5MtFHMERy33yyBPFzhkfKQ/awZQBulTl8c6NI4451ctFLkg1swsuANb0Mnt
         Tm7eoMfzUNR4ZmRcPGw3jjJv3eXzogwNGq9kQohROnWcrGuaeBrQlCBo/QqNO17EyTMW
         0ArDzr1bcALAZbPjWFprhpQUkkXZEujT69Z87cy3+w2yRFItFMKPEkS9/OVgILl5kxQQ
         9tnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236447; x=1797841247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
        b=j5wPMXad/QLTjXyHUnN04HBoBzEEDoYMLDAKy+cisLWDuwQxj3h/EdFsjBuHGIzKQK
         OmL6BqZIo3Js6ngJUPsfSZ0jw0d11ENDucjJDlQQulTeMkCsntRKbDchOzqYUVjCgVGw
         +qPN9oeXIpmX5tLSxrkBKcKTE7xhKrD1uVzukzO5AgqNFCsN46bNCwAZaOZQHF8Hm1XZ
         aUCqS1Q/pIuX6II1v3IQoVFbhWuq0Bodndht9UtkBEcUW9tNRmnLSka4mqVpWynRpKYm
         Tw1OfWka7LVVlRqhbtMtoRVH6ZLfNoi0hrIw7tJVl0ePEbjKiRV+ZUnU29M62gFNaN4a
         VGAA==
X-Forwarded-Encrypted: i=1; AL+hErFkQLjg0AP4gQA1p4Lwiy1aJtGYzQmOWSZ4OVxNa+bm+n6e8Ja6nc99/QQ7v9P/Yg4LTL2c/MmOcJ9knYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRliTnHiK6POFxsm6ZqDf1khvkIgSuKS2GemE5nA9xfQjCJLGr
	zSqUuKbTNkJS+v9Cn81MU4lJIfU7ESJblHth3k6TCR2alNIiZbq/kIexRF4XEhnbm24=
X-Gm-Gg: AZFdTZfytO8Ppf1iGVQo39UASbLce1bxGKjJeqiNuELk4J5dqdxd2EjD5cBbqZ1Ex7E
	ImCXu2wBxtBkwhR54cFQ5FtOoJPcDBQcxttLCngIAZkrSJczXwfwECKX40t1LzSCwzL0fWw2AxX
	s2tCF9icMy5fH0FXgvGHR30rppTIg+7MgayJV1XKDABo7CH/lrzOHhb1BXoQn8Gv+GNduj4iw/7
	yrV4o7vtkQnLQ49POap/tq5nfPGayyVzF9ElQs7kFa50187JFqgGQkSW2l4pSuuVx/QX8g3c4W+
	mHWsuoSxnxw4O0uChFndIFE7stEejUiOMC+gmr8zPYNVdYuEmG7aWl6TlQa2ZUHg9CFDENN8NYc
	RDQQtAh2QRRPLIGTPdwSf0NifYCR/ekhFpStQ4VBMw/FFekUT3nvoJPq8mE7SaEAARd6np6pnAh
	/LXRmbyKK6q/XfWpqPidyupteC51jUg7pcU/gyGAI4A7U2wkQ/7KaDInASS7IoRkSxbF1uD9IM0
	mltzTKwVJInHAjlbn6qTgGFGmT0pD+dbfy0R3DLr4+YDUy9FruEh8yiHl+f7gVLoKkC5f+ENlX5
	somzMWj95L8R2aeto5g1mwWrbEbbu5S8MZKkzOp+P9SpVA0IoZNs9+/tcZXuU6GOS3Yr++LJypd
	y2CvNNR964IigFRV6DP7JpkGiDhZDsnq1hp3vh9c1qGMKIFTJAt/h+6uS54Q=
X-Received: by 2002:a5d:5f06:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4e55b16f68fmr8661982f8f.57.1797236446801;
        Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm8561428f8f.16.2026.12.14.00.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Date: Mon, 14 Dec 2026 09:20:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Vasiliy Doylov <neko@altlinux.org>
Cc: Frieder Hannenheim <git@fhannenheim.net>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	David Heidelberg <david@ixit.cz>, David Sultaniiazov <x1z53@altlinux.org>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht, 
	Vasiliy Doylov <nekocwd@mainlining.org>
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
Message-ID: <ax-mKmMKs_F8lZta@monoceros>
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>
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
	protocol="application/pgp-signature"; boundary="5we7yi4sjrzy2e2d"
Content-Disposition: inline
In-Reply-To: <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>


--5we7yi4sjrzy2e2d
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
MIME-Version: 1.0

On Sat, Dec 12, 2026 at 11:04:07PM +0300, Vasiliy Doylov wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>, <linux/i2c.h> already
gives you the *_device_id you need, so just drop
<linux/mod_devicetable.h>. (<linux/mod_devicetable.h> pulls in several
unneeded definitions and so increases the amount of build depdendencies
for your driver without benefit. As there is no good use of that header,
I'm working on removing it.)

Best regards
Uwe

--5we7yi4sjrzy2e2d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfptkACgkQj4D7WH0S
/k6INwf/dB0znEmSFc7IdIctQCafgGZZOtTndj5vZzigoIgRcMAiAq/ioakko8pj
uKDE/LAIdlgeNP8gU8IL+iQhm9EtVBclAPUmMdi39sWZ8HhBgi0/q0q2ug2Z82P0
Z/2sYUC4WfYP930mL4LdjcLEDyMQfJQZCsEJGdtyFLqSVdxtZ5/PVNUPF+uC2QTe
XKdfVufYoeeheyaRmG4UyX6NpweYfK2tV0gh4SWFoyGIFnl4vr8vKXshRCCwPGo5
qTZFcxzf0v8/fv3gynFz4fU0QlDHQohW4KhFSxwTrfsglNFV609VQkrNxmb+hSbH
d0XXBuqXAZZ5BQo0SFH34csjuQQzNg==
=rZdv
-----END PGP SIGNATURE-----

--5we7yi4sjrzy2e2d--
