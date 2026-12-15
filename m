Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322271;
	b=4RZJY2suLxs1NvdM1RydNMv7we41Lg/H87dnsjS8oOl78iwHMMNMtbWbHb0qjdFvYj+d
	 mXfnEw+Bz75ryuapYy/VFiQy8EAQhIRGUNwxbSo1BFEMQIEsA/PuGEIpA5JRK6F5Ocdv+
	 mGioXHT0QCPAAn4ZEt6IWRPhvjAVRmqtmwNWLYZrn7szcDAr58Fct7WiDZQZt80hjoRwA
	 HHKaNAjZQ/z+N3N0arshBs0lCAXb3rXyjknAWjtLOaXzL+r7eIOCxgtsJrtQeTvU/qM1N
	 JfmUY2jHmoB2nONzkZLBWwCGV0mr/D5TEt1Z0/pInkPzFTAM7J5i5N9kwYOLNvHFICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322271;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gseHB/hOekg5B/OX1GFF+DWaxRG7RAeIKBBN+4fmOM0=;
	b=KrWL72QZ+R3B36zpPC/4L8lvTNRIWbAY4adF3vJ74mlEeiJnIGavNi2RpiVHRiL7G/iq
	 d7Ll9B+qw5VT68tuMjej46CjmtwSg4B4IrizTmKmrc67ITQ6yvv+c0rgOpeWfdDfQeMQ6
	 pZhO2IBLI8vR0j4ZE4Czl1mygEQ7F4qai2h0aIr6RhMcZbda6nkdsl98RKFyOSf/hMFFz
	 VeEBvfcMMalBvYOH5YcFq88dpkTubic3SSy9BbSi09Rg/VfSdJ8/mNSJ4cbpeH63qonl5
	 ycWweYOSUbSSOPt1wLU0dUgkdctDp0UJcHixImlHJX+RTDFygoHOLBao4ktgRz6k1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=SYoibkLd;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092CC606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 092CC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=SYoibkLd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=gseHB/hOekg5B/OX1GFF+DWaxRG7RAeIKBBN+4fmOM0=; t=1797322270; x=1798186270; 
	b=SYoibkLdXRLpshEILCWmTlvJhBO4/j/rDmStoRqu9MVs9UUse8uRRZp2Z7YqKLqeT6aJ5abt+P2
	F+jR6pbIoc1TOgABSI2RN/hfmaKpiG7ef4xSNiMZJvn9wFO2PL/T0RAmtyW2+hNsUkbclWJc+vPXy
	RIxgaNHcHi5yeuFNN2qTkhCsdYNfw8tqyvGeDAlYOdaneRkYP2D+gZ6xVRH5gisza7e2exCk/VOWp
	JeTQkDbCB24zBftfu7fkoS3k8GbkRAlA6DAwayOaVF+zDifTI5StR2Y+1B6Yj6UBTq9o1v/EUJ9F3
	Y2JT2bBqHy8/+cQH79Ot2lthYfaI/UWAK3tQ==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdNcp-008gUf-Dr;
	Tue, 15 Dec 2026 03:11:07 -0500
Date: Tue, 15 Dec 2026 13:41:00 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
	saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com, jay.buddhabhatti@amd.com,
	gregkh@linuxfoundation.org, radheys@amd.com, tglx@kernel.org
Subject: Re: [PATCH v3 0/5] Fix CPU hotplug and SGI cleanup in Xilinx drivers
Message-ID: <ayD2FN-zmmppOFHh@csail.mit.edu>
References: <20261204050453.18005-1-ptsm@linux.microsoft.com>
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
In-Reply-To: <20261204050453.18005-1-ptsm@linux.microsoft.com>

Hi Prasanna,

On Thu, Dec 03, 2026 at 09:04:48PM -0800, Prasanna Kumar T S M wrote:
> Both the ZynqMP IPI mailbox driver and the Xilinx event management
> driver register dynamic CPU hotplug callbacks using CPUHP_AP_ONLINE_DYN,
> but discard the allocated state ID and later attempt to remove
> CPUHP_AP_ONLINE_DYN directly. This leaves the actual callbacks dangling
> after driver removal and ignores hotplug registration failures.
> 
> This series fixes CPU hotplug state tracking and SGI teardown in both
> drivers.
> 
> Changes since v2:
> - Return cpuhp_setup_state() error directly from xlnx_mbox_init_sgi()
>   and leave SGI teardown to the caller, as discussed on v1.
> - Split the request_percpu_irq() / unmapped virq_sgi cleanup fix into
>   a separate patch.
> - Add cleanup patches for both drivers to remove the now-redundant
>   on_each_cpu(xlnx_disable_percpu_irq, ...) calls.
> 
> Link to v2: https://lore.kernel.org/lkml/20261130094513.2454356-1-ptsm@linux.microsoft.com/.
> 

Thank you for addressing all the prior review feedback in v3.

For the entire v3 series (all 5 patches):

Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

> Prasanna Kumar T S M (5):
>   mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
>   mailbox: zynqmp-ipi: Fix SGI cleanup on request_percpu_irq() failure
>   mailbox: zynqmp-ipi: Remove redundant percpu IRQ disable
>   soc: xilinx: Fix event manager CPU hotplug state cleanup
>   soc: xilinx: Remove redundant percpu IRQ disable
> 
>  drivers/mailbox/zynqmp-ipi-mailbox.c    | 35 ++++++++++++-------------
>  drivers/soc/xilinx/xlnx_event_manager.c | 22 ++++++++--------
>  2 files changed, 28 insertions(+), 29 deletions(-)
> 
> -- 
> 2.49.0
> 

Regards,
Srivatsa
