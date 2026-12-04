Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384435;
	b=tONUndVuBT9EL0Q4whYWlUEy3kubN2PEAdOWqncVqg0TjLvLLr4HB/ORxIUEE6aEXL8L
	 U3KuLAy8SDJICTMOGoJq9qgYfUl1N59iEsS3Usl/tHf+Yqc4+Qai0X4uZrGLN7FiW4NSI
	 5HQLorlQqA+9Y0jLCFykcqqxhgbYItQipuTuiKXZdrvomPjtcZ+CKc6VHJslmtE7PaeYM
	 9qT35Jv0QVCyOLTnO0iVgnlaEAMqtdGb9moZUTX1UPiNgfSvXSxrg7YbRjteUD+wOd1hB
	 uoG21VyKYaWF28cfGNvtWmkJbpK9b2FmC4cgcPu4m3Ai2AnCfPPMLyAY9Y80BqtzP5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384435;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=eP6SLC45varbXpDQwyJIvbO6U5lB2mtxLbPTht0ZIbo=;
	b=y6WYzErCoA4k97NnQUpP4PycCOIflkx36mBRBQbvkbmWW38oytd1euh0c8QIwNPI5Ild
	 uklmXP/Sj2y9QRW9k/LmgIFC4EExkV6S3D6KoTTYnoVWDfXgjco+N6hQILsfvNWVpnPgv
	 DIpZXALXbrM0ALnOcgE/dZZtyJMw3u27H7N6gVXhqcdZj3Zi3ShpAQiDObdHi7a96gnzP
	 c5bDhgpVzus4Gd3ufRnbkJTHjSZZOX1H+Rzk9jiEBPYh60ioNSYXSdjPZOphgOkArOcip
	 mf5z924rOPyW8SRDICSPRuZJK/SNwRM9HzEe+d1L//q4H4QWBfSlsKXoEzruR8hMGFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ts0kmCq2;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0026E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0026E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ts0kmCq2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796384435; x=1827920435;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=eP6SLC45varbXpDQwyJIvbO6U5lB2mtxLbPTht0ZIbo=;
  b=Ts0kmCq27VEEK7G0oCBT55GpTgWYcFpOudaPz5R3LCUzMRQOkzmFR8D9
   3o+lInnWTcjzWWbK4ySvtBanZRnOgbrGjE1IcWOFrgkiOEuJppD7YzbUY
   Qu8iGrbcXiRmqNhBlWr/bIPK9uxOVI7cAGz1AWQ/DE2vcJMxv40S+9W+H
   XCXCpLn+x0sT/RH1+gXuGpe69NZj5DIamgd12xhEkpHNjWQR7DGygWTtP
   rwBvS7tFcXVCsot/EdoDZGTu+VDXzVQROrdnhYticWjslrVqHKw/cQWso
   jQCXsbFGS1zIepHsAbhFxyLaWO5CYOwRpvHEIwDiBD3NEPvLqpCmLpK4R
   A==;
X-CSE-ConnectionGUID: uUQEMzyBT3m8si/lOuVAmw==
X-CSE-MsgGUID: nzea4d9oR1eHMb01gynMcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5286617"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5286617"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:40:34 -0800
X-CSE-ConnectionGUID: jJIjKDsLTfWVS+IAl5T84g==
X-CSE-MsgGUID: wvgDOq8vTFynuT9Px4r93Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14258891"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 03:40:33 -0800
Date: Fri, 4 Dec 2026 13:40:30 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Muhammad Mahdi Amirpour <ampr.mhd@gmail.com>
Cc: willy@haproxy.com,
	Ksenija =?utf-8?Q?Stanojevi=C4=87?= <ksenija.stanojevic@gmail.com>,
	andy@kernel.org, geert@linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] auxdisplay: panel: free logical inputs on detach
Message-ID: <axKmrsqUviYW-w2M@ashevche-desk.local>
References: <20261128124741.76273-1-ampr.mhd@gmail.com>
 <axE-A0-B215n5MIc@ashevche-desk.local>
 <CAB_t1-BomtM3OmKOAOqgn-57uymgZu2JLgnPWSTaDroPdh9GBQ@mail.gmail.com>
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
In-Reply-To: <CAB_t1-BomtM3OmKOAOqgn-57uymgZu2JLgnPWSTaDroPdh9GBQ@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 02:26:10PM +0330, Muhammad Mahdi Amirpour wrote:
> I used ai to find it.

Okay. If Geert thinks this worth doing, I will apply the patch.
Geert?

> On Thu, Dec 3, 2026, 1:32 PM Andy Shevchenko <andriy.shevchenko@intel.com>
> wrote:
> > On Sat, Nov 28, 2026 at 04:17:41PM +0330, Muhammad Mahdi Amirpour wrote:
> > > Free all allocated logical inputs when the panel device is
> > > detached or attachment fails.
> > >
> > > Stop the scan timer before freeing the input list to prevent
> > > the timer callback from accessing freed entries.
> > >
> > > Reset the scan masks after releasing the inputs.
> >
> > This is quite an old driver and interface it uses. How did you find the
> > issue?

-- 
With Best Regards,
Andy Shevchenko


