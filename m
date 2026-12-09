Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849233;
	b=bCcEJKpqUTFBE7F1/+ha6UYx8NOFrpS/WEvllI3ITblPmRcIWtflvl+PgIWYv7xg/2fU
	 p7T4JgGxEgPBIpDgTabpz7iYL2JLLFyd19Zd7FapBJ78O+tLSFBtpTZqp8BFVA4t/zsEv
	 WWz04Nhscijw+R05/V7+jhQUq4Rc+8UzXYui5dRMyuoatU/5z8t+odfm7f5wdt9GRjBqY
	 aG0pSaKtDAuHQ2RwSCKyXaulHkF5200F3OSD/hbdFpdkiA7/JBB6EY5Oo2L2QI48jUp+u
	 mc0mwRGdPif7pc2EsZZWRAy+AF8Xs90xbDd+llTmJ2dYGDytfht5r94KSg0vxAzmwfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849233;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=+qoApDI7wwDWjyZVI7OJXF5btxXXC/OtQXWBO98BuJw=;
	b=Hzzhwp8FkbalKViHbjXGD4okzMmBzU/mqsfUTAgXv+Jn72YT9mI8HHaHEWHK1Xlwse6m
	 BtIIPNzCtyllw5A6Knx5Tc8S5ab9dD46G71mo6sVswh6Z4aG2rxuzfzt5DGgH9VBWr7wj
	 DPRFr37IeCPTd07/POtHX270VnHt3EMK8lPvjDInP3AwURAuMcfOgGdQrnjaWfDIt6rYV
	 9V6g7Hw4bez3KtMuru5o8cjhwiwtYlQ6HDML/DwcKh0mVjd3SODXVAQz5XlLl/BDgpyLD
	 3CHyue2WgNx74PTE8gDm087vQwaduP/FOqKJwtcKV+AZfDuqIsUREIHOwDC8agEjFuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fo7FDNx/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6359B606A325
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fo7FDNx/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76BF1F00A04;
	Wed,  9 Dec 2026 20:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849233;
	bh=+qoApDI7wwDWjyZVI7OJXF5btxXXC/OtQXWBO98BuJw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Fo7FDNx/qKoEY2tZ5mXcRCGyE8A7vVh8TZQjBkKFQg1fLUsdpHZuyDWmigTxCndTL
	 EF6N4KPFbCFRHR+PeqRZ0xfc+AWDOY0W/59Bt0KonPlWOG6cw0vjbPMzkbzXrblnUd
	 8uGiYyFXEOBehjg7UZaaky3KekSmW5W7UNwlco5bqglMenG+etDR+IrvsEn1IxsU3i
	 eFma3yJyYeD5YaoOSx/I9EF1Y+iT/4/jdp2fiI7mtbauIHqhAQSYJwC6NcW1SJJE2S
	 3Wp4AoIsldYtGkIftApuwE5IHc/yqWBp3NHjeQYsA5ItvOBWwjvG1zbHM8hh4zxCai
	 lWUIUy9MDlzmw==
From: Thomas Gleixner <tglx@kernel.org>
To: Sascha Bischoff <sascha.bischoff@arm.com>, Marc Zyngier
 <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Radu Rendec
 <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, "Rafael J.
 Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Fuad
 Tabba <fuad.tabba@linux.dev>, Sascha Bischoff <sascha.bischoff@arm.com>,
 Sashiko AI <sashiko-bot@kernel.org>
Subject: Re: [PATCH v5 00/13] irqchip/gic-v5: Fix misc IRS and ITS host
 driver issues
In-Reply-To: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
Date: Wed, 09 Dec 2026 21:47:08 +0100
Message-ID: <87jylii3lf.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 09 2026 at 16:40, Sascha Bischoff wrote:
> The series is based on v7.4-rc6.

Groan. Patches for irqchips are based against tip irq/drivers and not
against whatever you pick and chose.

You could have spared me to figure out why patch 8 does not apply and
told me that there is a resulting merge conflict with Linus tree.

Yours grumpy


