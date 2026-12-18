Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558388;
	b=2+M8OHiiHGUys09vw3hwtNuSkDRGRkPMtMLL8DPxZjQBqIOnOGs887YMHty34WhaBGYl
	 i/SIeJFJm425Xrg87eczxnRsgqWy58O+h/ykEDn0OyRDRLb3Mir/GmZ2xdJRn+784kk2x
	 tTVpbDaslO3LT2h6NL8T72XdFvilRwQhwB+u/yvtFYbDM+rNqEP9ZO5CYqrnnA4HZ/wf/
	 46suGmDLubUsBvjaUSp+028eI10oo1E0pjXT+2vVtQYEYKFuxoN9fWoiorvKQtWHzLug1
	 ECkJuLk2w8vMT9cmk0p2Bz1tD6KO0T61prSJuyRRv2q76ZTlKkM4RBFORY9LVVPHKcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558388;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ykKoaQRtd4SkNuiAYHjblkhXolflvpKrrCaCE28LMrQ=;
	b=z4/GL8PgznAY1fb8peFGSPwKJZRvnuhj37I1rUbHsRde9L3x39gycyK16lCm0lqPmYKW
	 58lJjP0TYG61LSRFrjBaxuEDEVBBVjzjt1Me2CYvgb1G45W3jrpGsEf1+gdPvifUGGfW8
	 DzK2WLwE2PwoC78gCVDKnme/owVXdiIFdO5DVf7KE7BpKAvnqYvK/N8fxjthQPyx4UmqU
	 IaZZ8glh3epDkbVGrQLLEf8cXJ0wcCX/HhE792bM6rgHhH7SGkrAAfsV+tGDj8fmSPPzT
	 QSL56iVa+SmyzBG4Q0Uc2tVE22cvrxMiG/7IXhp8k5I2XwjO4rcwKhKREMuMiUpxe9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/wc7ax8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4949D606A31D;
	Fri, 18 Dec 2026 01:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/wc7ax8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2151F000D9;
	Fri, 18 Dec 2026 01:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558387;
	bh=ykKoaQRtd4SkNuiAYHjblkhXolflvpKrrCaCE28LMrQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=V/wc7ax8QEG5SIfG2xJizDV06c6aRKbagNlHYyp4fAyo60NbyzImyRy8XcmENVML+
	 X/UW9uWSi7RhECbahxf67ZnsTrHyx34psCv4//RBcw+2b2zuGjQXOww1rLWl3/v+Y9
	 7pjtMHf7aWm+oJZXSq7lrn0vrexAN/g5R70J0vu+06dCFIXb6bz7XeT6pcqkPQVKQ0
	 GhEcdiwB6BkA1xh6qzKLYh8VLQw1fGrmeKhJTYA/iHXNPw65NY+4U9g/KYSlfIpixA
	 nvse8/dmS0IX672fJAwvzunWrGYT4das3VjyUQKZdcpe3ISsl4BJv2cU1XmXxdqu8W
	 GuEgC0wMe+s5A==
Date: Thu, 17 Dec 2026 17:46:26 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, lorenzo.bianconi@oss.qualcomm.com,
 hongmei.xu@oss.qualcomm.com, abhishek.chauhan@oss.qualcomm.com,
 sarosh.hasan@oss.qualcomm.com
Subject: Re: [PATCH net] net: stmmac: xgmac: fix RX split header length on
 multi-descriptor frames
Message-ID: <20261217174626.7d973dc3@kernel.org>
In-Reply-To: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
References: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 25 Nov 2026 11:25:31 -0800 Sagar Cheluvegowda wrote:
> dwxgmac2_get_rx_header_len() only reads the split header length (HL)
> from RDES2 when RDES3.L34T is non-zero. L34T, like all RDES3 status
> fields other than bits [31:28], is only valid on the last descriptor
> (LD set). HL, on the other hand, is only valid on the first descriptor
> (FD set), and the databook's "Header Length Availability in RDES2"
> table states that HL is available in RDES2[9:0] when FD=1 and LD=0,
> without any dependency on L34T.
> 
> A frame spans multiple descriptors when it is larger than the RX buffer
> size. This can happen at any MTU, as XGMAC_CORE_INIT_RX sets GPSLCE and
> WD with GPSL = XGMAC_JUMBO_LEN (16368), so the MAC accepts frames up to
> 16368 bytes while dma_buf_sz is only 1536 at an MTU of 1500.
> 
> For such a frame, the first descriptor has FD set and LD clear, and
> L34T is not valid there. When it reads as zero, hlen stays 0 and
> stmmac_rx_buf1_len() falls through to the rx_not_ls path, which counts
> buffer 1 as a full dma_buf_sz although it only holds the split header.
> The frame length accounting is then wrong and the skb is built with
> the wrong data.
> 
> Read HL whenever the first descriptor is not also the last one, and
> keep the L34T check for single-descriptor frames. Also return early
> when FD is not set, as HL is not defined there. The caller already
> ignores the header length for non-first descriptors, so this part
> does not change the current behaviour.

Applied, thanks!
