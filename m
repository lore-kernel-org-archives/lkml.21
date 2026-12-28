Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.143.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441464;
	b=CM90rF7EZyKZiHdviar9Q3KKLHDAHp7pHnsndWjX26ttUdRGHdHvnZbZPk++nxJSbxMB
	 1DhDaYftzK4UN7IdAwoQwuqi8nvvS2egY4dWDoCfkCHs52BSnAk/vhPDjncSPteZ/peq6
	 4O90C9IAYFJMIMnpxMHYEukW2es5cFf2LQYyj2qQ8WkeFlc7NCalsZ8hFO5d33JCwPgJJ
	 D5eJoCEMrOtxPCkn3ok7bMfB/nOFkV0wmyVBe2xQgHn4nUSQYfweIZ3JmuJO/WFBPBPJ+
	 HYe3ISJjiDeYp0iS+PflixovR2EnOVxD8ZiLjM+8IE9v5zlg2o+yJx/p7q1ECJaPp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441464;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wbAjpEQN4CqpIgfUYHA99IcLlTA7Kc9HRtWF7/JWAvM=;
	b=39oMXfBDf49Rfce9Js4coI8qGvDIj5QdIBNerHXxQ9z7DROj8wLzTSid7jutEeGh3NsD
	 MUOhWIUfXGzsQYjegH6kPhVixV6e30pWZyaD6400nceqXQRf3sq4spbTOkUX/RlMReKQ5
	 9s25CM/ifNHOSGREqCcM7bs7MGSsRFkBEQJIF3j6676ftN9z08J+nb84AlwzVz4wkKL2/
	 6vLpPKLQjeuXnnaNP08Yxa1sG5Uu1fKGCMsZy32zvkzSWxBEozE34VhYRQSIOLJ5yJn8R
	 P/BoentjpuoBy1cLxe06j4YgEjrSi2BUJSryHaWMsQvXoa0y7+MAqsvC1GoyZ6o4qoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=x14.nl;
	spf=pass smtp.mailfrom=x14.nl;
	dkim=pass header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=N19PBuB9;
	arc=none smtp.remote-ip=5.75.143.220
Received: from zerosum.x14.nl (zerosum.x14.nl [5.75.143.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F47606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=x14.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=x14.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=N19PBuB9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=x14.nl; s=zerosum;
	t=1798441454; bh=T22iWfoLVaAfXM5iUUYrQ+l7TTzMyVMwb260z54xZ5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=N19PBuB9ViOQhmDhqjsvhR/uXCkfsOzV/cEZiambj3Wyne8i7FFFMbdtq1GKW0ls3
	 U3c0sQs7bovzo2iNe4w5TN+BIUGJVuV1dWAUtVhIUoe8YMB6H0CrLt/RyCZPz10JM1
	 DsymlsWv7oKAm/Rxmr30DTaXCQ80bxktLLDAQeCYRbJLygR9ajGO9PZUFMDP5RdhqX
	 W0+c7HiOU8wZzBLezZnesUTd1A4ZhP5JK7HwyuCBYoeD+uXdlvSas4NfS1ESYGrMoB
	 CQqcl/Gt1ldTZKbc96b2aqK75ZEER+4xO11zX+FtlZS2ufROYr1Z2xjhKtD08sNc3T
	 kaFvLi2EyL2hQ==
Received: by zerosum.x14.nl (Postfix, from userid 0)
	id C3435DD9BF; Mon, 28 Dec 2026 07:04:14 +0000 (UTC)
From: "Michiel W. Beijen" <mb@x14.nl>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: "Michiel W. Beijen" <mb@x14.nl>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] phy: starfive: jh7110-inno-hdmi: Fractional pixel clock fixes
Date: Mon, 28 Dec 2026 08:04:03 +0100
Message-ID: <20261228070406.3306097-1-mb@x14.nl>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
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

Hi Michal,

I own a VisionFive 2 Lite board, tested your PHY v8 patch set and ran
into two things, here are patches:

The first is a bug in the series. A pixel clock that runs the pre-PLL in
fractional mode makes my monitor drop the link every five seconds or so.
That includes 1920x1080@59.94 which you included. Integer rates such as
148.5 and 241.5 MHz are fine. The StarFive vendor driver always sets bit
7 of register 0x1a2, setting this fixes it for me. Unfortunately I don't
know what that bit really does, since bit 6 already keeps spread
spectrum disabled. Do you or Hal have documentation for it?

The second lets the PHY compute the pre-PLL settings for rates that
aren't in the table, from 87.5 to 297 MHz. That brings back
3440x1440@50 at 266.58 MHz, the resolution I need for my display, which
the monolithic driver could do.

Feel free to squash either of them into your next version, whatever is
easiest for you.

I wrote these with Claude Code support. It compared your PHY
code with the vendor driver, proposed both changes and wrote the
commit messages, and I tested every step on the board: first the
fallback, which failed to lock with the dividers of the fractional
table entries (24x VCO), then the 8x/16x dividers, then the flicker
fix after narrowing it down to fractional mode with the modes above.

Thanks!
Michiel

Michiel W. Beijen (2):
  phy: starfive: jh7110-inno-hdmi: Fix fractional pixel clocks
  phy: starfive: jh7110-inno-hdmi: Compute rates missing from the table

 drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 105 +++++++++++++++++---
 1 file changed, 91 insertions(+), 14 deletions(-)

-- 
2.47.3

