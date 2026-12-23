Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068167;
	b=W/2dhW57f7CXTCGxNcLm6TS5iC1vS1hXuVCTYuCWi412pC5+nbhLHJ26LeCuSY0nMlfe
	 kfo0XdXdn6wT1Hck62ewlDzjjSPBo9HBGIorwE5ElW5VFErivBBUNct6+yL/7m0ooEBdU
	 v8tNMhdEqqukIp8BWVk/KFI1awgnxjE4BRCsWwDt8TQbfScFD9ELLs7DMtnfaWuT3PfEw
	 V/p0TYQDo5VBz6VGHqRGaJwoLDIXXax0La/Wz4VDzqKzlN75gqSSYKlHMzEbD2Ip+v4Gm
	 M8Zy50B42q5HvMNBR6rfmP94IWHxRitMwS4iI2eor6oJYEgoGp2Q1sVELjoULmSsoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068167;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ipFKu4YVUAM2YzG3+SlqCCsRlBasl82wHW8slE3ATFM=;
	b=yO+e/owM7CSGHzsYmuJX52eTThhsUgb18E2+kdKrgcOgKOt5GbCyhK3Sg1fKtTLSYcxo
	 MKb7mrnQ1sJI+8vlUro6WS6t70aIS8mMw07n7DgMdO3rgJ8Oz5vAnAO6qij5w8BBhihIv
	 YWSX+1+IZ0YIF1kPNs5BVyRFv2j/lpRmaZcxGAiFlJA3+2JTAOcEwKXdasvZFL5+m2/2/
	 dXRU+GUxruZNtRDRBuMcRxMASVbifUlbfTPLl+fkqTrxSCidUX6nKaiOTIfilpcFfrLnV
	 KfImInrBuVbBnPJjvz2ZfOPfB2P8Squcio7Itwkr8eT4Rpk9cnes22T1CQ30Ka+aosA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QXvxyGgw;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D057606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D057606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QXvxyGgw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798068166; x=1829604166;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ipFKu4YVUAM2YzG3+SlqCCsRlBasl82wHW8slE3ATFM=;
  b=QXvxyGgw0M6E1M/4JszqS1WLIAN3Cdol3GdNa33VW3A/yknBMiLKRlYJ
   J2EoKCMa3WxOYPnRoEoHKkruUcx4iVvcPlldoB0okI7qYebpS5Kk0+z8N
   W68CXtW9j0Yfc0gCjMsWLBlpgQXO2k9Z8/EJN9v0ohWiECmAiCCz+IqiK
   gvhlBGQ/8G7IroU3EaU4vMizLBXCdy4B4OqWmmZ3yWEFY/VlJkVL0YJwZ
   b0TlX9AV+FC0oUMRI4jd+gi1PFbiDfar/9+CVIGldjopax+W/B2IxjG/6
   ZlwPuhcIUwrhN1/RsIHlFcZyt9bA4ov/9mv2L/93R+9PPI1iyE+X8qHzV
   g==;
X-CSE-ConnectionGUID: nQcbS2NoSrSHE+rNFfGINQ==
X-CSE-MsgGUID: GaCqAptySiiHS779iPIIHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7188449"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7188449"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:22:46 -0800
X-CSE-ConnectionGUID: s6kCZdm9QMOaAAsgFk5vBQ==
X-CSE-MsgGUID: a1n8tRoGTjqPa3/sO5BmAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19298316"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 23 Dec 2026 15:22:44 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgVfN-000000001YB-1SjE;
	Wed, 23 Dec 2026 23:22:41 +0000
Date: Thu, 24 Dec 2026 00:21:52 +0100
From: kernel test robot <lkp@intel.com>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>
Subject: drivers/mtd/devices/mtd_dataflash.c:640:34: warning:
 'sprintf' may write a terminating nul past the end of the destination
Message-ID: <20261224001953.pryeQyus-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Steffen,

First bad commit (maybe !=3D root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   e6b0eb46651d498776aabd3d00e438187db6f289
commit: b290b5bff8505b0eafa04684b10c50cccfc64013 s390/Kconfig: remove PCI d=
ependency from HAS_IOMEM
date:   2 months ago
config: s390-randconfig-r2309-20261223 (https://download.01.org/0day-ci/arc=
hive/20261224/20261224001953.pryeQyus-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261224/20261224001953.pryeQyus-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: b290b5bff850 ("s390/Kconfig: remove PCI dependency from HAS_IOMEM")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224001953.pryeQyus-lkp=
@intel.com/

All warnings (new ones prefixed by >>):

   drivers/mtd/devices/mtd_dataflash.c: In function 'dataflash_probe':
>> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may write=
 a terminating nul past the end of the destination [-Wformat-overflow=3D]
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |                                  ^
   drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betwee=
n 18 and 25 bytes into a destination of size 24
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
         |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     642 |    name);
         |    ~~~~~
>> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may write=
 a terminating nul past the end of the destination [-Wformat-overflow=3D]
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |                                  ^
   drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betwee=
n 18 and 25 bytes into a destination of size 24
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
         |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     642 |    name);
         |    ~~~~~
>> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may write=
 a terminating nul past the end of the destination [-Wformat-overflow=3D]
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |                                  ^
   drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betwee=
n 18 and 25 bytes into a destination of size 24
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
         |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     642 |    name);
         |    ~~~~~
>> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may write=
 a terminating nul past the end of the destination [-Wformat-overflow=3D]
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |                                  ^
   drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betwee=
n 18 and 25 bytes into a destination of size 24
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
         |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     642 |    name);
         |    ~~~~~
>> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may write=
 a terminating nul past the end of the destination [-Wformat-overflow=3D]
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |                                  ^
   drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betwee=
n 18 and 25 bytes into a destination of size 24
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
         |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     642 |    name);
         |    ~~~~~
>> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may write=
 a terminating nul past the end of the destination [-Wformat-overflow=3D]
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |                                  ^
   drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betwee=
n 18 and 25 bytes into a destination of size 24
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
         |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     642 |    name);
         |    ~~~~~
>> drivers/mtd/devices/mtd_dataflash.c:640:34: warning: 'sprintf' may write=
 a terminating nul past the end of the destination [-Wformat-overflow=3D]
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |                                  ^
   drivers/mtd/devices/mtd_dataflash.c:640:2: note: 'sprintf' output betwee=
n 18 and 25 bytes into a destination of size 24
     640 |  sprintf(priv->name, "spi%d.%d-%s",
         |  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     641 |    spi->controller->bus_num, spi_get_chipselect(spi, 0),
         |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     642 |    name);
         |    ~~~~~


vim +/sprintf +640 drivers/mtd/devices/mtd_dataflash.c

