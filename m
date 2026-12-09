Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778551;
	b=EfgumaDu6wmFZ+oPCcFhAns6Ae1tyjYr8WXwFg7lWlP7USigaPGrANhqM0WovY9/fGLX
	 6UGeFVe4p3bRC+8Pf7O5DfTC4wFVDQ7mbbk5L+uZjXwnRNfJPHc5nLXMctW42xC2NGc06
	 bl4qsYk8J1IPlhaZs9R7yhFwOUYhZYmqFXzYlNUfwC8v7nq48iRmgKqI5FiFYdsFybUk3
	 ArtbwW16HkHJNNHgMLHQcUE2LMpKEpcJe7LreeolJ2/0IvXLR+yRr0ThQIYjPKeCDtxJ5
	 xG8lSt5Ww/Tje3hg/kOnEhB6oI3mbpO+kkxIhqRVQT/lcATOku+5MT3z/xWV9y/3A9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778551;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5wrZoDvH6Lf/1htnPHLHbwUIsKzynyoGE4xH9ydQ+5I=;
	b=UMmRGLMFnwM3DFzexY9Hj3n1xrgim6hA5Pk8C4Ka/uI66w8aRnRqKpm3R8ISfzNbGeoT
	 PBNFrGbWn/YdDCN0MrBproowY/qVmtmhRdKVqr9iDifgI7Vac6o1VXx5iaks7vFLP4/rG
	 kzzyQFYA8Ehx2UYp/S1SRsHCZrzduW113+Vh9G+2CfQfvPK8mFFSJ/eylOJ22LP5uoNpt
	 TzWa9Kum0Wo9shoPttBXMwKmFksHF1/rXHiDFTGu0kwDqfCo3/56wr8tfEsrB2jmhiGEd
	 laKv5a72cznIDDmJIUVulPUyWJS6L4nCg1GieZGWW2POCtdzPxn+HNlH+yAgw04PryQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="M/PHSpjW";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FAC606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FAC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M/PHSpjW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796778553; x=1828314553;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5wrZoDvH6Lf/1htnPHLHbwUIsKzynyoGE4xH9ydQ+5I=;
  b=M/PHSpjWprzdbe2VMduYPNSiuxi++2vaxPASPHGESyh99xmBLRyMa/ml
   EFbhjM2eacU38TLGhfm3+QRiVkdm2JpSr3DHQ3LpL9ZUY4gQvmLoeJtkG
   jEvbtbcziNyRUVkbuO/cjEjeOa/5M3ruuEPVSABg+ctggKs5aXEPkkNsu
   T5om8zy55Uwh5+lvchGK2a5hNJHSkMEwwVwFWVMvdXMEk0QMK25PAHkjG
   2NcxGA+Aqzh3Fl72OzrZY6TiIIFYSBEv95husbb9deBC3u3P/nC86UuJj
   JOZl5cDY99HXpZRKE1/3h/z2sQTU69fLTc3H6iOFvGLQimIvYTknmQK26
   w==;
X-CSE-ConnectionGUID: F4izRc9sS0m7R3vVczawWQ==
X-CSE-MsgGUID: kBVmQN87TquLrirPtTY9aA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5718668"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5718668"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:09:12 -0800
X-CSE-ConnectionGUID: gRWOjOxuT1meEWbcaJ+BRw==
X-CSE-MsgGUID: KhRrIilyTIKdAR8dglYEUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15274396"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa009.fm.intel.com with ESMTP; 08 Dec 2026 17:09:08 -0800
From: Kris Pan <kris.pan@intel.com>
To: epetron@amazon.de
Cc: kris.pan@intel.com,
	linux-kernel@vger.kernel.org,
	nh-open-source@amazon.com,
	radu@rendec.net,
	tglx@kernel.org
Subject: Re: [PATCH] genirq/cpuhotplug: Look up each descriptor once in the hotplug walks
Date: Wed,  9 Dec 2026 09:06:19 +0800
Message-ID: <20261209010619.1625201-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208145105.69017-1-epetron@amazon.de>
References: <20261208145105.69017-1-epetron@amazon.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 02:51:05PM +0000, Evangelos Petrongonas wrote:
> Kris Pan's RFC 05/10 (20261130033709.2704805-6-kris.pan@intel.com)
> adds a walk of the same shape in kernel/irq/isolation.c, which could
> use the new iterator.

Thanks for CC'ing me and for the heads-up! If we bring back that active
IRQ walk in a follow-up series, I'll switch it over to
for_each_active_irq_desc().

Thanks,
Kris
