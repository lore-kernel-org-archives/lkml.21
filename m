Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997649;
	b=c/1CK9lIhDcpDwMDQr7k29MDCOXRAOGgNs+s/clFca3Vz7Cflq8Y42jhEHm0eSvYwWh0
	 TCezjSlv6YjW87BKL8KGbvRLWe0fkWZLsxwN0a5a60QDaxAstCfVAJgp+Y/BziNOutgKF
	 xJsArgxTxDwTxt8viyID7nyNYJdYGEoHbOj0EMXgAyhDRw5HurvH1iXVTsgCt6zXB5tPf
	 R420ml9YA9KqKZXHW8+Q9CLUP9UOlvqQbmWwxlgRJk1sAK7im8TLt1rAbHj/dyUwzkOeB
	 qgWY0RqiPP1dEADCfj/OEpFiQUp/v//5Md0VzR75wpg+20DYwFNXvPHwDMXeHr5rsCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997649;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/cAuexDXo5SWQ7H9yu0lwrhSTqdbdvykTfXrgDFVU+g=;
	b=JeaO3naG17Ex+cWOu8hPwTQABeAypTyEg70lMwN4LPIPgGTaDN+v4FNAS3X1L+35M2Gc
	 lhkd+tt8EkXBhwiHsnuVVM5lhLPHiS7ckRhCYcj3cP60xw5Qmevs0sGJi+wT7zRzh7lE3
	 ygZs1Y+DmAenvzg6TakunoGQPc+Sgjx0IwNHB2O5eHJNcRMDOJjUg5TFHK24Grz1ijeXU
	 Gf6Hn2DdAMrXsoC67mkBCAZqQ8UJZGMtmpsjt0RxHaq/FukahrZ1PTYdgs9O19OuYbE2Q
	 HP6kt9PNrxAjV+zg9yTvaiWb3t5LnVnYLrzC5Q+OJgsZiEU8rxtbMWw7up0bwr4Fuag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN9FJEs2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BC3606A31A;
	Wed, 23 Dec 2026 03:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN9FJEs2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F081F000D9;
	Wed, 23 Dec 2026 03:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997648;
	bh=/cAuexDXo5SWQ7H9yu0lwrhSTqdbdvykTfXrgDFVU+g=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=lN9FJEs2EZ+ul2RgFRTATBoPCP+T3y+aVIv1Fql1R/YlygnTdHLUFIx5/pLfen4b3
	 +R/D1iCKQvY2hUOiy/vZyFJngSnF0JiAmfpzm46h1Xvr7Z3Oib07iNs6sxrxbCgp+3
	 WtYqATzw5xHF4qCon4KunVJNv5Hq37dwUSuFmUPQQ9ZhZ4TUw+wI2p6uHiL3GNn8hL
	 Y/EzF+S4vWj6KDh6PTQplE4YW5PY94px8AlZfVBj0re5HdwfgCZlk55jwJJbK8bsci
	 KCUvT+WE/XkESuWXEX8oAn5K3flBulk7L/33nFsWQuBFC0s1dHCX7ImfG1Ihon/M8b
	 XlIkbKvK9X9uw==
Date: Tue, 22 Dec 2026 21:47:27 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Niklas Cassel <cassel@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: linux-next: manual merge of the pci tree with the origin tree
Message-ID: <20261223034727.GA3603175@bhelgaas>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayVl48E9u5RJTqwQ@sirena.org.uk>

[cc->to: Niklas, Sebastian; to->cc: Mark]

On Fri, Dec 18, 2026 at 04:57:07PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the pci tree got a conflict in:
> 
>   drivers/pci/controller/dwc/pcie-dw-rockchip.c
> 
> between commit:
> 
>   8e6f678dfd09b ("PCI: dw-rockchip: Clear stale link down interrupt before unmasking it")
> 
> from the origin tree and commits:
> 
>   6e7b93e6aa30d ("PCI: dw-rockchip: Add helper function for enhanced LTSSM control mode")
>   f38ea4f25fd24 ("PCI: dw-rockchip: Add helper function for controller mode")
>   5a791b38a9b6a ("PCI: dw-rockchip: Add helper function for DLL interrupts")
> 
> from the pci tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

