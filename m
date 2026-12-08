Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723622;
	b=Vtt1lzDLjHDeFyZ9xC1BmwhB/60v+r9MKTlW15PdQOE+oDqnWh5/qt7iTJG9vuS0WPTy
	 7zezFSyOmxcIC+hKGRar2jeCo18lS9sxHxcuS4M/ucHtL1s3wiYv+ijK6HUU5yAnbzyMS
	 xJWC9+18admytPcB/z08j2sT7dlVcMngMLdhZKco/rcC0hthFRssV3l8fGBZejaQa5Yql
	 aQRkT8hkftXU5ZqVFL7CYJKo6IIt/fc2zhruvePXm4MllcRJm6XdtNMLZR/oirPnp1xuC
	 OmNHqgsUSDaw2UaTASh5uG6/s1Hfk+1lv0iVVg5TRPuOBv8pMpQsAtpSbEMU9KOGGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723622;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=CK4F6YAFdeibG8AF28Q4d8lDW+7T2O7HJUm0j2nreIo=;
	b=DcBZq8ido18zrY4i+m9AnqV2ITI2psJc9x3ZHatehPVKTk53fw83LZ+aHK4jTS8QzvI6
	 ziAv6H16eJDMA7rhzfZXN0DHT6WIyNjmqC2t0mL+1g3IaysQDqYVgP23ZSz3EDYkUur0T
	 8/9xTkCeQDC7E+L6jE/Wtszg/sQBxQz7CrT1y3OQmOmVjmY7128b6HiA+/pwJ/kD9cpde
	 gDnTE3vMQ827dVeBdFek1ORHO+3YfAxR1qXo/JS5eH2fLml7bHGF3icFKWo5m4cdyE+fI
	 mZfSGIQ26RPsNRjDe1AuJ051xk+epHWxWw8WcNuFkxYvUEUhppraLWI5h66p1+39M/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fF0D5cVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4015D606A32D;
	Tue,  8 Dec 2026 09:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fF0D5cVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289F01F0092B;
	Tue,  8 Dec 2026 09:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723621;
	bh=CK4F6YAFdeibG8AF28Q4d8lDW+7T2O7HJUm0j2nreIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fF0D5cVNXy3tZ67SlFF7r3dI4eBVCKWY54ZV8+bkui2Sri/E5blPRQLKbKrmFD74r
	 w8yDBJoAzTFIJh5IY1OEvmLJjKWgA35zw1pxtOHgHiK60Gt8576ZLtCC4lVxdPxs69
	 YfeJ1p79FBM5kwarMgqyiLL35m7HiLIGdv9RPVzjMjTMI+2OExVv43bN0FoDkHP0BA
	 TsWhNRlMQOI3TVnUf7mNZWo1KlC9aoKomucVbJWLj9xD96/sRoLo6PfzokGiqtCWf0
	 uPDAhizC3rkR/63iuIN/l2E8QibodxGvVhOj1I5XwvgGrhzXRXAWkA3N/WkT4YZoY9
	 smlE7RecZD/DA==
Date: Tue, 8 Dec 2026 09:53:38 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
Message-ID: <20261208-premium-faithful-dog-13ecbb@sudeepholla>
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>

On Tue, Dec 08, 2026 at 02:02:19AM +0530, Kuldeep Singh wrote:
> On 22-04-2026 16:31, Marc Zyngier wrote:
> > On Sun, 12 Apr 2026 18:04:36 +0100,
> > Sudeep Holla <sudeep.holla@kernel.org> wrote:
> >>
> >> Hi all,
> >>
> >> This series wires FF-A notification interrupts up through DT using the
> >> standard interrupts property on the arm,ffa node and adds the
> >> required GICv3 and binding support for secure-donated non-secure SGIs.
> >>
> >> This has been long pending after the discussions here[1][2]. I have been
> >> waiting for some ACPI story to shape up for almost an year now, but no
> >> progress there. So posting this for now to start discussion on the approach
> >> taken here instead of waiting for another year to sort out ACPI 😉.
> >>
> >> It:
> >>
> >> - documents secure-donated NS SGIs in the GIC DT binding
> >> - teaches the GICv3 driver to accept and map those SGIs
> >> - adds a DT binding for the arm,ffa firmware node
> >> - updates the FF-A driver to use the arm,ffa node interrupt instead of
> >>   synthesizing its own GIC mapping
> >> - adds an FVP DT node using SGI 8 as the FF-A notification interrupt
> >>
> >> The FF-A DT lookup expects a single interrupt entry, verifies that it is
> >> a per-CPU interrupt via the reported affinity mask, and cross-checks the
> >> resolved Linux IRQ hwirq against the interrupt ID returned by
> >> FFA_FEATURES.
> 
> I would like to reinitiate this discussion on supporting FFA
> notification atleast on the Qualcomm platforms where this feature is
> prerequisite for multiple upcoming features like qcomtee doorbell etc.
> 
> > 
> > I haven't looked at this in any detail, but these are the additional
> > issues someone needs to address:
> > 
> > - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
> >   brave new world, so FFA needs to find new ways to signal interrupts.
> 
> There are atleast few Qualcomm platforms which are implementing GIC v3.
> 
> > 
> > - FFA doesn't necessarily live in secure world, and could be
> >   implemented by a hypervisor. In the context of a single security
> >   domain machine (that's what a VM is), the guest *owns* all SGIs. So
> >   there is absolutely nothing to donate, and this doesn't work. FFA
> >   also needs fixing here.
> > 
> > - All of the above should work with the other firmware description
> >   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
> >   on these machines? If not, it should be made explicit.
> > 
> > Overall, it only indicates that FFA should behave as a device, and
> > use interrupts that are valid for a device.
> Any recommendation to proceed?
> I am willing to pursue this effort further.
> 

I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
in progress.

-- 
Regards,
Sudeep

[1] https://lore.kernel.org/all/20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org/
