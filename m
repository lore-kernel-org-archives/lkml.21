Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736102;
	b=g7jn05t+ZarJOLO3zYcCm35HJqjpflSHwEPY04sU7MzixEz9xlhkM9H4+IFoArX9UdPp
	 aV6y+K9aVr/OkQOgcZRFnOid5p6ulSCE9axB1HNYX2SNQidwD1tdM5Pguwr6eg9dQiclC
	 kExEDhrXbZeB/M8s7j95as8h1TCDWER6xw0N6uJR+8ivEauiRuGKPwRcflBd9seLmohHR
	 It3xkafdGrOe1/P7yOT4NWUn+J2FlnY32kJBARDfNmu45/p8uDWdde5wVXFOUWMuPVtQj
	 mT65Z1APZyD7GTOuE/ldP/P59HoD6+bR9ZhKeeN+ooirqsAOX4XJpyQqGX9iIaq8+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736102;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=ZWZjmgmCpXUB3ZRj9lV1Fl1GcZds6WKpshlsirM+ECo=;
	b=jUKhctFDJxGDLj6eCYasMaD+yjHn6QNRGayTZXd3K/wygcosJgXNKFp+HMtRbBkWODTd
	 x6opoRo/so31e4Xq67OULABM39I7EVUy4xrwhvqhHrK18nfdQ4beqa4+coWv3aX2/x6Qn
	 QmwjODPLxsRCUrr5zjS4+ZCs5Zwor7FT5EU0nfF4VARhPXvZygT7Y5/a0gOzNxmKRmEgD
	 vPHI6t8Jqxc1sn2M/6DaCNp3glgVArScIqzGDQBmPL29jcHj8raLFnGZwbp5K6hPH8Xze
	 Vb5djaWWyfzyn6m0Btp957bQfDfxT3UVnt7DaI/Ee9jvYXMTGzkLwLc4aztN+Igyq1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2hOrUZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F66606A31D;
	Tue,  8 Dec 2026 13:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2hOrUZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7667F1F0092B;
	Tue,  8 Dec 2026 13:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736102;
	bh=ZWZjmgmCpXUB3ZRj9lV1Fl1GcZds6WKpshlsirM+ECo=;
	h=Date:From:To:Cc:Subject;
	b=i2hOrUZ4F8/QRtCJ4hSxGarLO3EL35Pt+sji5xzQ49sioz+NtuFOhZfi360ms4mTE
	 LheXwTLhrqQPvEdVbXOJjEopSnnSuwYfeevdDRr6/lxC6tSIfDvj2ajXK7qQBz6tZq
	 l5Kifn8oB5qh4HEc1ZGznFW0JtqFl6u0A+/RxCMqRLutqcHbAbeX4bJmBt861u0hxG
	 T+bmPpQzGVaShZJjC7zPr+4JYxxcSje0QMxqsBbVqv22E6w7gj3YNfdxCjYqM9MBJG
	 443lh0psTr0ROcnhJGueyLvtQCKg4+9L5ZRophmPQYGTxIsqvOt36C+nuBrEYcnOKx
	 3+3JSxfFWF52Q==
Date: Tue, 8 Dec 2026 13:21:37 +0000
From: Mark Brown <broonie@kernel.org>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	soc@lists.linux.dev
Subject: linux-next: manual merge of the pci tree with the arm-soc tree
Message-ID: <axgEYSkgZi2EXzGJ@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="/aGm89wYv61fHaK5"
Content-Disposition: inline


--/aGm89wYv61fHaK5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the pci tree got a conflict in:

  arch/arm/kernel/bios32.c