I think the resolution in linux-next is correct, but Niklas and
Sebastian, if you have a minute, can you double-check it?

https://git.kernel.org/linus/8e6f678dfd09b ("PCI: dw-rockchip: Clear
stale link down interrupt before unmasking it") was merged for v7.4.

The v7.4 upstream rockchip_pcie_rc_reset_root_port() is
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/pci/controller/dwc/pcie-dw-rockchip.c?id=v7.4#n900.

https://git.kernel.org/cgit/linux/kernel/git/pci/pci.git/commit/?id=8e00bdba9fa8
("PCI: dw-rockchip: Add helper function for DLL interrupts") is queued
for v7.5 and conflicts with 8e6f678dfd09b.

The next-20261221 resolution in rockchip_pcie_rc_reset_root_port() is:
https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/pci/controller/dwc/pcie-dw-rockchip.c?id=next-20261221#n988

I *think* it's right, but it does look funny that while most
PCIE_CLIENT_INTR_MASK_MISC updates are encapsulated in
rockchip_pcie_unmask_dll_interrupts(), we still have that lonely
single update at the top of rockchip_pcie_rc_reset_root_port().

> diff --cc drivers/pci/controller/dwc/pcie-dw-rockchip.c
> index 2ef7ae97eb10b,99fe69bc65a17..0000000000000
> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> @@@ -690,11 -754,31 +754,36 @@@ static void rockchip_pcie_enable_enhanc
>   {
>   	u32 val;
>   
> - 	rockchip_pcie_writel_apb(rockchip, PCIE_LINK_REQ_RST_NOT_INT,
> - 				 PCIE_CLIENT_INTR_STATUS_MISC);
> + 	/* Enable the enhanced control mode of signal app_ltssm_enable */
> + 	val = FIELD_PREP_WM16(PCIE_LTSSM_ENABLE_ENHANCE, 1);
> + 	if (delay_link_training_after_reset)
> + 		val |= FIELD_PREP_WM16(PCIE_LTSSM_APP_DLY2_EN, 1);
> + 	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_HOT_RESET_CTRL);
> + }
>   
> - 	/* unmask hot reset/link-down reset */
> + static void rockchip_pcie_set_controller_mode(struct rockchip_pcie *rockchip, u32 mode)
> + {
> + 	rockchip_pcie_writel_apb(rockchip, PCIE_CLIENT_SET_MODE(mode),
> + 				 PCIE_CLIENT_GENERAL_CON);
> + }
> + 
> + static void rockchip_pcie_unmask_dll_interrupts(struct rockchip_pcie *rockchip,
> + 						bool link_event)
> + {
> + 	u32 val;
> + 
> ++	/* Clear the stale link-down event latched during reset in RC mode. */
> ++	if (rockchip->data->mode == DW_PCIE_RC_TYPE)
> ++		rockchip_pcie_writel_apb(rockchip, PCIE_LINK_REQ_RST_NOT_INT,
> ++					 PCIE_CLIENT_INTR_STATUS_MISC);
> ++
> + 	/* Unmask hot reset/link-down reset event */
>   	val = FIELD_PREP_WM16(PCIE_LINK_REQ_RST_NOT_INT, 0);
> + 
> + 	/* Unmask DLL link up/down event */
> + 	if (link_event)
> + 		val |= FIELD_PREP_WM16(PCIE_RDLH_LINK_UP_CHGED, 0);
> + 
>   	rockchip_pcie_writel_apb(rockchip, val, PCIE_CLIENT_INTR_MASK_MISC);
>   }
>   
> @@@ -957,7 -1033,6 +1040,7 @@@ static int rockchip_pcie_rc_reset_root_
>   
>   	/* Ignore errors, the link may come up later */
>   	dw_pcie_wait_for_link(pci);
> - 	rockchip_pcie_rc_unmask_link_down(rockchip);
> ++	rockchip_pcie_unmask_dll_interrupts(rockchip, false);
>   	dev_dbg(dev, "Root Port reset completed\n");
>   	return ret;
>   


