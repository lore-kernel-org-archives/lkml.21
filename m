Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829945;
	b=PBNpzzu/TM/P85k0AzBWXGCTyaZJHE3qVLydLwdbwg+sPY3vTbBv/UMMWFJe+//skVSW
	 RJ0Ej01Mv01to5h/WvB+EOtRL3QWLKfNRXVHBjTCL7j21eFYJiVwaSEep2r1iyO2ynelZ
	 ijndAhb8Fsbolnljg8o9PAi9F8fj5hMGhVu+Zps3E6FTwpqQb9V1LxKPKOGWy/GRsGQ0K
	 rwnPpJZp2Fx4Q9y6cMQ0kJu+cyZKRaL0EOY36XTFb6AIcbov2ZIpxnWnAleN2b7UAdctw
	 jAXgmwUgdJErHRG5FEZQ2wX/REEtaBvRLTxyMbOYyBcIdkO6LyzPNm+u6ej0OD7TpNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829945;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=mmbu+AZQqlzBjVm3/uPHAlFR9xl+XySRjMD4wUu+0G0=;
	b=llArQbD05o88r16o2wGaNGHUNns7C1GqicmVHIbPvczPWlV+uYFIbwD+iYeo9tazW1BV
	 8siYLZEQuPzJaZo44Du9DXOq/kURZGRK2ReFFbdBhmFDhkdfAXmhmg+6Ag82ie7cEHROH
	 Ult6l38tAEv47DSJtFdohXMJ1cfSqlr/A597hFcWACZAMkhhDiYtxQ0yxQX61J+tPxxkS
	 VjI0L1r59HwLPs/qN8tnNb2x2HBvfzcK7gccuqzX+QoLfik5Uv61n2R1KbMWD+m/hLiWY
	 meaUy+srosax/puOt4OUxPKKeLoe64rs0cdlPhHAu/LLJrXrZ7o1rkghmG+uZSkRU4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YjlkXSCu;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E9D606A33B;
	Mon, 21 Dec 2026 05:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E9D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YjlkXSCu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797829936; bh=mmbu+AZQqlzBjVm3/uPHAlFR9xl+XySRjMD4wUu+0G0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YjlkXSCu5ZMjC1IUG5fWTwrX+eMnO36bATHBuxmTQqHqwc/3O2rfrP6rgltSr6ZgN
	 dIUJisT85fiM2Cl7HDmRlOkCeE5VpKmH3SQt6XQYA8N9hfcm/0mABekEPjd6aP9nw0
	 96aNRMXGRet9BDovCuSosKhPhVU3ko9RDxbc0+H8=
