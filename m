Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683584;
	b=hcC1igySM1PAz6ddehrPBuq96XfmnnRcQWx1KXvJ8G4gh+JAh5ok5VswvKKPEc5htknb
	 bZdubbb5GIBdFttq047mIvk/c4QHZMBawaIwfLxvceS/OcuC2WeF9CQlDYz8Gr5jIRKfF
	 pPO0HyDY/fOdkpu1JrQ86zf4i7zwu5DaJfmjCCWH27yHNpiiQiTk9T3ZDNk+MHETwsWR8
	 QSILhdaYmva3I6Fo9mNZcV8eJ2Q9TZrarRZxydiIbKOA64iZGjNJoE5UwTaPNFt+5co2n
	 cILpM1G2Krtp0bh8CD4XJr/PCU/irdzd1N5Mm2cNbFDHQ7UpR9oKF2r1pTf9VRdulSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683584;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=gPz/0NSqD6M3m/FVdJHCAOlNaZixUOOXIhtjCOLqNNQ=;
	b=nhyc17MMRY1hfQQBokzrvaXPQ/J66cLsdz00ujJSBLX6cAwKlqqfn8N/4Q8fhJpXCbVT
	 Y9/tZPa/oaCVnXrmUe4KZKVvea68uZQH22Vj248k4uCBMtPQk9w2eRxXJ6lqeFab9xwQ3
	 4kT441MWpCnfhzZ84Jds181XrtSqPdExWDWwNeWRTMFy+/nB0+jK+HDqxrdE/EtncX3Vp
	 v+ztMVIrs3y0sgxVV80Qq3F8ebmBgqhANSJF0Wv8ygxTwWhDrM8dMa1/sWg0NpfiXcfW8
	 +a7Df7n8DYqUByI5RV9rLvCuI3qP9oCkc0b50Nwdac82Uayw2pGvmxtAy1pjkBufLOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sg1jNUir;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCE3606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CCE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sg1jNUir
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796683584; x=1828219584;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=gPz/0NSqD6M3m/FVdJHCAOlNaZixUOOXIhtjCOLqNNQ=;
  b=Sg1jNUirH4A25hhzZ4SofCSXSM92vTO2qlgsNrci/nQjKlor+9JD1zwu
   R17u8nk7Fc2Cr0LZpoeqrx3/0PV2YxWsuPoqvSzZ2/JDiI79aftL5nJP/
   EpqQYy5tUMlrkt0PZlHwOBlOwxfWMfKVjwi1ImoFUdOBWYczdEfTieapX
   2+vmxJQAhrQLiikrF2Juzh8mK+w/wyljVqA074+Y2zX7wjvdKmJ/ZCan2
   CQ5jrwYuTpifDJlE+ya0v+q+00Iyij9sXSCYQaPj3M2FxEjmEAMBOLAae
   WDMeoUMe3CHcAJulG8eKpuA3aBI/ciEsVKrvVUjYRUczRtK8ym4eyUpbw
   g==;
X-CSE-ConnectionGUID: /tL4FHmDRNO3Dou1wtmmFg==
X-CSE-MsgGUID: gZgts1cpQHOi1u7F13U5xg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5528926"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5528926"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:46:24 -0800
X-CSE-ConnectionGUID: 9DUXB8CKQaytZmTd/7sXwQ==
X-CSE-MsgGUID: BBHluZnyQyOwiFraLahZOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15067328"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa003.fm.intel.com with ESMTP; 07 Dec 2026 14:46:22 -0800
Received: from black.igk.intel.com (localhost [IPv6:::1])
	by black.igk.intel.com (Postfix) with ESMTP id A0E1F93;
	Mon, 07 Dec 2026 23:46:20 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Andy Shevchenko <andy@kernel.org>, Willy Tarreau <willy@haproxy.com>, 
 Ksenija Stanojevic <ksenija.stanojevic@gmail.com>, 
 Ian Rogers <irogers@google.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261207203004.1294373-1-irogers@google.com>
References: <20261207203004.1294373-1-irogers@google.com>
Subject: Re: [PATCH v2 0/2] auxdisplay: Set missing .owner = THIS_MODULE in
 miscdevice fops
Message-Id: <179668358064.4126528.16055362983530160749.b4-ty@b4>
Date: Mon, 07 Dec 2026 23:46:20 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Mon, 07 Dec 2026 12:30:02 -0800, Ian Rogers wrote:
> Set missing .owner = THIS_MODULE in the miscdevice file_operations for
> panel (/dev/keypad) and charlcd (/dev/lcd) so both modules stay pinned
> while open.
> 
> Found while auditing .owner fields for the __must_init effort queued in
> driver-core-next for v7.5-rc1 [1]. An AI coding assistant helped audit
> call sites and Fixes commits; build-tested as modules with LLVM=1
> (x86_64 allmodconfig) and checkpatch --strict, not runtime-tested on
> hardware.
> 
> [...]

Applied, thanks!

[1/2] auxdisplay: panel: Set .owner = THIS_MODULE in keypad_fops
      commit: a42a6e2c5e3790c671af617aaf148540f2cef62a
[2/2] auxdisplay: charlcd: Set .owner = THIS_MODULE in charlcd_fops
      commit: e2ae14138c7747a16bfb4be7485182f4c951e32f

Best regards,
-- 
With Best Regards,
Andy Shevchenko




