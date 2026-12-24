Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144231;
	b=hU4y6RTEp08DuKO8dpy4enIBljW6kSWbWQZC79V9vJAcJba3wKowvtAfKo/HywulvILC
	 K9Y46QNdSEylXZL83klia4P4MitUzxbRD7wkyND4Gzk3y0Dy4nN7IgxuJXxWX3tpsEXAV
	 P2nEuZopNxMktwpdqw/0zJmKjkOHbMDm1Hngg/jUIbdyOfXsIVeO7ocWVt0xBGxS/Qb+i
	 GkP56XxgtJngOOXEas7R06eb4dhprFNWG1Uy65d8WxlpK4p5MMYWPjRAvnX9Bzz2zpykI
	 +r868UrHx7FRnTfflFxdH+6qg0LjSGTiJc+RdX/GclARl4NW3shGIZfWlfQeEE0r4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WGzu4pQqmdF5BvPe2yh2bCIaMHuuuzM0q+t8nwa59uU=;
	b=PyQvs/eGuKTgU4qzYF7kbqGIavWaG7GbucsPRUT1LxGnI7pGYgBYUnoe9XIZnA/J+Dec
	 /A+JH7KUcMPQt3M+dkVjnDmzcY2n0k5hOhs4Zeuu8b8mKBPzNHa/35rI6EgCAwzy6pNxt
	 sE7Qh/I03vinnszcxDOEI2DRMR8UKxpULJ7p+Ld95bj5NNgyWJ0MsEWblpcmjX0vd1AWy
	 3W13cfgfeDYK2MTkXHGQmoo4PGQYlHsvxbAJXrmKRu2dkDNU0FPn5hqbtJ4F1LT6Bk9/M
	 U5pQ8yoFY8Ug4CXKvMoCZqmi7HmGsnm6ChnCcUExVevm/R74GEaq2xYCxERKTeFRscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnZf8+It;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240C6606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnZf8+It
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92661384fa1so3231256d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144230; x=1798749030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WGzu4pQqmdF5BvPe2yh2bCIaMHuuuzM0q+t8nwa59uU=;
        b=cnZf8+ItfAsuoBFK9BuMhx8PxMrVJ5/p7cSxmkpzrqvm6QNZfR8HYP279J75PUZVxt
         w39L2fOEXiM4oY9G67K6gmTJ7IwlEX/5XLJjiYXSQPRFYWRpOUEPNRHqp2UDwDewlbOe
         YwTOu8+2yQvmFdhwE9EaqgLWLlbp2risTfDjj+FPBviL/2GP36z7mLoB5913dtHkKDTn
         GkG5bLl+xz41hlci35fIrWR/dwtk4BCuh3iQq5MDe1qmKzNY8hHIYznjoSyz4wIyUFgy
         6v/PqlEPYr6P+I75NKceW6SpBeLt//jms5k9/oSCftWgh+mn+vcXzj9GvXRA9Lm1vfB3
         3/LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144230; x=1798749030;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WGzu4pQqmdF5BvPe2yh2bCIaMHuuuzM0q+t8nwa59uU=;
        b=yfWuraZx54emQ0T1aKWalwHQeuBX2rSkYAdK3B02c8xotNiV6d/aQtjH9nHg+MqZI8
         kz0X807GmVkX3Nvope+F5F55qFTTw62A5wQiRXt+SUe4irlUV9mxWK3VpQJGwGTtqM8S
         RluaIO8DJS2OI7LZI+bwHi9HgvotZQZMTuSARzm8dpBNcUyVQegp8vkXdX3lsC8Yc9kC
         0tkVRsnwPo6s4OTDDBbJ449AxWbeKe4qu4/JUVV06Z9bsLm775SnQVk39Ebdyk159Lu2
         ACdO77GIsaVcEsswMjH5A3OcbxRoEWjfNEXY312+jPtburojsfhVUaBiY9D0q+iSTw6P
         ZFlw==
