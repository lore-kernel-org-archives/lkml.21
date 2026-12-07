Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678743;
	b=cxoTBxaJKoEx8SSFzmSBu5IsiwvBQDe6XaOkvzpb8tlrqiNUuyYMLjB3c+OEVFPbYE7u
	 Xb38TLHKPcP0OBRuONaNwAqAT6aguqOMuUs7WN8Myu0hS+64yngfOLcKuFA803loBqU75
	 mi4HgEz8BbCVWEQ11x5w6C93VWIMhsMj1NpGwrC8IHZkosEkN6Ccie/51nhdvs9pUm4up
	 /84t8Fgdt10Vnxb3CRrWK5ZKYf3W+Qe9ZT+3a3h/tNw67J+fqH4tLeM/ws6oFtKj/eeHR
	 Hxes6+Jnk+JolV4rTyfDm/GaaiWDjA6d9gErh+WsIPSIFs6KxmMhhERmd6+SbrYMhUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678743;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EjYjwRKZiHvw6UfffuOGaXLMHFnD9w/CBi0Exg9Yt1A=;
	b=H+c1ZXLGdn5JSJT3SWt05AVn5eRujBjWIkhmHV9d952eA0KuEGH6zfix1RQ/ayi/crv6
	 fc0M0kK8VqJEsv+YfmboUfY77BgroakexN8boJbnuU4HTXOImSBf6Jtb5uXZGxPs/8TSF
	 4e4SjOBljkoQawnXg4wdkBT0xhHda5N1WG6qcSZxy/V7OkKKbBAxvEaced011LfAWZkS2
	 cSY3KmOGFd1oSFiPTTDNOCk3l5kxtncNl0JgpLAyeMPdbcwcyQmiN7L2Z6t1wp2kmbAXW
	 PAJNOGhmDfIJPn8KB51e6QJG4dC0GNMDrhd3K198hGv6S/XrlgoOZnlRAyxrj3YBVmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="Eghg/FNx";
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=M2Lm8SSt;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE77C606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE77C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Eghg/FNx;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=M2Lm8SSt
DKIM2-Signature: i=1; m=1; t=1796678742; d=talkjune.com; mf=PGIxYXVqMjQ1
	cWpzbG55b25tdWJraTRsaGJtaWs3ejQ0MndqMmJ3YmV2d3R4Z3YydG9ucGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:bED1fheosbRKcCw5IP3MQYYjM1szWYQGvcUJ/6OTw+i/Khaf0FQt
	OxI+wBCkonbFzkGih2i51On2TyUS/+KnpmergIyVVVbg8cBGi1Oc5yUf5PuPXzV45Sk3UZmi
	VPN9UWL60BUwQmDSRrDzoE4+Fz2L/W2IZeIPQouw/soCsgkk7USUoca7MQIBvruhUNxtt1Fk
	/5u4Nnne/IySUfkUa/4DsrKPLPom5CGCz25OgDpGyNfuG/2CWehlekRiBXaVP3gUC20/Vnc6
	W2he5dPHkE5jV4T9YrJuU03Np0R+V+X0v9l0GAd+d0GZDZsxJSSqAOaaCpRpmYKvkfwnoI1e
	ow==;
Message-Instance: m=1; h=sha256:lcc8bXfH1NBt453d4Mv0QPeR8t/QtIXqp1+iXq3o
	zjk=:VK99YV51lo/dr9iR7PuI3njCzoGEtAipmb0QnhheJ/g=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796678742; x=1797283542; bh=
	EjYjwRKZiHvw6UfffuOGaXLMHFnD9w/CBi0Exg9Yt1A=; b=Eghg/FNxTYvrHHbxa6Myv24A8uW
	4GgeMjsLhJi8fyd5kGopeysivzZzBBxxLxU1rDBe0nLAs//h+B6B1CMPuQVFLD7rSn7V9mFHOFs
	3G3BrA7XMRnf0rH02WA2r3ekg54MQl1PLFy6tUeJ02jJKvjYZHjtV1fF3tYGD7o9xXz+r93HNwe
	E1izXoh5zBAPmI641zv9a9Qaiu+10dOWYhbxBDOZpxxQ0sVqNR4KGYXvfUXec3uRgPLQF3hVbrz
	Bk1ZBZDi/NIrpw/J3qz8nHvLDFChb6kK3Nb9eq9gdiFb+WTN+9/aLtj/JEDq5cPpCp6j6GdvGWh
	KJ3LC0Pnp+1uX7A==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796678742; x=1797283542; bh=
	EjYjwRKZiHvw6UfffuOGaXLMHFnD9w/CBi0Exg9Yt1A=; b=M2Lm8SStiiIvRpVapi/69rtWazq
	q4cumdMep3OW9Leh/FdX+rsuOurgDqDXIeFvEP5xS3qljU+Gk3TK6D5Zy5kCWDVRV/kDowIuBf+
	uCHZbnOFNIhM4sQWzq4TR8zjasTSh6Oh/owxdKZLOToH7gONnKIGtZJzTV4o+QLUYqDRSRXlPcM
	cUtx2IHQkmWGurHTBtdEaQArBpDUYI91YRKAETbN3im4W3uTQtN8fR7hqW6TPox6z9xvBUXLkoV
	wXhen6eR5g2W1x2ON7IxW9iQRFKfBeGt+tXlMnZhZsR3/3VcO26QImY5z/qURR2Cvdx/5NlCJXS
	HrC3n29RuGg1YnA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <RbzkMJG15zMyNhKdRtDMKux0a8O8txxAIYEA@talkjune.com>
Date: Mon, 07 Dec 2026 21:25:40 +0000
Subject: Re: [PATCH v2] hfs: reject b-tree node sizes other than 512 bytes
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <de73f639403abb6a2923c7027f6f135c77f0397a.camel@dubeyko.com>
References: <cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HWj@talkjune.com>
 <de73f639403abb6a2923c7027f6f135c77f0397a.camel@dubeyko.com>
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
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-07 at 21:17 +0000, Viacheslav Dubeyko wrote:
> > +#define HFS_BTREE_NODE_SIZE			512	/* The only
> > HFS node size */
>
> I think maybe it will be better to use SZ_512 here. What do you think?
>
> So, the patch looks good. I can pick it up as it is. But if you are
> ready to polish it slightly, then let me know should I wait the v3 or
> pick up the v2 of the patch?

Thanks for testing v2 and for the review!

Agreed on keeping hfs_btree_name() and the pages_per_bnode cleanup as
separate follow-ups so this fix stays small for stable.

Using SZ_512 is cleaner, so I've just sent v3 with SZ_512 (and
#include <linux/sizes.h> in include/linux/hfs_common.h):

https://lore.kernel.org/linux-fsdevel/KAvqzgZqK2um4RMFOgD9QYWvCXEJPqY4bPiS@=
talkjune.com/

Thanks,
Mar

