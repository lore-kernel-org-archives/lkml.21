Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534315;
	b=HUsuXJt+CRbql40QN4aaZB7nSeG63GOxcrOzp1r8aUWbnJG4FFpOA3RPsTEzUMA6OlkL
	 YC7kxSdDnA7VlCz+mv0hWujHRM3WGgWVnLtJbGw+Qd0LasF0HU3o3AjX5WEMA572uiu5S
	 oVVlN5YF6ORzslKHDZnazDZrrLfSBZosV6+MO2gRMaLFea2IjsQIF/QuxAYv+k3l0edCc
	 jfX2xtj7wKLwoauTCCKFNa6OR/hLU3b1By+87M1FBblRpPWwZlUP8PIWmK+bu24FKuv5x
	 9mFMZN793fetXXQSabxdM2DVSruwYIhJ8Zm9yoeRiaexQmoyPabXYx01V/JGRpvx8Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A8EzpFKvVbZb4ZIYA8ilCSx628hhDJ1iFe9x4YMt2BE=;
	b=HKxhVBt0Tmqu81m9XWVc6Z/OiQnZayPDlP5YOxNfvReuOluv7W+B5YScVQrO/17BoB0v
	 5LFnANQ7HOQtp9Y2qVpN2VOFrcnDagWfq3zFIiARZL0M/yIO89BnNnxnxuRQohKgeL35h
	 tUPO8imHye8tQ/HCV16uQ0C3eJUiNzohpFfyectBetwr3EERMWsHJRtHUDPDTqjmx8J/6
	 meXA2De0icnv807YQqKXLjBTDCdUhyijCiP4LhbPhP+YvLEzxJ8Xtk21TydFPBUdEX+Tl
	 jo8fd2X/ufWJT+sn1XsTZx/d/3v4q1pDRx6rj9b5ZKAqrdkScmqTje2MD3jtrWT1Dvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oX73RFGh;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57244606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57244606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oX73RFGh
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd82ab7a80so3035e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534314; x=1798139114; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A8EzpFKvVbZb4ZIYA8ilCSx628hhDJ1iFe9x4YMt2BE=;
        b=oX73RFGhzIxVTy/t5HzaTChclrOZOde4F8w0gy5vmgMRj6knetqi+8r1Qgb58kPR2c
         wgMXgaGFPVAaD0ZEFwbnWqHICWLRwkHSyByLM6S7zBTN1cYs2uwm4rLjMLvhAIfn8XtR
         g2nzNqmsnJd72rVDfhv31aodKcfYoQRDEfwGfmsvohGFIkiiWlFJR3Rp05fD9jV29Pb2
         qD+8ZYpx2lOlNgIfGIUI6/odMrKL/RxOW9tovGhB9o8E4SeUYXfbtnqaHkXdf+NteKGr
         gYuYje3lfbsVFoRV9azhoE6i95Dszr5E7MspIsWm9cTXeh5htn+uk2VeGY3tiS2pKHGv
         Wnvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534314; x=1798139114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8EzpFKvVbZb4ZIYA8ilCSx628hhDJ1iFe9x4YMt2BE=;
        b=RVpEc/zY5nytpJn4zKSQpEspNgyp3Mgn137O/nAbkSQS6FF4iGHQxA1dIPpviv45R9
         PCSG0WG/aiFMsZE5CvZ9vnbe4ZOQf+SAcQEKyx53KssnDLIO/kanI32+vWQaqIJzw0Yd
         ItNnYuGwSwXea47UMDWNRiQvdyugLxfxYAph07WANcC4bO2ZRjXl9HldTUhPI1srx4AL
         PmrLdZLi3tvSzTKikT+ynSdJauzy07ZqZuSfz8kI9U3AWaImYBnRgTp4TS4Ze+U64E9j
         AmoLnpnMxG+n52PJQ90iSBtVaweG6KjAyytsm6NGG2qU4HM7jEvGl9vn3oy8N87LXoBD
         WuvQ==
X-Forwarded-Encrypted: i=1; AL+hErFphioWMOxA1mnljWb0aQZRWyFerAfQRL0NydI5i/MWSpIFaoJv6YeQAA1GIWG16VekAuh9fVhsn7YN6x0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBrXXTpGGgg83j9LnyWlqesljoUdYJV4sVpfNdbcMJ4LrRo+h3
	+W9KH7dfZYrovixXKrV7KF3tIldY7/oxi2wNn/MS5D5hY58Fh8vwQBXjNRrRMoiMlg==
