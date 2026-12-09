Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802784;
	b=c3IiRDO1JLbjzHwvJyNfEVAUtX1pE2TgJhpvBxhvBi7tnDa0EmvdiMU0Wke+l/wkwuMy
	 nirUhDDpy4VVdTEGdF1/f6NaNYeF+fjAG4mFCti324JlqlidxAUmMCBm1FmSXsVKr0gnk
	 jUJbew1ua2Pb7H7uwvu9hNQ+IXLSORqwUYswFQoafWVjlTrvKNtzdYUW6xtYchxSjRppl
	 bTFyBGCD+ZIaEWpF6d6wQ6TRuwifrQTwZ5du35hQOzC0jO+GWBR5B0ZGoguDQOijUmwSx
	 U1s4MfpnZN4n6orRoOYUq5jSeleaqBzCzMbyxzkZYV7I3UU4maWGOyS0uG2ubptNmXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SYpS1P1qxrrnvOo09X1Bouxxu+pgcq7EDGfcqQIsdJM=;
	b=XMmbJynpgDHIdrMDCIrRpz6zHb61cskBO+ETKattL45kz9ATKRFnjhrvRH5GYd92lsq7
	 Yv15/ySQ4kPXeuTXjGB56VpQnPV4a29tnSaGeJl2ahh5HuT5JS8S69n/x8xk3Yeniqqdp
	 Xhiy5Hzsp4wg6JBf1EsW3Fu5rKR17njGtWTJlgu2HT5MfM+S05NJ4SrYbA/b/UQCghkzJ
	 DXineezECWWShf6vHLKrU7BMpRITc/23ROQJOhhrDVwKnylKnAjVzmECUzroNOJdiK0bq
	 cBFDlo95ssU980MyYvhdp1qUPirIVwbcJAQCEsiOVVbKMtAkNQzKBwYbhqVyrF/CUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eHkEaws+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416D3606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eHkEaws+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso319459f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796802781; x=1797407581; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SYpS1P1qxrrnvOo09X1Bouxxu+pgcq7EDGfcqQIsdJM=;
        b=eHkEaws+zbu/l4vVeJo5lkfPLpQvoYI9+L0QwiMX80meTgXk6ZkHXdtB2RFlN5isyd
         fXdeRolU7ewRNOSPTDls1tGbwscT1G2kbcj8ax8Pl2HrNG+JicW8Xy+dGZZWFohRAgnB
         g5gl8aCJgGuX+lafRWweCkJjJJVRQU0eMUQmJhaV+wnIWF28msYFCt4ar4DAP+hztpYM
         dbxwtOKOZYQZ0uP41LL73bX0mYGUdV5YB3xR4pxjbzO/pm8FjtD70gVLJiGvth5MXkhY
         x5q1ojRJ2opFk+Niems2pd9sILuMNaoe8/w9KM5/ZI5BaN0Npzgq/bIUz8OiqhXbKwTN
         cdUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802781; x=1797407581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SYpS1P1qxrrnvOo09X1Bouxxu+pgcq7EDGfcqQIsdJM=;
        b=wcJTpqT/t4Ms4SBQCCc+8xAYgppKxonECMcq+tXWe6y7opFeKSrRzfNnYpV+z0aZI4
         33QO5dkRpnjnNkvx4qYYgIJ6rY7HQSpz7VRICSzmBMdHWjI2rhKGIG0WrHp4yjaACail
         aHpor+O2VlqjlLESfB+qqcvrstjBUn2TIRr45W3KoT6st+UwF9KoQiTvZT3srn39req+
         AKBkfUxg0YY5+fsw8PcRVYhUdQw4/eoXoFoEyNRBla4y1yrgoeNngPbEhkeLSo5oF8ZH
         p67G77MK5q1cQl4GG/j1pjEuTKuuYZaUsIgh1MGOxI/YV07PuQvg5Zw/thjL7XSKQhvY
         fGwQ==
X-Forwarded-Encrypted: i=1; AL+hErHqxJERAaUzs+KXnTZHGCjGpQIosPDXtM97i40SnexJkbtPGsFIViFsKbfPKaVPrVQwnuWDsSpMbcgE3Pk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JVkTg2rxm//plazYH0bv2ShZVuN2BjgNabfV8qLGYxagZmG1V
	s8PV5m/OSZSCUHnH2RGWU7CYVYSdYZRxxVoVW93btD3Nof/cCoRjCNMo+l3ZzgVr8t4=
X-Gm-Gg: AZFdTZfO03P7az5uINKnPjXSkorjlth+7f8aNQ8RbSD4Bhl5AzPYTu0hYUY7Bk5leJQ
	Zrvh4gV7LMfBqbH+/PJeCaeW/iE7zgfwBf5dnjG8lEkIfiFesEPYCIOz/+7K0wGKlSqig2RMSRW
	KyBz+I3wfDTpBvZ5nLqIAkWYNBr8pmg3IJBGMsUox+SzASAbusHJDFfETmQE5lJWlAgYTiWwbec
	lVNuSzPBOJyD7B+rexqmRaHChygJvqxXJFELD9nQowPtfID1vBny1l+PCS1F8mROhWaKxx6CuiG
	Y1Ga5LCu8Uup3r7t44wvdiE2SSdQWj4bEgqHQ2OsuczWfTc76XJ9rO5EucgBwKSNeyTVNhu5Zai
	Qwl8thQKQCrSiVeVmyTUphbPfy9O+7ggmLVzxofd26yFv9TBSCwVtQlQgFTqixOY21IpE3jgS9+
	6gN+x1/Hgo2dlpga4T09nLR51CkcZD0s3P17an2XPv/gUcMNIdBO6SZ/qjsNLJxR+MTwJ95PgCW
	ZHQC41D3scHRKvekggag9dhZSMBURBoW+9CFA/INDCzw0HK6EmQFxm3PoTckPILhLRPXABqCO6B
	PS5ncfUv1/g6KJ3kfp6nKUzvElvlCYFFNg==
