Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314980;
	b=D4jGSd5Oe8p9BIC9ro5gPvBQ/D5+1RM9rmPpjnSexu7Ikwv/GkKfNDhgTspCyF6Tn2X/
	 ZBHxJAbAPe4iO6+de8ctKh9j5JoVNDVMdxbalQMMj5FinPKSJJK+lvrWNog7krM05itxG
	 ZCS6rbeu3w6UWU2NWDiMJoKqu/SQ33WzMSDhFvl8yDzmpELHqbuw83vDyFr1scVnEFwFu
	 UF5dofhtQRz4JikPpz4eS7W4SwKFFMHUcn+M8ltiDcUQP9Ik8CNP2rpOVxnmDMFVZhtrY
	 JNkxEbNA4Mms+6HAd5julARVODB7y5KKWRr9mw7UpbXHQiRqFwnrtU+Pq4oQxgP257w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314980;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FYOpSenNBEpxhPe9zKmfZp7YTmBaRKh04h+2njfam9k=;
	b=HpUkD8wxXc6nqdCL3N/r8yGdQCRZ5b8M3VpvT/VWj5B777Kkc4Akufj+7GiFbtrOElcY
	 MotyL24EFWMxDHqno2hyvXC639TJijS16lTgu/FasVPrfXMr8J3Ov4IBHnUsoJDxUa0OZ
	 jrsmBoOvjF7ljKnNXLo39Wc9PvY/C9BGVgj7cRVs808+it2zCpxwi84G0WP48BNzGm/+y
	 YsJBfeBHEu0U/POFS1tUdSiEPS1BXx5mVXd8jf4DrmlBu+VZi1JwqMcQnd1Y6mlerQl5H
	 ZfN2lUHuNqH+cg2o4jShV+xWNpldJNDjaCNrtUmg66M9t2rUcLdOElUbs8YpS+7z1yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=SVqvi1a9;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DA0606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66DA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=SVqvi1a9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798314977; x=1798574177;
	bh=FYOpSenNBEpxhPe9zKmfZp7YTmBaRKh04h+2njfam9k=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SVqvi1a9CHQQupDZSlrQffimVI2zEtQv1LqKeFKYVyxlndwN8LlbxjxczYNuNC814
	 qFqiI/Ac27LRPmyRNe8l6zPD84Q+zKQrJakeKq4qQAmantoG0UJd0bxGbZoTKsZ0k6
	 DJN4OaSswoPQh42HW9K6OeapxWfcGhS/BkECsiuu4dw5MGL+sWNcR+9Ll3+ia7gYcp
	 H/7P7jJMzxyg341M7bppjBbUX07gLpdy2mXcxeZc+j1hq9XLB9e7YWJWrBmf+ldRNB
	 +ci/4LTYtrK1eJkKI7gYlFdPr5kkUqoiBexe7Q6z2+XzoCmDivdQPWNiyq27+FLol9
	 zf0/FjzZGaHiw==
Date: Sat, 26 Dec 2026 19:56:13 +0000
To: "kbusch@kernel.org" <kbusch@kernel.org>, "hch@lst.de" <hch@lst.de>
From: BadgyHedgehog <BadgyHedgehog@proton.me>
Cc: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Kingston NV2 (2646:5017): IOMMU page faults on 7.4, fixed by dmapool_align_512 quirk
Message-ID: <z9X39ZW_RD7Ta0u5QaexrUpJr56-wESoacLbT3UM3iCK2wHZxOF65ALfejyvBQrztAudXAPCdvW9NMGkKXg2hhIjhgtCSO3p1QZK64jmSWo=@proton.me>
Feedback-ID: 229614647:user:proton
X-Pm-Message-ID: 2e878d0d0567b2c86749e282de6f9e22eb746f05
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
Content-Transfer-Encoding: quoted-printable

Hey,

since 7.4 my Kingston NV2 (SNV2S2000G, SM2267XT, DRAM-less,
PCI 2646:5017, firmware SBM02103) causes AMD-Vi IO_PAGE_FAULTs
under heavy I/O:

  nvme 0000:02:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=3D0x000f ad=
dress=3D0x81d60000 flags=3D0x0050]

I got 164 of these in about 5 hours on 7.4.0. On 7.3.x there were
none (max_hw_sectors_kb is 128 there, 256 on 7.4), so my guess is
it started with 2e8e30b3cf9f (the revert of the max_hw_sectors
clamp). I haven't bissected it.

Booting 7.4.0 with:

  nvme.quirks=3D2646:5017:dmapool_align_512

the quirk shows up in /sys/class/nvme/nvme1/quirks, and I got 0
faults over about 3 hours with 1.7 TB read and 180 GB written.
A btrfs scrub afterwards found no errors.

This looks like the same thing as the Micron 2200, KIOXIA XG10d and
UMIS AM6B0 that got this quirk in the 7.4 cycle. Could 2646:5017 be
added too?

The Kingston NV3 (2646:5028) seems to need it as well: CachyOS
added it to their kernel after a user reported the same faults:
https://discuss.cachyos.org/t/40636

System: AMD Ryzen 7 9800X3D, Gigabyte B850 AORUS ELITE WIFI7 ICE.
The kernel is the PikaOS build of 7.4.0, not vanilla.

thanks and greetings,
Ben
