Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116111;
	b=NmzGOPpwFgVTlojdxx62KRTOAgnnJHjGPX2nOcG9mWdEwOHw65m06ZZMX23yxvbHKArU
	 HMTlVPlDiltUub+9/BWy377yF1rDf3UQQ6dU4lBOM1Ue2GAqSpWjJwgrKbA0J1j6xsYk+
	 zZTUWmVfdOYp7/Y0e8gJg4rEoagBDjL+O25DUzVyA6dORcWV+8VnBac6L/iet9SmpjbG0
	 llRORHryEWgu/ohA6NnN3xXeRY2RZVDTbiM+R0MMeYdRlvfk3FVFijL5C2S0vtPhUGAy2
	 3kaU5/xl6bNVARE2XfyDJXVpLDvYsndOV+fLNGDf3HQmkwPmZJQIkqTY2UXICok8PiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116111;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=/wSDl5Ec379F6JOmnq89IotCj89o0SXFLy+kS51INwY=;
	b=o6sXUVlAb5Fz4Pn0V33axC3yH120mHHGkze0VuYnBHByzqcvsN9StPitLjF5HjsCtgq+
	 zw9Bu2V/qcaoDaJ/V7xpBomW/iwDWVslspTz0D3SiaDqJe4NNtE/iEdb0Eiuw6TKoMt/5
	 ySF/LxA6P5BWrHrT12iGPjUleVrmOJVDu1FEETna1kj/bv+9YlGgv0BeRDNg7AayQRCaM
	 vGWG3xVLu/H9K3kzhY7XfFgXaIJrbh19n6jtxlyDYxvYTd82sls6SwsL0dI9dftRfS8lZ
	 v9cwvguqZRZXp81rjXzY0Q6Auy7N6ItBZJmn6vly/8Un9C4+/6ytm4HMfGalVM7zg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iSXIv0La;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D3B606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D3B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iSXIv0La
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BC43C4E417C0;
	Tue,  1 Dec 2026 09:08:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8293D603CB;
	Tue,  1 Dec 2026 09:08:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 351AE11EA0AF0;
	Tue, 01 Dec 2026 10:08:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796116108; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/wSDl5Ec379F6JOmnq89IotCj89o0SXFLy+kS51INwY=;
	b=iSXIv0Lar3OVRWfTa4tpzYLh0QcuOUSRiqyifAQMYjqH/RNVrwBYq61FNVDpVw4uiitCky
	9WSO0eT0/AISdJVY5fQv3gR2ZXC76pKvBQoiVFQ5VUOiXqq7JhbFVStjZkFVevMJHdYoJL
	5JcHpoy4bmhlGjVFVUz3SCILrWMJTI3r6q9KYlBwV1cYGIx/8ce3rrhYSsxXdcdZV/BM4f
	7kFg8VzspdjGqZywFMWZNiXPxH5uqno/xrukj894dM/zUYRxK2+DzgqSSRV6j2VeUAaq73
	aUtlqaL6wA+Uq1b7HaZfCoNh+tzXOMxw22akWWUjgHaPoBJDOkfbgBwWiLTx6g==
Message-ID: <237a9b5170ecbda43074cfb07b3eb04458dc1b9d.camel@bootlin.com>
Subject: Re: [PATCH RFC v2] PCI: pciehp: Fix AB-BA deadlocks between
 reset_lock, pci_rescan_remove_lock and pci_slot_mutex
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Lukas Wunner <lukas@wunner.de>, Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Lorenzo Pieralisi
 <lpieralisi@kernel.org>,  Krzysztof =?UTF-8?Q?Wilczy=C5=84ski?=	
 <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob
 Herring	 <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Nirmal
 Patel	 <nirmal.patel@linux.intel.com>, Jonathan Derrick
 <jonathan.derrick@linux.dev>,  Frank Li <Frank.Li@nxp.com>, Manivannan
 Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Date: Tue, 01 Dec 2026 10:08:18 +0100
In-Reply-To: <awyT2eWWL12bLxcH@wunner.de>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
	 <awyT2eWWL12bLxcH@wunner.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Lukas,

Le dimanche 29 novembre 2026 =C3=A0 22:06 +0100, Lukas Wunner a =C3=A9crit=
=C2=A0:
> On Thu, Nov 26, 2026 at 12:26:45AM -0800, Qiang Yu wrote:
> > Commit 5b3f7b7d062b ("PCI: pciehp: Avoid slot access during reset")
> > introduced ctrl->reset_lock to serialize a Secondary Bus Reset (SBR)
> > with the pciehp code paths that read the Link Active and Presence
> > Detect bits, both of which flap during an SBR.
> >=20
> > pciehp_ist() holds reset_lock across the whole event handling,
> > including enumerating or de-enumerating the hotplugged devices. That
> > nests two PCI core locks inside reset_lock, each taken in the opposite
> > order by a concurrent SBR, causing two AB-BA deadlocks.
>=20
> It looks like you're trying to fix two separate deadlocks in a single
> patch.=C2=A0 Can this be split in two patches?
>=20
> > A Root Port reset from link-down recovery takes them the other way
> > round, pci_rescan_remove_lock -> reset_lock (the boot path, via
> > pci_host_probe(), takes the same reverse order):
> >=20
> > =C2=A0 qcom_pcie_global_irq_thread()
> > =C2=A0=C2=A0=C2=A0 pci_host_handle_link_down()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_host_reset_root_port()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_lock_rescan_remove()=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 # pci_rescan_remove_lock
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_bus_error_reset()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_reset_bridge=
()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_=
slot_reset()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 pci_reset_hotplug_slot()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 pciehp_reset_slot()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # down_write(reset_lock)
>=20
> Why is it necessary to lock rescan/remove for a reset?
> This looks wrong.=C2=A0 I suggest removing pci_lock_rescan_remove()
> from pci_host_reset_root_port().

Manivannan said in the v7's cover letter [1]:

"Added pci_{lock/unlock}_rescan_remove() to guard pci_bus_error_reset() as =
the
device could be removed in-between due to Native hotplug interrupt."

On the pciehp side,

pciehp_unconfigure_device()
  pci_lock_rescan_remove()
  pci_stop_and_remove_bus_device()
    pci_remove_bus_device()
      pci_destroy_dev()

So if you don't get the unscan lock in the reset path, which can happen in
parallel, you risk a use-after-free.

Cheers,
-Paul   =20

[1]:
https://lore.kernel.org/linux-pci/20260310-pci-port-reset-v7-0-9dd00ccc25ab=
@oss.qualcomm.com/
