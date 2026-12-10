Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922258;
	b=ugAKxAhSUmcweE/WH5kjRf0rZskYFvpwiB/Zp9nY43Xp63WtgWZX3FHRvTutgHY8pYbH
	 mcE/NCisxgJiB7ffEjS5+VNcAMtKbabdc7xaIP5FZswjUUaY3UCY5Be/lYCWJPSzlb3Z+
	 9wM4W93Ycy2WuvBDYGVHWLX2wSXRNwyiCHHcEUqLGaWLANSrkvIfEHZdipAvPvvaaX/Cp
	 Bcq9nP5y9xuY/SHQ8MC2uG5cegNsfWBepa9mMGVh2+r4ZmAd/5dzuKf1roHAgwZMUI7+k
	 eB+C77IhS1qtpkbPzTBEyxVwTRWUkZ8fql6cbnLQHTUBTH0Xcc6UdfbtPshJcXV4w7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922258;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:X-JNJ;
	bh=o2O3mA6kDzwQL8po57eaJcVzBT+CywLtDI5LHfnKmQU=;
	b=lKCGp7cdbLQc+5Ci02Ln8VtqKBLpV9RkAMSj9poGHmyJwjWs+OI6bobVMP8nzSdniquS
	 0kQ/rI/AC1BGujddbhuhecbKrTcvCyA3LZO3uboj0b5pF6KEG63up5BAz3W44tyRWHonW
	 MiOWCtk8YF3r4uqaLaXfjspEUkuw57Idnu/lwG96XVXY+kH8RSZCPjXvFqgSopcV5bNWU
	 PMhKJdWzkj5/xkw8E0+2Ja4burtCplT5Yg6DhWQo+vqUcWrS7FNtlX6BI9CKjon146Oeu
	 EcA9ZBWocnLWWUJ7bM4ZsB48IAg5/fEBG8Yb1sbWHDZV6rMEN1gJiaoej5oBdzsNK2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=damex.org;
	spf=pass smtp.mailfrom=damex.org;
	dkim=pass header.d=damex.org header.i=@damex.org header.a=rsa-sha256 header.s=sig1 header.b=XVRot4QK;
	arc=none smtp.remote-ip=57.103.91.201
