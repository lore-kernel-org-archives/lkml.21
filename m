Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211663;
	b=ljoGE2R+xOytJP7diviyugdvqS+MLCaIdTXRlKbKt7/hRyiU9Po3PB/3pGG2gshBoB0S
	 7e8VKhEySaNi6peRGu/i/SFwDEM0wx6KbVEwh/KQCVcs9zEi+Mq+Rki6I76sMm2mS53BD
	 g8wllT96iXrTXwbA0qbeOytWCQvHLfpxJftDht2QOgKa00VGEuVozd1oVyTldI6cDVjni
	 FBTMviWlN016mkJ8AF3XrSIN4e4J/Rj8Za0iozhBP6c3kMOpHD2WIlfrjyZTJbDuoVJJC
	 A4msvD3thBzRMndiT2/Fcp9hx41Dw1UIJbhhUVBSBUn/Mst6F1mc2Q0ngzE1U8wo6bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-PGP-Key;
	bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
	b=gW1kMDcSGZdIEN6ZmcxtFZFEFKUs/FAwNwgbMq7dePK0xXeKYb8fbLX/OWy6eZ7I+Dz+
	 ib8cqTgwRbCR0UKEzO8iWNWNDQqyIKnLXT5tvTNc0H9RghpVXs4JE8dL1NEd8tybi1pna
	 UpMrZHiRnKvD7BoHZIxHJ+IZ7wPdtM4bN32dIn2RkssfikUPWLrCumIX0+d/2zGJvGEI5
	 T4ZVrtZMqvwGcJ0TmpvIR/lBhNMXSVVYIC6lOyUW2lcizHOUNBl0ZJ9mEQqnkt7DwKAqo
	 R04AC8unWyrpHU0JkAUzvXQYxRM+NF6eYZiX5LGUzf5kgx3+Gw10UetDh3hxAdJO1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4CfQvWz;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6DB606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4CfQvWz
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso4765174a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211662; x=1796816462; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
        b=Y4CfQvWzguYi/FjmQ1Zi6WQCnj5nLc5Y80SJ58HsUPiGdVJLb8m3SxRUrkyoYBOPyU
         YujPvj3xnrAjyndl58VdsaWwKxeDj/d1s7F/7028Td2nDymXBzmCQbuelrhtCGVaCzsl
         pgPTY1IDn6o7x9c/g0yWEFOi9OY4N/c7ZjjvDA2LNzEqESbebzX5i0lV2K9BUkfPQACK
         tuMb2IPxZ277JzzhD9ErKGEcB4+lVbb6ewWw0nqjywa2ijD+uIj9sEXT9dR1V9NgpsFY
         pEhIKnbXpvyrqgD/wx09X82uiJ2uMAAL5CtCqI6+HAgHCX2VSVgLdRGKX7YVxwpa0s6R
         DECg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211662; x=1796816462;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
        b=GSk0p+IHIad6LJpyz5fDVZd1wLWbyofrZubNZz6/OPBfoR0mPTQnjQA/5RFGeY72se
         PNeBW81swANs5Ge4KfKytWWBteKJO0wA6J64CUeigXC2NK6+pACW5ptS3wWjIyqf2Q+Q
         1Rla6i3jVC6WuMEUvZ3yjnWuiECAfK7wC9dZwDoLDuJ6SaSuRg0Ki7fqiD19cOZv/V3h
         kBjQ/HqfLAxw/2AxXfkbrZKtisIlu3rz+4FNngLgLGfwfiLnoccOOeplVVurwun5iDhf
         qHH36oxS+jZ6Jb/tr9Fu7QTIzwdoYBVCf+Vhv0s3zNXy9lpqHvwgYadbmw+BAFcoiyK3
         9lTg==
X-Forwarded-Encrypted: i=1; AL+hErFA2J0gm5qgANM18uhLkL5Yv4v1NmwwEhGQTTDElvqYPYSF2MVpKoBGiYLU/cCRFRaIaaZMuY621B1KQZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qp/mgPnDEkaoF2J99zmFYhV4hNcWAnb768BN2s8WBDd2dkA7u
	llsF+Jyx9NRsXXm1s609TkrV0/CYwfvXFDSOOQVrnser+FLZiVnCh3th
