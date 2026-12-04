Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373822;
	b=VfusEyDDjjP6JuC5oydmPSKyAzQfB8OIF782eaEVHqu9MWTsvb4Vqr7OemjavewPmX9D
	 LbinVO3oyC43akTpCIVDRBwKKiGl6JH6dCTIhRtmKdS4Iy+sBbh7n77O//8lOqax5fRIf
	 5i0k0cLTujj7eeuuvFwJJGrksL/xL9UGBQU4h1eUh9Ek02fQpfZ0glW36t+FoxCK9Z219
	 H+tWQ2xFF+TF0iwg1bvmZkPufhsojaCnRbAyGWXUYW23rbD7G2+VH6EDmiWNPpR6q0Im9
	 taAxjO+UKgIuVTTlbFI7aeNVVfCH4qhxhLoe9BFUnhaIy2LcnKQDEGn3869y+sQgVzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=yTU3neA2AkEoEHlOJbmdMcrDNb787mFM/2LBwczZC5U=;
	b=opvoLWgF1DaEwk8NzElM/q2DHc2jVBzmxayMZGFlzn54gRDrYcyIj/Yv5cWrySHqZYf6
	 ACarVkk8jsjIzitFf2frPiOODQ8omH55fu069fAdny91/rM5j1EnlO9IM3PL4+l4bwGkM
	 xUCo/GJC97Bw01Fv6WrO8eZLX/abWI76bwnv1nDCzvZPM5y/qp6ai47jL91aCuecScljr
	 bnaz/hqAYOgm/OIGdmE7F0xzidUwPJvKAeW+jLx558OLJWPuvXBva0/pnl4WjUii9fjzt
	 KyRip+zx6alwOXLzH/ZruvmvyIgd6wnRq8Y8lVKk9x3Idk8A6EPTfEFaE6Jgt2rwNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2A41PjE;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B0F606A68D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B0F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2A41PjE
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so349852a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373821; x=1796978621; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yTU3neA2AkEoEHlOJbmdMcrDNb787mFM/2LBwczZC5U=;
        b=h2A41PjE2nLtzh19mraAwpoAgZFsxxGTIVn4oeoVNu109OOLkKTPaKqF1diZdShjbg
         UbY8wiQZX8g/BgHy712FmH1FzOK4yes16afJEwOKcqFQU8LveUmz2JY4pYFKVL3Ksk30
         IL6YgoUIGwIdIP3V/jecH5JhHpaRA4M/nl/1ZUwRHbTyz4uU2LL6m97+MR5MzVRpMbnf
         2HMV1N7P6W7wWlPMh8K1tj1CeS1PfvG507k+c1AcRLKFWTFiZ9vAi/oBB4J5qhORpjXB
         jvOAtCNTDV0NgZOIlKv715YM0PDaCU+eLlgDmiQbUoAIa4LImKcaOwCOVokW2wm3PcbC
         wknA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373821; x=1796978621;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yTU3neA2AkEoEHlOJbmdMcrDNb787mFM/2LBwczZC5U=;
        b=XbOucuJjUg7aHhcQjsUvw7tEBW5wjok2CQye4CkYzbiTPiyc4t1C7I8CX/wn5f4Cln
         6+NRemIXJXlH8KqA/AQYE+RtcMsMicPk4hArEq61ubLyD9tEDNhdM8WJReTmYRBxOlrk
         hWqhwF6lhNmAKODJLQKiBOANi8rPOHA2qtuMLe8rOkfk2e5z9ULBxMgvRaKtZIE+vnZg
         R0zGtsnwqb6v6ZZt1FboRZkJlsBEV28MaKRWv7K7e3kZBSI6zzSyWc8Ai5/NgpGMARZl
         0XusgvzA/Cs9eBp7P95aLWrNVjdnC8Qt9CJm5r20ENt+RbHV9N9czKuKcR2+aTxUi2eD
         v7xw==
