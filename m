Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234546;
	b=jCLbIHaz6kbTbJTZGMZR9i6MhOv8foUKKGWdAsF8YVy53739VVT5dpr5T7qk0aOm5HWL
	 NBDN8vhlgk57af5NltO+oWO20P9F45Zt2Tp9T38/hbyZWBCS6vdJnSVPrx97KMs/u1hTg
	 BEIiq75lbevQStXAEyx9pPxV9yEAfjputYn9KMPL9FCXIgZNk+Cyy+YVHJ+2ZR5Zsw97q
	 FZlTHYXbfkSTJBnS5t9Xu2OMYX2HTDVYd/FBN+RSAtDmnAf+Z4Bv9UYS8PwxhZhkowJmm
	 fojZV+iAkVl4+uuohaMrHvp9Oz0gd1vbvqhAhLrUu79qeUm/dHg6fR8S+Qtcv/f7C3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
	b=EunSJ9WYRNTuQUTwnKv1ht4jZacO6pMsvm0hBSZlJe53nvOvVaSRcEtlReW0ey5vXVUQ
	 PhrCm3wuuc50FPVHAFftrBqyFp/tKcQga0mu5BlZVg8GK0uJegy+yWqZo7iUorQqxRinp
	 hnaaxcbjGVpLbzz59lP07OSmGcd0/YzhYgIAK4TJE+0DViffpx4wo9lUwKwLdlppl23cP
	 vCWNcxYcRcroVNEJ31k75JCz+ubvsGqcxr9FQ0B1JvWDgSqsmYaW9HLD5n3pRMyZFPlc/
	 VM3dTY47khsOrt8fxcChEU/0M0cxRmXZgXl3yC8qPlSmTtk+AxvYZwfM0pE0yVWjbCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WAWsntOr;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7725606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7725606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WAWsntOr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1748591f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234544; x=1797839344; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=WAWsntOrgwBRp0daVeOqBH0hrFejLFkNpOKF4JKYs8mwuszVJKPek71xqhDESDMice
         PQ5muFA91DTIpDkPyDn46XfVM3uRT90Wem3+IUO1RdHFK9wLNTne/Qld+1ZreiRy1os3
         ha6LMIVt1VjraGC0SrkobQ0wfvvljSGvJ/mzmtIBNM2QnEfqu4zQq16WlZzYeMU7BV8w
         neM4OPqeteb1EZ0i7ehskF2vDFbq9tgU9g3GBKmYWgtK4a73+qIsmGs1ScEMO4YxRBve
         n/g9Tb/XXUs8ghTfaXjsbMDLzz29INw83i0LpR0K4pPWG1PO07Y+IvWsR7BSQ1o+gAVQ
         EJlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234544; x=1797839344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=J+i8BKcPRR8SdEL4UBnGt9EvYZdHuJ4FBEGOP6eBRLPhV4zPJIMD7Gy+6FtGRfq0YL
         RR3iP9KpkE/DzGyeRCAhqtLW3ft+a+MeveEFVpHullCTZ6wEKv8NhZim3Fcrn6hAjppD
         C480djPnHAt0vWT+vIixEdOBnU2tAcChhxwlCS92DnBzcPlPMMBCKm4Vj87LOHTZUJhb
         C4/t34XtW8EO4nVI94ObEY5Gp8wcyRNdkCGj56uPZ1wd9j6Q+cNylhZuGjpM15W1ScJ+
         qRv5lrhscAFD6lt198hq7ZOf9eBMqrO9dRFBKNO2hmol+W9lWbCEz/YdlOvZwPx8y/fO
         PbZA==
X-Forwarded-Encrypted: i=1; AL+hErH1SXcgMuPGWGLOvHAZmymbmbBdtZu7oSS2DtuX5YE8MTxo1N5Iu3WIghXa1iG7JCyn7HRwqMpe457KNXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbf7vQ1LKPGaK0P++MlWQnyzOFtqgU5XZo30lsWosDhBsedSCK
	oGMOU9gozM5hfSNNaqZjLEPkkX3b8WQbWjnersLf7FtxYEF+4sxiIJCRFr1rAGs5bPA=