Received: from outbound.ci.icloud.com (ci-2003g-snip4-11.eps.apple.com [57.103.91.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8902D606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8902D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=damex.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=damex.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=damex.org header.i=@damex.org header.a=rsa-sha256 header.s=sig1 header.b=XVRot4QK
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-10 (Postfix) with ESMTPS id 984FF1801789;
	Thu, 10 Dec 2026 17:04:12 +0000 (UTC)
X-ICL-RepId: 01a260e9-9ce7-7d84-ab1b-8058872a0e01
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=damex.org; s=sig1; t=1796922256; x=1828458256; bh=o2O3mA6kDzwQL8po57eaJcVzBT+CywLtDI5LHfnKmQU=; h=Content-Type:From:Mime-Version:Subject:Date:Message-Id:To:x-icloud-hme; b=XVRot4QKhMrFGiIFlTt6xfCPnIY9Kc5dUDBJ0dyR1wunFulNQ0ORP4GpY6kZshpFiVVLRgn12M6+0n+a+L9C3+m4sdnRIAQkzkC9pjCMHt480GONNPq3/5BYP32i9O+w/S0kKh3deXGqyRjCE1DJnWcyEIGLXPQI//s/ZEeXx47EELEBX+IKKSATotBMLyXtAGth+ffxYJq1TV2ZYDSxpnoOlZACrfpf0HpW+YlMTmJi9LbtHDVTRs9Fo09f/m7Xwjp2sn299Z9rbzDXJIEDWu32UeU4iOVHgt/Hwlgi3CGSc5TPGPQkk1gegnl04NE+bPV0cVLy1WArW1SxC5asGA==
mail-alias-created-date: 1762459955661
Received: from smtpclient.apple (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-10 (Postfix) with ESMTPSA id 940D61800E2A;
	Thu, 10 Dec 2026 17:04:11 +0000 (UTC)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Roman Kuzmitskii <roman@damex.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH net-next v2 2/8] net: pse-pd: Add helpers to convert between mW and uA
Date: Fri, 11 Dec 2026 00:03:57 +0700
Message-Id: <0654487A-D8CC-4CCF-A018-104BD84E6D3E@damex.org>
References: <11b112a8-eb8f-4e6e-a1c0-ca4cafc2297d@bootlin.com>
Cc: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, maxime.chevallier@bootlin.com,
 thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org
In-Reply-To: <11b112a8-eb8f-4e6e-a1c0-ca4cafc2297d@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
X-Mailer: iPhone Mail (24B156)
X-Proofpoint-GUID: DOf31jHtCTADmpn3Ch_C40JgInhf09nL
X-Authority-Info-Out: v=2.4 cv=G/WJgNk5 c=1 sm=1 tr=0 ts=6b1adb8f
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=_Rz6fQ0WGzhFMRq6gyht:22
 a=P-IC7800AAAA:8 a=VwQbUJbxAAAA:8 a=Hr6m9Eq17M1ek7nxyT0A:9 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: DOf31jHtCTADmpn3Ch_C40JgInhf09nL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2OCBTYWx0ZWRfX8D69QSqswLzC
 7TcNd4JWJTwhXeyBsGELqSb6Yk+NqlYVzfmexlc8hxUXTpl1TMsf+J2EBmVNHLls17IeGL7bNxS
 LWzLIrWRo+OM5Uhi49IGJ/mUIWM/vML3Z5wKUaPpblK4m2o3zqD2v1mYBaC2+CiJRhfBim9yCuN
 7EZkIeXMpBIbgqAsm9FXNNTI636adtBveZsE7pFNu4uy3wvp6N8bC3ZszDBQcUberTMz0QrkE9g
 axoLBjd6ldV1hhNW6dq1jEPIOoTeI5/pTd2ViM4wbjDY6X6PvHDh3/utrAbdKU7c1icSY284fKS
 TJuHJmIeQ+9PPsoBCEtO3CQ5PL8vhqWy/2R/tW13N/Bq+hoDOLUPyCDmP5qHXQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2OCBTYWx0ZWRfXzwqw3We/udVr
 d0TYc7mR5fFNjm0neGnkukowKNXZuSJDJmnNVCbycSx99UrCprbfVRu324qqYO567aZe1V6iMRA
 6l2FOxlGs7vGZcDR9DHl8r84yy1IgmE=
X-JNJ: AAAAAAABRRz/C/Ii8OOaoghF8FEgKnG8p30/aZyN1EAJ8VjSPzITrQ5A8+Z3Bvk9UkhtXZ
 2QJ9GarC4ds8Hrxk6zbuyiRbklyBplgfwD9V/lxEBGxNo5B215PPYmnp67ta+AJdtOf6c5
 5mXYWlosXRe+rvBOXzi+pQ8rbYxG8BiZ5Np6hRuPWybSztT4HEJKKnaNEATvJqfcJ/CMp6
 hGZVhd7c1/vK1bfl0cUTiyhh1050FZrw6UHGSNBVYT4a7al0bo6qlvKqZB7qazlDzAWrwv
 Y3CEhS8YEKJFPTeQf6MhGnKaZiqmAtX9DrNuwsswnglLFTvcA1IHaK7alPf0x0FOsNZX71
 Llk5+4ynuMd4zveYnYj9VDO2kNmHTjL6e4bue4TS/319AIoi4FdF/01WF5DMvUkfvmQGtM
 kpUF+sNRbTbTN0k9mQ1tG8JQLf+EIibOQccE9aATLLFdU8W1DZebVIVUKAwiFkAbncOQgY
 xkRBykMK2/ZLTYaIgYZKH5WtlHmOKJvvrTQkRfcpVfr24B/hDq3QB986USogTkl0T1ejNV
 xCkzyol3PD+3wke8xzJAIgQvGftVf1uefdVtcXbVQzVS+wlJfhMm/pzUzInvNnWwW6sqyE
 xOrRFdTHShYTNDjHGjAc5pTnvyNaiSP3MZGoG1Wrpu4Ti9kdakfmvqTj63tQ+KBg1Q085J
 9+TbCtTdChEN7qI3N6gIRZeO038JcRCeQqHOtKnsDwT0ybV6fePo0i08DvobURvkWt4wJP
 kd8lPsH1xRQs8Hjj+9xqLB2waWSj8q+XSVLNRoQIPFImoAGP4Fh/MpzHzVVX3HFBePBx1w
 ABtcyNJ7IUS+YwYOfg6eQEt6px/kXEzhEVS1dslszqx0a3X1cFI3wohEnsHcAvOUZVAbim
 2YfXP90WnR7jj0PdYeREXYIKwNY6grQk9MGf1YZ+cqeBqi0cSgqPHhuE+EttLGYiaPXIE8
 4wdpokG/rZ/LwfREY9oFFu42ZXElokLrdBjNrQJkJGlIovV7mB9PeqvzNC40gjeKOZ2ZrK
 /+qq8GOSU50cj+KrL2PySCgAbGkEY7XcLmCY4IU9i5L0+GcTILVG4vVi/4xnfmQVP+S5WY
 PYYbd8NP6IWM90ZM52a2euwPYDNo5xOr1Ko8pT4ylWH6WclD1nxxHOVi/6i+jzuAYo1Ppf
 Mr3rVyY3z0bDNA2JWs1mzH/exS+w8sXUrVxbbq5SuScSrtUpkEj/GK4yYL6t4IH2xW+xFH
 4n6hClDW1saHO4cohgb9Dvrm7ZuzfbgVgl2nTuvnGMBH9cLwYSkJHNsYqR+oV+h1Y/Vb+5
 qUdexE3lkIogcJUeLet5aTZiGpZFX+dN5vY93OkkelXev5jexc0OPhWT7hydcZ0QcSb416
 fsX2Tl3gw1dmpTLV34lQ99fseX2ucFxU1ufje600EzK6Ni1lKNJMGevUpYStwPgcqotQ5q
 LnIxy2YpY9HuaSvwLPuKbI4htBdTfzOEHXw/S4Q7aut7CR1dW7C3PsuA==

Hi,

Many devices can function at 44v or lower

There are also 24v devices

> On Dec 10, 2026, at 21:14, Kory Maincent <kory.maincent@bootlin.com> wrote=
:
>=20
> =EF=BB=BF
>=20
>> On 12/10/26 02:11, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found more severe
>> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
>> you want to address the nit picks below when you respin.
>> Low priority / nit picks for your consideration:
>> - [Low] The commit message names helpers that are not in the patch.
>> - [Low] Baseline decision: false positive, resolved later in the series.
>> Pre-existing issues:
>> - [Medium] Baseline decision: false (pre-existing, speculative, not
>>   introduced by this patch).
>> --
>> net: pse-pd: Add helpers to convert between mW and uA
>> This commit adds two inline helpers to include/linux/pse-pd/pse.h:
>> pse_uA_to_mW() and pse_mW_to_uA(). The open-coded mW/uA conversions in
>> pse_pi_get_current_limit(), pse_pi_set_current_limit() and
>> pse_ethtool_set_pw_limit() now use these helpers.
>>> The conversion between power in mW and current in uA for a given
>>> voltage in uV is done several times in the PSE core and drivers.
>> [Severity: Low]
>> This isn't a bug, but this patch only converts pse_core.c.
>> The driver sites in si3474_pi_get_actual_pw() and
>> tps23881_pi_get_actual_pw() are converted by later patches in this
>> series:
>>   net: pse-pd: si3474: Use new mW/uA conversion helpers
>>   net: pse-pd: tps23881: Use new mW/uA conversion helpers
>> By the end of the series no open-coded conversion is left in
>> drivers/net/pse-pd/. Would it help to say in the commit message that the
>> drivers are converted in follow-up patches?
>>> Add pse_to_mW() and pse_to_uA() helpers to avoid duplicating the
>>> conversion code.
>> [Severity: Low]
>> This isn't a bug, but the patch actually adds pse_uA_to_mW() and
>> pse_mW_to_uA(), not pse_to_mW() and pse_to_uA(). The commit message seems=

>> to still use the names from before the v2 "Rename helpers" change. Could
>> it be updated to match?
>=20
> Yes will fix it.
>=20
>>> -    tmp_64 =3D pw_limit;
>>> -    tmp_64 *=3D 1000000000ull;
>>> -    /* uA =3D mW * 1000000000 / uV */
>>> -    uA =3D DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
>>> +    uA =3D pse_mW_to_uA(pw_limit, ret);
>> [Severity: Medium]
>> This is a pre-existing issue, and this patch didn't introduce it. Can the=

>> result of pse_mW_to_uA() overflow the int uA here?
>> pw_limit can be as large as MAX_PI_PW (99900 mW). The only voltages
>> rejected above are 0 and negative values. If the voltage is non-zero but
>> below about 46.5 mV, pw_limit * 1000000000 / uV doesn't fit in an int,
>> and the truncated value can be negative.
>> For example, tps23881_pi_get_voltage() reports voltage in steps of
>> TPS23881_UV_STEP (3662 uV), so raw readings from 1 to 12 fall in that
>> range.
>=20
> The voltage can't be lower than 44V according to the standard. If it's low=
er than that it shouldn't be able to function properly.
> I will add a check on the voltage read by the pi_get_voltage ops in the co=
re to prevent such overflow case. I thinks this a theoretical bug.
>=20
> Regards,
> --
> K=C3=B6ry Maincent, Bootlin
> Embedded Linux and kernel engineering
> https://bootlin.com
>=20
