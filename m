Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094617;
	b=dBaDIHY/XcKt2iDH/ifUcU6hkqJ1/VGNPR1vWEvGqJvZEA1zMbgx3abCAO8BUHvb21yv
	 1ru2ntWKvIXUiqUGJFotIdHdHzEaqH+oD5gQXuxVAIehFkk9p0okjXARqD+Ctd86CxV4m
	 k56ps90ZqWrEDv/5eVdccGJNaN1ZpFs33wqSzIOMOiTrU4xf8+RDc49fmafX1RAed5uWq
	 uksO0decS3aDrIlI86UpmQ754yZbdISyu/+7fOZ44ugIRQDb25wzL+CU0MQFmVFHul1Y7
	 acgWWK17fkAV6pRGbYqKx5H6qV/ocszP4AmGJKt0nZMqWtYptQFvl+VV2bB9GrFa+9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094617;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 CC:In-Reply-To:References:Date:Message-ID:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=am+ESirbqrhyM4ZQr6Yr0p0scjMOKsYoKYrn82jv+H4=;
	b=FSQJQrx0dk3bdlx525//g5cf0wNV9vT2l33TQWXYPsJZmxzq1dp6nD8M1Cf3rxZEdiv/
	 etS/GlQw/khGJVvJ3wYsgHeJ4wfLRU1ACPSOOJ4ihVIFkTASh0oTZ9cbAJcw2+3rIdt7b
	 2tISio4pCXXhZYp1zamtF90QmVmnBRiHtl/Bpj3eHs8aRXKHhSVH3B9lXCMKrZn3oc1Rr
	 +QBBQSPP5u4ggOIlQhic62vxUMoB5Q1568m6EMAU496tYT7eKz6zZzEourcWTd75/vjwa
	 Q04iqO99ZFoXjEd6DiqWDkDBIem173rOHwjVqU5Xw8/BSiLCPjHc3WASKY1iejxSbKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=APAFZTKY;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED5E606A31A;
	Tue,  1 Dec 2026 03:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=APAFZTKY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796094616; x=1827630616;
  h=mime-version:content-transfer-encoding:subject:from:to:
   cc:in-reply-to:references:date:message-id;
  bh=am+ESirbqrhyM4ZQr6Yr0p0scjMOKsYoKYrn82jv+H4=;
  b=APAFZTKYzKIUIIM+uDfRgG5K0qahxNyPwu+oymFYOO5vR0cezCdyzHTy
   yEyb5dxds5mRcLG2bLTOn4LmEbbNjbvjRI1duPaHVk4TdKWCiBDkag1/+
   jMb0RgqawDPpgAsjf9wSO8dxsK7Q3aYDZIVsboHHRr5cmlVZOHvvQU0js
   4RsQKteuWEmgMmMKDX9ExfQJirrbelt1YIxllKW32ttX1xPTrRdg93f/+
   uQRCvO7N6ftjKguAQoODS4/gAGGwcM1bRL+H0p9vfdJgYxCLgsQGjCANk
   mWDCtd9iGxenIGypW1KHksdYifbUl9ncnthS4YR650UhSugsDmdVZlgt8
   w==;
X-CSE-ConnectionGUID: j/euFXJKSBCbvOM3/mkr3g==
X-CSE-MsgGUID: Mfo/6HfnRJujzVYj3yisGQ==
X-IronPort-AV: E=Sophos;i="6.27,244,1787011200"; 
   d="scan'208";a="35513349"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:10:13 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:7381]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.9.125:2525] with esmtp (Farcaster)
 id 7ef974fb-8b4b-4a17-9a4b-479cf88ecac3; Tue, 1 Dec 2026 03:10:13 +0000 (UTC)
X-Farcaster-Flow-ID: 7ef974fb-8b4b-4a17-9a4b-479cf88ecac3
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 1 Dec 2026 03:10:12 +0000
Received: from dev-dsk-akiyano-1c-2138b29d.eu-west-1.amazon.com (172.19.83.6)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 1 Dec 2026 03:10:11 +0000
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
Subject: Re: [PATCH net] net: ena: reset the device before freeing admin
 queues on restore error
From: Arthur Kiyanovski <akiyano@amazon.com>
To: Yuho Choi <oss.patchbox@gmail.com>
CC: Arthur Kiyanovski <akiyano@amazon.com>, David Arinzon
	<darinzon@amazon.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
In-Reply-To: <20261130000647.1158646-2-oss.patchbox@gmail.com>
References: <20261130000647.1158646-2-oss.patchbox@gmail.com>
Date: Tue, 1 Dec 2026 03:10:02 +0000
Message-ID: <179609460219.1957.7691184763154055143.b4-review@b4>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Mon, 30 Nov 2026 00:06:33 +0000, Yuho Choi <oss.patchbox@gmail.com> wrote:
> The ena_restore_device() error path frees the admin queues before it
> resets the device, so the device can still write AENQ events, such as
> the keep-alive, into freed memory. Reset the device first, as
> ena_destroy_device() does.
> 
> Fixes: d7703ddbd7c9 ("net: ena: fix rare bug when failed restart/resume is followed by driver removal")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Thanks for the fix.

The issues raised by the Sashiko review are pre-existing and outside the 
scope of this change, so there is no need to respin for them.
Should be addressed separately.

Reviewed-by: Arthur Kiyanovski <akiyano@amazon.com>

-- 
Arthur Kiyanovski <akiyano@amazon.com>
