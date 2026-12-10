Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905388;
	b=vGklEBXtDX1mNAy9ZJ5EijhJe6yZldxOJQhEnjz2iTUuDX/DxINBOyO2YQyXrcEHzxCg
	 3rGcQLR6ejLtfX7hG3TH8SB/Thr3vgO+xTzUxnaCFlW2JedY5fJQSE28bbv3Ov3nDQQgS
	 HdMn+bLNPLfATFzED2A1dfvK2RIH4C5VG8ViVN6LpnDYsP8gmBqrj86SG4+fnjIJv5jfu
	 MCcY4pX3HPOSX0OkAmwDzKgN6pXmf2GEvKiZkwdPy0s3TzjczLzoJ29nEk2tG1Wl9GU64
	 aJbQ76QmRSa6KwKR6SV70yESt/cFUo82/r0a/bq9Ib+3m4dh4R7q+xVAebkNb9/RpXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905388;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pk+3V76atUleYL4PvFG1xGa8X28mRJ+QBboAKvz8/hw=;
	b=n3ozMMDf4sfkPYvrmwEZRyTfpkbU/UfuDRRr+hB/ZOVIwDdFf0kuBPNpLjEs9VzCwayU
	 nPZGb51pwR30MJRN2ak0u+6P/+9sz3MURCXpHOOJ5TcsQCgiY2S0vvCTm+ka3lFq+b6WC
	 4CPdHuEcXkBq6apLIH7cpbmWpzqTwT3i9R6g1R4XusLg+YWI0ratVdPwB+MqFzBP4dou3
	 37YuARzwlQEvEgQ5EJOFB9b0A6BpEnhoATOnXzAvzRnPGhpf5p9vf+btud78nB8CZUi7n
	 G1cfiKgy+mZBodULxMDC45GpRLc+Vo+jqYFVSV4qyos/TiRPQiLTXK07XUJeLwGcFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=EY9+Ev6T;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11984606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11984606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=EY9+Ev6T
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id F2537240107
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:23:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796905384;
	bh=pk+3V76atUleYL4PvFG1xGa8X28mRJ+QBboAKvz8/hw=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=EY9+Ev6TT2h5fwcr63RsCqO2QQGczH4kfFHFnP2EDWRZMOT2laxej1J/K5QmmIdkQ
	 ChGZzfMfsAii3sHjk52/z7LpYZ/+AsN25aXfDSoateZSI8/yf7Pmq4IYKOH3FpPYPL
	 NSk9p9XD9e/Au26PjP7E6tl6KmOLueN+KJjhAzwtDy+E7INt34uCiG5xuo0XXbGvPw
	 OV3WK1MD7udYR74cIWuj3E6HMHdYa1kvQT5BhG/t1L91JBQw+FR70bk47ooWP2bHyK
	 ccQWj/f6Go5OeE8vetI5uwfdUGhISbIryVg5jP1JhzEccMlPDPD3ylUjGbNmh7COnS
	 sB4VhmVgT+jhQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jlX0j5Zrfz9rxS;
	Thu, 10 Dec 2026 13:23:01 +0100 (CET)
Date: Thu, 10 Dec 2026 12:23:04 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Laurence Oberman <loberman@redhat.com>
CC: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, Aigeus <info@aigeus.net>,
 regressions@lists.linux.dev
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_iommu/vt-d=3A_Disable_superpages_?=
 =?US-ASCII?Q?on_Haswell_when_integrated_graphics_is_enabled?=
In-Reply-To: <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de> <sashiko-outbox-256317@kernel.org> <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de> <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
Message-ID: <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Am 09=2E12=2E2026 18:25 schrieb Laurence Oberman:
> Hi Tobias,
>=20
> Reviewed-by: Laurence Oberman <loberman@redhat=2Ecom>
>=20
> Nice simplification using INTEL_HSW_IDS=2E
Dear Laurence, dear all,

thanks=2E The Sashiko AI review is really cool=2E It suggested me to doubl=
e check whether this many PCI fixups were needed, because they were expensi=
ve=2E Knowing this simplification, I can see how some of the other quirks c=
ould have been implemented differently, although they may have been in plac=
e for a long time=2E

In any case V4 has passed the Sahiko AI review=2E Do we still need someone=
 else to test the patch and add their Tested-by tag?

Best regards,=20
Tobias Laas
> Regards,
> Laurence
