Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327088;
	b=pFDJV4tihk41n4FoxHX3x+QkuTg6LueFZEZk1eObrz8ILPJp4W3UqB89haXE8grrheqe
	 KTMV30IHq0su5z8Y4TDS/US5sFMu6oSrIQwanxgFym2iVHoUoSMAfmV6SlfTkE05rC1lQ
	 wJg0d8Urlkd9LSU4Xc8uANjJb4SjjM5dRyoHvJKrPWFn2hM5jQ8DK4hXwu2u/4eriCdTG
	 TQmSANdguXq39BscNESwv1dHmXzgqgF9zE/GwQlbHJNREntCV2+FLewPuWUHxQgRQoIKc
	 x04ZZUMPuXw3ZaS496F/KCS8HJG7FL/O4/scuJqrQR/vNxy5hJOpLQPiRJIAajzxoIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327088;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=58JTWhLnATXUTfdHK69VxKlgb3YRZxu5VmRTCTmAwoc=;
	b=hdDvgb4Xc7N7jyapwguSjLRoeek6/i5tetkvv888FLkiaUbsHF8492WlQ00b8Wi1FtQT
	 Vl8X09cG83i6S+IxVBykT7IsM8N+4503QIt/N5UswRuABh67m7hNG04/VFW/5XzBOkesg
	 c2WNT434a3lJy88MdyeUOTrgoJoz8DrHfcoi97p6q+YNgmR6bmlpIre+Y5dZcI1mFPLzX
	 cloIIu3Ir1fuCHnm4Ar5WACorAH/Yo9Y4kGvWedn02ReOMb8FZUU8jjbOSCtMHtQjr5qz
	 nA216LRGe75YmJNE9ZT+xePNDJBGD/aNdfn0K8dcDXzbV0n1EAVAOnHQD7lY//94ZuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=c1mydFs2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A333606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A333606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=c1mydFs2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 65B57497;
	Thu,  3 Dec 2026 11:44:43 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4A8343F632;
	Thu,  3 Dec 2026 11:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796327086; bh=H9YDRzaNBrTduyx9AzTer/2HdB9kC95Of207Wu+p5PE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=c1mydFs2cWYlvmbJBuPnbzt5Ju86p6PIX55fJldqiURUp3Xatcj+nYzOh4UGX+HIi
	 xLfmBnyHGwfWT6YjYmhpAwHY4YA5F8VKxYB6MTCuKTEQOEWQ+PK3oSOC2uBJ39Ic+Y
	 Pt0RShvw9I4i5ZLJE3joPUnE+O8bzYavPqXjFh1M=
Date: Thu, 3 Dec 2026 19:44:36 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Yeoreum Yun <yeoreum.yun@arm.com>,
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
Message-ID: <axHGpNx_s8eLq_hr@e129823.arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
 <20261202141657.000002ba@oss.qualcomm.com>
 <20261203154132.GC1074888@ziepe.ca>
 <axGeN1E1N0IpthrK@e129823.arm.com>
 <20261203180347.GG1074888@ziepe.ca>
 <20261203104800.00005972@oss.qualcomm.com>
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
In-Reply-To: <20261203104800.00005972@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 10:48:00AM -0800, Jonathan Cameron wrote:
> On Thu, 3 Dec 2026 14:03:47 -0400
> Jason Gunthorpe <jgg@ziepe.ca> wrote:
> 
> > On Thu, Dec 03, 2026 at 04:52:07PM +0000, Yeoreum Yun wrote:
> > > On Thu, Dec 03, 2026 at 11:41:32AM -0400, Jason Gunthorpe wrote:  
> > > > On Wed, Dec 02, 2026 at 02:16:57PM -0800, Jonathan Cameron wrote:  
> > > > >   
> > > > > > This RFC patch series introduces the arm_firme, which provides
> > > > > > the common APIs used to firme service driver implementation.
> > > > > > each firme service driver would be implmented based on the smccc-bus
> > > > > > with common APIs and add firme attestation provider with smccc driver.  
> > > > > 
> > > > > Hi Yeoreum,
> > > > > 
> > > > > For an RFC I like to see something that tells me why you don't consider
> > > > > it ready to merge.  Is it spec isn't finalized, or your have questions?  
> > > > 
> > > > I though the spec was still alpha? I know we are still having
> > > > conversations about what should be written in it..  
> > > 
> > > Yes spec is still 1.0 alpha 4, But I think it wouldn't prevent this
> > > series from being merged?  
> > 
> > Given ARM doesn't put any decent way to negotiate ABIs, it cannot be
> > merged until ARM commits that the ABI is stable.
> > 
> > Even beta without that commitment is not enough to merge it.
> > 
> 
> I was assuming this was where we were having looked at the spec.
> Yeoreum, make sure next version has that as first sentence of the
> cover letter. Something like
> 
> "RFC because the specification is currently at alpha and subject
> to change."
> 
> There is a lot of stuff going on in the attestation space so fair
> to let people know what the status of each component is so everyone can
> focus on the right bits! 
> 
> That's not to say you can't flesh out the rest of what is defined
> in the spec whilst keeping it RFC and those who want to ensure quick
> progress can both ask Arm spec folk to hurry up and keep reviewing your
> code so it is as ready as possible when all the ducks line up.

See. Thanks!

-- 
Sincerely,
Yeoreum Yun
