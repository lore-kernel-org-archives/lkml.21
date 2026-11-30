Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049003;
	b=ifuzeY/qYMuSGEnZRqIUfrkxTnpq8KBPp5orfjXdsncxgKct2fWZ9Maz5TqnBcSA8MVD
	 /X6V+A34wnnoiyB41TgUARNYrUd5Lflht2r5GF+HnG4Jjh1ZlCvS7mEnVE+PolauB0X14
	 wENC4lSUBh09MFWVTp3i0JR7w8eOne9CoKOknegFgISuRgIKqOq6k23AXvcAXpWElW56e
	 iAC1yims0yQ5v3QysUMjT5QmurUmNNiNuHoKWcdmtk7/25/v52bYJjFIQPGiPiZKfXcYA
	 f+vkkmG04DA9gYisBXV0bafq8Oa1htq69Acm7leysVP5xL29N2ZOPqOFrxu2d75PPuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=CVNM6uJNISPVS+TObfzfoEOuDNDBCtZgpTiGOVySUPo=;
	b=RPyN1riOiegpBygE/2PhXsIZMeI+3XcSOnOAwBy4q36o47wt8ojU3aTFsl226R4G71rx
	 FIbeQ24ctUj0eMJzkHKzyrNal0KuvHulvW+MSntuavCG+ic9vEOvvSBUjyjmJEQLZhKbv
	 rixh/nLbqIVYnZtPepK0l9SXKGNwRqMvDzYtId2Rr6spNlSFSimDEc0Oa0qX2gAxVWHnU
	 +VTk/MrU2wYHxMDRJwWsF1W4tHKBgT4Gv8SOH1u3n35K/Yq4QlYEhn5ubi07/UJPDynKK
	 sJvEndNd8PvOgGsSbjtnaSoD4QiEldxnWiJcqwJXwHClZ6V1Hi0DHRsw/FboZbZyY+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofs4cH4v;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572A8606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572A8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofs4cH4v
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so2107698a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796049003; x=1796653803; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CVNM6uJNISPVS+TObfzfoEOuDNDBCtZgpTiGOVySUPo=;
        b=ofs4cH4vcG9zVjXejDxnfBYv3MdOG2PBCb7qU13wiglqHHVcHuEll1TZ7GJGkWk2II
         QHN0PQVMLsGmB/3eUiIucnsypCeFDy5rYt2LP/DgxRnQqlLlqU8rX39BgyWe5K+4KfDn
         nmt3sVm/Jyk195LujuB1+FqLCjv08WTGBw4I6SLajIWAmFDhuhu9nnb02+5Z95kGcbkO
         7fJJUx8hnM19N27IZn61/5dEpK8nYA9KGI/kAETeW9qDk1if6Wofp8tm4wdmCKhgGGcc
         4xnHBNdoJD++h+VKr4CJvAMgS12Il6fWMDdDK7bU0vSOYPg3hAxMVaiF1uPuWc4uuNJw
         JGYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049003; x=1796653803;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CVNM6uJNISPVS+TObfzfoEOuDNDBCtZgpTiGOVySUPo=;
        b=QpAQhJCKPOdpkQFOUrQPSK+WzXPDUYPmQYjlus/8fdT1mseIO9EMJjawumNjBTZaW/
         B4zQYZOZD6i9IxGQIMNlLYVMPC63ws+mNome16EH6I1PFDCxdWn3R0yByWeHZ13k6I/h
         dwJCdFflGyNwPu915dyMxvlP8wMKDeOQfw5BjR9VJbSHjEndY/vPLe/X+OHpR303avY8
         lKqX92hu2D8MD1hHIniSIt/yB1u+oTV49PiH6k1gRuuSasZwcIfqLODpvqfR5i//8xSu
         am3HcDkh27cmSfbHBntb6Dl4xcPR8ZUtP4yrFyTfW9fB2F/mBIeH3Hp/AtEdH6pOnFpw
         wqkA==
X-Forwarded-Encrypted: i=1; AL+hErEwq7iEPB/Q9rr6Mug+82yGo+TbvlQDWvz1CRq/CA5YMxR0AfHjfEIXgXC3Kd/Wz09jmw2AHywZ/8X//ZQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zRHJ6YcJEf0WVqm34DadRLw1kpIZOs8+z4lXP3azl4ui4L/qp
	gOspskuitgtdIaVoF57G9ERxcSJaGLVjOguwi5IIcp7NgOMuFWpP7BQb
