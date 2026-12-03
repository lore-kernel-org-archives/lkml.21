Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316733;
	b=WbZCju3rIGgXuU1RDvlM7JtyCm3mvZRELyh6jRnItuaMqyPMhEKtDhVhyGLIrlBRbQxm
	 WHBN9taAF9BBCao1XJZjfiSaeEFXrCO2NRef8H+BUGkM2BbMO1ehIngBibGtRbhfDQ7YC
	 vi80tWpO7Gvf1immdx5AYWMRDV+4DDX/2IiCGnNMFhBs3PJeq9IYny/9SdFotrS/FJwKO
	 uh2ICMxfYsWAFi2d3WfRfDriJIFv5gX4HFGfaXSR7fNr0yK2j3uW70E4Agd0nCQcV3r+x
	 pd5ZleX7PaKGF0xvSERbDOZLEmdrjso/CrYnGQBu8XtmsbkorUeFB6JUhpiU/6UY+Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316733;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jLhlbq3AOF3aDaj6APaksTCLBEpQgGVP6UmzknpBoJ4=;
	b=OCLm2mQak4BWK/1vdzgWQTRfrI3fTTNC7YujFqIr4OhAx6JX2GG6VhXYEI2TzJ9HuvCd
	 xLCaRoMuNY1ohnW0QohcS51cnfMq5spS4+g9WWzHjCLJHrcGnzW6bUQ0DMoM445HV8Peg
	 YO9v2nV7QSyCPoyhbEV9+D4WH6X1VWTVh+mDu1/tBSGUbSMHkuA4w3gyKNRFA6Gs0sKrw
	 7jzo3tTsIhNqkTGgu+Z+7fhJ1y46fawnDjR4fKb3Ev2inpF7g7FGWBrx0x97rzFkVyTvm
	 TtGJIxl1T0qRkekV//Tk2+0WH3I6wE8/a94TDlidI9qSHDj9vohJCmtE2euUmWU5A5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=E5zzZnB0;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBA8A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=E5zzZnB0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 32F0A14BF;
	Thu,  3 Dec 2026 08:52:09 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 05ECA3F86F;
	Thu,  3 Dec 2026 08:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796316732; bh=BaqSQpfsRJi1QwQ8FEvZhNCbY674FsWPH5RgnJpIDTU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=E5zzZnB0e69DUNScwL2DdJunVBPOlF75HGeMY1K2Y19PEZ3sm4LXw+uSu8r2PWp1I
	 3HgE7b2IG0WbLHQoczSGAnTP8Bd+iPKuVrDfrZVW4B7MhECuGgZ0FEkpN/8IvmofKH
	 hdpo+/XQSv44cNkSN7r12twTVdgT8rY4EfB3WbBg=
Date: Thu, 3 Dec 2026 16:52:07 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>, GONG Ruiqi <gongruiqi1@huawei.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <axGeN1E1N0IpthrK@e129823.arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
 <20261203154132.GC1074888@ziepe.ca>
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
In-Reply-To: <20261203154132.GC1074888@ziepe.ca>

On Thu, Dec 03, 2026 at 11:41:32AM -0400, Jason Gunthorpe wrote:
> On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:
> > 
> > > This RFC patch series introduces the arm_firme, which provides
> > > the common APIs used to firme service driver implementation.
> > > each firme service driver would be implmented based on the smccc-bus
> > > with common APIs and add firme attestation provider with smccc driver.
> > 
> > Hi Yeoreum,
> > 
> > For an RFC I like to see something that tells me why you don't consider
> > it ready to merge.  Is it spec isn't finalized, or your have questions?
> 
> I though the spec was still alpha? I know we are still having
> conversations about what should be written in it..

Yes spec is still 1.0 alpha 4, But I think it wouldn't prevent this
series from being merged?

-- 
Sincerely,
Yeoreum Yun
