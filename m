Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576277;
	b=dn8PPvazZLp15lxYgNlk1sGsi4BplvnR4A2M+BIzt8D/Z1XW7KmQVKODky9UR60CNola
	 PmY6boMrECAMqP3iJ3MoKldKPjAapiGtg8rY49conk5xKjwc5f0tbLPs2/TdAxVij5YOl
	 Hb7M4EW7LXJWXo3izIpCtMs5QyejakXEjfMrcMQdpuo35N9zWxHNiu3sCfRvTmY9Yilyj
	 B7cuqxztYYS3REyGcZXAcLq39csKTSY9X3QIydEUttzmPsj2Pqcv6VEgBMiQoDzAFJHPW
	 /qs9joUqzb2LTKNgxlk6wKJGOaAsISjnfaCQhtPIW5qYJS7OHWYmCqrJsSsvgKzSkdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
	b=leGlZ9nOC6WHSLQX090C8Kk6a0vsjhWBrh7mcpT9+dKwChITHx+sqSuVF7GBgH1dNgO8
	 ObZoBSCCrjuXaWBm4bydBEAePai2Z6TJQvsYQLzggXOjVCjxQOIheu/ZL9utNp5EjhJyF
	 3KdVnX4eGs1omWX01Kab6mvBIC9+L5PF2TFUgu6LsiYIDEVkj3t2IhMkfkZaBGv1sT8tM
	 cvafY/8jMYIIR/jABKTS832qm70Zfa2NlxY4i9/CjY8kEBu14dIUGmNwYXVT4oC6bQS8x
	 RNgyUGKOLm5SX5NUQT4RkIwZsotdUs6lAIkeHtZ6S+hn27cQrWF0wOEQxl15tCjbalg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIYXkD5A;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE901606A6BA
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE901606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIYXkD5A
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1650034f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576275; x=1797181075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
        b=GIYXkD5AFN+t4I0k1UFlQJu410GZGMrNNLyvcrEWP4M7XiFwvOWsDrP7rQS6KfXbFN
         iBO+LQdSSj6pe7XZYKJSMalIiF8vCqMXpiOooxRafF7tNWNr/ckG9JAdmRepymK2c9vp
         5StO3N1M+t+cyzxhexbSJYhZjysXpOlOhbm51OojLX7Q4gyJcQhrawN0jSAKBxuW7cLr
         1G1TOERWZ8k3nAplwz7BRKcE2GZrBep+qXLG+jZBdW/vhEcRid1BYVUaGHuv/jYxsB8a
         Jm8sGcgR0+b8qBmFyv7gkCGR9kBVKsoq/DU5TqvKx08mr1ujDB26L0dbqzfidher4aFl
         Gsnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576275; x=1797181075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
        b=mp7Wb3j6aoZQD7CX1nkFPxNdvq/N4r4yq4b8RILlhU8ZJE/qd8ig6ljd+zL40oPcF0
         usyVLZGHnDeYb3fqz+BfoPAKh1g3Jvdst0vDwiNv+nKOTwrz9Ds0dDgW65QIEhWwTX2x
         1ZclEvhKDa6iV8FrfynfIgG/rxFWKMPBfZpYBMkpxY8VZsvwAzfWaK3lzwtj7uw+1OB/
         4NIXz+2I5CSSHswPg6KU/kRWy2Gp75d5oETZHHvC1YT8jC25r56bvKY/7OcqAOLyzz6v
         YHvvLH4TgaaxFpN8uKzAbw2diZhBXg03c42dbrN/JaOlM71CKcqq6W9yIu6T8CMsMkZY
         Frqg==
X-Forwarded-Encrypted: i=1; AL+hErG0GbGyA9G1ovYXnHOuH0HTPCe8AiUkGT1jlUheKz0y1nEFYsKF2UoRj05ES5qrf4q4cd6EpAS5B5qnSQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy1e8lp3Cgmu5YZPVIGVB6vLf4OPAgfzwRSXYPpQHqGv6kq+h/
	YFZkat6beJg7IfKwJb03fI6LI8dstxdRbhJf12WMJJzZuobnax6eizvy
X-Gm-Gg: AZFdTZfxQpWvrGwLkao5kf2TXTD11pCmNxNNxOaOiKnfw+68VuCHCjwbYVNVPEq+oaP
	dmSzFZTfkTKllZZKvocD0sJmIl+8fHPh2cvsi+kzxBYj1pLMaallxLNfUgtcJTC1ueMnSrN7mH0
	zjS+C8UKG3zFdZ1JVRVepFeHfKfZcCj3wZPgR8TIsb8iDsbHeCDugir9HUGXkWTey6+aoY4PZLG
	cO47XsbMor8UdEo9QFz9s0bwE8B/xI2loQQuPT8aM6my8byfCWOG1JmUeR7tJWS/bMyMLVIQKtU
	RIAjERlEBCxJjFCqRmo0zw6Gho7r0V4vwjXI9OlPFklgWYOLjqUPBv5+valxxFP+P1ElgrN2CMg
	ypaMoFWiHvWgaltJvNMsn4Nzg+mZR32xNS2Msddi5Q6xJqzTad7ZNL+uLNgtoX2GOGOjw5Jxr+r
	h1qR3hmbQ2NAyqbnd7fI8WFOdqYn4Yi2nfqIwU6VIPTmh/fbif0UZbHzzNp3OfkLboXas1aHi+2
	o+NnQYan+smva9/4US4eY5XI+SNzy0mX4YcqPDUia5NgyySgmrQd/U4bau2kgkKTCWB5n4tSaVM
	8rOMCLfbPT4oqt11GDiDR+WZyQ==
X-Received: by 2002:a05:6000:45c1:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4d1e909aff5mr9039529f8f.28.1796576275054;
        Sun, 06 Dec 2026 08:57:55 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm12053226f8f.6.2026.12.06.08.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:54 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:50 +0100
Message-ID: <20261206165752.71177-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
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

Hi Jie,

On Sun, 6 Dec 2026 at 15:26, Jie Feng <hjf3108@gmail.com> wrote:
> Vendor sources note this as systemport v2, but since there is no name
> collision with bcmsysport, I guess it can drop the v2 part and just
> use bcmbca_sysport.

Yes, I keep bcmbca_sysport.

> >   TOPCTRL flush instead. Is that acceptable for now?
> It might not be not fine with TX frames still in flight.

Right. In v2 the stop path first disables TX/RX in the UniMAC and pulses
the UniMAC reset, then waits until the TDMA is disabled and only after
this does the TOPCTRL flush. So there should be no frames in flight
anymore when we flush.

Thanks for the review,
Wadim
