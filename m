Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015979;
	b=FLukLbbojXx3jnNxtycmVW2JLpA59sldcOyITrW16ZmjPomiyFNTDdfAZnlIw5oKt4Sf
	 SU6POLEzNnN7AtfiqasIGsCXy22x+G1l1rX3jLZx82C+dJGcsk3RJjnhQ2MZ1VBlTHNj7
	 dWBhHqWqoayQPHkK1Zb+OTrZLwxOxSwmp/g2iKxRMpFiVREdajSabwQmCPGlOAk6Zogcq
	 XATUXMnsPihpy0/dMtyZpk+SPzVjwLG8TSJs3zk8OB1o6hc8KvZSfwMoioe6FhoPD8tmZ
	 7G0ONFTSngkiHu3NECAbA+zCc8Bx5DT+oGuBbXz/tOKGGrSvVzB5wurdXfX1ltTlVug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
	b=SLBWtq6R1iVx8cRu2ukkTZ7GoHX9z0gcBnlS2k+tUdSs/BSx2hA1rzY235Y55BpWWt1u
	 aEvEu72X8Tk2w2XDi2bN+k/Dwa3+tzENzZM+cBIWUvysLGP+tri9jymoZpP2zlYB3P/ig
	 gtRYelV9vKz21bu/h9DL2rjPwBlfXsWhAggiCV6k0uaPIguarzeRZQKLdj0QEuH9IO+n9
	 JvtFCv4sD8dO/Seiq2/9GXgXrPlVNUC2EAswr1td796MOjpQqQ1rDRTUq6U4WJ4aNFNz8
	 XbHA7ehnhZx3ARaBgGWMLiDpGzWdalKHdDEXqMQCQR98vVLqGavvZUp3a8mMH1ApeFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU31C7xL;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC19606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC19606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU31C7xL
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so884806b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015979; x=1797620779; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=XU31C7xLyzftPfCV5SVYu24dtTBNcvoA8knWxryOqSV0r17YS7Djcwn/nT3UkzNpsN
         Lyo7r8O/Zuwzx16FvCSGOvaIatKALQ1DessAQUPSBsqL+3CkcxXWC76SV6BHWdADWI3r
         yhhDz6795qvXMEaVq+sJAMXON172aRRHMLjy+obBtmWB/e3w5PzYr/zKsgV+M73izdJS
         DTV0duneV55T3XW//ZQV6GiH7jbHQqbNwVGZqOvp/4850G6P89Cq8lZusCB2cv/7E933
         7INv4q82tk6RTr+vkVqKVEN0unDbwIT42PnsemYMoEdf6WQAXwI2+kFBap6Ma4JjzHbg
         8wkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015979; x=1797620779;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=m58jv/61Zs6FP/+MCWQKqdhJCb7pTw6gB97+qeraFCcMdtqBXYEeAKfZq7Hg7h5ydY
         V9bHhNhhC1Hz+AOlhwJXV1GREd/LXm3fPON20VVn0TBXBN/SeEHUMZDOd6RywrN/GHAc
         IDk3xWALvksAW0Xxx5s3FsWFXcY0iqwpX9bu0bx2XURGb5GTOSgt7W5AKx6z2FzevA08
         xqSeZyzJX2HVcQno0HQzxm+uYNE8jnMFHor552QA9I521mzxEPUTz0UTPFJ5nKY4vO5f
         di57+dIVM+xsXtWuL7ljrcDoa64nIhx0hjqolYpeXEgP4nM8ooetXrKAaPLvdWZHypXs
         F/ww==
X-Forwarded-Encrypted: i=1; AL+hErEhVuuEZQ8qgkD/BtToIJCOMfLmO2aC5amXxt+PM3WK5jD/qCVUfdz45VdIjqLgM/9ewc9NYwitrbKLkJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzXNlWL3jh0ZFAgywUxoJcOT7Uw/WpdoJYwXcU8N1AMy9CIBp+
	5eQDcWfbF603PjnqTb8EapSlrO/mpZyX3sT9g9rUw6vWz4YDgIDyUX35R2b0YT7xuQ==