X-Gm-Gg: AZFdTZdYot2WsdjKhZHrD7t+lH3E7A96CxuPy9EH/xaPWfNP0shsQoue5dFjfpIWHP0
	cqxoODXgEPOdlDTF/V8s0kYLTuS/6quMZch/f4RK2J5LF4MrGwy1saXAJYPyJsXVCQumcB0ymXZ
	xd6TS8Mh4j9pva1tjuDbwQa2wvXOiMAJgzynTlCW0P0kKM276EGxZCZ+3GabVXrt3esexabV/uW
	WujtWR6HYypHEjlUYumsJXOvRDjXUeGUlle64IRP9faQuIwm/Gayrve3rEtoVHC3FSM4SGiKzRc
	wHuwe0SkxtZps/QbJFdKzSlT7b0/dkgSydLSf5hBiRA7h1gF2FRYI2uUfJenbAkBQ3fJh9zVcc2
	yxCl1jq3Xot9mq4hZ71ayaTPFN28F7zACs7n2E2+YHJFikhvhVez9tuUwGRJyiIWg89Z+bKQ9jP
	Y8NEDdL3xhfdY2I340I3Cyh5/BJyt0PJNMkEYhJITf63kNP6Tz8BqifEysJpEHSdPfz2wNHFGVs
	79WEb0p7BX0wfbv5OgGB7FqiiDb4CgQSVdvxwik4mkSOCLso0Df8TbwzkYL5W3kFozyjryj98Fo
	gFWEAUf2fRHwKB5Sc03M+rGoQG4Aio2hR5DWpH5K1Rinj7VdbBFvN6eetZdkXGoBj7QaVso=
X-Received: by 2002:a17:90b:2496:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b4fea305f7mr10073688a91.11.1796049002617;
        Mon, 30 Nov 2026 06:30:02 -0800 (PST)
Received: from localhost (61-245-143-184.3df58f.per.nbn.aussiebb.net. [61.245.143.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5624d0b07sm10893157a91.15.2026.11.30.06.29.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:30:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 22:29:54 +0800
Message-Id: <DN8M8DCCA7OQ.3V4Q71NFH4DOM@gmail.com>
Subject: Re: [PATCH 1/4] platform/x86: clevo-laptop: add minimal WMI driver
 skeleton and Kbuild plumbing
From: "Nick Dowsett" <nick42d@gmail.com>
To: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: "Hans de Goede" <hansg@kernel.org>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Armin Wolf" <W_Armin@gmx.de>, "Werner Sembach"
 <wse@tuxedocomputers.com>, "LKML" <linux-kernel@vger.kernel.org>,
 <platform-driver-x86@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261122-clevo-laptop-v1-0-881debf4d4b0@gmail.com>
 <20261122-clevo-laptop-v1-1-881debf4d4b0@gmail.com>
 <96a85228-50fc-1670-63f4-4234c7bf9177@linux.intel.com>
In-Reply-To: <96a85228-50fc-1670-63f4-4234c7bf9177@linux.intel.com>

On Mon Nov 30, 2026 at 5:56 PM AWST, Ilpo J=C3=A4rvinen wrote:
> On Sun, 22 Nov 2026, Nick Dowsett via B4 Relay wrote:
>
>> From: Nick Dowsett <nick42d@gmail.com>
>>=20
>> - Add `drivers/platform/x86/clevo-laptop.rs` with module implementation,
>>   DMI board check, and Driver registration.
>
> Mostly, don't use bullet lists to describe kernel changes. Only if there'=
s=20
> a small part of the change that clearly is a list bullets may be=20
> warranted. LLMs in particular tend to overuse bullet lists for things=20
> that clearly aren't lists so don't fall into that trap.
>
> And definitely do not to describe algoritms using bullets like you do=20
> in the subsequent patches.
>
>> - Add Kconfig and MAINTAINERS entries and Makefile wiring.
>
> You're expected to add Kconfig and MAINTAINERS so mentioning those seems=
=20
> useless detail for experienced kernel developers. We can see that you do=
=20
> from the diff so stating the same adds zero value.

Hi Ilpo,

Thanks for the feedback, its much appreciated. I'll improve on these for
v2, which I'm aiming to send in a couple of days to reflect a change to
the Rust bindings.

Note on LLM use - I do use LLMs as a tool but I take all responsibility
for any poor quality code or comments, and unlike an LLM, I will learn
from my experiences :-).

Cheers Nick
