Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315738;
	b=hynH5rettU82zqpXaY+oAge2hUHbxpH03Gak5mSDFVY0G9qfjHIF0r+VLscxC0Z2DGXB
	 KKstb2vCClC4HH/lCQ2OvpjJnvQEiyscv26HFq5+GTyjHuDF+h3MsqVl8qtHENlPblooE
	 yk3Uvra6/9k3PX6bC0Hbo4/LB4rVS7Pb3KxeQrncKtfqwfjm48+7IHzvC+WsabgydbEwf
	 cefxelF3L6c+b80GRiQQkNHYOj6PohzXTP5NkV/1dr6FQa94queS0JBLzp7CVGkcQmOf7
	 1XNSGpD4yhWe+pAHKcyAVBCB9qsS4+jzKyTmITlcDCcEQ1sjj5mUK9Dt0Lq8+zVVJng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315738;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=Bvdlu8CAme0vcbBVDSTXfbH3eBKIthWczwrGYLuZJ14=;
	b=YMlqP1EEaUSxy8xBq6IVIhd1LHQljfQ3mzhvJeofTN9AbK7eMvdTBXSu0LNi73R2li57
	 q+cxqRzkt1Hn6RswbBvTWpCPcERFdITNsi1AEZG6Nx3dfWi3rk6mcdPY9JrFZ8Cnc50ZD
	 TKbMlJ3hkD3vTeODZH0tKxm19qSeTyc2viMOgaOKxlXOZetKm120jRIy5d9JLaJ6jqKXT
	 XQ15K+3ThZeh9SqWLbE6n/81GVfSnZEhcJjcAqWUOfpMQtq6AP+6yQ10G16ReYxbyXfjS
	 vav7u8P4MwQjqaU/h7EKfr33w2JKGI3+TKFfsi7y8LQsMUTiAw/2NXQQnAdzxzp19Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C7YE0WoP;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8AE606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8AE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C7YE0WoP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796315738; x=1827851738;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=AmWLjKzwCKdBm1/aKmeeEitkEu7uvcxAglQFjtkPTIs=;
  b=C7YE0WoP4z01UbVx/vsTZ+qdEY3cQmMqB/V7pnTAYPrEhT9+LEck62Gb
   A73ooukOpbasH5SF92OpxH6XrtH6x59l7L3UJOZfM8bH9LWQcu+mjMrDe
   KHsVH+PM6X4YrdmmJi1ldBVg/mpiE3s8rByCr1iHE4tcjB5l4GFJcNsYE
   QBwzleLUACDQqmSLK5s3Erm6RFZHeU770F6luAKUEwtY98qf0PYNYzEmc
   19AiEGIKCm4bJAuhC/Q4f81pT+h59O1OUDdrkhTBdlDUK2LkBOl5tjtTC
   d6xY+MnRqZm2KEwZWDNrJFnv5lUpBRp7Q8l5k6PenfvR6sdnQ60ZvKZd5
   g==;
X-CSE-ConnectionGUID: Olon/fBqQMes2sTHu7gUCQ==
X-CSE-MsgGUID: +br/7bE/RHGtRykvGXYm/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="4646"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="4646"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:35:37 -0800
X-CSE-ConnectionGUID: 0Cn7b9VkTk2no40263B8XQ==
X-CSE-MsgGUID: nLvxk4PSSj2oy/eOvkLYWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15516385"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:35:35 -0800
Date: Thu, 3 Dec 2026 18:35:32 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>, Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] auxdisplay: arm-charlcd: propagate ready wait failures
Message-ID: <axGaVAipJX-kpHE2@ashevche-desk.local>
References: <20260623135159.38422-1-pengpeng@iscas.ac.cn>
 <CAD++jLmaHdxbpbggMcBr4XpuqBOYm2UEDt850PNbxOWz10cKGw@mail.gmail.com>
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
In-Reply-To: <CAD++jLmaHdxbpbggMcBr4XpuqBOYm2UEDt850PNbxOWz10cKGw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 03:28:18PM +0100, Linus Walleij wrote:
> On Tue, Jun 23, 2026 at 3:52 PM Pengpeng Hou <pengpeng@iscas.ac.cn> wrote:
> 
> > The 4-bit read path waits for CHAR_RAW_VALID before reading each nibble,
> > but the poll/IRQ wait results were ignored. A timeout could therefore
> > still assemble a byte from CHAR_RD and feed it into the busy-flag path
> > as if valid data had arrived.
> >
> > Return errors from the ready waits and propagate them through the local
> > 4-bit helpers. Initialization logs delayed-work failures, while suspend
> > and resume return the command error to the PM core.
> >
> > Fixes: ce8962455e90 ("ARM: 6214/2: driver for the character LCD found in ARM refdesigns")
> > Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> 
> Can't test it right now but the hardware exists and is used on still
> deployed reference designs so:
> Acked-by: Linus Walleij <linusw@kernel.org>

Thanks, it doesn't apply to my tree.

Pengpeng Hou, if you want still this patch to go, rebase on top of auxdisplay
for-next branch and resend with Linus tag included (and comment added that
it was not tested on real HW).

-- 
With Best Regards,
Andy Shevchenko


