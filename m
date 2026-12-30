Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643645;
	b=mY1qyuBoroNtBcV7wDuwo3WoPAbIt29kwRqx5/RZqjN+XLXjVBHCz5t20f8qAyCLaxRG
	 30JpRIYa0I6w578WNEYYSX6HMD/KW/aD7R/7+Osg4OfYGekmjZXAsecB1+pWlZ2uQ61pv
	 v9jib2+sHd+SmYgkSqYHYzbnSQ4MC+EeYqHlBpbzi+J/oPqqmKc9kl5jZhiMXN85aEYSK
	 T1y7D87Ts98Mg8gtyNFqAjmC/bvMoE1sZMrxdZSf82k4OpuJSOUPN6z2o1HN26taTgl1g
	 gYRMrPKURe5JgIgXvwdWbaI39KhevHy6aVXoXflxbcet22o16WeIUCyvbWt+LNSKOyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643645;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XKONiuwVnRRu+F9xtRzZhvIDqbgL4iDxfKozc89gOAE=;
	b=KAEDft3F9TqyMhePhMNYYAap8b8SupAcCcPoPfhiDiKJuEGV2Y6Fo2raxmiWtrxlxxTE
	 EWufMi8jZE+qYlBwZoduwXVydHSH2mFjzvg9xYXCw0KOzJzuTEH4uqykX4CrumwNWPudt
	 w0FuenOwH8s/yGx1olOw+tk24EDB093qCM5aOcl760dcMs7M5kEFoYzKsS4FQF+WhKYr3
	 toe7q6J6+BwU1Cef4BJDXsKQkAobgVi1wyMGC6OS1SPx/RAUaYCG1F7Fb9asg0BK36RM3
	 7pw9bkyPfUSuj5li2gjfinfC3XCum3kCN8DL9MKoh9iBEQytJeV1bvQqaPlzqVhbgbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2200606A31F;
	Wed, 30 Dec 2026 15:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2200606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 8FC7B20076;
	Wed, 30 Dec 2026 15:14:02 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Date: Wed, 30 Dec 2026 17:13:51 +0200
Message-ID: <20261230151352.19935-1-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Dear Roman,

Thank you for reviewing the series. I included the Devicetree
maintainers and mailing list in Cc. Could you please clarify which
recipients you would expect in To for the binding patch?

> Are you sure the chip is physically present on the board?

Yes. On the Volla Phone, register 0x00 at I2C address 0x34 returned
0xe6 on five consecutive reads. The upper nibble identifies the MT6370.
I verified that flash channel 1 drives the rear LED on both phones.
On the Volla Phone X, I also tried all four indicator outputs. None
produced any visible light.

I should have been clearer about "downstream". I reproduced the probe
failure on both phones and tested the same driver change as patch 2/2
on both. The kernels were based on v7.4-rc7 for the Volla Phone and
next-20261218 for the Volla Phone X, with out-of-tree board support.
I tested the standalone series in User-Mode Linux (UML) with a
simulated I2C adapter. I had no board with indicator LEDs fitted.

> Perhaps, add mt6370.dtsi like most PMICs do, include it in your board,
> [...]

I agree that a separate check for each unused function would not scale.
I tried adding an indicator node with status = "disabled" and no LED
children to both board DTBs. That cleared the missing-indicator error
with the existing binding.

In UML with CONFIG_SYSFS=y, the unmodified MFD core skipped the
disabled indicator and the flash driver bound successfully.

I did find one exception. With CONFIG_SYSFS=n, CONFIG_OF_KOBJ is also
off, so the kernel drops disabled nodes when unflattening the tree.
In that configuration the MFD core registered the indicator device
and the RGB driver failed to probe, just as when the node was absent.

Both phones use CONFIG_SYSFS=y, so a shared mt6370.dtsi with the
indicator disabled by default looks sufficient for these boards.

Would the MFD and Devicetree maintainers prefer the shared .dtsi
approach, leaving the CONFIG_OF_KOBJ=n case to be addressed separately?

Best regards,
Erik Inkinen
