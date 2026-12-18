Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588327;
	b=aTNShZmhjo/uVvpfxlvMyey7zIm476R1zzNQYZVVCMi53B6hKFXeecuFKUALgRempw2U
	 pJSdSThHzsxBrU1yJlYuDHN3kk8lv5S8ea0aEunaLlckqFgd7JN0EoWPwGqUyKXaARyl8
	 RUNtbYc1uCsWBwVodxdgMCgYDrzTmWNfQcf3NRy+YhVFZehbMC7NaDLqyQ3Iq/EQE0yy7
	 WoWhi4bXOUAco71xKNZnh7HcP/Kz5y/n2v/zQFuoDowWYkdzq8+LEv9MM/pARRkNRRqbG
	 xQtCFJfPkKghmzEbcfgnbKHnPDurBk2tKweG+B8/XMciaNr+9AWLkrztZE0PRlrDoeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r6qL8zlBpuN4QnRWK99oRNmBMbxlMTUVBF3CeF73qjg=;
	b=k1TQAV8y90o0PjDylINK+zVd+6tyDtU1Uw2XSaFF6CMR37j5vTwp8jSbVScLq/0s8SVk
	 5BjlRtGluVl66l3OL7gRhUUA0VdjCD9zV5Ya4xA1BFiLSwQ5PgH0hQaouoaCEG/wQ5rQ7
	 5Em8hKHDrtG/yOmEvwkKqYmnj9Ipe+9mn75Ya2WPlO5/iQRz6Y6MAJglGGoe88YdvVFbV
	 d8mxMko+iTWxVt7PXGNU3ZPyEKd2skzcm1RqSwzOrNn3Q7xdTVyUJ0mTDa49zZ7s3MXhF
	 uK5Uy3mSyGrjef66Mb5P1hfYuZS4Ws+xuMW0bkZ4EsJZi3qLyefIwknhLnmx4vyRx0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=opFa2xWH;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A567F606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A567F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=opFa2xWH
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso47395e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797588325; x=1798193125; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r6qL8zlBpuN4QnRWK99oRNmBMbxlMTUVBF3CeF73qjg=;
        b=opFa2xWH0PyGHLUq1HxUjIls+0qREpkuV1COJ8f1493HWOJO/Cz2cgCk9B/XS9jTxC
         aSYW7NhEvPxzxo6K70IcMwNJbpflKh48aC7tfFRxMLQoOhz15HGcHHg92kAmJHDjK8Sl
         N3JOF8mE5e154VybW1AmxRt2KAh98cIGDFKE6Gpmpvw+HTnhTUUfVnGhVyGTrosS0yvY
         oRDRS8PyZY93x7/iC7cTUtFLhFdX+2LTh3EngeM+mYlTouH+c+ddpY7z7DH56GBIv8s1
         jhXPfNJFteQ979QHx4w3dM6FUiiLyQNjTuLct1EieWOV3wisOWOzWo8KOl5o1Y+khGps
         kwzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588325; x=1798193125;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r6qL8zlBpuN4QnRWK99oRNmBMbxlMTUVBF3CeF73qjg=;
        b=xMFbYpy2i6+Vq/tFwRhY/iMZ8+F2GdSjo/dTisDZzav/V763YH8Jq+phd2NuN2iR2D
         q1IwOfkecm7Lneuq1SP9NkFkHRiruUz3Z0re/L3QJDhVIlOzcOodOAm+zroPd308oaW3
         Ou7Gedhi5iuhq8xoqmQaxO9eqZ94VpaBjcNSmlJQ7c+ZiW23qEKcEzTxa/IHrTcpkwJe
         ca807k259CwVcpTmzCsrKlc5e/qCUhlK9glgwn779uVzwvXYLwfv5p1OPInG6eOorelo
         kZNjrVYrNc6sqxA/3fiSusi8R5jCBO7ianMAszku34tVcm/7wzdYCtzm3K6t7L6pF8w1
         wVrg==
X-Forwarded-Encrypted: i=1; AL+hErEC0+syjjp3F9SJkO1vNISTtqGu2CL0SoSCMYsEqHj2qkRHPFk8N6kEzAaxc/vEFvXcLJFAXfm0/BHja4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOSTvbGz6jIbh7P4a8PK0ewR49G9AtqoE3WFCn8XW9eXxYYio0
	nABAzE1d+idyo14bKDNlNBZw/+KA+PawCBSz3pKxJS+omseVzuYOxEwMLqQPUgtnjQ==
X-Gm-Gg: AZFdTZcm0qUF/qmMQMUFBw52zxXzvsRzWx11ERbuy078cSSNKik8YH/LmvbPxDXjEEb
	GfukZxUKvh2TnVg1sIqAhTmqK7VJ6gdeog/gUoVtQrs2+PQqDDZwA15I1pmtH2/HOXI/bUdHM87
	WrbvZS9R+T9eMVnrlcGWLCnSSCqIvA59CsnE4kuKwdFimYQjO5A0JS8GcPgfypKXFYT0LXiYBT6
	ugRY7Y1cddcG3tRUH1Vrhprkt6TrytKigqtG9uvPJrt8v5u03NlxjRBcr+ligKfN3NkQNQCYYvR
	p7XKuEaQRC2EoXmRQGPO8ikmYGUW0eE6AvPP1LhwDgynJcl9qxU4ezJhoi/Ytbp++0yfoCXjJ9V
	LMIxuPbZmrBvWz7MLzRJ9Vv5kzwHjsa/AUFs0HqVk+mDWZf3O7U5HqRH9RQQGXMPfjPQiFgNihF
	yTGozt8y8ifHM9siTMIGRGe2YcMiGjAy7R0r3nuEh04v/SMyy6oTFvF1rmPK+LkLduW1lpf+pNA
	oxEvXJtZIccReliJyQDGxJIScE43msg1gprbYo7qfO7aLTs6dqiv0Ox3SYPs00tdGn6ljqf3PKq
	ZYLsdYziEUdxQfgZZCnoT/bqlHGwI2N2LetPptOPjWrxwGWP/M/POAGFUOcvpa1fK2PEPHTSFuB
	lhAIGDM+Kth0pY9Ws