X-Forwarded-Encrypted: i=1; AL+hErFHVxrXpOl3wVRd89Lxhvv8vgQ8AamYvmyGNfyK7r0I+y9l+bRfU+Z9Z+3eMvjKoD2IkYEhTK4OcIDboFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE39w//mSZaPs4YshjrRPaGj10ccn62ZC+dYtuFzZmyTPeyy10X
	SyIcimeEpRZWlTf/E6Z8vIzT8ZtlB5Vpqn19lNYG443SCBKkRPjpYkwRpHYaAsx5
X-Gm-Gg: AZFdTZcVc+8XNoVNy2dQvh+A3cnH3LryY4GV4H51evjKdbpO6Oq/7ZFajHzzCxGZZii
	v8eXDiFGIaYVR/toX2cMtDtd0wt4GnQd/7N4tiNYJfQ0/2aurLHS4iBxGgXBPfP9fyTxkwURFQ5
	7I0LWpP8RjwIdmDi7PKnARXiI7ValDeO+mKFmAWxwcvlaIPe5xANQ8NUEmhCA4GABvlIm2yUQ7e
	/BsaD59+qLEFywbSHrndlKDIlisEarO5u0zQeI5KBtYe2RSTt0HZxoCdiD1esSdOPHQHVDdjVAg
	bmO6g3gDZk7jVk0KJ40QH1ojAKBTmwGQcy9rDKm4VvTPOggbgEmiSBesKZpRpF0KksYedZef/V6
	rQ33KpnjcvHHGXPFnes1+R+ZRhrOdHOr5J1Ub15/yRmXtec3WwQ1Gs2MX+SDhyY4DavbcQl7L5T
	WQAPXGtKdEMx+Qmh62PideyMXarFA56Mdj5+0lHy4yQqGGzkdiWcQHX8dblaqPodF5UkABD2RMg
	rSCkTF/TswHH1V80UpYTtyOHosaK53uiMzo8TJEOLb0Ioh8HxXNX0Ig/CTebve3m0ZxVpXG63b5
	4WIVHyduJgbTuRGUOBaY2QNjKMmKDxXotDwNFFOQ3kSq8DJKohvVq2vkHVVPYQ4DDashxANI5U/
	W5vfs
X-Received: by 2002:a05:6214:20ef:b0:921:4321:f5d6 with SMTP id 6a1803df08f44-9249d050ce1mr195459206d6.34.1798144229857;
        Thu, 24 Dec 2026 12:30:29 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92499e66774sm93585816d6.44.2026.12.24.12.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:30:29 -0800 (PST)
Date: Thu, 24 Dec 2026 20:30:22 +0000
From: David Laight <david.laight.linux@gmail.com>
To: kernel test robot <lkp@intel.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, Christian Borntraeger
 <borntraeger@linux.ibm.com>, Ilya Leoshkevich <iii@linux.ibm.com>
Subject: Re: drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf'
 may write a terminating nul past the end of the destination
Message-ID: <20261224203022.42c6192b@pumpkin>
In-Reply-To: <20261224001953.pryeQyus-lkp@intel.com>
References: <20261224001953.pryeQyus-lkp@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 00:21:52 +0100
kernel test robot <lkp@intel.com> wrote:

> Hi Steffen,
>=20
> First bad commit (maybe !=3D root cause):
>=20
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.gi=
t master
> head:   e6b0eb46651d498776aabd3d00e438187db6f289
> commit: b290b5bff8505b0eafa04684b10c50cccfc64013 s390/Kconfig: remove PCI=
 dependency from HAS_IOMEM