X-Gm-Gg: AZFdTZd1cuCcK1gZCSGE0nTiXLltdbZBefc0URKxlQjWXn+0Iw6T+VBQU1OZ57+YjPS
	wEBwQJEiD2B2Gl81NSdT+0ZLt4rhn9Mj6jFppv4Hggp3jAA1nrnXqFsQMBrGbESZ0cxgARzPlUN
	EpdOdWLtCcH6kgg0uYLNBegoc+y/hJQcdbiGUCR0q5ywsZG89UMFOjBXCQZuUX+II7zOfE8RBSG
	5uM7aCxspBWqDoPeuOMaZJfkpb3EkRA+2KOrEEnJcESw6bneNoQs8oIdV9e3mpnCiZpg3WLiyTG
	s0xc3dNWKpopxF7mskzf+Rt6ONtZ0sopP89wpwanoqzWYYA1672+KL7MOso2Y3KsQxGxS6WEaVS
	NUCJJk7qI1s2cPOvE5ebCnWK+eiSjI4dIxtWrt4roeUqom1wPSNmf83DrO+BcoNyQx4pmyIVdYd
	KSUWfmGoNuoGX/ufHGnlbemuA0RQy7u2Ne/ASw6D3AfwlwUMkJCHN3jE3bFmgbIV6cim5cGex1j
	3CIVlqyNha/SQKOHmT5wbANeNvaqqwzntl+iJ8xX+L5RB9Ys53nMB6EZO5wQSft6aGYZW3c1AQu
	bqaD+Usj5ZzQjIcf4g0y694O9feYo37ieEzrQd+FDgR9AvA7Ipu3fEn4vY8anDG3UmAIg5yFvpV
	7IDa709sMcMprYQBf
X-Received: by 2002:a05:600c:c088:b0:4bb:eb00:e0ea with SMTP id 5b1f17b1804b1-4bda485b11amr12995e9.22.1797534313247;
        Thu, 17 Dec 2026 11:05:13 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm222199055e9.0.2026.12.17.11.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:05:12 -0800 (PST)
Date: Thu, 17 Dec 2026 19:05:08 +0000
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
Message-ID: <ayQyZGV5zezIJVAy@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
 <ayPIwqfWpLVZYClX@google.com>
 <ayQbBpmBdgxUoymV@nvidia.com>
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
In-Reply-To: <ayQbBpmBdgxUoymV@nvidia.com>

On Thu, Dec 17, 2026 at 09:25:26AM -0800, Nicolin Chen wrote:
> On Thu, Dec 17, 2026 at 11:34:26AM +0000, Mostafa Saleh wrote:
> > I agree the VMM is not trusted, but the FW must be trusted by the
> > guest kernel along with the tables it provides.
> > 
> > In normal KVM, that's not a problem as the VMM can corrupt the guest
> > in many ways as it can access its memory. For CoCo, the model is
> > different as the VMM is not trusted, the hypervisor/guest bootloader
> > have to be involved.
> 
> I agree on the your point at VMM.
> 
> But one can argue that FW (e.g. DTB) is supposed to describe the
> HW accurately, as it's not a "config" to turn on and off certain
> features. And the realm SMMU on NVIDIA chip does support CMDQV.
> So, such a FW describing CMDQV is accurate.

No, this is not about config vs HW, this is virtualization. The
hypervisor provides a virtual platform (with device passthrough in
some cases) and the HW description presented must match it, that
includes IPA, virtual SID, GSIs and interrupt controller, supported
features, CPU topology, etc... and many of those have nothing to do
with the real HW.

For example, KVM hides many CPU features from the VM, or vfio-pci
will trap and emulate the config space (vfio_pci_config.c) for the
guest and it hides many capabilities (/* not yet */) as PASID, instead
of the guest figuring out it is being virtualized and ignoring it
from the PCI driver code.

> 
> Instead, it's kernel's job to attest the HW. Since kernel hasn't
> got a way to attest it via RSI, disabling it in the runtime is a
> reasonable way.
> 
> > But the DSDT is still generated by FW or the VMM in that case, no?
> > 
> > And again this is beyond the cmdqv, will RSI provide a validation
> > for each firmware property the driver consumes (as
> > "arm,instdata-override")?
> 
> It's not really "beyond" because they are very different:
> 
> "arm,instdata-override" would end up in the STE in the IPA space
> where RMM has the full access so RMM can validate it.

But how would the RMM deal with that, would it ignore the guest or
throw an error? Anyway, this was just an example, there is still
dma-coherent or in the future other bindings can be added that alter
driver HW config, and in that case the RMM might not be aware of it.

> 
> CMDQV's MMIO range would not be attested by the RMM since we are
> missing the corresponding RSI. And it would be wrong that kernel
> carries on with it staying in the shared space. And RMM wouldn't
> validate either after that.
> 
> > We have to assume the firmware description is trusted, otherwise,
> 
> Robin's remarks on rejecting RMR in realm suggests differently.
> 

Robin says that the RMR is a firmware bug and should be rejected
loudly which is different from assuming what features the RMM have
based on is_realm_world().

Thanks,
Mostafa

> > we will need to add such defensive checks everywhere which breaks
> > the point of virtualization.
> 
> I think that check is needed where FW could open a path that the
> RMM can't see.
> 
> Thanks
> Nicolin
