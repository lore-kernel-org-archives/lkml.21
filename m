Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617694;
	b=zzxjdaL0nuzTbfHF8l3QIfwmwsx2bKjYrV9/s04FPqluXvs4/Hc7hdT9BFWjS0bKuQkc
	 9kft0sIFIIUOiDblVFoHCx422CxxCwMxDNPOZww8Sgdi0uC2fwpeizjirO9odJN38QOe/
	 5orkjErFz4vBrqEuKMox9NtlrCQuTeFKgSJP3nx+yvTJj4AlT9eMEVa98A8QlBpWmAjGv
	 ArCuD1UyYXlJPld1stUmMeZZ+1TIVgRL02KjFhz2iY8Tn7wCY1hh1TymzZZjCDq5pCswt
	 ogHiKQKaxTcmKYhlM/uIUvFcSSrZjtvk5kxz5XPQmRm/qsfYsfT8qoULgejDd+UDU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617694;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dpLDq0qaACdWmTMD6yXLfTmO5mU8h1WpMGD+bDo/b2c=;
	b=yOzz2onUNn3Oo2OFBTrXU1WV5k35xQC5SaZUbR0dWEf7fwEmR57pcQkf9L56wCx5sCcv
	 loRGeDWVuj8r3K6AUwSFDKgW4EUKixnKe7sEjD33sUVXjz+0ar03amTzCV+1huX/TMI1v
	 sxpEx3Plr1Mshmh8D/Srt9gVSlLlNJkKwKsGS6Xi81AjwTqD3M2PJexyz9FBXP14I61Qe
	 6s31CVGpWSJ8rAzVNchg3txJQ9++Nz2YgeCCOdyFf/2ita7ljcX+wzORVuohjOAqG+HQt
	 aVfdp8gyr16H6uczfGRUveoyUSgFMiaOkdvFeHehMPigQo4HBhF+5JtU6/CdqQr97pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90A5C606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A5C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EC33A1476;
	Fri, 18 Dec 2026 10:14:39 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8755C3F628;
	Fri, 18 Dec 2026 10:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797617682; bh=MyVD6wWbAVblpOmMCVJPUPSSzwDXi10S6Tl+LeQbAJ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Dff5z/AqloCwNAoM7tkBJKCoskWJRp1b19gnz2KXHyWVckIaA2t3ueoiUa9fsRA3f
	 umz99GIHxjrJRmX3QRPDhg9S0LEFb04F8OXTJKcsxmXxCPkQHZcTzdTE47h2ZiDg4i
	 zi0nIXKZNDg2S9UYprt1/7DrOx6Susf2iyrHqzus=
Date: Fri, 18 Dec 2026 18:14:37 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: sashiko-reviews@lists.linux.dev, kvmarm@lists.linux.dev,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Will Deacon <will@kernel.org>, Gavin Shan <gshan@redhat.com>,
	linux-arm-kernel@lists.infradead.org, linux-coco@lists.linux.dev,
	Steven Price <steven.price@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Sudeep Holla <sudeep.holla@arm.com>,
	Mark Rutland <mark.rutland@arm.com>
Subject: Re: [PATCH 1/1] firmware: arm_rmm: Delay RMM activation
Message-ID: <ayV4DSrCOVzC3G-n@arm.com>
References: <20261203190500.429721-1-suzuki.poulose@arm.com>
 <20261203190500.429721-2-suzuki.poulose@arm.com>
 <sashiko-outbox-248492@kernel.org>
 <b58dd64c-58fa-47e8-b9f5-649b806e890c@arm.com>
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
In-Reply-To: <b58dd64c-58fa-47e8-b9f5-649b806e890c@arm.com>

(replying to sashiko is annoying because it drops linux-arm-kernel and
other recipients, then my filters move this into different mailboxes; we
might as well get sashiko subscribed to linux-arm-kernel since these
messages are cross-posted to other lists anyway)

On Thu, Dec 03, 2026 at 10:51:14PM +0000, Suzuki K Poulose wrote:
> On 03/12/2026 19:23, sashiko-bot@kernel.org wrote:
> >> +/*
> >> + * rmm_activate - Activate the RMM if it is usable.
> >> + *
> >> + * Returns 0 on success. i.e., when the RMM has been activated (or is already
> >> + * ACTIVE).
> >> + */
> >> +int rmm_activate(void)
> >> +{
> >> +	int ret;
> >> +
> >> +	guard(mutex)(&rmm_mutex);
> >> +
> >> +	if (!READ_ONCE(rmm_ready_for_activation))
> >> +		return -ENXIO;
> >> +	if (READ_ONCE(arm64_rmi_is_available))
> >> +		return 0;
> >> +	if (READ_ONCE(arm64_rmm_active))
> >> +		return -ENXIO;
> >> +	ret = rmm_do_activate();
> >> +	if (ret)
> >> +		rmm_ready_for_activation = false;
> >> +	return ret;
> >> +}
> >> +EXPORT_SYMBOL_GPL(rmm_activate);
> >
> > [Severity: High]
> > Can rmm_activate() bypass the kexec and kdump guard when an image is
> > preloaded before RMM activation?
> 
>  We expect the users, KVM to activate at boot. On arm64,
> KVM is always builtin. The PCI TSM IDE driver, not sure if that can
> be built as a module and can be used without KVM. Anyways, I can
> make this safe by using something like a refcount on RMM activation
> "blockers"

Could we instead block kexec and hibernation based on kvm-arm.mode=rmm,
similar to what we do for pKVM via cpus_are_stuck_in_kernel()? We can
combine it with the boot-time probe so that we don't block kexec on a
host without an RMM and save it to a ro-after-init flag. kexec,
hibernation and rmm_activate() would all check this flag. It is fixed
before user space starts. Interestingly, TDX goes the other way, it
requires "nohibernate" on the command line before activating it.

For PCI TSM IDE, I guess we could refuse it without the kvm mode. When
actually needed without kvm-arm.mode=rmm, we can make sure proper
tear-down of delegated pages and RMM deactivation is possible. At that
point we can also reduce the restrictions on kexec.

My proposal was deferred activation thinking it's the easiest but the
actual problem to address was blocking kexec and hibernate simply
because the firmware advertises the RMM even if no-one was using it.

-- 
Catalin
