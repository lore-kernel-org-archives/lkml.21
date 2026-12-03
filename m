Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316636;
	b=b5kKvTtjzXrElgH5iIhMgYJwPDNMMJjrhO5YOPa6gm6/FN2VViKbCAMpBmJX2+Ee+VPq
	 990y/sC352mxmR5xrHRYwaKsPomEBesrRkUYEs7L5UINHDJem/+iNszjZp93RbPoaAPS8
	 pW38ltT3tB2m2dxU79FwDEaZjFWUbk2Mplq19QgdTcZzoZ6WFaQm1zwfMfFbjIFmBX7oS
	 ku8p2mzm3Db1Rv5iYj2W48ZMv7h0qWY8bGW4IlLtIQth198ScTzGPM4qd88ar5pQZmyGk
	 MJp9lpy3lIRkDvVPUmMJiMfFbXfGtrDomnDPlg6grVjLFzFsxN1U5l0xjcIxnIj+iKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316636;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=19yx7ttTAwEF+Tzb8YJPk/Pzyr1h4WpzwDsYwRrj3HU=;
	b=1tcxLaM65wxI+JR3UJT06vuhxFTjDRF1z6U52/d9e4GnHWWW7aQ/Diw7cpuLoIHqbN2N
	 uOVwhkDLadkw7owfksQTtSsn2cGWPxBboqiUOOHl+ms5UuiMBV9F7nGBUADTCKE6dfGc6
	 NwL0y3dgjL0OwDinp4KTLqn60uxeb1Zt1KkFPj56wvxY8cG2ImIQoJ8NsF15sex7xfPFu
	 RL2/Jw9qIYrKmz2X9l+oAFzVDBKyE1+Hfo8CUjAcqpL22bwwM+WsmfsWE7evEL9WFze3x
	 98NF/Yq/QpWLMvvmct3w2fBGxvrh7p2Wwhav9zos6Agb6NMnmtsTjGJE6BMwz2mxROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oVvQTbio;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 680E3606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 680E3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oVvQTbio
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EBB9E1477;
	Thu,  3 Dec 2026 08:50:32 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7ADB63F86F;
	Thu,  3 Dec 2026 08:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796316635; bh=foR5XqMkSZDPFEf8sNpC9HFEiMS2A/+4t7cudzmCbU4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oVvQTbioGmw4WsttpwPN8yoIzxmCEfEaYPjaJefMkO37KM9E/2BLBu7W5tEDsO91s
	 Aj+LvUvsJv7SfguDHPHwh6NSZQO+wbNgpKuyaXIjB7K7lSu8YVA6wmT/asgjlGYenL
	 tdfhbtR88CTDy/4HEUBG14yyqAc1CLr22SJKQnrw=
Date: Thu, 3 Dec 2026 16:50:30 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <axGd1rT5M64jXE0M@e129823.arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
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
In-Reply-To: <20261202141657.000002ba@oss.qualcomm.com>

Hi Jonathan

> 
> > This RFC patch series introduces the arm_firme, which provides
> > the common APIs used to firme service driver implementation.
> > each firme service driver would be implmented based on the smccc-bus
> > with common APIs and add firme attestation provider with smccc driver.
> 
> Hi Yeoreum,
> 
> For an RFC I like to see something that tells me why you don't consider
> it ready to merge.  Is it spec isn't finalized, or your have questions?
> 
> If questions I would expect to either see them here, or a statement that
> they are in 'patch X'.
> 
> If you are just being nervous about reception hence RFC then don't be!
> Lots of series evolve a lot after the author first posts them - that's
> the normal process, but it isn't what RFC is meant for.
> 
> Thanks,

This is because of attestation platform from Jiri isn't yet merged.
Though spec is currently 1.0-alp-v4, It's ready to merge.

Thanks.

