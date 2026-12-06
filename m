Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590048;
	b=gP+yIrsNYLcLEdSSSR0BvZxKe6M8w+cslHcmFxozS1ivScYsYWEtmU8Ic5pk4IiqAUGc
	 RR8/mnf4S9YwN5roGkJ4SNV8GctS2JKQ8/IkNw6tPbKKX5gXhM1aRxIGzlYkx8Aa7rI2Q
	 Wg+NrApA5HCUsPlxb7IPwkMNR2BZOTbky3IvWifK2Rpiha0buY+xPFQQVxYVzalcT6QiM
	 6Ytm/QqiHVobo4EZEnwFvIscbIrNmeHa4MoRPceNU0HfiHz7Xxney/HhaIq1uVy06buqN
	 B2zO7h6tYq5X3gyFWQP900MIlt2EAcDdIZDbSlRReOgHEtIo82jo/KY9lQaKOJkGDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8LGty5Lw57NCx/4mcVZEBo7U88/c1ZOwURkmLhbwcZE=;
	b=PM4RyMDWS3/UHDhuodcF8B3LRytAf8zkXdd95Yy4/gpnRr9CcSNgtp6r87ijh0Ax57MN
	 N/4JPZTH8a/YEdOp1wlE4ztDboFoFsBbzQSPxy9bEBNQK0SQEx7YG/MyCApkGMpv9vlld
	 qzil32CNjpVnAP4GIFzhyP8JE5Rm971SCWM1umBAp6UwIgxAfHJNu2ksB8bIh0d0Gx6hL
	 b8OdTnnyzKX6g9IAveockolYRWRfGRWnN7S9/gVtkQgvOka6dtc1vcVXddWabv7gbxAFw
	 HfjlSb5IKPA05hv0H62bK0VEvEVv6oC2ViRqsGW6C/V9hn5jJ2BYRlvqvppvLJRi5Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LO+NzMrl;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FA4606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LO+NzMrl
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5545be0390so140274766b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796590046; x=1797194846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LGty5Lw57NCx/4mcVZEBo7U88/c1ZOwURkmLhbwcZE=;
        b=LO+NzMrlmUWMvVept/MWKwos+cT1mFmP1hG6g9H2ahT8DNy3uTftICo1tFkKtJqca6
         TguVuBk/TCK9w+j5BYXO1xLJLFhjmMOQZmzDWaWz7Y/MtwzINtDbbfRyT8w10dP75qa9
         QdC0XlwsjVuxDf8bajvZQX9NiHUw2JWdI/9/LxxzrWPW9+4sIaX8hP5lIB1dRW3yReC6
         tlH6qg5HOdi1KfIdPuaf7+yqMreCeUtjgreX7oD528ZSKbH7inYJzp1XSqIz0my8Ah+F
         L9Q8gxWCQFiBhqAcfLpsyh58ZZ9XPpaT1iDGUigg62WolEf/3kxWuPoNzFZtuVAh86ZH
         kqNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590046; x=1797194846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LGty5Lw57NCx/4mcVZEBo7U88/c1ZOwURkmLhbwcZE=;
        b=fwkQf9bWVevwisOhvqgyJVKQWhn0wc8to3flQOPISBECsHwpqgoKniib7eEe/mVfLj
         GHj4O8mXjALmiOXCteRJFyJ9IpItz41DpYPCdPSansHPxy9bT+I1DbsjdSJmGEkQkxH2
         XmlrJ/KTqinxrMwcDdUD5gQjy/q0eS83EU1KHVYZmxIdWZaQGI36ICDj57ZzFHTZBhuH
         BnP12XuuHzCMx+awJnbu98NWvxKw9GLAb/79amxk2Brfv5nlS3aH7jUrSfZ1+Op4ujaU
         7hwfiFrq/z5JUdv3jAEtOqvxD7YmUVdJ+NGvrGfjYnIsP2G7AuPmzJZFn3CpbyUVvfPm
         X9hg==
