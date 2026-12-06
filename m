Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576260;
	b=X8seKUnM+e+4FkBmY7pnlAUeay2DT0S1LHzh5c69R5DwZlKbEdMZCVRjsubQ49SWZVfp
	 WeHeFahvzOTvkaTGRdKbYSLGRbmxnU6hncDqdoeWJG79OUuF1ybP07Lr9U9r6g3BSscmW
	 d8U+juFD6kqadjpXlSWDNBg/VT0MzHWqcljVGtZ5jiSF4Dkpt0I3gYBIskgxgMPtveAC9
	 SzU27xAcYZcJsm9U9EQ55ct9bRe+8fA4aU+FSj+oU/LpcFxrZDWUoj0GSH9n6tL2DlGPU
	 BueIVPCk+xjztKZuj6qfBodieakZ5ajir5Ui13LUytScwnQxXB6xqUYRgItfCWhFyIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
	b=BtVwEWOr3l8oKQfPLOO7QldO+vFod7I7j+0TcI8+M8y3m6xnQ4YEwqQ5NLhOiOZ3g4Pv
	 +vZeAWONqWPhzlE2zX4qdiXUOp9HhagF7PFLuM7Djbu3iV9V38JVrrCogJwPxFgto08PB
	 3xz6B3x5MliWIBMQdadHoz9RdcKpUj7fbe2jR9j9I5pLOPorJFYAc4cAzQVpN+YVbeLrl
	 xCB3YwotdoWbPmEwCGXGAs07+I4Q79cOjsZcg9WJ55OLcRKMei/z5AVMs8fYHjawbT5fO
	 CUvUvyrxoBA2ygUAdnaHRv5yYVE0dAgrw2CKomeNLNnzbt5nI+oEsh8HFhzd+N/lASA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ml3KEYYc;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FED7606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FED7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ml3KEYYc
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2391268f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576258; x=1797181058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
        b=Ml3KEYYc1vTojykTd2qy6bIeWoAOndMJd1VSBRspnkJfwvuzqe8q8vmp7+W7JQ3iGl
         mgroAFoG1bp+gcDc4yD1OM8x8MewxafVykxNwH4OFKT7QI0oznM8VATKUHzqvsZk9UqN
         HmUtCl6vL4hbzP67rkuCZFrBulQ7Hpe2hTTofW1YGix/gxlOfjF8dWNFibk/hgwNECJm
         lb/2AiQqXgKF07ppCB7wr1tOoKqupybQx3+CZs4FV6hfe3NrQmy2lhmybWXEOWDSEXld
         xIxSgHnegH+piuedFlkm7jPNiWFOQnqEIUmV6p3KJG4F0FOrD7QcY4H/xhtnyqqJuaVt
         Ihng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576258; x=1797181058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzSohGHpCQQ/xkW8/Cg7FYDGEWnRftcf/vDz6nZ13hQ=;
        b=G+M9TIP9Z5D6GdodjSra28xyV4rDz83MFBlXQDf9Wxd+kCQYrNdL+SzNMgZSEOBQ6w
         lsmxrC2ddxGyRQ7S/0Y180A3bD5YDoOCnOvGj03csVQ5Yy8zmVrFv2bz9i3b8RtL6aBl
         qGor7wZT09XDq7JWr4hOOHkoPOLONoQPTRxSl7UDa29doMArkGeTzwOQl9uJxhCYf9RY
         N+eL/UW017nMtjoZ1jA4oUQaQvXeyzAUQU4+t8+KJA4SdrIX8ZCS8F4uj939J/78Kj7J
         7UhUe0aXeF63R+18VaGXV8SKyFhOfgETWzvGeEDIoQxasO9aeAkVXN9BA8MjsAaBotnJ
         d0Ng==
X-Forwarded-Encrypted: i=1; AL+hErGprqc9t5W853fJPd5CWsguey1if4X5nOj8YkckyBYmgmziacoDl0gXXhqj3nAQgc/VO2vvIkc9r8KkWsg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jbYECzZLG7Ptcfz+kJuiz7+Sp0QsTya77xuOXkkNTZ00MiT5C
	NIOx/Eyk48Vb4qW4NP/0Hd5nm+l0o7ey+jSTyY3g+J8NJ41N4NDNDLzC
X-Gm-Gg: AZFdTZctnHmbcd1D2pHSSQB/c8G/7J1+gLlmRHZcwAa3hIsnOXXqPFdhN5P4X7obL7p
	JsK0BUbmiC7sIHp+4wRWgjDkLfmX40qCoRAoezRIJu/uP21/pU8l1dyzpW6DViOE4B6/grjup4P
	M2j9lCohLrw7u0ybYapCLYFgKJge7WHgINgYcu+uVkqmUFKn8E0dbZ/ki2I5DXjBj2bD8Ed7TQ5
	NRCll1GKGdZvQ15P66iU0I7ku2ZY/oicbsy48wqmyQyWRuEtgHlMmxb/+6nRckdnAq9DqdapT/+
	zQP1ZEtn1r+CrTWw3rXLvKRBr8m7+A2E8ttKMuVlOKHrmHUQkgO0GrraPzJbACOXLpDItzUlegx
	F7Uc5jJpyuKwW4pEdMF5Z/MAtcFpKMOVofyEnpcEqdp4y58SUUjgVEtUKAnxxZjg13dsIGHB7ji
	wt73yVdjcgrVEerIIDXFBAGjC+tAdVBFAxptIWLnl4LxjH2YnjWBoQQSegtAKDdYV0ZqBQZXC2f
	w+9gbJdrDTpy+nxkCFaWe+8gyr2Xg9wGIKO2rBkIaa8fs7hx0N585aL9EvwzCckkeMH2/Nq8HRt
	/0fZ422MBhf20lbcQLXH/fYxvt9usrBe6LJT7/Z/nvFi8S1qjzCz1RNRuB785V2weHictcYbWQ=
	=
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr162961065e9.4.1796576258152;
        Sun, 06 Dec 2026 08:57:38 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17364a9sm89861635e9.1.2026.12.06.08.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
Date: Sun,  6 Dec 2026 17:57:30 +0100
Message-ID: <20261206165732.71111-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-5-wafgo01@gmail.com> <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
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

Hi Florian,

On 12/4/26 09:45, Florian Fainelli wrote:
> This is dependent upon the bcm47622 systemport variant being accepted,
> you can omit that for now and add it later when the binding is accepted.

Ok, I remove the sysport0 node in v2 and send it again together with
the board part when the binding is accepted.

Thanks,
Wadim
