Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013989;
	b=bj5qi5R1YvvJ1+gX2XfNEOzsn9dNLhF4FcC0MYF1YBHSM0qUESGbD1tLtu7ybsYUDxSa
	 tt6/w/zVtfCNNGOfdeuZOXvreAlAOezOdp5le4brX77ZPV66fXraKgvRC/16AfCgnjSUt
	 wsNatNgm6FTtXhUB3wtERpcAWvNi0tgdl5ddQL3Xr5jRDENZUeo4EOhWbAgAqMApnXXkQ
	 xRWc0+gdN+jEFGlO+BPb4jUJ/X5f+y2NbHMPkZ9iYytIcvVHYHcUnUtqtJ6+0/Ht1V9Y6
	 6pIBSdyC1guy6JxvJqo8yE+VzsU6Z3h4a2ccWZk61CRpWgXiAbg++WvvhBkEvsrs+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=7QRm3Ce5w9V9fFYOBImWgAQE+3A3qSIbWGB5kOv4IoE=;
	b=mXI4VwI6IfpzFCGe+w1DpjBXiAttKps6vQocpRsaeHSm0FXtX/pHjgNZsY52eL1r4bKM
	 gcw+pHU2nozQvnndAULSQuVk5LK+jHhziz0t1l6e7cjMKoeqfY7lGCIOxskcOFwY9rgS0
	 KRO9gyclxVVVaxks+nHQq0DxKje8SMeQ0Qf08Q9P150JrfOdkU7dr/tOjo4mqRnEwKa92
	 sYxKHdBFdD+YGpl7J3avEjsmvfGJV51UFYnYiPDIchsbwNCKGvOMk+keduO95g5s711YQ
	 zywfr8CJ7+Fy3odPd4BnvVWO6v4cw7QIvOnZrBhW9dgxubsEkqj2GMRal5zLdcGpzcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=clvWHOz3;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D147606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D147606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=clvWHOz3
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f03920c477so11319925ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013989; x=1797618789; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7QRm3Ce5w9V9fFYOBImWgAQE+3A3qSIbWGB5kOv4IoE=;
        b=clvWHOz3MqsyHyLdUiqRisnpIBJ6wyT0iQYLQo/UZppl6tonDbwsEt95Zoyrv0MAQX
         BxoTBjN7RjZJ3X1iwq6GkKuWmXB+3IhwqC9yqCBpKlxE6pOMyx4rmQhupfPQksNQirHA
         0I0BIJ8KMya/23p1Fg4dcTLRd37CiBPJfVsG5/UCFbjvf1ESo6h2FQtuOwXqZ0nPBc85
         MjJ6wnygAeayn0PL7pBmBh6eGmcx7lroga9EHGS8tq+XLOJjU7HOcHs7sm+V8EpwPzPk
         4l9V6KxTMnMnDUFzK0r5d9i4NBtDWim6FhALD2VZyKPyr7WtcD6MNLIz8kzpLwUOzxib
         H8xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013989; x=1797618789;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QRm3Ce5w9V9fFYOBImWgAQE+3A3qSIbWGB5kOv4IoE=;
        b=W2IpZ8lQR+vqxaR7POe04kdSbZrQg9/aIH8nqk4lFvbw8+eu8vtKA9k6pRlwCfBmEQ
         YKlJvvonhPt0cfJZbQ0sJKteA7zcd4XofWkME1ivFwvTj9206V506ClaJIjtFdX51ukc
         v7P9bMQoq0B0GeKqIV5ANRS4VYKhlTd7ZnFY8VpkSo/2RmqU4qFe7tVQMNuVbKehp/6j
         UZVxsNIDajgLP29xO0O00Ja35H/w0nigte2j18bFCXTHNYMf5A78ScAi/SxW20yQLihy
         BddEvHl0jG4paTOgF3W+oOgfmyIOMKjC0RarLWkHTKXz7PXKqYipR4SmZNbFF6Nt90H5
         6Emw==
X-Forwarded-Encrypted: i=1; AL+hErGK+6jf5TLDxWDu5xCKoEjD1+Vf/bDQld3Yr806UpXkOTF+V3WUaiUqP7bpoEqPuGDSFAlErdjo2JH0tB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAWKpzBCTVz7JjH4Mv2mAvvP5UjLbUm3OL0z80IuQVoWwV7glA
	0JKvxoI1NWDEMMEGB3/RIlytlJW/w63qJX+liiHRM+I1zYJKbRAHTp8JbKmz1yHGuA==