X-Received: by 2002:a7b:c3d1:0:b0:4bd:9314:c9ce with SMTP id 5b1f17b1804b1-4bda4736efcmr207625e9.21.1797588324266;
        Fri, 18 Dec 2026 02:05:24 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm277918495e9.11.2026.12.18.02.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:23 -0800 (PST)
Date: Fri, 18 Dec 2026 10:05:19 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayUFX1F4groYVl2k@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
 <ayPIwqfWpLVZYClX@google.com>
 <ayQbBpmBdgxUoymV@nvidia.com>
 <ayQyZGV5zezIJVAy@google.com>
 <ayRACzgxSzcBSYUi@nvidia.com>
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
In-Reply-To: <ayRACzgxSzcBSYUi@nvidia.com>

On Thu, Dec 17, 2026 at 12:03:23PM -0800, Nicolin Chen wrote:
> On Thu, Dec 17, 2026 at 07:05:08PM +0000, Mostafa Saleh wrote:
> > On Thu, Dec 17, 2026 at 09:25:26AM -0800, Nicolin Chen wrote:
> > > But one can argue that FW (e.g. DTB) is supposed to describe the
> > > HW accurately, as it's not a "config" to turn on and off certain
> > > features. And the realm SMMU on NVIDIA chip does support CMDQV.
> > > So, such a FW describing CMDQV is accurate.
> > 
> > No, this is not about config vs HW, this is virtualization. The
> > hypervisor provides a virtual platform (with device passthrough in
> > some cases) and the HW description presented must match it, that
> > includes IPA, virtual SID, GSIs and interrupt controller, supported
> > features, CPU topology, etc... and many of those have nothing to do
> > with the real HW.
> 
> Again. The "HW description" is written by VMM. Neither kernel nor
> RMM could control. Letting it probe in the guest kernel does not
> sound safe per CC standard. So, kernel must do something about it.

We both agree that the VMM is not trusted, my argument is that this is
not the kernel's problem and the CoCo environment should ensure the
guest gets a correct view of the virtual topology, for example in pKVM
the guest bootloader (pvmfw) does that, it santizes the device tree
before booting the guest, and any kind of attestation is also done
there and not in Linux drivers.

Linux is not written in a way (and it can't be) to defend against a
malicious device tree/ACPI table, who knows what kind of bizarre
configuration the VMM can create or lead to probing of other features
or devices opening up a massive attack surface in the guest.

Also the /chosen node is in the device tree, which controls a lot of
the kernel policy.

> 
> > For example, KVM hides many CPU features from the VM, or vfio-pci
> > will trap and emulate the config space (vfio_pci_config.c) for the
> > guest and it hides many capabilities (/* not yet */) as PASID, instead
> > of the guest figuring out it is being virtualized and ignoring it
> > from the PCI driver code.
> 
> Both of the examples hide a feature in the device's own registers,
> not in a firmware table. On the other hand, CMDQV isn't detectable
> via any VSMMU register.
> 

This is not about the mechanism, there are not many upstream examples
for the device tree due to the weak support for VFIO-platform. But the
same argument holds: The guest sees the virtual topology and not the
physical one.

Checks as is_realm_world() and arm_smccc_hypervisor_has_uuid() shouldn't
be abused by the guest drivers but this up to Will and Robin decide.

Thanks,
Mostafa

> > > "arm,instdata-override" would end up in the STE in the IPA space
> > > where RMM has the full access so RMM can validate it.
> > 
> > But how would the RMM deal with that, would it ignore the guest or
> > throw an error?
> 
> RMM can and should abort the STE in such case.
> 
> > Anyway, this was just an example, there is still
> > dma-coherent or in the future other bindings can be added that alter
> > driver HW config, and in that case the RMM might not be aware of it.
> 
> And we should be careful with those. Otherwise, how can we ensure
> the CC VM is safe?
> 
> > > CMDQV's MMIO range would not be attested by the RMM since we are
> > > missing the corresponding RSI. And it would be wrong that kernel
> > > carries on with it staying in the shared space. And RMM wouldn't
> > > validate either after that.
> > > 
> > > > We have to assume the firmware description is trusted, otherwise,
> > > 
> > > Robin's remarks on rejecting RMR in realm suggests differently.
> > > 
> > 
> > Robin says that the RMR is a firmware bug and should be rejected
> > loudly which is different from assuming what features the RMM have
> > based on is_realm_world().
> 
> It's not an assumption. But I think you made a good point: maybe
> we should put a rejection instead of a silent skip.
> 
> Thanks
> Nicolin
