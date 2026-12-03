Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326091;
	b=mx9KMmAykgaFq7OANvA32+Cc3ju6xhjUmjsk0lGwLOZ1/V0EgwkQkdVZeaBe8bf56+lX
	 m07f/WHV8eEWKwCO4CIqNJGREQeMoSjH1VmnoO4Twvo2ZGse3uhM0YpHdB856W/qhKNNV
	 GlRkWADuMWeqs91RofejhwpZnnn1ZHgviI3WY9SVM8vM+5XWQVAQBDQArLH2oSxJA3jdJ
	 haKGfYUR4He0uMd+cq2Wr7475XKLTN/RohcZI0TK8MfrOWljpUGndAiT5+9uus7r1yVhp
	 qzg2HLFM7fjhQVTZri/W5fCMyPPtCGfe2ufL76OWL1bXE14uE6AFet7ABVWG54vkTNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326091;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Type:MIME-Version:Content-Transfer-Encoding:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=3xJmxqeMVAWlNr8CSGgmkEQye7KIO0TEh/SRY+t/4Ag=;
	b=b1X+eZj9Bm8koHDOEonQKc4VXy6CtjoziZVTej5fF+I/sniuRejd3wrZDu64BgE4fLxB
	 2kWh4aQZuFX6sW0nmLR1maEtLrixPFN4X+Sd8YjoAGvNdT0TFTxxfcGYn0mv5dHuSeAf7
	 sjjVkux2rdlGU5IkjR3h5gDNqCkVXQu6WkY8RQSj6IGd2O99OrfQhifvhd2vECva9V0i1
	 3fzfoXGhC0vOiUU09XsUc3RwMJx6CbGXhNEWqT1rrGAJ1iXL/KYsqnl29voG/PGJWAynx
	 Lf89yL3XbNBkeXtdS127ub+/s665Hr7U+WJbDjpDymqJYn5dIoRMFrecjLWA06JWLOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=XRbEleKF;
	arc=none smtp.remote-ip=173.37.86.74
