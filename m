Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240584;
	b=qlKmh4O4VxzPIhq48kqFRiJ6eCW3o1d9YXhcVr2l3ujZnF4HUOZtC87S7imQ34mWXfTy
	 s6m7VenIWbChJ2Vvg7ebRQv8n0TUjZs88/z41lQGOK4fnXvOtVZORIwri0HrFNRCvrG+O
	 a4bqL+OZaTEgzTp5fytQF/zJ0qw9zi2zY9TXuHUo6xWN2H7GbZ6dFG5/rAbtW9VD15lHu
	 oeUHKIHhl09KNh4EGflO14wF2KKtEU4VjxVX6WYgOptkFSOU1yzMiF7Jg6/CzFv7etCdc
	 Kv5seI5FiQ9ZRN2I1C/RJBBih5Lbgbj8Vek5fkWBx1ptmBuqROC/0f4Qq7wN3zDCd/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240584;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=Rvay0RXzLwsvEHRXN+TH3pKxPMyoMvXQd0qRqYX9C0Q=;
	b=Qi0aeOA8MwvcaRmPR3QKuZ2RcePpUm5Csg1h478ECCr/5ik+tI5Yf/XpsImcUGu/rw+R
	 oBWALeR4gX57YVqTqDavJe03kYz7u3lFSLIHPtN/bWcBmEhFAFK+GJsniw7vMAC9Wm2J9
	 BC1OAZ5tvL5s5stQv7QXlC/EvpPKplBejib6Sbo4s66YAsE5dr1B3TcKXAaYj48uh2v+E
	 VHcvJ3WB+dijzuytlE5nFVynTgta+F6VXELJzvjMtoTXQZJneQ9hARpMBP7AZraKNxo9w
	 wtbM4o8PrdGN+uxmjaYcyEfwyKbZYhJtk84SeItfASntHUa4u4A8e5dT+YrejPYGEag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=AQqoKXzG;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC3A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=AQqoKXzG
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261214092941euoutp01845d621e011bc1384079fcb60724f25a~xFMlcLfA-0303003030euoutp01h
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:29:41 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261214092941euoutp01845d621e011bc1384079fcb60724f25a~xFMlcLfA-0303003030euoutp01h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797240581;
	bh=Rvay0RXzLwsvEHRXN+TH3pKxPMyoMvXQd0qRqYX9C0Q=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=AQqoKXzGHgQRWQXCCCLc4kodEWoBavZr3ggELEQcLvFKs7tBn/5eyOCsd9QWVj4Wd
	 axju6IK4h03mAzreqm2UPy0m0qNJY2lu4jr9OdjGNngaDE1IWMfkhjELQAPOm0uB+7
	 L3gr4cZyCrt64toVg0NJHG+NT7Ui55VGubsmDbq4=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261214092940eucas1p193fed3affdbd9280c6a5186705f6a90e~xFMlE9KDI0059200592eucas1p1r;
	Mon, 14 Dec 2026 09:29:40 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261214092939eusmtip2a0379b6777fe2fdee5a4278f1bb5bd9d~xFMju_l3I2463724637eusmtip2c;
	Mon, 14 Dec 2026 09:29:39 +0000 (GMT)
Message-ID: <07387397-ed88-42b5-bcbb-51d763a4839a@samsung.com>
Date: Mon, 14 Dec 2026 10:29:39 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 0/7] media: s5p-mfc: fix seeking and some
 v4l2-compliance failures
To: Hans Verkuil <hverkuil+cisco@kernel.org>, y-asai.0816@docomonet.jp,
	Andrzej Hajda <andrzej.hajda@intel.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Kyngmin Park <kyungmin.park@samsung.com>, Kamil Debski
	<k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <81343316-a3d5-4210-838b-ea524f666c38@kernel.org>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261214092940eucas1p193fed3affdbd9280c6a5186705f6a90e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261201125352eucas1p2c232fd9a19b87f6919f9a5f1bf060b04
X-EPHeader: CA
X-CMS-RootMailID: 20261201125352eucas1p2c232fd9a19b87f6919f9a5f1bf060b04
References: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
	<CGME20261201125352eucas1p2c232fd9a19b87f6919f9a5f1bf060b04@eucas1p2.samsung.com>
	<81343316-a3d5-4210-838b-ea524f666c38@kernel.org>

On 01.12.2026 13:53, Hans Verkuil wrote:
> On 30/11/2026 14:02, Shigeaki Asai via B4 Relay wrote:
>> On the ODROID-XU4 (Exynos5422), MFC decoding stops after a seek in
>> Kodi on LibreELEC, which uses the FFmpeg v4l2m2m decoder.
>>
>> Patches 1, 2 and 4 fix seeking. FFmpeg drains the decoder with
>> V4L2_DEC_CMD_STOP before a seek and resumes it with V4L2_DEC_CMD_START,
>> but the driver did not handle this sequence correctly.
>> (FFmpeg also needs a fix to queue the empty capture buffer again after
>> a drain. I will send it to FFmpeg separately.)
>>
>> Patch 3 reports the supported H.264 profiles, so that applications can
>> use another decoder for profiles that the MFC cannot decode (e.g. High
>> 10).
>> (FFmpeg does not check this control yet. I will send a patch for it to
>> FFmpeg separately.)
>>
>> Patches 5, 6 and 7 fix failures found by v4l2-compliance.
>>
>> Tested on the ODROID-XU4 (Exynos5422, MFC v8) with a 7.3.4 kernel
>> (LibreELEC):
>>
>> - Kodi plays and seeks H.264 and MPEG-2 videos, with no errors or
>>   warnings in dmesg.
>> - fluster, JVT-AVC_V1 with FFmpeg-H.264-v4l2m2m: 122/135 passed. The
>>   other 13 use features that the MFC does not support (Extended
>>   profile, FMO), are decoded wrongly by the MFC itself, or hit a crop
>>   offset issue in FFmpeg.
>> - v4l2-compliance 1.32.0: 42/49 passed without this series, 44/49 with
>>   it. The remaining 5 failures come from reading controls and formats
>>   before the stream header is parsed, and from the limit on the number
>>   of instances.
>>
>> The analysis, the code and the changelogs were prepared with the help
>> of Claude (Anthropic), an AI assistant. I wrote this cover letter
>> myself, and Claude checked my English. I reviewed the code and tested
>> it on the hardware myself.
> Nice series! Thank you for working on this, I'll merge it.

Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

