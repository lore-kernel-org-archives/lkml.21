Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517839;
	b=pRz+cDNTlk+/wJ8K3KcVHrN6Q1szA0eMjGNTVvfTC8afzdGY2cvWcvMowwh6aUwaZ7kK
	 gqfG8DPnOuoSKJZnDyEIAWjiQfUj7CSf81ho4DtqzW7vUkJSmq6JpIXmKM4saKsWFhMQT
	 pQQ79byJhQP3UugMB/Gw4teByaaWWK49j58E6eDaS7YMgsh+hdUx2JhGgh2ZMYEkRFB2k
	 gNv1dvYIIwmftnNRjZQPzonuUq7JtQKbGiWlUjkq9Np8ugFlwKzEz4uPa56+w849i5P+S
	 uIxM8XY+0svuhnRnkfHvOdrjZX+BMxWxgMP0VoSKuvuLnFzWoC6sevLP7Cq6tNDeJ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=IeIdUXjOsPPCSoFpBRH06ZZ8Q9qtJBLAfzA0ZjuNNvI=;
	b=mJ217b0795McsTHO/Ahr26Foj2rgdRd+01Fykuzg65BOJbZ1xLqm/w9dl5YJN0cjXtdZ
	 9QPx5L7qOwLUyGTcxC3ufqGZFHY5jObXPnMXQKRrILA5Y/Hjd1d9vgF5blyG7OdPRAT1m
	 +BZbDNHBLeHFaHk5nxPjEVfAWER/OWtiM24D4IML2Ufbkv3dFkrlPxaUmSbP3ewx9S0m6
	 /VN8OgHeyWHTRETuIKj04vMwyDjzzlgIrCad/EIdc7JNnJkuk96lYe989Lr4IsSUjXjgw
	 PB3Y0erfL8oQ9yK4DJZg0+R8V9lQKAbe+bzdfHq8bkcSxM234wQvCPkWjQMat0qUeDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpnUdXsS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90109606A32C;
	Thu, 17 Dec 2026 14:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpnUdXsS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E54291F00936;
	Thu, 17 Dec 2026 14:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517839;
	bh=IeIdUXjOsPPCSoFpBRH06ZZ8Q9qtJBLAfzA0ZjuNNvI=;
	h=Date:From:To:Cc:Subject;
	b=FpnUdXsSKYpvBudmMw+YKc2f8RFunHbjScVAYzwDQ5Ue4KcZYFusRunWTHzx1F6Fk
	 DQpxVXYO6cNYad6KOMFSt9lku2g6qDu44W7hgfG/8lCCZwNsrMGxO1eZO5DSFjHKSx
	 Kz/hcaw7K7QwuoOnWFexrfXEjqB0WxwZOWbgC3zIsh8fgRBdSdogryQvrC2E8dxUOj
	 hl7fhZSo9uD3tuY+7oVPC6U7CONFo5RWyVXIAhKwxpv3oRkSXUn93fplZj4MXWv3PD
	 wZCaoVVogTOZB8WExHiuHU37uu73yH8AP99S/b6/wLgt6xshDsOgq8AAJ4nVJd7yMk
	 iZQ49hOXWKreA==
Date: Thu, 17 Dec 2026 14:30:35 +0000
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>, Lee Jones <lee@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Subject: linux-next: manual merge of the nand tree with the mtd tree
Message-ID: <ayPyCz4ozBDobfEq@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="sw/JoPj4UqAf7cXP"
Content-Disposition: inline


--sw/JoPj4UqAf7cXP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the nand tree got a conflict in:

  drivers/mtd/nand/raw/fsmc_nand.c

between commit:

  d49241eadb2e5 ("mtd: use dmaengine_desc_set_callback()")

=66rom the mtd tree and commit:

  3cbdf687b1f89 ("mtd: rawnand: fsmc: Remove unreachable DMA support")

=66rom the nand tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/mtd/nand/raw/fsmc_nand.c
index b9157ce1d7369,8de81dd275c4f..0000000000000
--- a/drivers/mtd/nand/raw/fsmc_nand.c
+++ b/drivers/mtd/nand/raw/fsmc_nand.c
@@@ -14,11 -14,7 +14,7 @@@
   */
 =20
  #include <linux/clk.h>
- #include <linux/completion.h>
  #include <linux/delay.h>
- #include <linux/dmaengine.h>
- #include <linux/dma-direction.h>
- #include <linux/dma-mapping.h>
  #include <linux/err.h>
  #include <linux/init.h>
  #include <linux/module.h>