Received: from rcdn-iport-3.cisco.com (rcdn-iport-3.cisco.com [173.37.86.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3116606A683;
	Thu,  3 Dec 2026 19:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3116606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=XRbEleKF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=187; q=dns/txt;
  s=iport01; t=1796326091; x=1797535691;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3xJmxqeMVAWlNr8CSGgmkEQye7KIO0TEh/SRY+t/4Ag=;
  b=XRbEleKFLmz0GVDkrDGMLP2/Bi9hJ9rfRDTxed/u/vTl/QKOSaI4e6TL
   2NYgrl3X/+7VnyzSGX/uDkjqYaFk1LRxKLd8f9tvPqaDBs77nNnsBRosu
   FH6oRo4Fn9QM35A+UShiANJ4CJQDSBhE9gDiT3OIsOYZLMWDyBDJqjJgM
   9MA0nrrd9Y0PSgbcAmQ4UwMJzWyR1Ewm5m6wbUHvhzpbny4+9UJnOwqxD
   i8194e4RFgfxjfyYo6byTKpJxZZL5FI21Hj9r6RgF6vd0ZvshuYKwLG+G
   nF/3oU5gDLWmcteIAbinyeQgZpOcjB3p6SbNpMnyhFxG2ogz+QeKAbfeV
   g==;
X-CSE-ConnectionGUID: 092KfBRwTDO3K/nTANVIIw==
X-CSE-MsgGUID: kVPeURPHStO9xsr/M3M5VA==
X-IPAS-Result: =?us-ascii?q?A0BsBAAYwhFr/47/Ja1aglmELEOFIrAhgX4PAQEBD1EEA?=
 =?us-ascii?q?QGFBQKOJAImNgcOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBBwWBDhOGX?=
 =?us-ascii?q?JATAgEDIw8BRhALGgImAgJGEAYBgxSCdQO4VnqBMoEB3kmBdBWBCi6FdIJuA?=
 =?us-ascii?q?YFygxR2G4RjJxuBSUSBFYJ7MT6IH4JqBIIigQyZdQk/CngcA1ksAVUTDQoLB?=
 =?us-ascii?q?wVjQhAzAyAKCxISGBUCFA0QEg8EFgUtHXAMJxIpFxEeWBsGBRIgKkBDMBQEE?=
 =?us-ascii?q?4ESgQNbgSsmXQECH0QtFU6BKAIGgkuBI10CAUZBDgdFUwklQxJHJCIIEgkBE?=
 =?us-ascii?q?xosCoEaNTwJJj8VDFsMCAMaBRomAh8IAgsCDHIoERATHRwkLwUXJjwbB4EMJ?=
 =?us-ascii?q?x0bFw4CKAYVIQuBCxoFBygYDUgRLDcGDxkEPQFuB5cdg2A0KwOXQ45IoRGEL?=
 =?us-ascii?q?IFpn3caM4NxAacBmQgjpDyEa4FvBy6BWTMaCBsVgyNSGQ+hYQG/CidvAQEHA?=
 =?us-ascii?q?gcOAwuBaJIAAQE?=
IronPort-Data: A9a23:b3eM06CSUZ25uxVW/8fiw5YqxClBgxIJ4kV8jS/XYbTApGkl1TUFz
 zcbWT+AOayIZWWjKdwlO4i38RwFv5XUnddmOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX9gGYuWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TEm6Q0L08cB5Ik1sEsIiZIy
 dU+FhEscUXW7w626OrTpuhEnM8vKozveYgYoHwllWyfBvc9SpeFSKLPjTNa9G5v3YYVQrCEO
 pdfMGY1BPjDS0Un1lM/E5sinfyohXnXeDxDo1XTrq0yi4TW5FEsi+C3a4SMIrRmQ+1WoH6Vm
 1j+31/lJUAKL8bY7GGgr0yF07qncSTTHdh6+KeD3vJjnlCW7mAaFhATUVy1vb+/h1LWc81eL
 0gZ/yAGoq81+0imCNL6WnWQrXKZuxcOVsZ4EOAg7gyJjK3O7G6xBm8eSyVpa9E8ssIyAzsw2
 TehnM7jDBRsvaeTRHbb8a2bxRu7PyQPIHBBYyIYQQYby93+pod1hRKnZs5qGqOzj/XvFD3wy
 izMpy87750XjMgWx+C48ErBjjaEuJfEVEg26x/RU2bj6Rl2DKajapCk5Ebz8/lNNsCaQ0OHs
 XxCnNKRhN3iFrmXnyCLBeFIF7az6rPdbXvXgEVkGN8q8DHFF2OfQL28KQpWfC9BWvvosxewC
 KMPkWu9PKNuAUY=
IronPort-HdrOrdr: A9a23:vrbsx6MH9862R8BcTuejsMiBIKoaSvp037Dk7SxMoHtuA6ulfq
 GV7ZEmPHDP5gr5NEtLpTnEAtjifZq+z+8Q3WByB9aftWDd0QPCEGgh1/qB/9SKIULDH4BmuJ
 uIC5IfNPTASX5nkM39/A60V/wkwNWB7eSUoN229QYKcemvAJsQlzuQzW2gYzRLeDU=
X-Talos-CUID: =?us-ascii?q?9a23=3AQOLkXGkdJohP4gItajVojsNqNAXXOSWMllTeCXW?=
 =?us-ascii?q?nNUpOE57ST2O53p1FstU7zg=3D=3D?=
X-Talos-MUID: 9a23:nMGA3wb3JeTD+OBTtAHUiQxYDOdT/4P/GFsX1rBdnpS6HHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,77,1794873600"; 
   d="scan'208";a="553023610"
Received: from rcdn-l-core-05.cisco.com ([173.37.255.142])
  by rcdn-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 03 Dec 2026 19:27:47 +0000
Received: from satishkh-l-mj0bbv6x.cisco.com (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-05.cisco.com (Postfix) with ESMTPS id 145FC18000341;
	Thu,  3 Dec 2026 19:27:46 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Aravind Dhanasekaran <aradhana@cisco.com>,
	Reese Faucette <rfaucett@cisco.com>
Subject: Re: [PATCH net-next v4 0/6] enic: add V2 VF receive control over MBOX
Date: Thu,  3 Dec 2026 11:25:00 -0800
Message-ID: <20261203192736.2895696-1-satishkh@cisco.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com>
References: <20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com>
Content-Type: text/plain; charset="utf-8"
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
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-05.cisco.com

Hi all,

Thanks for reviewing v4. I'm preparing v6 with changes that address several findings from the Sashiko review. I'll post the revised series in a new thread.

Thanks,
Satish
