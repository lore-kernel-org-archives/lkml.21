Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724327;
	b=ZGbsgWIVrcGvUn0AP3rwLS5cLicJjJ12rTE3QQCnkTz0V7m7HgJvcF7zUYDfHtiHDYuy
	 FCr5lwXvFleXbfkgb7Qkkaob09/Js2tU/UBdhT2bbhahlBkEBEpKaCDXjriOKgOlVfmlW
	 Le5gUkGfiIoP3xMTfnuscBKaVdH+nRX3CNzXtfmFAjqtN2uX7QEsRkJU0hW0Ffbifgcwn
	 CIKYzvdQJtZPt5bwr1xz9ztHDMTlw/crL5k0KnFpYvmV5iqKzRThk827xFkYQ2qnF46UO
	 4Mxkhpc+f6aSbavRuv8SYoJxnymKJenE6zPBdw3K9iRdDjFjYEqnNAh3g62jt8u2uvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724327;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=JzSjFw0/E3rljhu37+HtKOBtcGlPJ8DlSzOE0DReWws=;
	b=r8cLV1Ws3FrrrGT8KFTloRwiANMZIXbed8x9NKpzA3aNseefHdeIvfMVKqJ41sl/x+3P
	 6oIw8Y2tVkoj7Dg2bT0uja2pdpqM2rscg2y3MhGVUMGvylNClrMVlvaKcrXNYDKCCZZOr
	 9Mygjr9SgjlZdL+jb3ghV6I88F7l4Sgh754HTRCDjgFNx4uPHVUOtgoZJYDiaT4YYPZth
	 FBuFZSsVO/W+KHKwEXbAyWngE4U+hAziAb0nF9GahXub5/HT0rn6t70EtZ522l1P4Zqt4
	 hbtYFCED5jf9EiqC3djG28DeAGBmjNY5qUqhrVTgL79xS6sDNnQMDBzw251pVPCS/RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbvaI32J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0945606A31D;
	Tue,  8 Dec 2026 10:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbvaI32J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFDE51F0092B;
	Tue,  8 Dec 2026 10:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724327;
	bh=JzSjFw0/E3rljhu37+HtKOBtcGlPJ8DlSzOE0DReWws=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gbvaI32JDg8j+LeQP2IUYozBwMMuWz141ntnMtGWSKKset1P10jtzsLr83QqjpT9F
	 QJIo9BRlG9SagzSIioRFdj7peFb/YSYq69+i5Arc+bF5YwOWSthwcAeFeZayYVoOE6
	 8ns6YY4FzFlXP257HMT2r0n4XRy8euOZFTpDJe/TNqzDrtVwJdMjkuNb3Xa9TbyztF
	 OweWxwqdKGQwPM00X1d7QnAM9+1gEpsdgZdXQ/IC7LAXie/HNyc/3sgka9prIKyYTU
	 vY3+gRwdo9lIv4L9h2CjEY9ZKM2S9tixFX4gSmNoCwNsy83UsJmrm4Ar1wHhfXlHyp
	 hTEBxrUhig2yg==
Date: Tue, 8 Dec 2026 10:05:23 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
Message-ID: <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
 <20261208-premium-faithful-dog-13ecbb@sudeepholla>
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
In-Reply-To: <20261208-premium-faithful-dog-13ecbb@sudeepholla>

On Tue, Dec 08, 2026 at 09:53:38AM +0000, Sudeep Holla wrote:
> On Tue, Dec 08, 2026 at 02:02:19AM +0530, Kuldeep Singh wrote:
> > On 22-04-2026 16:31, Marc Zyngier wrote:
> > > On Sun, 12 Apr 2026 18:04:36 +0100,
> > > Sudeep Holla <sudeep.holla@kernel.org> wrote:
> > >>
> > >> Hi all,
> > >>
> > >> This series wires FF-A notification interrupts up through DT using the
> > >> standard interrupts property on the arm,ffa node and adds the
> > >> required GICv3 and binding support for secure-donated non-secure SGIs.
> > >>
> > >> This has been long pending after the discussions here[1][2]. I have been
> > >> waiting for some ACPI story to shape up for almost an year now, but no
> > >> progress there. So posting this for now to start discussion on the approach
> > >> taken here instead of waiting for another year to sort out ACPI 😉.
> > >>
> > >> It:
> > >>
> > >> - documents secure-donated NS SGIs in the GIC DT binding
> > >> - teaches the GICv3 driver to accept and map those SGIs
> > >> - adds a DT binding for the arm,ffa firmware node
> > >> - updates the FF-A driver to use the arm,ffa node interrupt instead of
> > >>   synthesizing its own GIC mapping
> > >> - adds an FVP DT node using SGI 8 as the FF-A notification interrupt
> > >>
> > >> The FF-A DT lookup expects a single interrupt entry, verifies that it is
> > >> a per-CPU interrupt via the reported affinity mask, and cross-checks the
> > >> resolved Linux IRQ hwirq against the interrupt ID returned by
> > >> FFA_FEATURES.
> > 
> > I would like to reinitiate this discussion on supporting FFA
> > notification atleast on the Qualcomm platforms where this feature is
> > prerequisite for multiple upcoming features like qcomtee doorbell etc.
> > 
> > > 
> > > I haven't looked at this in any detail, but these are the additional
> > > issues someone needs to address:
> > > 
> > > - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
> > >   brave new world, so FFA needs to find new ways to signal interrupts.
> > 
> > There are atleast few Qualcomm platforms which are implementing GIC v3.
> > 
> > > 
> > > - FFA doesn't necessarily live in secure world, and could be
> > >   implemented by a hypervisor. In the context of a single security
> > >   domain machine (that's what a VM is), the guest *owns* all SGIs. So
> > >   there is absolutely nothing to donate, and this doesn't work. FFA
> > >   also needs fixing here.
> > > 
> > > - All of the above should work with the other firmware description
> > >   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
> > >   on these machines? If not, it should be made explicit.
> > > 
> > > Overall, it only indicates that FFA should behave as a device, and
> > > use interrupts that are valid for a device.
> > Any recommendation to proceed?
> > I am willing to pursue this effort further.
> > 
> 
> I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
> in progress.
> 

Sorry, my bad I pointed back to the same thread, I assumed it was much older
thread.

-- 
Regards,
Sudeep