@@@ -111,11 -107,6 +107,6 @@@ struct fsmc_nand_timings=20
  	u8 tset;
  };
 =20
- enum access_mode {
- 	USE_DMA_ACCESS =3D 1,
- 	USE_WORD_ACCESS,
- };
-=20
  /**
   * struct fsmc_nand_data - structure for FSMC NAND device state
   *
@@@ -125,16 -116,10 +116,10 @@@
   *
   * @bank:		Bank number for probed device.
   * @dev:		Parent device
-  * @mode:		Access mode
   * @clk:		Clock structure for FSMC.
   *
-  * @read_dma_chan:	DMA channel for read access
-  * @write_dma_chan:	DMA channel for write access to NAND
-  * @dma_access_complete: Completion structure
-  *
   * @dev_timings:	NAND timings
   *
-  * @data_pa:		NAND Physical port for Data.
   * @data_va:		NAND port for Data.
   * @cmd_va:		NAND port for Command.
   * @addr_va:		NAND port for Address.
@@@ -147,17 -132,10 +132,10 @@@ struct fsmc_nand_data=20
 =20
  	unsigned int		bank;
  	struct device		*dev;
- 	enum access_mode	mode;
  	struct clk		*clk;
 =20
- 	/* DMA related objects */
- 	struct dma_chan		*read_dma_chan;
- 	struct dma_chan		*write_dma_chan;
- 	struct completion	dma_access_complete;
-=20
  	struct fsmc_nand_timings *dev_timings;
 =20
- 	dma_addr_t		data_pa;
  	void __iomem		*data_va;
  	void __iomem		*cmd_va;
  	void __iomem		*addr_va;
@@@ -475,82 -453,6 +453,6 @@@ static int count_written_bits(u8 *buff
  	return written_bits;
  }
 =20