between commits:

  e6f3817ff3caf ("ARM: remove footbridge")
  316c5d0daac12 ("ARM: orion5x: fold plat-orion/pcie.c and hw_pci into pci.=
c")

=66rom the arm-soc tree and commits:

  c72fca32f8d16 ("PCI: Add pci_bus_size_and_assign_resources()")
  ef77ff91a784e ("PCI: Honor alignment overrides")

=66rom the pci tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined arch/arm/kernel/bios32.c
index a6c7f271e31a4,80d3e33b914c0..0000000000000
--- a/arch/arm/kernel/bios32.c
+++ b/arch/arm/kernel/bios32.c
@@@ -16,6 -16,54 +16,6 @@@
 =20
  #include <asm/mach-types.h>
  #include <asm/mach/map.h>
 -#include <asm/mach/pci.h>
 -
 -static int debug_pci;
 -
 -/*
 - * We can't use pci_get_device() here since we are
 - * called from interrupt context.
 - */
 -static void pcibios_bus_report_status(struct pci_bus *bus, u_int status_m=
ask, int warn)
 -{
 -	struct pci_dev *dev;
 -
 -	list_for_each_entry(dev, &bus->devices, bus_list) {
 -		u16 status;
 -
 -		/*
 -		 * ignore host bridge - we handle
 -		 * that separately
 -		 */
 -		if (dev->bus->number =3D=3D 0 && dev->devfn =3D=3D 0)
 -			continue;
 -
 -		pci_read_config_word(dev, PCI_STATUS, &status);
 -		if (status =3D=3D 0xffff)
 -			continue;
 -
 -		if ((status & status_mask) =3D=3D 0)
 -			continue;
 -
 -		/* clear the status errors */
 -		pci_write_config_word(dev, PCI_STATUS, status & status_mask);
 -
 -		if (warn)
 -			printk("(%s: %04X) ", pci_name(dev), status);
 -	}
 -
 -	list_for_each_entry(dev, &bus->devices, bus_list)
 -		if (dev->subordinate)
 -			pcibios_bus_report_status(dev->subordinate, status_mask, warn);
 -}
 -
 -void pcibios_report_status(u_int status_mask, int warn)
 -{
 -	struct pci_bus *bus;
 -
 -	list_for_each_entry(bus, &pci_root_buses, node)
 -		pcibios_bus_report_status(bus, status_mask, warn);
 -}
 =20
  /*
   * We don't use this to fix the device, but initialisation of it.
@@@ -295,6 -343,190 +295,6 @@@ void pcibios_fixup_bus(struct pci_bus *
  }
  EXPORT_SYMBOL(pcibios_fixup_bus);
 =20
 -/*
 - * Swizzle the device pin each time we cross a bridge.  If a platform does
 - * not provide a swizzle function, we perform the standard PCI swizzling.
 - *
 - * The default swizzling walks up the bus tree one level at a time, apply=
ing
 - * the standard swizzle function at each step, stopping when it finds the=
 PCI
 - * root bus.  This will return the slot number of the bridge device on the
 - * root bus and the interrupt pin on that device which should correspond
 - * with the downstream device interrupt.
 - *
 - * Platforms may override this, in which case the slot and pin returned
 - * depend entirely on the platform code.  However, please note that the
 - * PCI standard swizzle is implemented on plug-in cards and Cardbus based
 - * PCI extenders, so it can not be ignored.
 - */
 -static u8 pcibios_swizzle(struct pci_dev *dev, u8 *pin)
 -{
 -	struct pci_sys_data *sys =3D dev->sysdata;
 -	int slot, oldpin =3D *pin;
 -
 -	if (sys->swizzle)
 -		slot =3D sys->swizzle(dev, pin);
 -	else
 -		slot =3D pci_common_swizzle(dev, pin);
 -
 -	if (debug_pci)
 -		printk("PCI: %s swizzling pin %d =3D> pin %d slot %d\n",
 -			pci_name(dev), oldpin, *pin, slot);
 -
 -	return slot;
 -}
 -
 -/*
 - * Map a slot/pin to an IRQ.
 - */
 -static int pcibios_map_irq(const struct pci_dev *dev, u8 slot, u8 pin)
 -{
 -	struct pci_sys_data *sys =3D dev->sysdata;
 -	int irq =3D -1;
 -
 -	if (sys->map_irq)
 -		irq =3D sys->map_irq(dev, slot, pin);
 -
 -	if (debug_pci)
 -		printk("PCI: %s mapping slot %d pin %d =3D> irq %d\n",
 -			pci_name(dev), slot, pin, irq);
 -
 -	return irq;
 -}
 -
 -static int pcibios_init_resource(int busnr, struct pci_sys_data *sys)
 -{
 -	int ret;
 -	struct resource_entry *window;
 -
 -	if (list_empty(&sys->resources)) {
 -		pci_add_resource_offset(&sys->resources,
 -			 &iomem_resource, sys->mem_offset);
 -	}
 -
 -	resource_list_for_each_entry(window, &sys->resources)
 -		if (resource_type(window->res) =3D=3D IORESOURCE_IO)
 -			return 0;
 -
 -	sys->io_res.start =3D (busnr * SZ_64K) ?  : pcibios_min_io;
 -	sys->io_res.end =3D (busnr + 1) * SZ_64K - 1;
 -	sys->io_res.flags =3D IORESOURCE_IO;
 -	sys->io_res.name =3D sys->io_res_name;
 -	sprintf(sys->io_res_name, "PCI%d I/O", busnr);
 -
 -	ret =3D request_resource(&ioport_resource, &sys->io_res);
 -	if (ret) {
 -		pr_err("PCI: unable to allocate I/O port region (%d)\n", ret);
 -		return ret;
 -	}
 -	pci_add_resource_offset(&sys->resources, &sys->io_res,
 -				sys->io_offset);
 -
 -	return 0;
 -}
 -
 -static void pcibios_init_hw(struct device *parent, struct hw_pci *hw,
 -			    struct list_head *head)
 -{
 -	struct pci_sys_data *sys =3D NULL;
 -	int ret;
 -	int nr, busnr;
 -
 -	for (nr =3D busnr =3D 0; nr < hw->nr_controllers; nr++) {
 -		struct pci_host_bridge *bridge;
 -
 -		bridge =3D pci_alloc_host_bridge(sizeof(struct pci_sys_data));
 -		if (WARN(!bridge, "PCI: unable to allocate bridge!"))
 -			break;
 -
 -		sys =3D pci_host_bridge_priv(bridge);
 -
 -		sys->busnr   =3D busnr;
 -		sys->swizzle =3D hw->swizzle;
 -		sys->map_irq =3D hw->map_irq;
 -		INIT_LIST_HEAD(&sys->resources);
 -
 -		if (hw->private_data)
 -			sys->private_data =3D hw->private_data[nr];
 -
 -		ret =3D hw->setup(nr, sys);
 -
 -		if (ret > 0) {
 -
 -			ret =3D pcibios_init_resource(nr, sys);
 -			if (ret)  {
 -				pci_free_host_bridge(bridge);
 -				break;
 -			}
 -
 -			bridge->map_irq =3D pcibios_map_irq;
 -			bridge->swizzle_irq =3D pcibios_swizzle;
 -
 -			if (hw->scan)
 -				ret =3D hw->scan(nr, bridge);
 -			else {
 -				list_splice_init(&sys->resources,
 -						 &bridge->windows);
 -				bridge->dev.parent =3D parent;
 -				bridge->sysdata =3D sys;
 -				bridge->busnr =3D sys->busnr;
 -				bridge->ops =3D hw->ops;
 -
 -				ret =3D pci_scan_root_bus_bridge(bridge);
 -			}
 -
 -			if (WARN(ret < 0, "PCI: unable to scan bus!")) {
 -				pci_free_host_bridge(bridge);
 -				break;
 -			}
 -
 -			sys->bus =3D bridge->bus;
 -
 -			busnr =3D sys->bus->busn_res.end + 1;
 -
 -			list_add(&sys->node, head);
 -		} else {
 -			pci_free_host_bridge(bridge);
 -			if (ret < 0)
 -				break;
 -		}
 -	}
 -}
 -
 -void pci_common_init_dev(struct device *parent, struct hw_pci *hw)
 -{
 -	struct pci_sys_data *sys;
 -	LIST_HEAD(head);
 -
 -	pci_add_flags(PCI_REASSIGN_ALL_BUS);
 -	if (hw->preinit)
 -		hw->preinit();
 -	pcibios_init_hw(parent, hw, &head);
 -	if (hw->postinit)
 -		hw->postinit();
 -
 -	list_for_each_entry(sys, &head, node) {
 -		struct pci_bus *bus =3D sys->bus;
 -
 -		/*
 -		 * We insert PCI resources into the iomem_resource and
 -		 * ioport_resource trees in either pci_bus_claim_resources()
 -		 * or pci_bus_size_and_assign_resources().
 -		 */
 -		if (pci_has_flag(PCI_PROBE_ONLY)) {
 -			pci_bus_claim_resources(bus);
 -		} else {
 -			struct pci_bus *child;
 -
 -			pci_bus_size_and_assign_resources(bus);
 -
 -			list_for_each_entry(child, &bus->children, node)
 -				pcie_bus_configure_settings(child);
 -		}
 -
 -		pci_bus_add_devices(bus);
 -	}
 -}
 -
  #ifndef CONFIG_PCI_HOST_ITE8152
  void pcibios_set_master(struct pci_dev *dev)
  {
@@@ -302,6 -534,15 +302,6 @@@
  }
  #endif
 =20
 -char * __init pcibios_setup(char *str)
 -{
 -	if (!strcmp(str, "debug")) {
 -		debug_pci =3D 1;
 -		return NULL;
 -	}
 -	return str;
 -}
 -
  /*
   * From arch/i386/kernel/pci-i386.c:
   *
@@@ -322,7 -563,8 +322,8 @@@ resource_size_t pcibios_align_resource(
  				       resource_size_t size,
  				       resource_size_t align)
  {
- 	struct pci_dev *dev =3D data;
+ 	struct pci_resreq_data *rr =3D data;
+ 	struct pci_dev *dev =3D rr->dev;
  	resource_size_t start =3D res->start;
  	struct pci_host_bridge *host_bridge;
 =20
@@@ -336,7 -578,19 +337,7 @@@
  				start, size, align);
 =20
  	if (res->flags & IORESOURCE_MEM)
- 		return pci_align_resource(dev, res, empty_res, size, align);
+ 		return pci_align_resource(rr, res, empty_res, size, align);
 =20
  	return start;
  }
 -
 -void __init pci_map_io_early(unsigned long pfn)
 -{
 -	struct map_desc pci_io_desc =3D {
 -		.virtual	=3D PCI_IO_VIRT_BASE,
 -		.type		=3D MT_DEVICE,
 -		.length		=3D SZ_64K,
 -	};
 -
 -	pci_io_desc.pfn =3D pfn;
 -	iotable_init(&pci_io_desc, 1);
 -}

--/aGm89wYv61fHaK5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYBGEACgkQJNaLcl1U
h9CwnQf+NQYx7FRjki65lhxzC31oRemgdtFyD85SBecNHmkV3j05o35QZBJtag7R
+pBeKcxZ+i7OIiEn7Irl95VFFRpNSaTZDYPa6ROGbEwPxUw630I/G+pksZRtGeGC
4a6DkFf6sJ9VGijGIYTJtk27izmEFZevgOasjcQjtw0un1Ngq120KKyJjBuCkWLo
81s5idunHunU33Sw/Z0Zr0we0xTz58obx06RQ5RLsqX3z/KkVeHmjwExd2tsC02V
3omUmwcWpC7a5AUXnbCQKRQDrvuMlIpXc9CB2nbanly11gg5UgOxPEr0KNqTkQ5l
tEaG+R4Ast0lQGpSul3K8RjwDoDagg==
=fBHj
-----END PGP SIGNATURE-----

--/aGm89wYv61fHaK5--
