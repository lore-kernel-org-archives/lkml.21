Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138842;
	b=1q5+OCLwBQbwjQjOd7ijXGNbi/mvxQtpopmQJnnhu4eHzpYWrLVrCTTr6+2tRm6I3EDs
	 CdNuNcYfqsV0HaM9sInPmp57RI0BRJjkYNwJXCKiwDO8lNouoDXXv3w5e05WuST74ASBB
	 KsOUeayxMJTNV53UIcSwgmvqlxzQilw7rfWCmlqw5iiBmJmEKqKIjv9FEO5lxtsVTjdod
	 4HAvvyrKCTPEHsPgUXEnTl5wVmVfGmvW0xaCgDVH7AiqVYuUcuPPnb5XpnMen3AsBGK5J
	 NqmmvJiCtn8bc3PFrHt6TBfc2Eysn8eDDpQ3gAoyaqOsVt/SOfz2YBwLfcw9JQPJ3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138842;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=lpTOyWuoLAqpT8mJSE1JegeZMRbjuycRibG45HkE68c=;
	b=QWrj6Q0ZsUD/MSCkJ4XI/7DJdQTwl0duiEfT471owYUdniHLlneBm19o1/wb5/MpOAE4
	 EVtl1KghE3mJ6y/5GXGKcdrx1PxHsunXVePQsFcFtKqavOdYSnoC4q/D5p8KrYRpMdPxX
	 CxcotUUN98uuAYjIXrCb+Z+GFh2HcWY0xroAi+bqG5iV3r0zP/z0unbKspolcDMSYPpQb
	 GLecIFourRT40SCgrnAha+t6kGLscy4HHPrRMrpqwgTWwnYtzr22TL7T47XQjC90+siET
	 jfhtl4/ZTO30RwXk4lLFnHSx2PNlbMY8ALitdMRsiw1NuWOaTVXwAJ1ITAzjhqXGKVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=jKhy3Sjz;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=bk7+wmsQ;
	arc=none smtp.remote-ip=54.240.11.161
Received: from a11-161.smtp-out.amazonses.com (a11-161.smtp-out.amazonses.com [54.240.11.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1845606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1845606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=jKhy3Sjz;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=bk7+wmsQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1796138837;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=lpTOyWuoLAqpT8mJSE1JegeZMRbjuycRibG45HkE68c=;
	b=jKhy3SjzgHwgwGfKNz1Wuhw4b3KnJWngxNnYzJ3IwJCIh1DKan/cb1NDmeLJM4es
	s9mB4fzuyIghh8CwH6Ing24HzqbbpJxXuj2jRTRMsr5kTkvTvFsk+JzDLy3XzMG2cpv
	2YE12q0x2Hl4Y5lDn+hCtN2hN2WF9h1Z+leFrLw4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796138837;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=lpTOyWuoLAqpT8mJSE1JegeZMRbjuycRibG45HkE68c=;
	b=bk7+wmsQQ37dmiLdL12tzmwIGnckhJ92ALI0dzHaSjglAlT/1Ci/gJCIjgi+ah7C
	gNDLixIexf2LPqbsyIXQEeO/jcjvIW/ENoypG4x+pfbRcVJ8ypU2cPwocBg9sggR51i
	LN6ig7//VzF/XqBsYtAC/uFgl82i46una1fg5Ev8=
In-Reply-To:
 <20261109-iommu-vtd-sm-bridge-alias-v1-1-76704f658dc3@ahmedabdelfattah.dev>
References:
 <20261109-iommu-vtd-sm-bridge-alias-v1-1-76704f658dc3@ahmedabdelfattah.dev>
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: Lu Baolu <baolu.lu@linux.intel.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/vt-d: Set up scalable mode context entries for
 DMA aliases
Message-ID: <010001a23237a5a4-49acd4c9-6364-4bb2-9399-86acf089e022-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 1 Dec 2026 15:27:17 +0000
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
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.11.161

On Mon, Nov 09, 2026 at 03:20:52PM +0200, Ahmed Abdelfattah wrote:
> In scalable mode, devices behind a PCIe-to-PCI bridge can't do DMA at
> all. Their requests carry the bridge's alias requester ID, and the
> context entry for that ID is never written, so every request faults:

Gentle ping. The check in pci_pasid_table_setup() is still there in
v7.4-rc5 and in linux-next, and the patch still applies to both as is.

Is there anything you would like me to change?

Thanks,
Ahmed
