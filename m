Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217791;
	b=AyyxU7l/E7TONUhTosdSTO/ntJqhpsRNsdLPfuMIZehippk01+N0Ol+MZGUkgE8EbEYD
	 pzBAypXHJ3BUPLM/VjksSwGFhVSnzGY8cGzOdeX1hWeL13XQAv6nG23hnTAaHNOhWn+78
	 VY3dAMWL3MgVGnCZzmjWOrBmCxXF2tgYsCELDEmhXmOBhWplSVoGbjfwqFtGYkyVQZKKY
	 C38HZSw3nGu8iYS4WfCRyc7aAsS4zZMwS2lBRiGTqcwqGW7Z3Mj2axc8FPsjyeayf+gia
	 aDeQDNRkEHW8XRIUS2TD4BEF8OelK3XkwqPoGNnP3PuImKa1VmSQjURnd166UpBwWtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
	b=vsdKRW5SXTNOw/nL/Q68U0uJ/EfM3+Gud2NXIJhgu/aQsyc7QcV0RZvSe7MqVI1PF7rw
	 8rZOglpxbUJ2xPD+GRFwwf6uPJEluPoXMc91VYq7WShwq23/HtaLVCn3Nkne01l7SOdFU
	 p0MPUmYxCeR4baDmYp9YX0QmxXLjfcVGZIjmFU/WShnnbdcabrB/ygB3bEypIJr05IwTa
	 JmnCN1yZo8DAa1J4gC5x7fM3GRDm/LQ2bcuXhsXlchhxeDlDM9ygBEiz1AQejspYzU0+R
	 5KcKL/epE4GjDVeubl+VGX9WNq7ZtApgdsFXR6LUYxjRf2RrnZzLVU/ZET/16mXpJ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kOjXxovw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6626606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6626606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kOjXxovw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so134654315e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796217784; x=1796822584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
        b=kOjXxovwWbCanvTydbwsdTvo02v2urlt94p1wslx8Ie2ZjUGIarTESMOmYKE0xTni7
         R8xkF+k3AlHHDVE1Q7RCUa8av0/XPCZmJu+3ddMO428R5Egkbb+7lPxVzcBNoEoBb33p
         TwJXBDbTVSM5PitPlppLhyulFvb+PseW2bOfPDw+YcWFaWjq8F4bK7XlPSQR/M/VGAer
         c6iUTbA0bb98NtxHeh29r/y/elcAoDF4AwtIB4qh2UyZI/HCaNqeNixzBl2ureV9VntL
         IUsTVYda94zSddN/KNoAsFQ4w7mw3yGsUHZNOMZ9R8VEZcacRL1yqdQq+7R2GT+zKbOx
         T0mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217784; x=1796822584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
        b=v+nQ8BzbQgMafj61ULxpzsK5NHpzexGSODRIg6HIc9ntKZdyUtW3qLZOUVUTugm6mI
         cSwPWaklVEHYScvqOFM+cD/LcR0gBdRaVfmB7NtJRus4fnZuoRnfCgMx+yS84jR6TsxI
         DjO1C1tiYEPBOppbpP4yuyogPeviHhNv7it5bOWISo+WkwL993hL+i77MknGK36/Et6m
         RkBr0BgJ7mjCEZ5J9gysD0YCLjIOO8sx85Jt65Qe/trnUQtyAmgWz66P2gSif1bn3siW
         qlyPqc/cejQZYtdkZvz/GmwnebOV83zTDtNS/cn3SYGMVNPBeIl8opkO5wsXerdGGEVV
         AvKA==
X-Forwarded-Encrypted: i=1; AL+hErEfpiI/K/8fNYdfc3K2mfwzCJ1EEEB7L7qZs6wocte3KaAvrU72BqZ2AkA8NJSOnsjLQmx5ADTaJ8ANKfo=@vger.kernel.org
X-Gm-Message-State: APuU4Z89JRmW4tWU5jE08Hpw59YixnsvNMNvdKhRIZ/tj+x7kGkCaYhY
	v1Jr+cJmx+LXGVz7/qPtEAR/8nFW8pgpv7vAlwve00gHbJsKRTCYmqDz1L2uWkkUSC0=
