Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723952;
	b=g5EPKupC0cyaMzSqUtCxRAUMXlEl7feiaPovRyQNcYDaXNQX9g0910z+jaPdaw5q8+4M
	 QLd3CE261WXh6x5Ur/jKI+Xr3YHeNwfc5GL7iAIrLpJsG5kfhqRoI/rPk20SWnJB4wxV8
	 brfGLJcOeAc+gh1BlO/EEjBHN1OqGmKyDXRwvN4O4T/i06VcasB9qscAH8sPn5mNTE/L4
	 6YESaXvlACamE6UmfS9Ah1HQMQrq5c1X8b6d1PcOGT8AFsst49tcaydx73dA2uG8MziOL
	 OwvTOLZGK6Zx6SjzCk8/NL7c746wMha4x2UFwJJKVpPuW+78WKdE21CnKgKG9z2AaYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723952;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4TTrQbTS4b2bNmd9CAMABDqrvcUjOYKZht/HQp7YyFA=;
	b=VJwAxv5q/r586/LOfOm0Ze2fTt6gsOAalkbu4t9T2HXqe4+Xx2eFjTSTUfRSs3FllNOe
	 ee5cgX9qRlSCEDVIqfAlM/Vp7cfb60vopzQN/NvT/PssKdtOatIc+fLaCi5R277mARHDT
	 JTc4dxQF3/JwX3budvV2sIMHYIac2dbbcs01Wg0DNrYgW9UZsHtcO8Xnjm8Ca4IqH9va5
	 lfSM7OOklSu5hfeybryncXJRvDrkbsULvw9eg/uuDMD5KKpUueiKvLNg7hp/yhG/h3EAQ
	 F+j5bOkhnoiLf8xCCzT9K/LiLGyVCiuJ5fJSMA/d8dplzoVvOMTKtVusSbPAaF80cmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXsTUoAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7920A606A31F;
	Thu, 31 Dec 2026 13:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXsTUoAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827D01F000DA;
	Thu, 31 Dec 2026 13:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798723952;
	bh=4TTrQbTS4b2bNmd9CAMABDqrvcUjOYKZht/HQp7YyFA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gXsTUoAty7ekXytI3YNl0hx+hc8Ca7DPSujhc4D62IA2qJmRS+7y5eFsy15SS/2Um
	 stSeo0jgx6QUCqO6MFC31aYZUDDkosvHeJqTql0/PvxVnjqp3Z27vyk6RIq6rAnbCn
	 C+NvUeq1ICf3xDiBWcmHEmAVZN66RzQ2VJjpjMIio5k+JrT18RrHGZ3HfmNE8Uio36
	 XV6G+cwads3Cpc20KbIfwZZtj3EW1TMRC6B1x0kD0xCvdtkgublDirzXWrLbS3YC21
	 dst5Z8Ybx/naaY86yfFgk+wisVoVjF4UoIta5tt6PXa2wKz2Ad+FFpjAtGHQKTBVAG
	 XcbKdmPJ8tAyQ==
Date: Thu, 31 Dec 2026 13:32:28 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
Message-ID: <20261231-satisfied-whale-of-enhancement-ab5d65@sudeepholla>
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
 <20261208-premium-faithful-dog-13ecbb@sudeepholla>
 <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
 <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
 <95835b6a-1445-4b94-a6c9-622d80bcdaf9@oss.qualcomm.com>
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
In-Reply-To: <95835b6a-1445-4b94-a6c9-622d80bcdaf9@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 01:13:41PM +0530, Kuldeep Singh wrote:
> >>>> I would like to reinitiate this discussion on supporting FFA
> >>>> notification atleast on the Qualcomm platforms where this feature is
> >>>> prerequisite for multiple upcoming features like qcomtee doorbell etc.
> >>>>
> >>>>>
> >>>>> I haven't looked at this in any detail, but these are the additional
> >>>>> issues someone needs to address:
> >>>>>
> >>>>> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
> >>>>>   brave new world, so FFA needs to find new ways to signal interrupts.
> >>>>
> >>>> There are atleast few Qualcomm platforms which are implementing GIC v3.
> >>>>
> >>>>>
> >>>>> - FFA doesn't necessarily live in secure world, and could be
> >>>>>   implemented by a hypervisor. In the context of a single security
> >>>>>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
> >>>>>   there is absolutely nothing to donate, and this doesn't work. FFA
> >>>>>   also needs fixing here.
> >>>>>
> >>>>> - All of the above should work with the other firmware description
> >>>>>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
> >>>>>   on these machines? If not, it should be made explicit.
> >>>>>
> >>>>> Overall, it only indicates that FFA should behave as a device, and
> >>>>> use interrupts that are valid for a device.
> >>>> Any recommendation to proceed?
> >>>> I am willing to pursue this effort further.
> >>>>
> >>>
> >>> I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
> >>> in progress.
> >>>
> >>
> >> Sorry, my bad I pointed back to the same thread, I assumed it was much older
> >> thread.
> >>
> > 
> > Thanks for following up. As there was no communication on this series so
> > I thought the thread became abandoned ;)
> > It's better if you can continue.
> >

It is not abandoned, it is still incomplete to merge.

> > For the series, seems Marc argument is to have generic infra to signal
> > interrupt rather than focusing mainly on Gic v3 based SGI donation.
> > 

Yes.

> > Instead of SGI donation, a target with a reserved interrupt number(be
> > SGI or PPI) be read by arm-ffa driver and can do
> > platform_get_irq_optional + devm_request_irq?
> > 

No, the SGI donation must be handled at the GIC so that GIC is aware of
such IRQ and sets up the domains so that any consumer pointed to it from
the firmware(DT or ACPI) can use it.

> > This makes more generic across Gic v5 and Gic v3 both?
> > Or do you have other plans in mind?
> > 
> 

GICv5 may need to multiplex the only one SW PPI it supports, so need more
work there.

> Sudeep, do you have more suggestions here?
> 

Sorry, seem to have missed the last 2 emails.

-- 
Regards,
Sudeep
