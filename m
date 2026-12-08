Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754016;
	b=aPv7ZGbGFpzfwuq73FN881VikWNjqxEV9xmHSiXRJfHNqMcYz1upfVQ6o8voj1C6Zrj6
	 r36pED8i1seS1ttMJdpUjC+VQfxMMHHM1DiN1alpkykLmq8L3M0XAig5//PVF9redsKxh
	 DECWAbw34AP8zYrcBJJUGsAOwbHbkBsj/GbjZsFcIaOS9eYAO0B/r1JVgBWlAAjb3rXfT
	 JKQqeI8wKeYfbZ4LCWuSjt8cUhZ8a0eeNyQaIdm2f73zhjOUboUJK6s34yEVfjYFcoS5s
	 +sQzt95nEL+c4hd2rqQzBvF+RrjE9Ox3T3hgmw3yueqPdBLeDO3dcDnklFQOIzn2VFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Izvguk0ySquxcQkfATm0WzQwZZCTAWYDIA7M32MTdWY=;
	b=3eWjlk8aHTa6KUxG5u0Lg70la8+wsP/fyVTxvkXihL5+GdZNUim3DTwaro7Own8xVIgd
	 63+AiiKsVQ7FUvIN/R8LNKmAtiHhbD4impTjXE7C2ASm7XjFp4faU9LYg2NDUlTJbDjef
	 4fobR6zq67MWtn0Xvu5UEzPS2pZAML9nLZaxCje1ihB4IGFNfm0JwiR/9ngvx52G3EWqB
	 hXHYA+0kLovGAW+7+kFXdQswGLqeUMWcCLBw8T/LV8mgWBnzIGaUFSRkD3x9VHfBpDErf
	 Hto9xncZWqMjt3y5HmEFvc6gG31rzycN0f8MbLAuv6zadBw8deRBpC5T2Ig0Mx8Omhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRyWB4ml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0C9606A31D;
	Tue,  8 Dec 2026 18:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRyWB4ml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C07E1F0092B;
	Tue,  8 Dec 2026 18:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754016;
	bh=Izvguk0ySquxcQkfATm0WzQwZZCTAWYDIA7M32MTdWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YRyWB4mlBjZWz3c6fc+0zWzV4nh0tdIKjHd4whIHcOFTF21sApuYMULqoP55WLpvd
	 b80rY0HRGngcuLpoe9sN5t4x/TFvtQTs2S+FBaYg/daMWJ1a06i30k4sE8NdKegmUr
	 rNjtABSGjbq//DQaJzU2yqvXwBvNWyO3sxv14Pa+E+1NjniaXe7mu42bbHx0K6wUQZ
	 draSb08u6wZaPGHfKisbY4nsp8VBZr4L+4lXK3coJoob4WpJhOjg6ZOnXJFNTIpQ/I
	 smWt+fysZH1Jw9ifOfKo3VDxmjE1g2sfaA+5/3l7qYp65n3CsHod8kfCC5P2BkDFMX
	 IBAM6Gm0qMQaw==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	soc@lists.linux.dev
Subject: Re: linux-next: manual merge of the pci tree with the arm-soc tree
Date: Tue,  8 Dec 2026 13:20:13 -0500
Message-ID: <20261208182013.3354589-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axgEYSkgZi2EXzGJ@sirena.org.uk>
References: <axgEYSkgZi2EXzGJ@sirena.org.uk>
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
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 01:21:37PM +0000, Mark Brown wrote:
> Today's linux-next merge of the pci tree got a conflict in:
>
>   arch/arm/kernel/bios32.c

316c5d0daac1 ("ARM: orion5x: fold plat-orion/pcie.c and hw_pci into
pci.c") folded pci_common_init_dev() into arch/arm/mach-orion5x/pci.c,
so the bios32.c hunk of c72fca32f8d1 ("PCI: Add
pci_bus_size_and_assign_resources()") has to follow it there. The pci
tree also removes pci_bus_assign_resources(), so as it is
multi_v5_defconfig doesn't build in next-20261208:

  arch/arm/mach-orion5x/pci.c:1016:4: error: call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]

It builds again with this on top. It will need a mention to Linus in
the pull requests too.

Reported-by: kernelci.org bot <bot@kernelci.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>

diff --git a/arch/arm/mach-orion5x/pci.c b/arch/arm/mach-orion5x/pci.c
index 2da278b94661f..f70a187c02e96 100644
--- a/arch/arm/mach-orion5x/pci.c
+++ b/arch/arm/mach-orion5x/pci.c
@@ -1005,15 +1005,14 @@ void pci_common_init(struct hw_pci *hw)
 		/*
 		 * We insert PCI resources into the iomem_resource and
 		 * ioport_resource trees in either pci_bus_claim_resources()
-		 * or pci_bus_assign_resources().
+		 * or pci_bus_size_and_assign_resources().
 		 */
 		if (pci_has_flag(PCI_PROBE_ONLY)) {
 			pci_bus_claim_resources(bus);
 		} else {
 			struct pci_bus *child;
 
-			pci_bus_size_bridges(bus);
-			pci_bus_assign_resources(bus);
+			pci_bus_size_and_assign_resources(bus);
 
 			list_for_each_entry(child, &bus->children, node)
 				pcie_bus_configure_settings(child);

-- 
Thanks,
Sasha
