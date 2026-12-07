Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.62.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626232;
	b=bmmt+VgYS55Xa/v3vmR9fhE65jF9SYPTK62KmzFe/SErwo1mc/6sfbd1q1xujGNAX0v/
	 K6B3eWyf5sPfrQhxjmNtKc1bvbTOkOuQNt5PKcg5AeJqG+ad4hGJ6fCJJra/4FvIKxIet
	 DwhkKcGoXxRhBlmo7g0pksO+avgYC/o1nHduHOMIpkCBD/9rdWRgwMA/6lv/rerY3HRmS
	 xA18BNO0o4gqV5azH7oOW7gTHlKgu9mxNy66WFi7w+Dr/S14gETxTxgir6sHeCsOJZEEE
	 oNdu+80erTxzCDinmyZj/cRk99T1mmb+Apdsy7a0Lq9Ve2KYhR83Sdb0ADMTlL4I8Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626232;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=/wKmsg/nEJZPdypSml8HlAMDHYG2kKLM2nr8iqhWcjY=;
	b=qbSmULempV9eioXezqS01IXseOPMX7GMj6OisiSljMcpDZ64nOfRjjqDQIVDXiPNkNps
	 PXZiTvArIVb/soJ66Xbc+RkJEyeNutxogEcvFzoDiX7WRWyw2Uvj7SvYjeYvnZc95K3HX
	 74LMWpr+TOAscokyXhWLj8rsDwYII3xpE36yArAzPg0ArVfnzIL7DEw28WeslTOZqJp2W
	 EH6TUtN9TbY6aQR+TfOmtn5d31zEQv7y40Bgl7CQbBc6pRjq7O4A233E6ZDhMAVunCare
	 /Zf0x1xCb9MVcsBIpxwhLC1LPk+bAery+J/Do6yKgOkWojcNccQoapYKEASuJH6f2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=CZkurOyf;
	arc=none smtp.remote-ip=46.105.62.179
Received: from 5.mo575.mail-out.ovh.net (5.mo575.mail-out.ovh.net [46.105.62.179])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C48606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=CZkurOyf
Received: from director6.ghost.mail-out.ovh.net (unknown [10.110.0.134])
	by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4jjXmH59kLz5xrJ
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:50:23 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-vqkwn (unknown [10.109.231.97])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 3EAB38016B;
	Mon,  7 Dec 2026 06:50:23 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-vqkwn with ESMTPSA
	id iRpFBy9XFmsdnycAumq0tw
	(envelope-from <filip.golas@3mdeb.com>); Mon, 07 Dec 2026 06:50:23 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S008461fc6a7-9a93-4257-898b-52627417aac0,
                    36C03C0CAD89D9D46E7068658BDE17DFAC728EAD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: ilpo.jarvinen@linux.intel.com
Cc: filip.golas@3mdeb.com,
	hansg@kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	michal.kopec@3mdeb.com,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v4 3/3] platform/x86: dasharo-acpi: Add EC fan curve support
Date: Mon,  7 Dec 2026 07:50:22 +0100
Message-ID: <20261207065022.1981964-1-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e3261eef-08d7-c3aa-601e-647decbfcf08@linux.intel.com>
References: <e3261eef-08d7-c3aa-601e-647decbfcf08@linux.intel.com>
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
x-ovh-tracer-id: 6282240008986226438
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTFjyAA332Wa1KOEa0iEiascktEtZflMvFuJ9YsvQJy3Nc1mXpOued+eQJ0v4gLFkLWnU6siBxuBLRFGlXze44otHArxAaLb8+exDzdyxlvH/ZEeIEp94U933KMoYLWmOWWa8Drfgt368jtDxmLRgJjfDBId+6of+p6gxh192CF4Ob6ctHcAy9QTQncG3XE7bm6+kKApidxUpH9XgGfKrokmw/F4MSyjQisqLBhDJ4CB8Ih9Zmuj7GiZ0Cxe9v9VikM72sL0TR5RSpAss9bexGKMqBZrB8+JZyjB2vRerhhUgs/EN8LqBC2lkCbywFhK8gXP9ZLhMynijyc2C2X2GGCGSi7JNJvGgR1mBB90NG5wrKF2dZCz2xnuACIIPV8H/anPC1Eq20V9G5ddk7txAN6fbFA0DalO1+g1vZPfjA5eA4lQ6WcSTC3qOD4kLxvRPOv3Snfx5TLMRvnWV8bdGDFdeW6piUt4a6lyeL5VVOyF7rYjcDp7PnvLJdZI8eZdjQSvRkX/+FbsV3l5mP0fyQbSkjIarrHu551c/JXGVATPrCdOlXZlXcXzxnO0XTrNk7/lBPGyZieKCvSSGhTN9jVqz+vIk+f7Si6Ex7ljRpMSu+SoXiBLdNYwMvbuzpUGfRcpUExp82+e7MpixC5njaqKXFt0GgOhqYeBL9xMPd0epg
DKIM-Signature: a=rsa-sha256; bh=/wKmsg/nEJZPdypSml8HlAMDHYG2kKLM2nr8iqhWcjY=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796626223; v=1;
 b=CZkurOyfR5uLBCwgPBODBShOKx8OT9cgkS4jopz2v22eXOXzFZScXmcqQG4eLzKWKMuZwTCx
 7I5/YwuO3FUng0vgetWio/g8AOQo86YSYTcf1ap11FXytj/eKVsS+lcTmpOGXYlMvsV/HvlbPPA
 0yPLnz1pMPPAck3bnI4grJKQFaWPcN0pmcIPibrMYPCoggRpV3uRdTho6EKCCVebwZg6m5tskHJ
 EllHRXNsaUOdKhcBHWCHIAW6u9n8jD0bp4B3sGfrAAV+XnaceNhMx9l6o7SEM+Jb15GTqimCpxq
 Ra1DvpUm52OeG3fMhMm5XbJcFaNIlFMUtocZ46Qq5A2TA==

Hello Ilpo,

Thank you for the review. I've addressed your comments to patches 2/3
and 3/3 in v5.

> Is it legal to have a non-monotonous curve? Should driver ensure it?

The firmware rejects non-monotonic curves on commit (CFCV),
and dasharo_curve_point_store() returns -EINVAL in such case.
I believe a driver-side check would be redundant. I'd be happy to add it
if you prefer so.

Link to v5: https://lore.kernel.org/platform-driver-x86/20261207064819.1981211-1-filip.golas@3mdeb.com/

Thanks,
Filip
