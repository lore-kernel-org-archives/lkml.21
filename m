Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987359;
	b=ru3IL2TIsfHk40N15VcPkO6aPFX7V8iPWni6zlMX5DF+oaqBkJ6vobteZlpnfKME7VWZ
	 GKHI0GQKE+vMjSoKTeMQMIdI7d1EqISBqrL51iMQRcx38zUUM/GPYNZdiA36GJ3xfgfAq
	 9o9Br+XkrND84dEICaTyv/587mwDEIcY+Dw9vVo39jolZsA3fLmt0L4CAThbTk55Kf3rt
	 xms/kQh210IJ+Dmj+PDzvjkHyVGUetH3LAnN7es0JpwTT9MJ+v3nt0L8NuxDkYEBV9SX7
	 08hKbywkeldTUIcrJsJMGZ3RvshVOj4IDkVONLFtJZ9ZM6XNxB7O8TbEADbY4MDIuPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
	b=ezcH7bv9krnIxh0dSqKH0zsq6KXhllMUFoI5MzXm5r3sahfugGR4eTh8HfISTiLCvist
	 x5+ZuzIEt11cU3txjOUlYQTchax+3E1sEezVXBmRW4NZ77tZy4r4f+d4XEgzwTWYjPy2y
	 W5B8htaPJzvA1n0tNXKKCb//7K7oUq6B79KK8AaYKa37ejofDKhL+gd415A7q8Jgx63a2
	 o+bF9CeZV2EufaXivFykTK0bV52n7qrlSn1mi+xOP9epxmCKVSK9DouHqrIW3UUPRkefl
	 nHXag9QJliLVfv/5rREIpL7MYyJZJcdEulGUrr70uDeM8HqQzIRz/Ef/NwiuvPx4NSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmsF6sa7;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53839606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53839606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmsF6sa7
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso978157eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987358; x=1797592158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=PmsF6sa7ksI/x1l/1I5fbrOaeYgeCwm5bgp040Yqc0l4LnGUZf38to5AAQvF8zYCMh
         D6r5G0WP/tPkAi2rYM+lI3BPAJibxHpV7CtFdgUQ8ZxObsbtVEQ5m+dcxj+ee1jpz60b
         VPVCdG3vjKei+cBQ0C/NO4rGki8Va1s4RVzCXCPQMOwq5c9gTjz/Tg+ka3bAfbOzZxTJ
         e+B7Gz3lxDN1bAGc6fM9bo0IfIdz3RrwhyeQXC7TVmUU2tTH6tCCiRj4ktC0LulS7dEC
         TfLHhjn2Xj+uP+vB328qoKCBujexyUv2f9+M98Si0bIqC0NukcFpMHR35JIbVqveX/9z
         GRJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987358; x=1797592158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=WKOXiPl9TZaBl7RJ4IU/1ueB2YCFAN7UR8o1/k6hcgMxhW2GbhVUehLPE4ldvepFAm
         0QtxbQD1vUoj0KF0ROpdgOch9iaV/VPlQwWyJ21tpKkACkKmZY6cBN2r6K7u2KeniEdj
         HTxTjLpVmutCAzWngdkCyCn/YsbX8CGlCWjU6Cx/AVWRMq3sHd7Q6cJ0g6Rdu87GfwrS
         q2FfrKKZdezHfZoPtPfuQxmyOiYDGkLAjqjne5+VmGxmSqDhUPndtrKSZIi39/pWS6s9
         426KPPhRNduDAyqUbWSC1zxFewS8UvXFWrubNFn7RVTf3Y2R64W7+3F2J5sJgvBynoNq
         wa0w==
X-Forwarded-Encrypted: i=1; AL+hErH24hfHbiY17Lv4/sst6LNl7rckTLNul/fR56x71/75nSszKXhXmKZx12ek4bbgPN9ayn6ts1yl3/q0SL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoo8bacoDAFYjU3XQLSAF3YJP65S6ZG49aWbVPDOdCDUlQmtLp
	sqREJQg2H2WUUIZuGzWOmfru2AtArX9pMBB/0ZGoB73h1VfBUsFTjtQv
X-Gm-Gg: AZFdTZeJQmjYLLrngx2JlIuaUN9lsEx1OLP6m7DcbFi5VGRUSTGLqp8WyggI7zRs+DP
	vjzsegJG3S3BzGaB1/xWQQw6MshPWdSk758riQHvhtqBmrpsw3WybL1lYv3wuW2bBvKbSEtmN8T
	NQx8TAOILxg55L6v1jClJ4csbcvydFv8L2z0WdSBH/eJajtzeOScZkPJrRB5xXHp4gHB4F/YFfP
	i0DplxdpLUwIADe/wnVk/9mvHKKHIXclUbjCYbGIwG8+nh2WsFGUEppbE1XJLu7T9ANmEM80D8i
	1R/JHueMSOilBcmILgvF3Gn9byd931gwFNk/USXslVlCZfGuR1Vtn0eClTxX2wyQ9z4wCYgzU+Z
	fVlWQ3FEXK+hT5Yae/aB6ABcPMprnw3A5ADKNEF70tM4mU7ylTalX4q9GHro8pN6uTxLDKzfvEO
	UK35jqHjQuLMXJevIDSclHE7/rX8Rhnrsxae4K4dimRs1tZryp4cJuOfc4pL++L9u/wD5o7QtX1
	OH2/dWiTe9l+00Y3l5Srkt2/jxpxWJSa7aO49ZaWmfk771MS3fSv8HuGFa9KHPlNLLQcJ5cGHuH
	o1CQxsSA5cH8yLvaC8MKTh3XYjMcVowHUmaex8e8Sj2a9yFm0NBQzr6iqorhg8gSGf2Wmzrx8OP
	vahQdTnHeNLColumy/tzFpbJsatwMEWBCECFxGqRUp+2GFWNA
X-Received: by 2002:a05:7300:6ca8:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-389e36aeff1mr1924423eec.38.1796987358272;
        Fri, 11 Dec 2026 03:09:18 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:2ed2:6e68:e959:a3ff])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf8dsm4784494eec.4.2026.12.11.03.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:09:17 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Fri, 11 Dec 2026 08:09:02 -0300
Message-ID: <20261211110903.39412-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org> <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com> <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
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

Hi Alastair,

On Fri, Dec 11, 2026 at 09:17:38PM +1100, Alastair D'Silva wrote:
> Thanks, I have rebased v3 onto your v4 PHY series and kept the
> standalone "allwinner,sun60i-a733-usb-phy" compatible with the three
> clocks.

Thanks for the rebase, and sorry for the noise. I was testing
against Enzo's v3, which still used three interrupt cells.
Good to know v7 passes without warnings.

Thanks,
Vinicius
