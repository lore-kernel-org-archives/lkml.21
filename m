Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659560;
	b=3HYMwTAMrs9cT+fOjqyBI1iV075QHpkQ2y9JdimPpCtpnYAT1wLglVyBjmWMiZePMPiU
	 Mdaymv4LYkhre+MbKIhzqziYNmyA82uqw+d8FOIVTsTDxVcehQxpgbZqpw4FFEql6/sv4
	 vnf10rNenxjobCu1dNM1kArGbIsdMRAtAm3dk2qT8joHm/H2CCHcrg1knBBxRLYX04Ank
	 pdw9WW+Igsm50y2rLJSgzn+ePqrKjJY36bxnD5sXsXxJReJZrNUQIox/Tmf3myGNM67cc
	 o1XdjgPWZhpm2TAPjQHhr1+XywoksiV6nTpBLk3nmmiZAXmHlNdg6fqiitsvqgwleqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fyrqRIZPhCNSdJ45WvX3JktUJ3qb2XMhIedp9ip1br4=;
	b=EkC86FvxQxytTKY/84QZfZzo7gCazGFP5KcFSsb2x/io+GEVZKqy7St3DeCPc9k7Rfds
	 k0ofGpR0TeD/REkag/fSDVvUww2pA5x93QIsfwxxvgEW3w3gPTFAEcZPg7Y6PAZA1rxeh
	 R9Ea5tHoF+RDZ76EvbpwkVZjjBS4zhlHeEPUPQZS0TQguNw40ACezJ3trEDVQvz9p3ZrQ
	 A15UsD2Uc64TXH+Eypj3l03sMnqS0n+x5oA7tHEi7dAvrDlj17boelQA7AC1Lxgi8uyC/
	 CaiVW42ua2dFUJEoYahEpP0Qc5A8y5tD0oFEXP17ks/KKbNcCjp02DppOjLJbD6FkPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7JBAvQx;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25923606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25923606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7JBAvQx
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso1348780a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659559; x=1797264359; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fyrqRIZPhCNSdJ45WvX3JktUJ3qb2XMhIedp9ip1br4=;
        b=q7JBAvQxyFzenAO6n48cwGgehSk98UQbmm0Ul83BkwohXFFGVG23e2ZZO6YFALwIsw
         aFl7KhH5bw9yaLe+9Kf662VNg/F8UNFmGzCh9SxH9djYKo6biasu8DZ3i+76QIQ69E3a
         iKQ4bIJOAwfaY4AK4SKUyS0joqeFGSn2ntPPLeTfED2SUHZgHYuZl01nqDDNGmPkpqb4
         AhIqXOZIm7gGGK3lpFFgHEW3Esevl7Wut7PzNm1l6B8BvFwcP6QFsSGyMZeiCz1JBQDR
         9zMVVp+bnrfYwBNa9gJ2TZeUiEf1aJ8bW/lf0zkyfsBg5t7U3mgrT/nCCTXVALv7ZZiQ
         YXEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659559; x=1797264359;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fyrqRIZPhCNSdJ45WvX3JktUJ3qb2XMhIedp9ip1br4=;
        b=sOi6bKF7BpvOQ/B7WtqkRbbfVkO5JSa1l96aMiZi5NJ48H3olrhGYvGy5qLd6r6jVW
         4soI3R52GN4+0lhLgf3p7Hgzk4cZW5nCL1KW32Lytei7uFC5HXU8cVK1my7+srq3Q9ik
         8nS8vtD7Y3e6gk/Lc8jUQiWSMMwp+HaGZOGQHCgYGhMS1vDi25cQsMwMnv6sdw4YbuCE
         5SpTEp/MCGs6RtWzylcgLRgD38ovVWI1bIcgXqz9Sa7ivnjhk/9ucXBmRybC+B172h7u
         ofw5/ckLhfRbfUNKoqIzEzqOf1mKOK+AkMkcXp4yk0MCF9d0BvFekhsepTlrvAbMT3kQ
         WxAA==
X-Forwarded-Encrypted: i=1; AL+hErE5qLODR8ROs2HW2m2AaUkm+Q282W6SW73OBXbXuQNATrzCJkNoSWxBgqIKj7hytFT224jOxLrTVkqlh9w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6Yn2i5/qPLqtdQ6vARTB6/IoNnIGOZFmZn7a505iD05E1b3tB
	7UTQkxZxTRYOjyOTC6IDKYGq8XCvO0f2tR568h4AngwdP6BTL8ikpakJ
X-Gm-Gg: AZFdTZdKyhzwXfpCO3l4tZW/l1+r0c1BnL5RcudIO24yhNnzNEKrESYkYS0wQTShLZC
	wfdABx9ePDqDrkS8UD2EUUdBgqgk4/XCDRoA8Spcesa4WvTdy/H727OsGFYi6tySg10OfbtcEYr
	X4e896NxTVy+n2qEl+naBJKTGyvLuMaTGdWOzMBIQeXfUZotELYlUmeoCkm0cbYHmaO0S2vHtGo
	dd3qlIfLrv4Ue1+UK1MI42t8SGwNJK0VaFf9kLRpiQ3zD69VanXqmhAj+Gt/uQCrCq5umDSIbgj
	63XgGbt0PdvrrHwjP1vpeczxUoH+QjMdUz/DcqCOGT6KxXRv2oPTWnfqp3UZm8Rwy//2u/GFm5B
	E+PImz+V+z/VKF3uw795pAfa/WsZTJmVkO5eABnb4fENY/SkPRYhKxeAbLfQXaHwdD4Fo1s3oep
	jCDyOuhJ5HjFwhGua+hVutGX7gP6tngoR4SLq6gOYEMjnf0rWOK3hKItSVferzs3RgvOEZc8KFm
	qcp09yeOXSeph1thGW3nuqZPqHk59UH6EG+5PMQoNxdOSG8C+bWkEmeH9IjTN6TL6veAT1O3NT1
	evxOujnGS4LnOeQ09eKxlI/f8FjbFF7VFvPN7MY2CbeAYljpW6rvTmXXBnptWA==
X-Received: by 2002:a05:6300:8047:b0:3e2:90da:9594 with SMTP id adf61e73a8af0-4155f1209a3mr8580887637.9.1796659559214;
        Mon, 07 Dec 2026 08:05:59 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123809ea1sm5555395a12.30.2026.12.07.08.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:05:58 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: dqfext@gmail.com, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
Date: Mon, 07 Dec 2026 16:05:54 +0000
Message-ID: <179665955424.1195946.10611261861162161717@gmail.com>
In-Reply-To: <179665763555.1182088.8020433850367911296@gmail.com>
References: <179665763555.1182088.8020433850367911296@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  mt7530_port_mdb_add() stores multicast groups in the same ARL table
  that mt7530_port_fdb_dump() walks, and the dump does not filter
  multicast addresses.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on mt7530 hardware.

Also adding DENG Qingfang, the author of the commit in the Fixes tag,
who I missed on the original submission.

Thanks,
Alex