X-Forwarded-Encrypted: i=1; AL+hErGAlKtHNI8TMUcV2QfOrIQ0wE9VctSw/FtVZ5d3hSSfTCFqN2BXzPbc3nMnlxCVfdKEJaCx0vRT9fmS5EA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UHGW5c55T8A7rikm0I4vrhbN99P4yPV8AvIKDag/fF7L/gCUW
	Df//F6bxMPWBwN6aiPVqYxy6a50I1JFaKhHggVcZUy3THb3vkajccS6Z
X-Gm-Gg: AZFdTZeO226C44+SpGA9n9mKwxL3MYba8i6Cn07QZlwQ9AEIIWLZrE9R3yjjsxsH7XH
	C1LiyBCpypxOUQ1C/d6UDbYqoYLkQII3Jlc7wfNmA0XkPWeqwutXOtRU5fJKr3slqyoJ0LTUu0a
	na2HLzGuAkIA35c5zTCB/kNhw8VBrDGxLBu2dLovqWtye3KBFx9qamJIFlrKB/p/hicUtJq11M7
	XY91l8eWewoBSOjwMIRiEzi/XSjUwwsim2E90SaY5b4lbCH+hBvgJgizy9gPFkJNsGhoKcBed5C
	YRzfcSEU23ONItGu5bZWb86fQomPVKcS2KNg0QqILucRMcgFf5n2EIEZBsdsWjjgJ6al7W8C611
	ZBW5ujL2fsDyjZyDSHuqMA/Cwb8cWjNUgqahV5rogd43/lvufnxEov/sj9EYwX6hPbiJ2xSyz81
	zpTk00Xwk9eRut0zRr5M51lyfVXtUpSjowRfxa0JkZKsEafYL5DoiJmKDzyXFzmkPBiT6Cr2mW9
	+1gVbZVJiG6X6FQhsUm++bpIRk9WERXh9198kZh1RA40fKsEMsUTWrfL2oDjvTCUCQVlNRzlOB1
	3opHlZNhC3B7IqVTYYJF+pkakQrKR6nc+A==
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr961215a91.33.1796373820892;
        Fri, 04 Dec 2026 00:43:40 -0800 (PST)
Received: from smtpclient.apple ([103.124.106.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm2769301a91.9.2026.12.04.00.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:43:40 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Alan Huang <mmpgouride@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] bcache: wait for RCU grace period before rehashing btree node
Date: Fri, 4 Dec 2026 16:43:27 +0800
Message-Id: <31F313B9-BB63-4ACF-A4A5-58474E550A76@gmail.com>
References: <179634506403.33844.7693480372006052259@126.com>
Cc: Li Coly <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>,
 linux-bcache@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179634506403.33844.7693480372006052259@126.com>
To: Bilal Hashim <AeeSec@126.com>
X-Mailer: iPhone Mail (24A437)

Hi Bilal,

If the find doesn=E2=80=99t find a node that actually exists in the hlist(du=
e to move), it will re-find under bucket lock.

If the find does find one node, the key will be re-validated under b->lock.

Thanks,
Alan

> =E5=9C=A8 2026=E5=B9=B412=E6=9C=884=E6=97=A5=EF=BC=8C08:44=EF=BC=8CBilal H=
ashim <AeeSec@126.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> =EF=BB=BFHi Coly,
>=20
> I'm a real person, sorry for the overly formal patch wording =E2=80=94 I'm=
 still
> getting used to kernel mailing list conventions.
>=20
> I ran into the hlist_del_init_rcu() / hlist_add_head_rcu() reuse in
> mca_alloc() while reading through the btree cache path and tested the
> change in QEMU with lockdep enabled. If synchronize_rcu() here isn't
> acceptable due to latency or if there's a better way to handle this
> in bcache, I'm happy to look into an alternative approach or drop it
> based on your feedback.
>=20
> Thanks,
> Bilal
>=20
>=20
