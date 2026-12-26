Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310291;
	b=3sAUFmVqwIIs24v2ujx233Y/wVE3WbJ+yPIEDA44VqJr2ztLduNkMwgIeK0u8Bg2+Wiw
	 ZHnFN/HcxKG1BSKSQT5QPT7QuWjtRo3xUd3ijocQJnaj0H8GMEeeQ5fZ2RyXqGlR2L3aX
	 eYCEqcuaoeaI5rE3Ms9RDomQJ+bFvFbBpuevoMLnjClznEaa5DrIIs0lXOb8tPcNVVX6k
	 J7nbXDcyeS0v3neZ4tmE5bteuNHO99xpHUFkGvovGVcfZJ/2ZTS+J1usC/lSNB4a2zLWf
	 9r4nQ6H08zsmUSPvzPvl51lJaCUZOmafaBbRcycpkBqzVbBjofTID+SiP3QWe1eSFOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310291;
	h=DMARC-Filter:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:X-HE-Tag:
	 X-HE-Meta;
	bh=MbYfPg4UJ6Eq93sfN2apjxV7DKftZsvj/h6wkAIm4u8=;
	b=N5MTx2vCWarxGSXFLZ8VHGJfMxPgv68NEsS49YMpEbxeUH3Zx+UzdsYtBlQ3pderzkh5
	 5mfWYWYLJR4eBwTf4Js7tylwUgflV4XqKxuvwVzsyM7xbyyzB54qtwZITt/KetyWL9UTc
	 FWaC9KMuOj/1fubIzTNheKBPz5iDP/kagaZtX9azt62/DyHtR0Lf1rLXNRsA0sRiqEYFo
	 GiZexx3YvVH4kdgNG4+waXcCK4lQXL3IdE+1wGdz1l2Z3Bbif67HCdvRmCzjGop4bhEd7
	 Szpg8fqNg3jWGfuN4OMJ3MdpQyn4gyCShgX96lP/KlU7qxvzjn/OgMcdPq9KsFUr/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=perches.com;
	spf=pass smtp.mailfrom=perches.com;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2D8606A31A;
	Sat, 26 Dec 2026 18:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=perches.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=perches.com
Received: from omf11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 24C7AA0344;
	Sat, 26 Dec 2026 18:38:04 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: joe@perches.com) by omf11.hostedemail.com (Postfix) with ESMTPA id 0F23020029;
	Sat, 26 Dec 2026 18:38:01 +0000 (UTC)
Message-ID: <912d16c4dcfd95961d9547c716f1ebb4f21c07bd.camel@perches.com>
Subject: Re: [PATCH] .get_maintainer.ignore: Add Wey-Yi Guy
From: Joe Perches <joe@perches.com>
To: Johannes Berg <johannes@sipsolutions.net>, Paul Menzel
	 <pmenzel@molgen.mpg.de>, akpm@linux-foundation.org
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 10:38:01 -0800
In-Reply-To: <931b5ce521a66cba16663962e7d1f33e43642fbb.camel@sipsolutions.net>
References: <20261225225238.344769-2-pmenzel@molgen.mpg.de>
	 <931b5ce521a66cba16663962e7d1f33e43642fbb.camel@sipsolutions.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 0F23020029
X-Stat-Signature: 4ihs7ameh4rqfo9ikg7grh39ssuhgo49
X-Session-Marker: 6A6F6540706572636865732E636F6D
X-Session-ID: U2FsdGVkX1/Xy5h/66xxTvYiMics50iaUNP9VIREjdA=
X-HE-Tag: 1798310281-519531
X-HE-Meta: U2FsdGVkX1/pquR1W9/mLOfsyAqKGStK6O3I+cGWvXm/a7/Bkm1rNBjAaBUBN/ADZ/hidC0KluBx3//TQYR8qmo68qdh0k/lJrxdECyc6go/uBNAPZVjHg/cuEFCybJhFYNKEEi12q117KIVMajxm8uKWTHE6uU9AsB7Lzc86A2DQYgCVW3v6jBu6LcksXhzQPjUB7+ZXP5ENeq6izCZQasrtmF+g3DiItKITmtml5cZmrub4dBH3OIxTScqDoj57OL1Bx7sCF0UBzVjab3Yq5YkEZ8EpbkLNHBV4IBDP2qlBHwCp5cWWm8jE6D3s4Gc

On Sat, 2026-12-26 at 12:46 +0100, Johannes Berg wrote:
> On Fri, 2026-12-25 at 23:52 +0100, Paul Menzel wrote:
> > Wey-Yi was removed as iwlwifi maintainer in commit 6161b02b934b
> > ("iwlwifi: list Emmanuel in maintainers file") in 2013, having moved on=
,
> > and the Intel address no longer works. But Wey-Yi signed off almost 150=
0
> > wireless commits, so get_maintainer.pl still suggests the address, for
> > example, for patches with a Fixes: tag referencing one of them.
> >=20
> > No replacement address is known, so an entry in .mailmap is not possibl=
e.
>=20
> Yeah, haven't talked to her in a while, but she hasn't been at Intel for
> a while and not involved with wireless for much longer.
>=20
> Arguably, get_maintainer.pl should just stop suggesting people after a
> decade or so ...

Or maybe read the CREDITS file and ignore the E: entries.
But she's not in that file.

Maybe some equivalent file or both.

The .get_maintainer.ignore was intended for people that
were active but didn't want to get random emails but it
could of course be repurposed to include the no longer
active.

Though the CREDITS file seems more appropriate to me.