X-Forwarded-Encrypted: i=1; AL+hErFX6Zk47LTQ4PqLyKj3S09lLK+L33V7d6r6HOUyQhLRm6Ot8dUSUVPFRLOGqyNYJdKpS9ebZbIaLgc46ek=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cggDTo8CVgHPGUDmkqoGgCCh0L6ECWgCdZ2X7nrHctPQecqEd
	PXFmrdC0W2HDZc+YRYA1yDLZSfYq7Z9y/wUQOZYIuQNZNSqcDxmafz+kgX9zkDpIVQ==
X-Gm-Gg: AZFdTZfOoiV+Kz4B2dTt9BPMfbvWdfz2Uvj3o8k9eR1Iat09GCKhLIdJc/vMIZoejQP
	oP1DAhbg6yAoIW6/T46z7RgJbFr3BVckk2xTr/vhYmrDlaHiIQjoUgUoaMIwykFhFEvEyvxWwr4
	0pOKqRyanijWGhSigu0ZYLEO6h3czrgXcknj1Vbnc6zTLY85pS/4mzpW9f1t2PkgaZ+NX7IhVOv
	mGfobZv52vZYD0HB3fGrcoDAGpBqT2i6Px/BL4UaH4ODZSLy+zf35pTQ9ZFLwgfAPZdz4CBbrNk
	+G1t1Bji6BcBXlRTB/CJUv5hedyc1MqMJ8EcFLwiZxF/PsusAcxmFFemf2+BHZeKgxUdYEp6heS
	8bYGuu1YJ4cFSBAcuSQ5GtYGfdqRTn9L2T39CvUBHz9F82oWSl8BeZJNjmR/jzB2zlgYfPWBj0s
	x7N33yulrHrdMbvC2Bn2iL/giACdBt5dw4tIelyOm/d455eQNphpJqjeHfgTeLOjrvOzi/NskW4
	hbY00B0nleyOSoGvPfwXEnceNSemmgutkSUH7B6ft8z+ViWJSRwbGnoWpZDu6y+y37le9mpk7lb
	WP4A35WzZtmwtEPElDhjgqSx59ukirk0dzfuilIBow2fbXYRJEPRTup2zl9QU1leJEUUM8XTEmQ
	WiYE8Ry8ciB3nvCJkPaDbvRpORHvjHLuy9JqTPdjqmLLn+Vj75bpDHcUOGn4yKZO7sw+qRdyRqA
	U2rL7FAm5xMi0u56Y1vZXGVJVSwhIGVRr7oHmsJVG+rO64BHT53uF6h6NH9O1zq4/HFiyPgLagr
	enSt5xpWUG+nKmS74jync51ympMJ9uFCx+vRdAgBbcukDjwO3zi6USmvQGo372OPMtMsI3wW1og
	Y27AM0xOxD5uoYeV1/mn8i0sJqXKV87A9YwI+tpZF+Q=
X-Received: by 2002:a17:907:9283:b0:c2e:5efe:f1cb with SMTP id a640c23a62f3a-c52621caafemr535384666b.8.1796590046575;
        Sun, 06 Dec 2026 12:47:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b6f91sm365794366b.33.2026.12.06.12.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:47:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	christophergriffin05@gmail.com,
	toke@toke.dk
Subject: Re: [PATCH wireless-next] wifi: mac80211: keep the 16 MB TXQ memory limit for HE radios
Date: Sun,  6 Dec 2026 21:47:25 +0100
Message-ID: <20261206204725.712686-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122150459.3108416-1-julius@bairaktaris.de>
References: <20261122150459.3108416-1-julius@bairaktaris.de>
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

On Sun, Nov 22, 2026, Julius Bairaktaris wrote:
> ieee80211_txq_setup_flows() lowers the memory limit of the TXQs from
> 16 MB to 4 MB unless a band of the radio supports VHT, on the grounds
> that 4 MB is 64 aggregates of the largest 802.11n size. The 6 GHz band
> has no VHT, so a radio that only has that band gets the 4 MB of an
> 802.11n radio, and frames queued beyond it are dropped as
> fq_overmemory.

Johannes, the patch still applies to wireless-next 59b2054f5e1d. Is
anything missing before it can be taken?

Julius
