Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057237;
	b=vyMs2rrATNl8AQAssjDMI3t5lTHDZTQCfKjxwSHs/AORdGDsoL77bH2sGa7PKkBhFOTd
	 1G6laXnKC7ZcxLZU8KmCoGspFz87NwTJ7JIkgOP9yghDi104KOMQpp4SSLS76v0DA5L+4
	 UtC4GwBt7r4Rlj4z6+4LAPPCs8R0OIV9L/A5Re8CabXqB4InZF3G3kHHMvBBLquBzisgV
	 4UM2kUCfG8pWCWY5XfnKgsKbzDtrbcC8QsQF5eGmBKCkVYRyHNIBRqqJrbkaYwxLE6cmF
	 r3StDixR3Kddxy0pVPVt+V22U960N0N02UGsuDE2DSd7UNlHDEeGQJ4+iKaRsltLxpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057237;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:X-Report-Abuse:
	 Feedback-ID:X-smtpcorp-track;
	bh=hAeuxN5yxOvZcDjvBN42i/8fK5dnFybaFmr7HC0ZTYg=;
	b=X6yvRLlY/1nHpsVuECPwMJ4nrRizQytf18TZ54p19Gh4AeW/XRZ1Jb3n4wteEi4ealId
	 fdIczlHtqM6nlvu/g/OsMTN4QlSGqzRi/3LJytXsjR7lUG0WM8Xj9tL7tQmnIFpTqc13P
	 0pHImAp8BxrnGhUb2RhrkKQbLNeiB/7gAptBrFIwH0hvXaI8cmlJUJs/3hhm8l/wBb9yC
	 pu9v2E0TBr2QT6bCfZwvPQE1C9DS4oyjc49cRfYkU3e47XNbYBAP1z3H2TyPS+EJiueh2
	 iZtSCT22YfQOk7vzjLR/TKKuN+TXfzMZzP8YEvdosYqRNfCJyWZ93Xxv8nuSQl8Lo7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Ovtv1XU0;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A80606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A80606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Ovtv1XU0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1796057226; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=hAeuxN5yxOvZcDjvBN42i/8fK5dnFybaFmr7HC0ZTYg=;
 b=Ovtv1XU0cbwXYN3qvbbIjIq+VnPzvf8gAqZY5MdxLFdx5lDHXU8RYZ7AlOMUT1tQgUdPQ
 amClzd+4AIAZqpK6dzzRBcO/Xv5n2tIR6da9y8Q+8KrariEI+KVpO+8HJBnPvNZ6f/1yCzy
 +F1S3N4RIB/1VbH3XK8j++IZJ/FPuq2r7lbcON8hqbdsgSIa5XHtMevLFWIMz2PcW5MMJum
 jY9DiVhaYDnwxNBELR1cxXSIWjBb9HpCnzJaymzOdhvGcyBvWGtvJ5rQcS/tQ0qE5m+z6en
 4ItClN+oM8eIumT17PzxX00/gfXmsrs/4KfDpTz8hJGsQIaaZgqyvRc+ApRQ==
Received: from [10.47.251.38] (helo=mail-pf1-f172.google.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.1)
	(envelope-from <sofia@schn.dev>)
	id 1xY4Wt-FnQW0hPpK4I-NRZi
	for linux-kernel@vger.kernel.org;
	Mon, 30 Nov 2026 16:47:03 +0000
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a07078200fso5612577b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:47:03 -0800 (PST)
X-Forwarded-Encrypted:
 i=1; AL+hErG86WtGp8ADXPu19wKIAP2d5OVaq+Dfhfvh05Rqsr2NnooQgVz/uOIBSouwgy3OwDCqvzgoaxwBd086Fv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xFDNOrV8OZcVwSRCN2XYkX1s+9la4e0xQurM5aL8LVjsxKppB
	Cw9EMqtOOA7C6UhZiQ0EHr46n/NlOCa/f0LPFFH2thJRlSofnYISn0Er5wqUW/e4sGnfrDTopgg
	PgcILrq2v+ynuanH5Odm0mbV9zuAd8pQ=
X-Received: by 2002:a05:6a00:8d92:b0:89a:5:92a0 with SMTP id
 d2e1a72fcca58-8c87d11ecdfmr33193560b3a.46.1796057222541; Mon, 30 Nov 2026
 08:47:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261022211357.223232-1-sofia@schn.dev>
In-Reply-To: <20261022211357.223232-1-sofia@schn.dev>
From: Sofia Schneider <sofia@schn.dev>
Date: Mon, 30 Nov 2026 13:46:51 -0300
X-Gmail-Original-Message-ID: <CAMoDTWhBwd1iqQ-w=omKu0msecXO1oActkAs9TGVQOu_hSEk2Q@mail.gmail.com>
X-Gm-Features: Aa3M54qBzdFsROqAIWV4GncuY1Mixj1PfGqRTDquq0fMS8iQPbGqZuZyXBrgwHg
Message-ID: <CAMoDTWhBwd1iqQ-w=omKu0msecXO1oActkAs9TGVQOu_hSEk2Q@mail.gmail.com>
Subject: Re: [PATCH v6] HID: hp: Add support for HyperX headset devices
To: jkosina@suse.com, bentiss@kernel.org, Jiri Kosina <jikos@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sJ5gRE6pit
X-smtpcorp-track: ntDo2xEbFWZB.mDkLd7jtOjvz.H4ACMgSpGtT

Hi Benjamin, Jiri,

On Thu, Oct 22, 2026 at 6:14=E2=80=AFPM Sofia Schneider <sofia@schn.dev> wr=
ote:
>
> Introduce a HID driver for HyperX Cloud III Wireless headsets,
> supporting battery reporting and connection status.
>
> Tested with a HyperX Cloud III Wireless only, for lack of
> other testable devices.

Gentle ping on v6 of this patch. It still applies cleanly on top of
current hid/for-next. Let me know if any further changes are needed.

Thanks,
Sofia