Received: from [192.168.123.32] ([122.191.224.171])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 30D3CE9D; Mon, 21 Dec 2026 13:12:13 +0800
X-QQ-mid: xmsmtpt1797829933tjfwaq916
Message-ID: <tencent_1E02E7525900420AB58948074456FC44B309@qq.com>
X-QQ-XMAILINFO: OQuKHW73zh5ZSZRaDVr77EdNn7dn2p81guzbk3S0zL/HFfHYOfDIwhFJOZruzU
	 jSIQAFk5ifPXTyVOf6hntj4JJiSmI0GPDK4Een3CnyIgtYeOg/jCinahK+IQpQ2SmXZp1aQCwmj2
	 xN8qduA2JDKMjFLJuX+nk+rTtXW9uhlwA/jmUphfEB3qpoNucbIMKTt6Pn7edcT8OsFTgX6JnMTW
	 oPEusk2phPalLbGkVPf5Vr8M7Ng31E/eOb2DU6JBWZGTf3MZ5smb8P/H3WQBhr6JrOqod3vQTmyW
	 6wpwXJ6O+nUNh9q2Hq9jhfHtkP40cTqGnToQ6/F/UIkSL0QDGSeO4Kj2It4xAEsdW1WIP+h2X8av
	 wPLOKFgEO3xWhyOBW203wDZZZgIEeKeolX0PUinUf0LlRx9nmHyuYJoVD8Sg1tdDYzGKT8L/iMVS
	 DISNoiZGIUXsaINdTHlArSglL4hnvjBRy1d24KqZN6UovPiVF3MgRimSDgFpDin/LuKDnRdCxS0L
	 +kdwdtBhogw25rCbizBPmiF3TY64Fs0ejypnEkod2qBBiBz4DkGhqLaDpwL276davKLp3YuJ/mHX
	 lHtCSHKNmVmTeVKIFyhJMQ2wwJf5bkzmUGcC7piPEdenVhvhIiYftZ/SKWYpTo7O6Mo0d9yCxKuI
	 +SeKX+i5lYn8JofLvEhQ9IuMWVLHliT/E8hOagfbYEKTfbPur0fvu1OuZ7wgcvSKfgGpyaAb8VC0
	 89i/WDi7wgqe/k8nmWyf+F2GG2sk+7qxdbenYkjCzu1yci1k5WyC21LjmdwiTcCA03vzmA9odXji
	 UrPoDzhgCKfGC3ogPBo+pVJTT0zipiEspHpUeCORhtVJHPrOC147is+WmNLIg6zTu7b3HKoMlf8m
	 Ub5ACMGXM7wLUvQES6Axla0smnKXqWs0/bahA2vZuuTDz0XTTpKVtK4izNV/X9A6FbT3QKf+Z2Lz
	 h/clh1cn+6P0JeDSCybM9yTSmo9FqmQMS8H1yI/8o6Lt1rjzDG8vpfBlMcZN0DuryFims8orLVA+
	 HlxH7MAAwfg7Sd0eN3V5xWtnlxS6BvUJGooO/ipwddHXTxVhiD6dFHS49EZnULdttuD2ho21gzgu
	 G+OpIdbodRs26WZCY=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: NanamiKite <nanami@yosoro.hk>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siratul Islam <siratul.islam@linux.dev>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: imu: Add driver for QST QMI8658C
Date: Mon, 21 Dec 2026 13:12:05 +0800
X-OQ-MSGID: <179782992534.59538.15508066079222482220@yosoro.hk>
In-Reply-To: <20261220180637.5c59e2cf@jic23-hlaptop>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-2-9fa5c570c5ac@yosoro.hk>
 <20261220180637.5c59e2cf@jic23-hlaptop>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jonathan,

On Sun, 20 Dec 2026 18:06:37 +0000, Jonathan Cameron wrote:
> > +	regmap_write(map, QMI8658C_REG_CTRL7, 0);
> > +	regmap_write(map, QMI8658C_REG_CTRL1, QMI8658C_CTRL1_SENSOR_DISABLE);
>
> See below. I suspect these want to be split.

Will split in v4, see below.

> > +	/* Enable auto-increment and clear default big-endian bit */
> > +	ret =3D regmap_write(map, QMI8658C_REG_CTRL1, QMI8658C_CTRL1_ADDR_AI);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "Failed to configure CTRL1\n");
> > +
>
> I think this also clears QMI8658C_CTRL1_SENSOR_DISABLE
>
> Which means that any failures after this point won't set that and will leave
> the device powered up?  If that's the case the ideal is probably to split
> the devm_add_action_or_reset() call into two parts and call the one here th=
at
> deals with this and the other one at the end of the function rather than the
> current unified call after this function is done.

Good catch. It is in fact cleared earlier, by the
regmap_update_bits_check() ahead of the soft reset, and the reset
itself restores the powered default too. So for v4 I'll split
qmi8658c_power_down() into two devm actions:

- the one that sets CTRL1.SensorDisable is registered right after
  clearing it (and waiting t0 when waking from Power-Down), so failures
  in the soft reset or the CTRL1..CTRL7 writes also return the chip to
  Power-Down;
- the one that clears CTRL7 is registered right after enabling the
  sensors at the end of qmi8658c_chip_init().

The teardown order on release is still CTRL7 first, then CTRL1, and the
unified devm_add_action_or_reset() in probe() goes away.

Thanks,
NanamiKite