X-Gm-Gg: AZFdTZdLp+Y/e6SGw8345sffix73eS5xckp/LzYuSxxt7F14HRt6cvsXx3V9A3lgWv8
	3r+3GE2h45aceDENSqNQKRR2U/jLX7IR6ixtMRHRP2zCFadGLL42OiSxRcNhFVkv6WNSDjyyx4I
	22l7trNHNDcyRjyufRKaJB1jxn237VloKYNXKVNMJoxYk81sC8sRr2biEhwI8EGobIldlL+qYGo
	YUGVRarGdE5IkBISg51rYnVx6smbnYB5U05wf5OyJtJFL1Nn7FXhEKoH2o+zCSc7Cko8iRGhS14
	h+UnBqwlvsyTgW6CdDuFo6ZAIH8/lEkBP3A7DHyD3lPu2s8CGReCZFAVKUoSSqC8kMRiuOcSU3V
	hokeDJ7kJjweEEmw7CoMYkU/3EKlX2mpvFpSmtoJtEZ4ExBRcjgQOWw7//h9qjRnezgBSCopCsE
	j23j1AQyvwYhZdKoSbFBeuNov0A9daF/wARMgBCPT7eFlgXj+qwX4BokVMxMPcnRXOoUGwGKPir
	9fUx8OEMB6DxEesApaSrrlmn8W6r91NPa0yx216InPokCCnDSfhr2rDcU1VhAN1VVj2Isx7TRTC
	O6jPagUdaS0h/lNMrCLFgBzfN6KT6iFh2ECpiOjRKRQYlHsu+W0SZfU97qvH8tcC
X-Received: by 2002:a17:90b:5303:b0:3b4:41a8:7850 with SMTP id 98e67ed59e1d1-3b441a87c7bmr35543642a91.6.1796211662219;
        Wed, 02 Dec 2026 03:41:02 -0800 (PST)
Received: from gmail.com (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm65285647a91.15.2026.12.02.03.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:41:01 -0800 (PST)
Date: Wed, 2 Dec 2026 19:40:54 +0800
From: Gris Ge <cnfourt@gmail.com>
To: Mattia Rombi <mattyro96@gmail.com>
Cc: Andreas Haerter <ah@foundata.com>, Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	stable@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	Leon Yen <leon.yen@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
Message-ID: <axADv8ay6IjAzhR1@gmail.com>
References: <20261025140123.12056-1-cnfourt@gmail.com>
 <20261106055710.222567-1-ah@foundata.com>
 <179620767096.34185.3417221790955648382@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Z2Z+q7R9NwzMhjQU"
Content-Disposition: inline
In-Reply-To: <179620767096.34185.3417221790955648382@gmail.com>
X-PGP-Key: https://keys.openpgp.org/vks/v1/by-fingerprint/48FD6FAE515A77B48436821C8789567B8715CEBC

--Z2Z+q7R9NwzMhjQU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 11:34:30AM +0100, Mattia Rombi wrote:
> On Fri, Nov 06, 2026 at 05:57 UTC, Andreas Haerter wrote:
>=20
> The aftermath was the same as yours: WiFi never came back, the reboot
> hung on services that ignored SIGKILL, and the machine needed a forced
> power-off.
>=20
> I have no reproducer and have not run the patch, so no Tested-by.
>=20
> Thanks,
> Mattia Rombi

Hi Mattia Rombi,

I have a consistent remote reproducer script using CSA(don't want to share =
out
publicly) and confirmed the fix of panic. And also have been used this patc=
h on
my laptop since I posted, never panic again.

Hopefully we could get some maintainer review soon.

Best regards!

--=20
Gris Ge

--Z2Z+q7R9NwzMhjQU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEESP1vrlFad7SENoIch4lWe4cVzrwFAmsQA78ACgkQh4lWe4cV
zryb5hAAy5nCsKnia7DWk+RQFccDftIu20cmprZKCtuLIDTM8kId9GEBSDMH6hNr
EfrZRGfqKI/iEBKvO6roOh1pn/knJ6LdaSGtCqvvf8yBxLyRuSeN5GJNc0xEEEL6
zhiSXJvCjMBHp71VYphV+U4E5jQJCTFYLFDVGGYLQWrUzZ1wVn6lHcbmLGU1GMOr
NrT3vcDlSpYERb1DCfK+u7plgk6esYMw+hIqG2p/bqclLs6EZbSGXcGrPxWsdeQY
GPg2slF51Pzng5ZSP/SWldD2z6Qz+teB0+Km+XN2GjBqFFDiioPwx1hjTtAaNg/Y
kvzMRzw7qDXFFxYZ3u5Qsj7c5v3J9iObG/D8/ar4xiNYNSlVz1xklAmFac31dO9D
LkDzraCxa32CI0GRZQZ7KaZjyHcUaaSKAieIITCyN0R4nCUFH/sNaNAPqdXpyZ9k
MG4xFzHqMhxqri9o7Nqda6Ls9vSlexN4Z/L/fJktBFauuH/6hwRDPhFt/NIB/Lfe
VkzjM2obk3w5tXUsptYLjd+1HFx/xPYoV7mVqeExAPWsi6ZtdWDigArZskgCfTPe
iSUCUQdfzsVQHSBAJa8NVPXZthxRjYf3pd9LdRfYrHNCvazMJRacpNB5FGUNNCM/
Ec2mxTUg80yYlkGmB+KdEKbOl1uXTSOaG3fzY4z5vWAmoH/mbcQ=
=pPaB
-----END PGP SIGNATURE-----

--Z2Z+q7R9NwzMhjQU--