X-Gm-Gg: AZFdTZcQL/yswohTF6EdJwKteVhYWTMWeq3Zc1+jLHHA9+ajFezOW5rw1qB7pmNqBxE
	s55eEYPcNCVwLrIpSkx/3mBgGxrWowy0qTjroqt6GMkFanGHGUcMLlxYAOJHqrtD+VHk87qfguz
	usEZRNzdWxoQazXkN4DlM/mxVAC4ju5JUonv6ZSR5rwH9985e/D2kI/86J7UGcn55W4A8nksvf1
	rAqZcJVufBubnn+wUBucWPSxfd2KA5QHiFXaFaCiw9hahYg9Z3URZlRCtR5c+frew15EJzwg5BS
	ZTzLtqWEIlpVj0q8aUymiB+iEq0z0qTwqBC4iU0kned5n/VwlBExh3zAAnpXGUJggrlVWk5y16P
	nTi8PCU26WqR/1xLgkizwVwIv6s90UWzrcy6fYv2C3H+w4EKAxhr+UuRVVj7y+LB7gVMWLtDx9R
	WmTQQB6/A5OZ1vIgW2+DznvgYxJ/Vu7d09z7dG2h+s5EwIlWRo4mAKG/Jc+3dozP9OYWe8VQ6XS
	E4flFel4j7ouVEkzDEIfy1hT7TEoW5iC5mIIMQUQhAVFQxtSt9T4BOAptBeP3VadQ7iA+J7fMdw
	K0zNQqx7xMuI7JxfwxwyOzOV58d2DVZW2baaOaBATw+4Jxf3nT5bjVFeTc3VcO/dH09sq/XqJRX
	XCTeN1j2QSnGBEe6/dIJ5s0xlhlbsbjkAF9ts3JguGXGIQ0POhjwaWYXN3/Py3uYoscNUghZ64T
	GfzEO3eVRot88O0MIsh8hHlxnOie7hLO4kAO470h91o1V2g8xlV7oAAn6fydB0QMe5Ng==
X-Received: by 2002:a05:600c:b8a:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bb88817772mr822192975e9.23.1796217783947;
        Wed, 02 Dec 2026 05:23:03 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-147a-4cdd-576f-e487.ip6.access.telenet.be. [2a02:1810:b422:d400:147a:4cdd:576f:e487])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1145999725e9.14.2026.12.02.05.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:23:03 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed, 02 Dec 2026 14:22:55 +0100
Message-ID: <20261202132255.1-reply-pablo@aheymans.xyz>
In-Reply-To: <20261202123225.45487-1-pmazzini@gmail.com>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
	<20261202123225.45487-1-pmazzini@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 02, 2026 at 12:32:25PM +0000, Pablo Mazzini wrote:
> The vendor firmware is what existing XR819 boards ship. My series
> "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
> from Nov 2 runs it in station mode. Now that the open firmware has its
> own file names, could cw1200 also support the vendor firmware?

Hi Pablo,

As far as I know the vendor firmware isn't redistributable (at least
it's not in linux-firmware), and I'm not sure what the linux-wireless
policy is on adding driver workarounds for it — maybe the maintainers
can weigh in on that.

For what it's worth, the open firmware detects the host WSM dialect
from CONFIGURATION_REQ and works with both the upstream cw1200 and
the XR819 vendor firmware WSM dialects, so once it's in
linux-firmware it shouldn't need vendor-specific quirks in cw1200.

With the separate *_open.bin filenames in v3, nothing here gets in
the way of adding a fallback to the vendor firmware as a follow-up
patch on top if the maintainers are fine with carrying those quirks.

Thanks,
Arthur