X-Gm-Gg: AZFdTZfJVgoR/wqYawyyAMgM/4bPULE4AoT7u10tUWP7m1fkGXbbB/QXyRt3u6+Mngi
	CJEX/IINk22vVge4XvQ5OtVtggWHbRBwJ1kuoErkRLboE/rERz2FVEELI1JdSA3nXOh/r3AnUnR
	BSBh5vuQgRtZPIp68n+bHM3UmoYc/KVpZl0TZ9I1sHrouAeM0a1kXlzKenRrq+XEifLgfo7ykh6
	MuE+5/xZMCbtaA3AxrD0F6uRZYEjf/hn83RtCMVWdWYY6GdCfgzls+Qfy0OHWZ3gO23jZ1j+JdX
	6sLQJ9SqQx9ymm71WEu9iZ8zxa+14CM2SgShH4aLrupWYZ+F891qYWprMxdMBRdWXKP6DZ3cgJF
	e+s4g2SvZ/qb1cRY1PDKb6mjuAXUIE+Am2piIEIthBk67+zuJFiRvvcq9Fdpfz+Ao6a5WjxaEpa
	5KHXXgX6ULbui7D7BNgSh5INsIyposMmfSWW+11FGFFwrBpoXwjuxsgirbdMmjdW7hY618+Yucn
	/MRo05cgJjsOGjnjs/dqqrRKe1Hba8HwCzX7otWSai/3614RHEXCTgXaFuM8zmww1OEYpvPhebX
	VtUiuI3G97EWV7ETKtsMJMq3wOz8xl2M6+t+UiqE/PI7C3Vbhf5iCUO7Sk7RXTWhKwc/ZwiSAiB
	vfPJFZVlqNg==
X-Received: by 2002:a17:903:1acd:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f47b9ff02emr38795255ad.40.1797013988309;
        Fri, 11 Dec 2026 10:33:08 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d991693sm23623015ad.38.2026.12.11.10.33.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:33:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:33:06 -0800
Message-Id: <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
From: "David Matlack" <dmatlack@google.com>
To: "Christoph Hellwig" <hch@lst.de>, "Alex Williamson" <alex@shazbot.org>
Cc: "Josh Hilke" <jrhilke@google.com>, "David Matlack"
 <dmatlack@google.com>, "Keith Busch" <kbusch@kernel.org>, "Jens Axboe"
 <axboe@kernel.dk>, "Sagi Grimberg" <sagi@grimberg.me>,
 <linux-nvme@lists.infradead.org>, <kvm@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de>
In-Reply-To: <20261211161142.GA26447@lst.de>

On Fri Dec 11, 2026 at 8:11 AM PST, Christoph Hellwig wrote:
> On Fri, Dec 04, 2026 at 09:11:15AM -0700, Alex Williamson wrote:
>> This is a device specific selftest driver, not a general purpose
>> userspace NVMe driver.  We're implementing low-level tests around
>> DMA memory copies and interrupt generation.  NVMe is an interesting
>> device for this as it has the potential to support p2p DMA and
>> migration.  It's also ubiquitous.
>
> As have others using spdk.  I'm not going to force you to use
> any particular infrastructure, but please do not add a user level
> nvme driver to the kernel tree.

I'd prefer not to depend on SPDK for two reasons:

1. SPDK is a heavy external dependency (pulling in DPDK, etc.) that
   isn't generally available in distros, CI environments, or
   cross-compilation sysroots. kselftests need to be self-contained in
   the kernel tree so developers and CI can build and run them without
   external dependencies, across multiple architectures.

2. More fundamentally, SPDK owns the VFIO/IOMMU/DMA/IRQ layer itself --
   which is the exact layer VFIO selftests are testing. Our tests open
   and drive VFIO and IOMMUFD uAPIs directly (testing all IOMMU modes,
   specific backing memory types, intentional DMA to unmapped IOVAs,
   P2P dmabufs, wiring specific MSI-X eventfds into KVM guests, device
   resets, etc.). We can't hand SPDK an arbitrary VFIO device fd and
   IOMMUFD IOAS and ask it to kick off DMA to a chosen IOVA or fire a
   specific MSI-X vector.

For context, tools/testing/selftests/vfio/lib/drivers/ already has
similar minimal test drivers for IGB NICs, Intel IOAT, Intel DSA, mlx5
NICs, and NV GPUs. None of them are general-purpose drivers; they just
implement the bare minimum needed to kick off DMA and fire an MSI from a
real PCI device so we can test VFIO, IOMMUFD, and KVM end-to-end. They
sit behind a common abstraction (struct vfio_pci_driver_ops) so the
tests themselves stay device-agnostic and can run on whatever supported
PCI device a developer or CI machine happens to have.

I asked Josh to Cc linux-nvme on v2 because this patch symlinks
include/linux/nvme.h and we wanted to make sure the NVMe maintainers
were aware of that dependency. If you have any concern that symlinking
include/linux/nvme.h creates a maintenance burden for NVMe, we can
easily drop the symlink and keep the small set of NVMe spec definitions
self-contained in tools/testing/selftests/vfio/lib/drivers/nvme/ (like
nv_falcon does), so there is no maintenance impact for NVMe.

If your objection is something else, could you elaborate on what harm
you see in having this under tools/testing/selftests/vfio/?