X-Gm-Gg: AZFdTZd03i+szFE4ebuuNZR3rCbn1qfRs6me4o2dp0FBLCPt+egUJVawC9GawCIbEu3
	txqNqIIvkxoM5/yfR5QthDf1oDR4mZj/D4M41aEIlSgTEPQ5ndm5Ef2606E/ikKl/feHp+hd9t4
	Dl2UnhYoElb6r8YtHkQqZ1INb1VuxBJoxKxFSjVvXmrEydMeg00qqw3qW1tw6p2NmGb2W3R8Q8g
	6aXiUcQcY6CASsBakPLsji4mJsHZYFFURyDAQsHyxCFCeXJqaSGb8kA0dxyagZH8g+rCKrG+SSH
	juBz7EMmoiDl8qWIfthkzVs+RYetWS+JPkhUhrzgMTQyzrTZwOC4BKIAz9c3DR3L7TG4pHMwBZr
	om8Bw3oqFZcXsXAWp8+M043E6alua5QR7+wI0ktYI2Udk/9a5eC/H4fRRW2W+D6pCUVOb4esSDk
	OClpSLGjfBRiHH3q/+TQnSV++T9c1pcNrSf6Hry7I7xrHW3UtUMGSgT83ERrnYKEY00rkUl81fE
	DFPgvybriRlrGMEMX/fJULyzZqrN2+c4YSAvVHn4NQSRPqMkOam2mtta6wPCBzKY0HN2udVSdev
	KiWhxtgqqRYdgRePWCy0VW6v7W9cthcksNkn+uxOgApYut7ZvDzoJUuDEx5leBwiLeEZnbTfXUN
	cPNMiJSg30fgcavG61FW9M5JlS1ht8uv0zmmhjg==
X-Received: by 2002:a05:6000:40c8:b0:4e7:4fad:79fe with SMTP id ffacd0b85a97d-4e74fad7d0bmr2582296f8f.1.1797234544163;
        Sun, 13 Dec 2026 23:49:04 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm8193528f8f.28.2026.12.13.23.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:49:03 -0800 (PST)
Date: Mon, 14 Dec 2026 08:49:01 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Eugen Hristev <ehristev@kernel.org>, Chun-Jie Chen <chun-jie.chen@mediatek.com>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
Message-ID: <ax-fCPykuf7e4RJK@monoceros>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="2afcedp45ecf4wqz"
Content-Disposition: inline
In-Reply-To: <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>


--2afcedp45ecf4wqz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:03:40PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already provides of_device_id (which is the
only *_device_id you're using), so you can just drop
<linux/mod_devicetable.h>. This is needed twice in this patch and also
in patch #2.

Best regards
Uwe

--2afcedp45ecf4wqz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn2oACgkQj4D7WH0S
/k4x1gf/SNq2nflZwi/gYdjGZChIn4yLgY7x0NXisbgMijPkTSSYYMBEd5tZEPTP
pOeYn3ze34fgWSXAI29KoktVEs8P0pVlkbpQMfrmwm72INa7swRbMcqh/GY9xlfI
1q23NXvqskCBA5W+SlVoo+tG/f/4y/l9kbLTyqY4hxAV7B702j6sb8CDpl2LKXOv
Ar/pr4sHJt4zS+oX9KiWfKuyhUwt8vjhDGG9MgFxBeMZbvpvCfqOGv8f8tpHFQOr
enA+FeU3PZuMC5PK/GfL3DudxafZmuVcewfoAxVv/D71gFpkWLM4S5xTkIs8w58a
FEtnvCMJLaHGRB4chduOwcJFuZVBZw==
=F0Hv
-----END PGP SIGNATURE-----

--2afcedp45ecf4wqz--