X-Received: by 2002:a05:600c:8b17:b0:4bb:e992:1dd7 with SMTP id 5b1f17b1804b1-4bc0ed19727mr37258035e9.14.1796802781469;
        Tue, 08 Dec 2026 23:53:01 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc0edc66a1sm29448675e9.2.2026.12.08.23.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:53:00 -0800 (PST)
Date: Wed, 9 Dec 2026 08:52:59 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg KH <greg@kroah.com>
Cc: Nicolas Schier <nsc@kernel.org>, Sasha Levin <sashal@kernel.org>, 
	Mark Brown <broonie@kernel.org>, ChunAn Wu <an.wu@canonical.com>, 
	Nathan Chancellor <nathan@kernel.org>, linux-serial@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <axkHistG7qn2a3JX@monoceros>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
 <20261208144949.2562130-1-sashal@kernel.org>
 <axg1EsXcg5uv1Cud@monoceros>
 <axhXwbxl2zFsK0yj@levanger>
 <2026120938-crease-earful-1602@gregkh>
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
	protocol="application/pgp-signature"; boundary="3d26krbrxeub2zv2"
Content-Disposition: inline
In-Reply-To: <2026120938-crease-earful-1602@gregkh>


--3d26krbrxeub2zv2
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: linux-next: build failure after merge of the tty tree
MIME-Version: 1.0

Hello,

On Wed, Dec 09, 2026 at 03:51:59PM +0900, Greg KH wrote:
> On Tue, Dec 08, 2026 at 08:17:21PM +0100, Nicolas Schier wrote:
> > On Tue, Dec 08, 2026 at 05:51:36PM +0100, Uwe Kleine-K=F6nig wrote:
> > > On Tue, Dec 08, 2026 at 09:49:49AM -0500, Sasha Levin wrote:
> > > > On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> > > > > So I shoudl apply this to the tty tree, right?  Let me go do that,
> > > > > thanks!
> > > >=20
> > > > Sorry, I should have said: it won't apply to tty, Uwe is right. The
> > > > list of device-id includes in scripts/mod only exists in the kbuild
> > > > tree. tty still has the mod_devicetable.h catch-all there and builds
> > > > fine by itself.
> > > >=20
> > > > It's only needed once the two trees meet, so it has to be a fixup in
> > > > Mark's merge, and a note to Linus in whichever of the two pull requ=
ests
> > > > goes in second.
> > >=20
> > > Alternatively if one of the two commits is considered stable (or can =
be
> > > made stable) that one can be merged into the other tree to reduce the
> > > burden on Linus and the one creating the PR description because then =
git
> > > gets it right by its usual magic.
> >=20
> > Thanks for the suggestion!
> >=20
> > Greg, I pushed tag
> >=20
> >   kbuild-mod-devicetable-deprecation-cont-7.5
> >=20
> > to
> >=20
> >   git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git
> >=20
> > which could be merged into your tree and then Sasha's fix can be
> > applied.
>=20
> Very cool, I've taken this in my tty tree now, along with Sasha's fix,
> so all should be good going forward.

The history looks as follows there now:

	$ git fetch https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git=
 tty-next
	...
	$ git log --oneline --graph --decorate --boundary next/master..FETCH_HEAD
	* 0fc23d8d9db8 Fix build failure after merge of the tty tree
	*   eadf17512399 Merge tag 'kbuild-mod-devicetable-deprecation-cont-7.5' o=
f ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/kbuild/linux into tty-=
next
	|\ =20
	| * 89e9e9d94b9d file2alias: Include the needed device-id headers instead =
of the catch-all
	| * 011c25a11656 devicetable-offsets: Include the needed device-id headers=
 instead of the catch-all
	| * 019f9dc4b0d2 Move struct cpu_feature to a <linux/device-id/cpu_feature=
=2Eh>
	| * 44b3ba9aa197 s390/pkey: Include <linux/device-id/ap.h> for struct ap_d=
evice_id
	* | 5bcb6363c45c serial: sunzilog: remove unused linux/circ_buf.h include
	* | c7aad0a0dc0a serial: sunsu: remove unused linux/circ_buf.h include
	...

So eadf17512399 still has the build failure. IMHO the build fix by Sasha
should be squashed into the merge commit to make every commit buildable.

Best regards
Uwe

--3d26krbrxeub2zv2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZCNgACgkQj4D7WH0S
/k78hggAjBSfLicqCjQO8umwtjlKZ8JS5Vd7ZKXrWYjh0skU00B8kLwdcJW5+euC
uz/RmMB+q0omrsAhDH1xwNx13LQNsLlGkukH6vWG0aTlkLC0LuFgmtkS9oO8diUz
L9U4PEdvgkThG4FboUwRbW6kSEIZTXTAsaCK7J1QbaPm5cy8Vwt6VWmrLVU1qUox
zAvqIX8pVYzyCmewwtVo1Xsq8c6U1WBAHx1uIeuv4ZY3qnGOpTZ5M06DewveJii6
fMArsYjcS/Y6ZZBcetCMyDxTec1ffCGsSB9+0+RXZDNHkfeSuqbsx26htuNq7WzJ
nsxdQtg/U8FkVKmi3xgSNlgMyvaZ2w==
=y8oq
-----END PGP SIGNATURE-----

--3d26krbrxeub2zv2--