34a82443b79dcda David Brownell      2008-07-30  617 =20
1d6432fe10c3e72 David Brownell      2006-01-08  618  /*
1d6432fe10c3e72 David Brownell      2006-01-08  619   * Register DataFlash =
device with MTD subsystem.
1d6432fe10c3e72 David Brownell      2006-01-08  620   */
d89299428062708 Greg Kroah-Hartman  2012-12-21  621  static int add_datafla=
sh_otp(struct spi_device *spi, char *name, int nr_pages,
d89299428062708 Greg Kroah-Hartman  2012-12-21  622  			     int pagesize, =
int pageoffset, char revision)
1d6432fe10c3e72 David Brownell      2006-01-08  623  {
1d6432fe10c3e72 David Brownell      2006-01-08  624  	struct dataflash		*pr=
iv;
1d6432fe10c3e72 David Brownell      2006-01-08  625  	struct mtd_info			*de=
vice;
0278fd3fa34fb02 Jingoo Han          2013-07-30  626  	struct flash_platform=
_data	*pdata =3D dev_get_platdata(&spi->dev);
34a82443b79dcda David Brownell      2008-07-30  627  	char				*otp_tag =3D =
"";
d4702669b0b64b8 H Hartley Sweeten   2009-10-07  628  	int				err =3D 0;
1d6432fe10c3e72 David Brownell      2006-01-08  629 =20
bf4afc53b77aeaa Linus Torvalds      2026-02-21  630  	priv =3D kzalloc_obj(=
*priv);
1d6432fe10c3e72 David Brownell      2006-01-08  631  	if (!priv)
1d6432fe10c3e72 David Brownell      2006-01-08  632  		return -ENOMEM;
1d6432fe10c3e72 David Brownell      2006-01-08  633 =20
ec9ce52ef8f8496 Matthias Kaehlcke   2007-06-28  634  	mutex_init(&priv->loc=
k);
1d6432fe10c3e72 David Brownell      2006-01-08  635  	priv->spi =3D spi;
1d6432fe10c3e72 David Brownell      2006-01-08  636  	priv->page_size =3D p=
agesize;
1d6432fe10c3e72 David Brownell      2006-01-08  637  	priv->page_offset =3D =
pageoffset;
1d6432fe10c3e72 David Brownell      2006-01-08  638 =20
1d6432fe10c3e72 David Brownell      2006-01-08  639  	/* name must be usabl=
e with cmdlinepart */
1d6432fe10c3e72 David Brownell      2006-01-08 @640  	sprintf(priv->name, "=
spi%d.%d-%s",
44ee998db9eef84 Uwe Kleine-K=C3=B6nig    2024-02-07  641  			spi->controlle=
r->bus_num, spi_get_chipselect(spi, 0),
1d6432fe10c3e72 David Brownell      2006-01-08  642  			name);
1d6432fe10c3e72 David Brownell      2006-01-08  643 =20
1d6432fe10c3e72 David Brownell      2006-01-08  644  	device =3D &priv->mtd;
1d6432fe10c3e72 David Brownell      2006-01-08  645  	device->name =3D (pda=
ta && pdata->name) ? pdata->name : priv->name;
1d6432fe10c3e72 David Brownell      2006-01-08  646  	device->size =3D nr_p=
ages * pagesize;
1d6432fe10c3e72 David Brownell      2006-01-08  647  	device->erasesize =3D =
pagesize;
17ffc7ba6d7ea68 Artem B. Bityutskiy 2006-06-22  648  	device->writesize =3D =
pagesize;
1d6432fe10c3e72 David Brownell      2006-01-08  649  	device->type =3D MTD_=
DATAFLASH;
6c33cafc794d07c Haavard Skinnemoen  2006-11-29  650  	device->flags =3D MTD=
_WRITEABLE;
3c3c10bba1e4ccb Artem Bityutskiy    2012-01-30  651  	device->_erase =3D da=
taflash_erase;
3c3c10bba1e4ccb Artem Bityutskiy    2012-01-30  652  	device->_read =3D dat=
aflash_read;
3c3c10bba1e4ccb Artem Bityutskiy    2012-01-30  653  	device->_write =3D da=
taflash_write;
1d6432fe10c3e72 David Brownell      2006-01-08  654  	device->priv =3D priv;
1d6432fe10c3e72 David Brownell      2006-01-08  655 =20
87f39f0493edf70 David Brownell      2009-03-26  656  	device->dev.parent =
=3D &spi->dev;
004b5e6031f4e9f Brian Norris        2015-10-30  657  	mtd_set_of_node(devic=
e, spi->dev.of_node);
87f39f0493edf70 David Brownell      2009-03-26  658 =20
34a82443b79dcda David Brownell      2008-07-30  659  	if (revision >=3D 'c')
34a82443b79dcda David Brownell      2008-07-30  660  		otp_tag =3D otp_setu=
p(device, revision);
34a82443b79dcda David Brownell      2008-07-30  661 =20
5b7f3a500cd097d Artem Bityutskiy    2008-12-18  662  	dev_info(&spi->dev, "=
%s (%lld KBytes) pagesize %d bytes%s\n",
5b7f3a500cd097d Artem Bityutskiy    2008-12-18  663  			name, (long long)((=
device->size + 1023) >> 10),
34a82443b79dcda David Brownell      2008-07-30  664  			pagesize, otp_tag);
5cacbfa9fe263b7 Jingoo Han          2013-04-06  665  	spi_set_drvdata(spi, =
priv);
1d6432fe10c3e72 David Brownell      2006-01-08  666 =20
004b5e6031f4e9f Brian Norris        2015-10-30  667  	err =3D mtd_device_re=
gister(device,
3a8fb12ae9fdbb7 Dmitry Baryshkov    2011-06-02  668  			pdata ? pdata->part=
s : NULL,
3a8fb12ae9fdbb7 Dmitry Baryshkov    2011-06-02  669  			pdata ? pdata->nr_p=
arts : 0);
1d6432fe10c3e72 David Brownell      2006-01-08  670 =20
d4702669b0b64b8 H Hartley Sweeten   2009-10-07  671  	if (!err)
d4702669b0b64b8 H Hartley Sweeten   2009-10-07  672  		return 0;
d4702669b0b64b8 H Hartley Sweeten   2009-10-07  673 =20
d4702669b0b64b8 H Hartley Sweeten   2009-10-07  674  	kfree(priv);
d4702669b0b64b8 H Hartley Sweeten   2009-10-07  675  	return err;
1d6432fe10c3e72 David Brownell      2006-01-08  676  }
1d6432fe10c3e72 David Brownell      2006-01-08  677 =20

:::::: The code at line 640 was first introduced by commit
:::::: 1d6432fe10c3e724e307dd7137cd293a0edcae80 [PATCH] spi: mtd dataflash =
driver

:::::: TO: David Brownell <david-b@pacbell.net>
:::::: CC: Greg Kroah-Hartman <gregkh@suse.de>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
