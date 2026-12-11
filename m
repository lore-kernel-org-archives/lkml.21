Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013994;
	b=RlaFK5e2Ip7Dg7slqqVUrWtNTkYR015s4upPjd9cmjDR9jIHTRL0sAM6f12pupqsTUXg
	 JWU/+UvgV0DLTn6cmqi4jgxi5BdaTw2W8nNZhhbywSwceGUIr8+K6ixcF6p6BZDX6Kxe0
	 EcsuPsm/8qMoHQKeFjEGJdDNRL101v/iORdz9tWooWD5Nj1mZIhzya2MrF/9+i16X+Ppz
	 h/9M27wQcIMtcwlAy9SR4gkFfWaaMI2vQlMvrsrZq2zSquZOrNhPeCnTwe0WI5AZ9lIOw
	 QxBZmWewLNQen70zc4MalAfKwLJN8CvI9gB+b07F5oRz2itdPypuFv/caXlABVDScCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013994;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=P/2oWfjm+Lj7Yr967yIkIIVtTwhIdorkA80DIytz81s=;
	b=crEkmVIQTf17bpjSExATqGk5a5kkvSdj6Xyku9NdN5lynu5Ob42SWwEYQIj4av+h9FHi
	 9yOebAlIMqEBLcBoWG32I1PEdO6MEhZsWAQINPGWIkPQ8KyHw+zTMzBL77tcmhuqU5/Yy
	 06Ss8u8mgF7K9szexLCJw0+RxkESV9p+oNkC93ioD/v15LBmIjb9p3JFoE9XBgOakexdF
	 KxxvjOVr/+ke8PTAckBn479Vc4ueuurJfNpI7yRNeDvE1e0q3RsgpXN4e5u9K43ucoLAb
	 +s8WIkL90yTWu6PFIOlZ1cYhOfFVGoTZZnMAzJ55BQyQqehZNcW947xTZ2B1g/F8leA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=PSWP0q9R;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682B6606A31D;
	Fri, 11 Dec 2026 18:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 682B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=PSWP0q9R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797013994; x=1828549994;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=P/2oWfjm+Lj7Yr967yIkIIVtTwhIdorkA80DIytz81s=;
  b=PSWP0q9Re30h7nQuk5wSfVSfR8ANxGByh8J7O41SE9+4PGO1xqmJr3h+
   y5LL1yJdVVI5ZVtamQ1UCUq3jhAUcoxfnEpiaUbPdfMZJdmmPgQSpgtvb
   nYR4QhsYAmRT21nHqIPoDS2iRPe1dPZ+Dnb+QeoEPHYWWsPswgcg2yoar
   DjERzZkGOhxTHtS7Wqzxh4byylyx4Laz+HOa/F4NH6qqvBSHWaioI7pfh
   gNfUCyoPizErgQvii5pGpvKLqImGKmANRo80V1XhZ6neHH3+4uveEb4Py
   RH0t1tXPoSmHRoWAByD2Xrv7KmdYDZEbNttNCrvge1FfNlk6xJRi7qn8W
   w==;
X-CSE-ConnectionGUID: KblEFCeYTF68hdnPTVFF1Q==
X-CSE-MsgGUID: ZwX1Q8h+TCCUbwMsuVhviw==
X-IronPort-AV: E=Sophos;i="6.29,94,1794873600"; 
   d="scan'208";a="36526279"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 18:33:14 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:6795]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.41.20:2525] with esmtp (Farcaster)
 id a3d88712-4e72-4b1a-a2c6-9246ff97b97e; Fri, 11 Dec 2026 18:33:13 +0000 (UTC)
X-Farcaster-Flow-ID: a3d88712-4e72-4b1a-a2c6-9246ff97b97e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 18:33:13 +0000
Received: from dev-dsk-hagan-1f-c6b5e25f.us-east-1.amazon.com (172.19.159.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 18:33:10 +0000
From: "Craig I. Hagan" <hagan@amazon.com>
To: <dima.ruinskiy@intel.com>
CC: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
	<intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <andrew+netdev@lunn.ch>, <linux-kernel@vger.kernel.org>,
	<tactii@gmail.com>, <aleksandr.loktionov@intel.com>,
	<moriyax.kadosh@intel.com>, <vitaly.lifshits@intel.com>, <hagan@amazon.com>
Subject: Re: [PATCH iwl-net] e1000e: fix link stuck at 10 Mb/s after DMoff exit
Date: Fri, 11 Dec 2026 18:33:02 +0000
Message-ID: <20261211183302.25054-1-hagan@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <1d570574-0cb6-4812-b6d4-aaafec489ad3@intel.com>
References: <20261119221548.10466-1-hagan@amazon.com> <1d570574-0cb6-4812-b6d4-aaafec489ad3@intel.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Thu, 10 Dec 2026 10:29:13 +0200, Ruinskiy, Dima wrote:
> One thought - if dmoff_at_lsc was set, the watchdog acts on it, but does
> not clear it. It relies on it being rechecked at the next LSC. This is
> OK, as long as that part of the watchdog can be reached only after LSC.
>
> Currently, this looks to be the case, but would it be more prudent to
> clear dmoff_at_lsc inside the watchdog after acting on it? Or is there
> some corner case I am missing here?

Hi Dima,

Thanks for the review. You are right that nothing explicitly clears
dmoff_at_lsc. I believe the resets implicitly clear it, but to be safe,
I am going to post an update to explicitly do this.

	if (mac->dmoff_at_lsc) {
		mac->dmoff_at_lsc = false;
		pcim_state |= E1000_STATUS_PCIM_STATE;
	}

I reran the 7.4.0-rc2 HZ=250 tests with this change behind a Cisco
C9200: 8 switch power cycles and 26 port-shut trials. All ended at
1000 Mb/s Full with jumbo pings passing, and the new path was taken 4
times. I will post v2 as a new thread.

Craig