> date:   2 months ago
> config: s390-randconfig-r2309-20261223 (https://download.01.org/0day-ci/a=
rchive/20261224/20261224001953.pryeQyus-lkp@intel.com/config)
> compiler: s390-linux-gcc (GCC) 10.5.0
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archi=
ve/20261224/20261224001953.pryeQyus-lkp@intel.com/reproduce)
>=20
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Fixes: b290b5bff850 ("s390/Kconfig: remove PCI dependency from HAS_IOME=
M")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261224001953.pryeQyus-l=
kp@intel.com/
>=20
> All warnings (new ones prefixed by >>):
>=20
>    drivers/mtd/devices/mtd_dataflash.c: In function 'dataflash_probe':
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~

These are from a load of inlined calls like:
	status =3D add_dataflash(spi, "AT45DB011B", 512, 264, 9);
when the compiler knows the size for the %s.
(Quite why they are being inlined is another matter...)
There are other calls when the string size is unknown.
The entire stupidity of this warning is that they are much more likely to
overflow and and the compiler is entirely quiet.

Using snprintf() will stop the overflow - but gcc will still bleat.
There isn't a simple way of telling gcc that truncation is fine
(or won't actually happen).

Currently gcc doesn't know enough about scnprintf() to perform
buffer overflow checking - but that might get fixed.

Regardless this should be snprintf().

David


> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
> >> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may wri=
te a terminating nul past the end of the destination [-Wformat-overflow=3D]=
 =20
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |                                  ^
>    drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betw=
een 18 and 25 bytes into a destination of size 24
>      640 |  sprintf(priv->name, "spi%d.%d-%s",
>          |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
>          |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>      642 |    name);
>          |    ~~~~~
>=20
>=20
> vim +/sprintf +640 drivers/mtd/devices/mtd_dataflash.c
>=20
> 34a82443b79dcda David Brownell      2008-07-30  617 =20
> 1d6432fe10c3e72 David Brownell      2006-01-08  618  /*
> 1d6432fe10c3e72 David Brownell      2006-01-08  619   * Register DataFlas=
h device with MTD subsystem.
> 1d6432fe10c3e72 David Brownell      2006-01-08  620   */
> d89299428062708 Greg Kroah-Hartman  2012-12-21  621  static int add_dataf=
lash_otp(struct spi_device *spi, char *name, int nr_pages,
> d89299428062708 Greg Kroah-Hartman  2012-12-21  622  			     int pagesize=
, int pageoffset, char revision)
> 1d6432fe10c3e72 David Brownell      2006-01-08  623  {
> 1d6432fe10c3e72 David Brownell      2006-01-08  624  	struct dataflash		*=
priv;
> 1d6432fe10c3e72 David Brownell      2006-01-08  625  	struct mtd_info			*=
device;
> 0278fd3fa34fb02 Jingoo Han          2013-07-30  626  	struct flash_platfo=
rm_data	*pdata =3D dev_get_platdata(&spi->dev);
> 34a82443b79dcda David Brownell      2008-07-30  627  	char				*otp_tag =
=3D "";
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  628  	int				err =3D 0;
> 1d6432fe10c3e72 David Brownell      2006-01-08  629 =20
> bf4afc53b77aeaa Linus Torvalds      2026-02-21  630  	priv =3D kzalloc_ob=
j(*priv);
> 1d6432fe10c3e72 David Brownell      2006-01-08  631  	if (!priv)
> 1d6432fe10c3e72 David Brownell      2006-01-08  632  		return -ENOMEM;
> 1d6432fe10c3e72 David Brownell      2006-01-08  633 =20
> ec9ce52ef8f8496 Matthias Kaehlcke   2007-06-28  634  	mutex_init(&priv->l=
ock);
> 1d6432fe10c3e72 David Brownell      2006-01-08  635  	priv->spi =3D spi;
> 1d6432fe10c3e72 David Brownell      2006-01-08  636  	priv->page_size =3D=
 pagesize;
> 1d6432fe10c3e72 David Brownell      2006-01-08  637  	priv->page_offset =
=3D pageoffset;
> 1d6432fe10c3e72 David Brownell      2006-01-08  638 =20
> 1d6432fe10c3e72 David Brownell      2006-01-08  639  	/* name must be usa=
ble with cmdlinepart */
> 1d6432fe10c3e72 David Brownell      2006-01-08 @640  	sprintf(priv->name,=
 "spi%d.%d-%s",
> 44ee998db9eef84 Uwe Kleine-K=C3=B6nig    2024-02-07  641  			spi->control=
ler->bus_num, spi_get_chipselect(spi, 0),
> 1d6432fe10c3e72 David Brownell      2006-01-08  642  			name);
> 1d6432fe10c3e72 David Brownell      2006-01-08  643 =20
> 1d6432fe10c3e72 David Brownell      2006-01-08  644  	device =3D &priv->m=
td;
> 1d6432fe10c3e72 David Brownell      2006-01-08  645  	device->name =3D (p=
data && pdata->name) ? pdata->name : priv->name;
> 1d6432fe10c3e72 David Brownell      2006-01-08  646  	device->size =3D nr=
_pages * pagesize;
> 1d6432fe10c3e72 David Brownell      2006-01-08  647  	device->erasesize =
=3D pagesize;
> 17ffc7ba6d7ea68 Artem B. Bityutskiy 2006-06-22  648  	device->writesize =
=3D pagesize;
> 1d6432fe10c3e72 David Brownell      2006-01-08  649  	device->type =3D MT=
D_DATAFLASH;
> 6c33cafc794d07c Haavard Skinnemoen  2006-11-29  650  	device->flags =3D M=
TD_WRITEABLE;
> 3c3c10bba1e4ccb Artem Bityutskiy    2012-01-30  651  	device->_erase =3D =
dataflash_erase;
> 3c3c10bba1e4ccb Artem Bityutskiy    2012-01-30  652  	device->_read =3D d=
ataflash_read;
> 3c3c10bba1e4ccb Artem Bityutskiy    2012-01-30  653  	device->_write =3D =
dataflash_write;
> 1d6432fe10c3e72 David Brownell      2006-01-08  654  	device->priv =3D pr=
iv;
> 1d6432fe10c3e72 David Brownell      2006-01-08  655 =20
> 87f39f0493edf70 David Brownell      2009-03-26  656  	device->dev.parent =
=3D &spi->dev;
> 004b5e6031f4e9f Brian Norris        2015-10-30  657  	mtd_set_of_node(dev=
ice, spi->dev.of_node);
> 87f39f0493edf70 David Brownell      2009-03-26  658 =20
> 34a82443b79dcda David Brownell      2008-07-30  659  	if (revision >=3D '=
c')
> 34a82443b79dcda David Brownell      2008-07-30  660  		otp_tag =3D otp_se=
tup(device, revision);
> 34a82443b79dcda David Brownell      2008-07-30  661 =20
> 5b7f3a500cd097d Artem Bityutskiy    2008-12-18  662  	dev_info(&spi->dev,=
 "%s (%lld KBytes) pagesize %d bytes%s\n",
> 5b7f3a500cd097d Artem Bityutskiy    2008-12-18  663  			name, (long long)=
((device->size + 1023) >> 10),
> 34a82443b79dcda David Brownell      2008-07-30  664  			pagesize, otp_tag=
);
> 5cacbfa9fe263b7 Jingoo Han          2013-04-06  665  	spi_set_drvdata(spi=
, priv);
> 1d6432fe10c3e72 David Brownell      2006-01-08  666 =20
> 004b5e6031f4e9f Brian Norris        2015-10-30  667  	err =3D mtd_device_=
register(device,
> 3a8fb12ae9fdbb7 Dmitry Baryshkov    2011-06-02  668  			pdata ? pdata->pa=
rts : NULL,
> 3a8fb12ae9fdbb7 Dmitry Baryshkov    2011-06-02  669  			pdata ? pdata->nr=
_parts : 0);
> 1d6432fe10c3e72 David Brownell      2006-01-08  670 =20
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  671  	if (!err)
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  672  		return 0;
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  673 =20
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  674  	kfree(priv);
> d4702669b0b64b8 H Hartley Sweeten   2009-10-07  675  	return err;
> 1d6432fe10c3e72 David Brownell      2006-01-08  676  }
> 1d6432fe10c3e72 David Brownell      2006-01-08  677 =20
>=20
> :::::: The code at line 640 was first introduced by commit
> :::::: 1d6432fe10c3e724e307dd7137cd293a0edcae80 [PATCH] spi: mtd dataflas=
h driver
>=20
> :::::: TO: David Brownell <david-b@pacbell.net>
> :::::: CC: Greg Kroah-Hartman <gregkh@suse.de>
>=20