- static void dma_complete(void *param)
- {
- 	struct fsmc_nand_data *host =3D param;
-=20
- 	complete(&host->dma_access_complete);
- }
-=20
- static int dma_xfer(struct fsmc_nand_data *host, void *buffer, int len,
- 		    enum dma_data_direction direction)
- {
- 	struct dma_chan *chan;
- 	struct dma_device *dma_dev;
- 	struct dma_async_tx_descriptor *tx;
- 	dma_addr_t dma_dst, dma_src, dma_addr;
- 	dma_cookie_t cookie;
- 	unsigned long flags =3D DMA_CTRL_ACK | DMA_PREP_INTERRUPT;
- 	int ret;
- 	unsigned long time_left;
-=20
- 	if (direction =3D=3D DMA_TO_DEVICE)
- 		chan =3D host->write_dma_chan;
- 	else if (direction =3D=3D DMA_FROM_DEVICE)
- 		chan =3D host->read_dma_chan;
- 	else
- 		return -EINVAL;
-=20
- 	dma_dev =3D chan->device;
- 	dma_addr =3D dma_map_single(dma_dev->dev, buffer, len, direction);
- 	if (dma_mapping_error(dma_dev->dev, dma_addr))
- 		return -EINVAL;
-=20
- 	if (direction =3D=3D DMA_TO_DEVICE) {
- 		dma_src =3D dma_addr;
- 		dma_dst =3D host->data_pa;
- 	} else {
- 		dma_src =3D host->data_pa;
- 		dma_dst =3D dma_addr;
- 	}
-=20
- 	tx =3D dma_dev->device_prep_dma_memcpy(chan, dma_dst, dma_src,
- 			len, flags);
- 	if (!tx) {
- 		dev_err(host->dev, "device_prep_dma_memcpy error\n");
- 		ret =3D -EIO;
- 		goto unmap_dma;
- 	}
-=20
- 	dmaengine_desc_set_callback(tx, dma_complete, NULL, host);
- 	cookie =3D dmaengine_submit(tx);
-=20
- 	ret =3D dma_submit_error(cookie);
- 	if (ret) {
- 		dev_err(host->dev, "dma_submit_error %d\n", cookie);
- 		goto unmap_dma;
- 	}
-=20
- 	dma_async_issue_pending(chan);
-=20
- 	time_left =3D
- 	wait_for_completion_timeout(&host->dma_access_complete,
- 				    msecs_to_jiffies(3000));
- 	if (time_left =3D=3D 0) {
- 		dmaengine_terminate_all(chan);
- 		dev_err(host->dev, "wait_for_completion_timeout\n");
- 		ret =3D -ETIMEDOUT;
- 		goto unmap_dma;
- 	}
-=20
- 	ret =3D 0;
-=20
- unmap_dma:
- 	dma_unmap_single(dma_dev->dev, dma_addr, len, direction);
-=20
- 	return ret;
- }
-=20
  /*
   * fsmc_write_buf - write buffer to chip
   * @host:	FSMC NAND controller
@@@ -598,30 -500,6 +500,6 @@@ static void fsmc_read_buf(struct fsmc_n
  	}
  }
 =20
- /*
-  * fsmc_read_buf_dma - read chip data into buffer
-  * @host:	FSMC NAND controller
-  * @buf:	buffer to store date
-  * @len:	number of bytes to read
-  */
- static void fsmc_read_buf_dma(struct fsmc_nand_data *host, u8 *buf,
- 			      int len)
- {
- 	dma_xfer(host, buf, len, DMA_FROM_DEVICE);
- }
-=20
- /*
-  * fsmc_write_buf_dma - write buffer to chip
-  * @host:	FSMC NAND controller
-  * @buf:	data buffer
-  * @len:	number of bytes to write
-  */
- static void fsmc_write_buf_dma(struct fsmc_nand_data *host, const u8 *buf,
- 			       int len)
- {
- 	dma_xfer(host, (void *)buf, len, DMA_TO_DEVICE);
- }
-=20
  /*
   * fsmc_exec_op - hook called by the core to execute NAND operations
   *
@@@ -659,22 -537,13 +537,13 @@@ static int fsmc_exec_op(struct nand_chi
  			break;
 =20
  		case NAND_OP_DATA_IN_INSTR:
- 			if (host->mode =3D=3D USE_DMA_ACCESS)
- 				fsmc_read_buf_dma(host, instr->ctx.data.buf.in,
- 						  instr->ctx.data.len);
- 			else
- 				fsmc_read_buf(host, instr->ctx.data.buf.in,
- 					      instr->ctx.data.len);
+ 			fsmc_read_buf(host, instr->ctx.data.buf.in,
+ 				      instr->ctx.data.len);
  			break;
 =20
  		case NAND_OP_DATA_OUT_INSTR:
- 			if (host->mode =3D=3D USE_DMA_ACCESS)
- 				fsmc_write_buf_dma(host,
- 						   instr->ctx.data.buf.out,
- 						   instr->ctx.data.len);
- 			else
- 				fsmc_write_buf(host, instr->ctx.data.buf.out,
- 					       instr->ctx.data.len);
+ 			fsmc_write_buf(host, instr->ctx.data.buf.out,
+ 				       instr->ctx.data.len);
  			break;
 =20
  		case NAND_OP_WAITRDY_INSTR:
@@@ -856,12 -725,6 +725,6 @@@ static int fsmc_bch8_correct_data(struc
  	return i;
  }
 =20
- static bool filter(struct dma_chan *chan, void *slave)
- {
- 	chan->private =3D slave;
- 	return true;
- }
-=20
  static int fsmc_nand_probe_config_dt(struct platform_device *pdev,
  				     struct fsmc_nand_data *host,
  				     struct nand_chip *nand)
@@@ -1028,7 -891,6 +891,6 @@@ static int __init fsmc_nand_probe(struc
  	struct nand_chip *nand;
  	struct resource *res;
  	void __iomem *base;
- 	dma_cap_mask_t mask;
  	int ret =3D 0;
  	u32 pid;
  	int i;
@@@ -1049,8 -911,6 +911,6 @@@
  	if (IS_ERR(host->data_va))
  		return PTR_ERR(host->data_va);
 =20
- 	host->data_pa =3D (dma_addr_t)res->start;
-=20
  	res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "nand_addr");
  	host->addr_va =3D devm_ioremap_resource(&pdev->dev, res);
  	if (IS_ERR(host->addr_va))
@@@ -1092,9 -952,6 +952,6 @@@
 =20
  	host->dev =3D &pdev->dev;
 =20
- 	if (host->mode =3D=3D USE_DMA_ACCESS)
- 		init_completion(&host->dma_access_complete);
-=20
  	/* Link all private pointers */
  	mtd =3D nand_to_mtd(&host->nand);
  	nand_set_flash_node(nand, pdev->dev.of_node);
@@@ -1103,23 -960,6 +960,6 @@@
 =20
  	nand->badblockbits =3D 7;
 =20
