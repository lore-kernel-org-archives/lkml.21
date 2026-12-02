Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247625;
	b=vSdJZAwwueOQbyXBkRXd84VSyb+6D+yCkpDT+hZmnqF42qZseLAdmFyl5nGlNsfY/T0K
	 BFHnIGkl5DcovR8k5UntRTk0pZ0s3bmj6uYd9rMYf0Ywx+R8Fq/q/TOq68dPnRcvP6TqN
	 rgBQkeUH6FS4VA3vwjhSitloo1jaRKz3t6rvJLFGJkyWaQjXSZ1BEz+SVel/1cXOuHgdM
	 I9UCYimf2XQZgC+/y6Q/eo3vsmzyzhHgef1/ZaDL3ya3zBFEdnqKxIQ1595YQ4CH4xWGR
	 vdHW+vUHtFAJCCW9yOorhFz9fxnOUgniSAtEXJncYH87da61piO23gE7vzu9Z3jGnig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
	b=NFYvQtXJVRFRjqZMulPXvnEuNAIwUTZYz1PnNktbR+E9lZMxR5dKaQpv03uCtRjxZ0Fl
	 J0IXPB5KtRFeS4CB5ASmtOG4Wi+IbtsFNAOkB/3rihieq8CGKT356cub/ZaI1lRtd6KsO
	 0ActuH53XvAUB2Met1vLCNnTcWz1Y3k1CBNP35yEbjmO0uPewbCgUdtaY9VFStaoK35S7
	 BVVJiv5uetAvVDn0sC9M97BpcXWQozyNJhiU7iFduV5VHG1wcsRxRyXJLJFLHr7V2tnDk
	 d3iObM1XNadgi2DVT/QD/mmih7VPsUMjpddXqyB1WU8av91LgwwhH+CkuS/7b7Ij1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfCLUwaU;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB862606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB862606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfCLUwaU
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so8375092f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796247623; x=1796852423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
        b=YfCLUwaU+lEgskh4lCJP3L24tNedAa+MaWyQxs/LnmbtWkmTO6lXiwliXx2TquLoiS
         HVE47mQdY55MjFW9NF+kJZORizmMuJjMJtoqFirT+m4brLWRuANAm7fWMVARAV7ofp0O
         6C1kW6/Vk0qS94EPCj+/3a2BEorwc6qKHy/a86/8TCefpMWXAb1hIm7LNIRqqV1aa2CW
         MZNqC34d1HIqdnOjzM7ZPWsXwy3BM1xDL0CGvHHssvcewAM3SO1nursogsLJOqDK8+eF
         4rgPRSqKpH0XlVIRaAsO9GgUOP1ZCW+8F2p+q7oRqYuOLbd7jmU6J8wqLCaOXbhUeGRt
         UDeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247623; x=1796852423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
        b=ipfUCyjaO6T2DXjRBdK7fN19QGhu7T4yuIMCbiWWuAE36xfUSbHqnj46AJw3Xv03/8
         se8mdeU7CkM7srzV2GX9Fngim3kfbYJ0n3EpWxvvtXrC9YYYDG4fs42FhCBxAXZKrCpK
         UK16tjoINUXqjazyj2gqyglcKL/OvyL9o2S6IWbV8YX0l/aXQ9di7MALJksDEbpafkEq
         1YI5NuGWeVdECxulA+AnUAlxNqiqFId8m7YpUqZOip4sAiMElYdDFY721i5ituo4Z7tI
         I0N1IXyGQeqGLKePCwXlYX30FqP/s6HWAlmg3irj+v4+PqqlUWePRgfHE/ApZRXkDKgV
         kwxg==
X-Forwarded-Encrypted: i=1; AL+hErGtfwUHsPpw3uhTQROgWjz6KEkAQBg8wcuxIpKxs9Oo8G3oKFJn27xCihE3sDAxevug/tw0jcQ1g1x6BfU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pTEsF6anaK9vKbFbQcISBWY7ms6rJpC0wg4eQZShXwT1UWjpD
	c3tnvQfHU2SngvjvpG6LR8YQe5bFGnPpIyUZ+SD4M5yUB36a993BvcYk
X-Gm-Gg: AZFdTZca3GMB4oNdlkacc6v3RKHF+FAeicxYAlKmXX4w/kjQRXfXS0QJgh03rkYOURF
	1YuO2JalYV44cX/ZHYKvyHERT6dNo2o70kGMFfMqclJ4E0RdolMaTZCdHrNLXthHqUGWms9iLa9
	ZXJc/BSUQ7i9bEHzOvxlHreekddbvluB4sh7oWFSYAlcLXg7oFRGcKYIFZeOu5SqSx4Eok0A1ND
	x0o3w9Ym/EvAdwyyBnijQ4ya4vYQV8doKPFrv3Vt9nyHz+SHAXmS079lLOYEK6nm/9Q0IVNh0cu
	6q7t15/V9a7/tujfGBRBVgo7FTL+I2wV3YeqXcm3x6jLnPti7LQ9lc55/oKu8+zUJCLJan70lsy
	2DQkxfcxr4J8QK/k9lsZNFwC33pKACUYsN96tYSXPfiih3Ur89pp3xeLT91lki8ZhWCbXIt7EdY
	k3QFxpfRJ0+7ekHpa/6NR86yXsjVeIWGkpnR+ayq9lhv6g9qnuF5CGYyGphfa/Fuwiv5I7MG0H9
	2Tg4r2aNmQ+yeb5ztSZH+f2V0kjzez2XJOczl9mFxKRpxGvK1NJkK7EFZCYxtXBX77SyRvgy/iQ
	EvMZeWLiUKU9Wo4vmlMaFbV9nTSi5TNuo+fwnipP61QRPBOb7oZaaHIIx+FhsZ+xsWXyzZB3674
	WrnnPtyix30uY2eDbrytYxmvpma7wL7XvZvjZvx3tTs9UP3K4sKVctSfsuTe8/BrrdkyTAw/eLG
	t1OZ0gKWcs0CtF
X-Received: by 2002:a05:6000:4b1e:b0:493:2eb8:e7fb with SMTP id ffacd0b85a97d-4abb6930039mr73770325f8f.41.1796247623128;
        Wed, 02 Dec 2026 13:40:23 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm82276990f8f.31.2026.12.02.13.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:40:22 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Ripard <mripard@kernel.org>,
	Frank Oltmanns <frank@oltmanns.dev>,
	linux-clk@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate divisions
Date: Wed,  2 Dec 2026 22:40:20 +0100
Message-ID: <20261202214021.3034412-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261118162237.1664352-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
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

Hi,

Gentle ping on this follow-up to e9d9dae0d248 ("clk: sunxi-ng: nkm:
avoid 32-bit overflow in rate calculations"), now in sunxi clk-for-7.5.
It still applies as is on sunxi/for-next.

Thanks,
Romain