X-Gm-Gg: AZFdTZcrUifY/U4t+YGYirzjx+AHeXeI+9e1eCVuPn/B9fhctZQH/XP21txPNxXxG1J
	R+SVXAgyYSdlyNvyrdwEUkk9pCute62VuZuxtjLI+6whSLGZaMR7Vfs6fU2i1ud56ZS0F2cq7Rv
	GFkRutVh5llVGoCyttoB4kjDSrfLo0I/mQw3k+wBk2+5stutow/RzJpSYsMfIdmLPgKlYoGgbfe
	3YwLF/oRvPC7b84SIfP/MVRWxnf27LvPfMIkE5Ysc6L3r8T1fbKqpOuO/W6MEAu4NUzQX3LCsgp
	HT7H+HpjQQYBBnfPh4whvqu9G5PmS1CX66ogULogtZo98at6Vrw765Pd/J2+xOqi2F9U0oyv1le
	TmdlCz+ZXC1nLYqmUkZJjwi4/EwUsG5fvLp0yWoVtqaipOlM4aDx0iHZW/rwdi7XGaoGu4yWwLI
	XZzHPhBcrR7Wt2LCNkKbkVa4Bs9KuVmINo+GJmRQV8RbFWV+myG9pJG5ON6f2OG462aBZoppgxR
	IKSoz8+B9NOvhIxKXPMkmgwA/pzziYn5E4GyntVqQuuAMHyxVE8WUzpiMf6Klg7vvLwfELsd77r
	KqywpU1fepnopxpnlITl2VGfMeK4yyrnEP7ysdcmJTUFDEqDLQ++XnGQhJM7SK3AA4bqfde/mam
	kKWpahBCdWw==
X-Received: by 2002:a17:90b:35c7:b0:3b8:7038:f234 with SMTP id 98e67ed59e1d1-3b8ba1c734dmr2801764a91.2.1797015978399;
        Fri, 11 Dec 2026 11:06:18 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm4899854a91.10.2026.12.11.11.06.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:06:17 -0800 (PST)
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
Date: Fri, 11 Dec 2026 11:06:17 -0800
Message-Id: <DNI4ZZ9P0FC7.1U8ED3BZ4FCMD@google.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Alex Williamson" <alex@shazbot.org>,
 "Josh Hilke" <jrhilke@google.com>, "Keith Busch" <kbusch@kernel.org>, "Sagi
 Grimberg" <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>,
 <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
From: "David Matlack" <dmatlack@google.com>
To: "Jens Axboe" <axboe@kernel.dk>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de> <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
 <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
In-Reply-To: <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>

On Fri Dec 11, 2026 at 10:38 AM PST, Jens Axboe wrote:
> Going to agree with Christoph on this one, what's the point of this? I
> checked the commit message, that also doesn't explain WHY this is useful
> at all. That's where I'd expect to see it. Also puzzled why networking
> has added a bunch of those, but don't see that at all as a reason to
> proliferate that.

That's fair, the commit message could do a better job explaining why
this is needed.

The goal of VFIO selftests is to test VFIO, IOMMUFD, IOMMU drivers
(Intel VT-d, AMD-Vi, ARM SMMUv3), interrupt remapping, and interactions
with KVM. Basic tests (config space, resets, mapping/unmapping) work
with any PCI device, but PCI has no generic way to trigger DMA or
interrupts. To actually test DMA, IOMMU page tables/IOTLB invalidation,
DMA faults, and MSI-X delivery, we need a minimal device-specific driver
to program the device to issue DMA and raise an interrupt. The reason
we've been adding more drivers in general is to enable more developers
and CI systems to run these tests on the hardware they have, rather than
limiting to a specific NIC or accelerator [1].

NVMe is a standard PCIe device that is present on almost every modern
server across Intel, AMD, and ARM64, and supports both DMA and MSI-X.
Without it, most bare-metal machines, especially AMD and ARM64 hosts
without Mellanox NICs or NV GPUs, simply can't run vfio_pci_driver_test
or KVM's irq_test at all.

[1] https://www.kernel.org/doc/html/latest/driver-api/vfio-selftests.html