- 	if (host->mode =3D=3D USE_DMA_ACCESS) {
- 		dma_cap_zero(mask);
- 		dma_cap_set(DMA_MEMCPY, mask);
- 		host->read_dma_chan =3D dma_request_channel(mask, filter, NULL);
- 		if (!host->read_dma_chan) {
- 			dev_err(&pdev->dev, "Unable to get read dma channel\n");
- 			ret =3D -ENODEV;
- 			goto disable_fsmc;
- 		}
- 		host->write_dma_chan =3D dma_request_channel(mask, filter, NULL);
- 		if (!host->write_dma_chan) {
- 			dev_err(&pdev->dev, "Unable to get write dma channel\n");
- 			ret =3D -ENODEV;
- 			goto release_dma_read_chan;
- 		}
- 	}
-=20
  	if (host->dev_timings) {
  		fsmc_nand_setup(host, host->dev_timings);
  		nand->options |=3D NAND_KEEP_TIMINGS;
@@@ -1134,7 -974,7 +974,7 @@@
  	 */
  	ret =3D nand_scan(nand, 1);
  	if (ret)
- 		goto release_dma_write_chan;
+ 		goto disable_fsmc;
 =20
  	mtd->name =3D "nand";
  	ret =3D mtd_device_register(mtd, NULL, 0);
@@@ -1148,12 -988,6 +988,6 @@@
 =20
  cleanup_nand:
  	nand_cleanup(nand);
- release_dma_write_chan:
- 	if (host->mode =3D=3D USE_DMA_ACCESS)
- 		dma_release_channel(host->write_dma_chan);
- release_dma_read_chan:
- 	if (host->mode =3D=3D USE_DMA_ACCESS)
- 		dma_release_channel(host->read_dma_chan);
  disable_fsmc:
  	fsmc_nand_disable(host);
 =20
@@@ -1175,14 -1009,10 +1009,9 @@@ static void fsmc_nand_remove(struct pla
  		WARN_ON(ret);
  		nand_cleanup(chip);
  		fsmc_nand_disable(host);
-=20
- 		if (host->mode =3D=3D USE_DMA_ACCESS) {
- 			dma_release_channel(host->write_dma_chan);
- 			dma_release_channel(host->read_dma_chan);
- 		}
  	}
  }
 =20
 -#ifdef CONFIG_PM_SLEEP
  static int fsmc_nand_suspend(struct device *dev)
  {
  	struct fsmc_nand_data *host =3D dev_get_drvdata(dev);
@@@ -1211,13 -1041,14 +1040,13 @@@ static int fsmc_nand_resume(struct devi
 =20
  	return 0;
  }
 -#endif
 =20
 -static SIMPLE_DEV_PM_OPS(fsmc_nand_pm_ops, fsmc_nand_suspend, fsmc_nand_r=
esume);
 +static DEFINE_SIMPLE_DEV_PM_OPS(fsmc_nand_pm_ops, fsmc_nand_suspend, fsmc=
_nand_resume);
 =20
  static const struct of_device_id fsmc_nand_id_table[] =3D {
  	{ .compatible =3D "st,spear600-fsmc-nand" },
  	{ .compatible =3D "stericsson,fsmc-nand" },
 -	{}
 +	{ }
  };
  MODULE_DEVICE_TABLE(of, fsmc_nand_id_table);
 =20
@@@ -1226,7 -1057,7 +1055,7 @@@ static struct platform_driver fsmc_nand
  	.driver =3D {
  		.name =3D "fsmc-nand",
  		.of_match_table =3D fsmc_nand_id_table,
 -		.pm =3D &fsmc_nand_pm_ops,
 +		.pm =3D pm_sleep_ptr(&fsmc_nand_pm_ops),
  	},
  };
 =20

--sw/JoPj4UqAf7cXP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj8goACgkQJNaLcl1U
h9CgYAf7ByvNFG4gUbvoynTUH9YgLtrOLuOBkwQLrFUtWOXDB0KvXREtaxhJ4HuZ
rtxzA1fya7rk+X7fgaKN1y50f1svcwB4Pox8XtCYb2DxFlDADY+ZGpyJjCkiNRok
o1dZIq9M0l8fbMG8KQuzf5F/WSbYoeE+zImdXfiBA5QkNMllDvThVgakr1xwkIXw
YjJVQCge4vlRnp475mUrGwHz5QZ76R4zzp6YvHvdF3EtJiOttpXN0Ui8c0R9/QTr
K4/rAhnDSDbotihmSf4vN2m2nU78O962vvFFrHdELrk/FG3YXn76XlTP9GWW7pce
7Op4pDZspnEeKQDZZQn/vYo1LiNSuw==
=0Q2D
-----END PGP SIGNATURE-----

--sw/JoPj4UqAf7cXP--
