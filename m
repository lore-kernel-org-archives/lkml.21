Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727729;
	b=Dwcma8MRuL5qhgSgqIEPPhKuhnk1+1hciM38XBUSllNL53HHXdwwY53llX2qKpmU5kYf
	 cj/kTIIXczC2lxKhcSRzamQk8aab3J6bQaxlqWvWJSDCy7lt18O57UckhD7WKq1PxBR/I
	 71sjdO1aDg0s9FBW8C/ZHm/AaA4AKLFUf3ADfgx8QwUwE9/7ABls1gkprTd/b2er2LwCb
	 T9FK/RJ2L75efP5hJ4NLNkrDjx8kN4X8cJDXAc82LoJiW/s/Ffl1mDOJYJ5fkLIFrQIor
	 0xA5ReiaBql79p25bOwKzcH4r48yxlKxSCouTG7iAn9blClYQrj1s34eamKPYz0SbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727729;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FgcCWQcpUUVrnNlcL7XOiwox4nlOV1heVCACKUZs9So=;
	b=HAU6fclED0SLz6ALlgOQ3rfeQEnMxLG3D9UNl08pb/pGku92hrEuRYcfStG+4uaZA1CC
	 POxuLHdpBLdq12J+G7Ow97Rxhntn3pReGjLRgyws/1p0oASu6rXt4SgAR8wNONogr4wva
	 efZB/MTzXmaUXfVdP7pXRDrmCKncvlNC4yTBY/DhtYl2J6f7ibEUAPaqEQYIvOfeMZaDe
	 /LweWvdJaYtd314DqcUIsQzdurDeDfnzjglTmpVNWA+X1Nxlwn5IGphtvfuUoC3RNL4Z6
	 rTOKgehhemyem6ILlSpBZYg/korKQOdXclLHAdegYOGlZAIUguGrKOka7zh5iYsl+jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X14hLAAp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B7C606A693;
	Sun, 20 Dec 2026 00:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X14hLAAp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8C261F008B0;
	Sun, 20 Dec 2026 00:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727728;
	bh=FgcCWQcpUUVrnNlcL7XOiwox4nlOV1heVCACKUZs9So=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X14hLAApWe9NL81shOSo3aHweBdQalKrYw801i3O6ntVz/HxebEZexIQooY6wzEbI
	 pOP/HOwk2HtDuULtED7TzraflnzrvZQKPiEXI5XC38ZHc7WEwhdPYGKZ4iNfX4Yvnw
	 VM+1B5RvsD6axtEQJ+NoikEk6d1YC0X3rwKm+JVuNyv6z1ldOBLqsaSff5tPrt9uw0
	 PV/XmY11MUIU1w5zWtS9/PFqvqUKt5stn/2gllifZHsrWHXmv//3FVAG/GVcvTYtrc
	 MxBR0c0P1mrThzJ4AUOpylSfel6UaERrt+V7KE9sVlH2y5Jg3quSdZ/nUZtUnzbn2W
	 63HCH1CtJgLKA==
Subject: Re: [PATCH v36 net-next 5/8] net/nebula-matrix: dispatch: add
 control-level routing core infrastructure
From: netdev-bot+sashiko@kernel.org
To: illusion.wang@nebula-matrix.com
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, kuba@kernel.org, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:48:47 +0000
Message-ID: <179772772733.3147.6867072512069936536@kernel.org>
In-Reply-To: <20261218010807.4605-6-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-6-illusion.wang@nebula-matrix.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] net/nebula-matrix: writable heap dispatch ops table in
  nbl_disp_setup_ops()

