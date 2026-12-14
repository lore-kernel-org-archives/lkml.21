Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255255;
	b=GvPjLQ8d94UcjzAfGPHPCVkXoQg5KwGNt39BqPgAZ0on+ySoWIXQ5u4imeY8aA3ZCMDc
	 vjP5NUWgpcFVT+on5efckP/h9CbDpg7lJmF4IGIlKAgF4AvXcKbF2IyiuP/C/OkhSmQAh
	 MGBuq/LPPq1i7WpiYVyLOuXmwByN9u+BfUEC0sqSUZ/KvUV02HaIJa8DGW7XT8o+vQoNK
	 XMFjqoEZ6s+MibDHj6RUbVJSoWyDAOPANxRmVGPxjU1V8x9YS6/pqm8yBl0LcnZ8Ic8VK
	 E2zbf5YWR7fkMkR2kQV73d/ZgXChuSJc/i2bxj9E9hY4NBxGqbE8y9qO7tRXryxaGlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255255;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rlCalsHXF2lkItaJaok9aivUHqZ5+oER8B5htSHU27Y=;
	b=1krXEMp9pGOyaOUJPkTBhpjlrYfFduW4sMEE3JgH3wHDrVMT38B5iIT4U1P34zehtmD/
	 BbRdcXMaIPvO5tOF9pD5o5RClwH49rHQydmhVBsvRSREAZATwzjj4unXG4HB88oTKIRoS
	 ZLNfmFRR4iBD7087eK7MMzMkopaVxFCiVHI+MA0aLRTev2uTGMtJQgOp6J04nFVketC0O
	 cqV8ksgPxG8GvyMtLMkhG45NL06J1SY9EvX18DQXMAXXQdx/0Rjo2R6Agr1bvN5caBY04
	 a69OXDG+o511YcNQZ14cc8UnnlYu6+xem3PdwkIumCVPtT5U0iodu+UnsWLIQlQjRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RMy3Qqif;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22F18606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RMy3Qqif
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C2360143D;
	Mon, 14 Dec 2026 05:34:11 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 42A733F632;
	Mon, 14 Dec 2026 05:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797255254; bh=Dvp5/EtXBLSklRLaMLJ99IXSWFaJN+jkLtNyBJcnKpw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RMy3QqifYGlkJ/P/M5WboLAgPWkroBV2ArJeBolKyaY35A1lM4Y5XH+jyA/6JU1wu
	 qnJ9rHk89qn20F+qe/1EG2hk5mCu0/r3oDKgXMrU5Qdq70anAT7EKuEokZuquhqGPA
	 liAfQDg8ive/mt+4dDUCU2fLgyQIX+mn+yLyX+hI=
Date: Mon, 14 Dec 2026 13:34:09 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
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
Message-ID: <ax_wUR7a-oLJcPoX@e129823.arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
 <20261203154132.GC1074888@ziepe.ca>
 <axGeN1E1N0IpthrK@e129823.arm.com>
 <20261203180347.GG1074888@ziepe.ca>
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
In-Reply-To: <20261203180347.GG1074888@ziepe.ca>

On Thu, Dec 03, 2026 at 02:03:47PM -0400, Jason Gunthorpe wrote:
> On Thu, Dec 03, 2026 at 04:52:07PM +0000, Yeoreum Yun wrote:
> > On Thu, Dec 03, 2026 at 11:41:32AM -0400, Jason Gunthorpe wrote:
> > > On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:
> > > > 
> > > > > This RFC patch series introduces the arm_firme, which provides
> > > > > the common APIs used to firme service driver implementation.
> > > > > each firme service driver would be implmented based on the smccc-bus
> > > > > with common APIs and add firme attestation provider with smccc driver.
> > > > 
> > > > Hi Yeoreum,
> > > > 
> > > > For an RFC I like to see something that tells me why you don't consider
> > > > it ready to merge.  Is it spec isn't finalized, or your have questions?
> > > 
> > > I though the spec was still alpha? I know we are still having
> > > conversations about what should be written in it..
> > 
> > Yes spec is still 1.0 alpha 4, But I think it wouldn't prevent this
> > series from being merged?
> 
> Given ARM doesn't put any decent way to negotiate ABIs, it cannot be
> merged until ARM commits that the ABI is stable.
> 
> Even beta without that commitment is not enough to merge it.

The release notes for version 1.0 ALP4 explicitly state that the Base, GM,
IDE Key, and Attestation service ABIs are at BETA status.

This guarantee these ABIs will not change.

Therefore, ABI stability should not prevent merging the FIRME driver
based on the 1.0 ALP4 specification.

I'll clarify this in the cover-letter next.

Thanks!

-- 
Sincerely,
Yeoreum Yun