> 
> > 
> > This patch based on arm64/for-next/smccc-bus and attestation branch [1-3].
> > 
> > To: linux-kernel@vger.kernel.org
> > To: linux-arm-kernel@lists.infradead.org
> > Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> > Cc: Catalin Marinas <catalin.marinas@arm.com>
> > Cc: Suzuki Poulose <suzuki.poulose@arm.com>
> > Cc: Steven Price <steven.price@arm.com>
> > Cc: Sami Mujawar <sami.mujawar@arm.com>
> > Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
> > Cc: Jiri Pirko <jiri@resnulli.us>
> > Cc: GONG Ruiqi <gongruiqi1@huawei.com>
> > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> > Cc: Mark Brown <broonie@kernel.org>
> > 
> > Link: [0] https://support.arm.com/documentation/den0149/latest
> > Link: [1] https://github.com/jpirko/linux_mlxsw/tree/wip_attestation_all_2
> > Link: [2] https://lore.kernel.org/all/20261113155515.2510194-1-jiri@resnulli.us/
> > Link: [3] https://lore.kernel.org/all/20261113160838.2512652-1-jiri@resnulli.us/
> > ---
> > Changes in RFCv2:
> > - rebase on the attestation infrastructure.
> > - librarise arm_firme.c from firme driver.
> > - add firme attestation provider.
> > - Link to RFCv1: https://lore.kernel.org/r/20261019-firme_interface-v1-0-27895c9cebaa@arm.com
> > 
> > ---
> > Yeoreum Yun (6):
> >       firmware: arm-smccc: introduce match function
> >       firmware: arm_firme: introduce arm_firme
> >       Documentation/ctlv: introduce ctlv-attestation-firme family
> >       ctlv: add auto-generated files for ctlv-attestation-firme
> >       attestation: providers: introduce FIRME attestation provider
> >       selftest: attestation: add firme_attestation_test selftest
> > 
> >  Documentation/ctlv/abi/ctlv-attestation-firme.yaml |   19 +
> >  Documentation/ctlv/abi/families.registry.yaml      |    1 +
> >  Documentation/ctlv/families.yaml                   |    1 +
> >  Documentation/ctlv/generated-files.yaml            |   11 +
> >  .../ctlv/specs/ctlv-attestation-firme.yaml         |   20 +
> >  drivers/attestation/Kconfig                        |    9 +
> >  drivers/attestation/Makefile                       |    5 +
> >  .../generated/ctlv_attestation_firme_gen.c         |   64 +
> >  .../generated/ctlv_attestation_firme_gen.h         |   40 +
> >  drivers/attestation/providers/firme.c              |  292 ++++
> >  drivers/firmware/Kconfig                           |   36 +
> >  drivers/firmware/Makefile                          |    1 +
> >  drivers/firmware/arm_firme.c                       |  275 ++++
> >  drivers/firmware/smccc/bus.c                       |   24 +-
> >  drivers/firmware/smccc/smccc.c                     |    3 +-
> >  include/linux/arm-smccc-bus.h                      |    5 +-
> >  include/linux/arm-smccc.h                          |    1 +
> >  include/linux/arm_firme.h                          |  261 ++++
> >  include/uapi/ctlv/ctlv_attestation_firme_gen.h     |   34 +
> >  include/uapi/ctlv/ctlv_families_gen.h              |    1 +
> >  tools/testing/selftests/attestation/.gitignore     |    1 +
> >  tools/testing/selftests/attestation/Makefile       |   10 +-
> >  .../attestation/ctlv_attestation_firme_user_gen.c  | 1547 ++++++++++++++++++++
> >  .../attestation/ctlv_attestation_firme_user_gen.h  |   47 +
> >  .../selftests/attestation/firme_attestation_test.c |  232 +++
> >  25 files changed, 2928 insertions(+), 12 deletions(-)
> > ---
> > base-commit: 7ff5e548abbc2312431d4eea9ad283347963a6e2
> > change-id: 20260729-firme_interface-75616c45a203
> > 
> > Best regards,
> 

-- 
Sincerely,
Yeoreum Yun
