Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866075;
	b=1OcStAbGKUxiv3b99tVRJZxD65yB/uFgtSTYp8XgiwhLCooPvhPMeFo8MWGdDIb+jAzg
	 aXH10kdaHgV6TR6sn8g+/S8cgkbBFesGhMxli0hO5v6gws/+55Zfnzjv+Syc6Fa9IbBHL
	 4082RoCzwUq21/twI8DAlAcLZF0HhtpwCvUzKHrqIerQS7DWkQHhJbVrFNkBCAgCTTMpB
	 ypUbPsI7N9PcQeM/Eu+xcT9QtY1px3b7yK5gNe3qAj/ARANe0gnGrulkxLsP9hbdM/E8z
	 AoJQSNZ04ADEpNwCzu59vqCziWgFXnbfNN0QxqfiLs5UkBF1K6GzLbuO35gv9F0qKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866075;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=muotLtkfZwQ4QbYe4ha3h3ECq5YO5YXKoswT2fE5W0k=;
	b=OSrI8+Aj6EAt+J8mo9/t9UfmcWXrv10PzauwWVzmAFsBbyCiyKhAw476iRhf0IRLVqGE
	 Q/k7q9CwXUB5G6TivO23X/9IbIYIBUU6/pMyKJklepUbrLxdfMd1oos6wknk+vr9Fz5qA
	 4D1bMtGfFM4+9iIUZ7zjVXlaflVkcKibAzxFn8YTqpvqdtQjuVZ49vSY5pGUKnScrXbKE
	 XPTobsiv0I4HxGO+CfoqxAtB2QYD3TVyKOpZUCplqjh18B6hX/Ei/CEb2kAjMAhhkjzkM
	 xsxDxknpm1a5k7yaDxrOKgh7D9r9HKMmymhmLWBB035RaRPEzJXDQdmHjLoaAS9fU6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=FdxdcYIW;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F44B606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F44B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=FdxdcYIW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797866075; x=1829402075;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=muotLtkfZwQ4QbYe4ha3h3ECq5YO5YXKoswT2fE5W0k=;
  b=FdxdcYIWCURcB4uqiLw4RKWh0O0c20Ku4vbza/R/DdPQKUI6vTEqs+vP
   OS6rc9z+8XGV/PYTd8NfMgVXlfHVrezazUbdMBDTO9XZtbgXqI71868+k
   Bky3v91e1LKB9zWRI0yegYXCQ7R5qhu0ATVmovPpv7vLCC5UWuIBe7ba/
   /MrOuYc4pMbMptNOnxO2zJqDmmXBJdu2E4aRNRx9QoXWoNzguOYyZ4OPb
   A2ykklUUkznALU0iWy4YGjXDgmws82/QIzXf9WD5nr9y8bslbPBpGIyZA
   zsweNzG+goxmt+04jBBzuQ5B4HE9S0niQZ0eyWl0YKqj5pu9YVBQl39v6
   g==;
X-CSE-ConnectionGUID: pohHTA1AQMaoi5Iq14b5cw==
X-CSE-MsgGUID: orDPMOtkRF+0lsyER2dldw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37561703"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:14:32 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:9029]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 1251cdfb-ab90-425c-92a1-19b55076c8af; Mon, 21 Dec 2026 15:14:32 +0000 (UTC)
X-Farcaster-Flow-ID: 1251cdfb-ab90-425c-92a1-19b55076c8af
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:14:32 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 15:14:30 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Tejun Heo <tj@kernel.org>
CC: Evangelos Petrongonas <epetron@amazon.de>, Saurabh Sengar
	<ssengar@linux.microsoft.com>, Breno Leitao <leitao@debian.org>,
	<nh-open-source@amazon.com>, Lai Jiangshan <jiangshanlai@gmail.com>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] workqueue: Skip repeated pwq updates within a pod on CPU hotplug
Date: Mon, 21 Dec 2026 15:13:47 +0000
Message-ID: <20261221151411.204747-1-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <4873003904bb67b94f3512f09c98e25f@kernel.org>
References: <20261210095755.18596-1-epetron@amazon.de>
 <4873003904bb67b94f3512f09c98e25f@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi Tejun,=0D
=0D
On Fri, Dec 18, 2026 at 10:15:07PM -1000, Tejun Heo wrote:=0D
> Does this make a practical difference? I can see that it's faster but the=
=0D
> difference doesn't seem that big. If it does, can you describe how and=0D
> why?=0D
=0D
My use case is live update (LUO): the host kexecs into a new kernel=0D
and has to online its CPUs again while the guests are stopped. With=0D
the Caretaker approach [1] the goal is a blackout of under 50 ms, and=0D
that figure is our north star.=0D
=0D
On a 193-CPU arm64 host onlining 192 CPUs takes about 82 ms today [2],=0D
and every ONLINE callback runs 192 times in a row. By my estimate this=0D
patch takes 3 us per CPU off workqueue_online_cpu(), which is 0.6 ms=0D
per live update, about 1% of the 50 ms, but I understand if you think=0D
this is too hacky right now for the benefits. We could come back to=0D
it once LUO is more mature.=0D
=0D
> If it does, this feels too hacky to me. If the operating theory is that=0D
> the updates are per-pod, can the code structure follow that - ie. iterate=
=0D
> pods and go into a pod to update it only when necessary?=0D
=0D
Fair point, I will restructure it. For v2 I will give the pod its own=0D
update function, and the hotplug callbacks will call it only when the=0D
event changes the target of the pod. That is when the first CPU of the=0D
pod that the workqueue may use comes online, or the last one goes=0D
offline. Please let me know if you had something else in mind.=0D
=0D
Thank you for taking the time to look at this.=0D
=0D
Best regards,=0D
Evangelos=0D
=0D
[1] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.or=
g/=0D
[2] https://lore.kernel.org/all/20261210103526.27255-1-epetron@amazon.de/=0D