--

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c
> --- /dev/null
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_core/nbl_dispatch.c
> @@ -0,0 +1,105 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2026 Nebula Matrix Limited.
> + */
> +#include <linux/device.h>
> +#include <linux/pci.h>
> +#include "nbl_dispatch.h"
> +#include "../nbl_hw/nbl_chip.h"
> +
> +static void nbl_disp_deinit_module(struct nbl_dispatch_mgt *disp_mgt)
> +{
> +	nbl_res_chip_deinit_module(disp_mgt->res_mgt);
> +}
> +
> +static int nbl_disp_init_module(struct nbl_dispatch_mgt *disp_mgt)
> +{
> +	return nbl_res_chip_init_module(disp_mgt->res_mgt);
> +}
> +
> +static void nbl_disp_set_ctrl_bit(struct nbl_dispatch_mgt *disp_mgt, u32 lvl)
> +{
> +	set_bit(lvl, disp_mgt->ctrl_lvl);
> +}
> +
> +static void nbl_disp_refresh_ctrl_ops(struct nbl_dispatch_mgt *disp_mgt)
> +{
> +	struct nbl_dispatch_ops *disp_ops = disp_mgt->disp_ops_tbl->ops;
> +
> +	if (test_bit(NBL_DISP_CTRL_LVL_MGT, disp_mgt->ctrl_lvl)) {
> +		disp_ops->init_module = nbl_disp_init_module;
> +		disp_ops->deinit_module = nbl_disp_deinit_module;
> +	}
> +}
> +
> +static struct nbl_dispatch_mgt *
> +nbl_disp_setup_disp_mgt(struct nbl_common_info *common)
> +{
> +	struct nbl_dispatch_mgt *disp_mgt;
> +	struct device *dev = common->dev;
> +
> +	disp_mgt = devm_kzalloc(dev, sizeof(*disp_mgt), GFP_KERNEL);
> +	if (!disp_mgt)
> +		return ERR_PTR(-ENOMEM);
> +
> +	disp_mgt->common = common;
> +	return disp_mgt;
> +}
> +
> +static struct nbl_dispatch_ops_tbl *
> +nbl_disp_setup_ops(struct device *dev, struct nbl_dispatch_mgt *disp_mgt)
> +{
> +	struct nbl_dispatch_ops_tbl *disp_ops_tbl;
> +	struct nbl_dispatch_ops *disp_ops;
> +
> +	disp_ops_tbl = devm_kzalloc(dev, sizeof(*disp_ops_tbl), GFP_KERNEL);
> +	if (!disp_ops_tbl)
> +		return ERR_PTR(-ENOMEM);
> +
> +	disp_ops = devm_kzalloc(dev, sizeof(*disp_ops), GFP_KERNEL);
> +	if (!disp_ops)
> +		return ERR_PTR(-ENOMEM);
> +
> +	disp_ops_tbl->ops = disp_ops;
> +	disp_ops_tbl->priv = disp_mgt;
> +
> +	return disp_ops_tbl;
> +}
> +
> +int nbl_disp_init(struct nbl_adapter *adapter)
> +{
> +	struct nbl_common_info *common = &adapter->common;
> +	struct nbl_dispatch_ops_tbl *disp_ops_tbl;
> +	struct device *dev = &adapter->pdev->dev;
> +	struct nbl_dispatch_mgt *disp_mgt;
> +	int ret;
> +
> +	disp_mgt = nbl_disp_setup_disp_mgt(common);
> +	if (IS_ERR(disp_mgt)) {
> +		ret = PTR_ERR(disp_mgt);
> +		return ret;
> +	}
> +
> +	disp_ops_tbl = nbl_disp_setup_ops(dev, disp_mgt);
> +	if (IS_ERR(disp_ops_tbl)) {
> +		ret = PTR_ERR(disp_ops_tbl);
> +		return ret;
> +	}
> +
> +	disp_mgt->res_mgt = adapter->core.res_mgt;
> +	disp_mgt->chan_mgt = adapter->intf.channel_mgt;
> +	disp_mgt->disp_ops_tbl = disp_ops_tbl;
> +	adapter->core.disp_mgt = disp_mgt;
> +	adapter->intf.dispatch_ops_tbl = disp_ops_tbl;
> +
> +	if (common->has_ctrl)
> +		nbl_disp_set_ctrl_bit(disp_mgt, NBL_DISP_CTRL_LVL_MGT);
> +
> +	nbl_disp_refresh_ctrl_ops(disp_mgt);
> +	return 0;
> +}
> +
> +void nbl_disp_remove(struct nbl_adapter *adapter)
> +{
> +	/* Dispatch structures are allocated via devm */
> +}

[Severity: Low]
nbl_disp_setup_ops() allocates struct nbl_dispatch_ops with
devm_kzalloc() for every probed function, and
nbl_disp_refresh_ctrl_ops() then fills in init_module and
deinit_module exactly once, based on common->has_ctrl, which is fixed
at probe time. Nothing writes to the table afterwards.

That leaves a table of function pointers in writable slab memory for
the lifetime of the device. It also costs an extra allocation and an
error path that buy nothing. Ops tables like this normally live in
.rodata so a stray heap write elsewhere cannot redirect them.

The callbacks depend only on the PF role. As far as I can tell that
stays true later in the series too, where the choices are the local
control-PF ops, the mailbox ops for non-control PFs, or an empty
table.

Could this be a few static const struct nbl_dispatch_ops instances?
struct nbl_dispatch_ops_tbl would hold a const pointer, and
nbl_disp_init() would select one of them. That would also drop the
second devm_kzalloc() and its error path.

Or is there a case where the ops are expected to change after probe?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218010807.4605-1-illusion.wang%40nebula-matrix.com
