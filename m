Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012092;
	b=YnrxLSpEMXCRo6bvrJitkDllAfQXXfbQryEdEkn5vq6ZyvKBmlioDGYw1yt3dOtuUzL2
	 Z4TvniYXYVkSXrmEJlSJXHv29WDHVb7vEbKPVc/ng8QQtAQIx6uKEe7VW3k/mBfMDCvak
	 p/rQgmDOvyNWufkzqrsy6z+CCm3ziDFz19Il5FziVsGzj8Q+wKkHoij6tGZkzAy1rwnxL
	 NBkRzOw3/rLhwwY2pUB3+XboKG2oJyBy447Rc6f5xl05SuaLN9zWG/XFDECA5KFOfGhO8
	 pnrUoU0y2to50J8LZVPyCysv4fvazgitKvX1V7jj2BqZ01c9QLOTwqjJm3dm03U6pUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012092;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hC6r2X+5K9piE+5ORY8u1PonXC7nslSDdvknpkwShHM=;
	b=OOZviSfqVtc3V77ANxJPb6JebfqV4zjAQPHNIpGum+MMM61mTd3C8AFWr7w6f5K9wti0
	 EzQVUy5Ul3x5zA9kOmk2bV89FcsWxkVhAFOYBOy4TiD+rgmnk0IkXn4Ol4xfF+jRYSfy9
	 Mkdra6ij/4hoVudw34IcGHGKbPelViA/zCN9j/FrQ+x586phSS9jKrpFoLKhuZ4HPVZOr
	 Siqw9PZXN33D+5aVLqJvzhSvdGJPq5x3ALVumMsvAuC//syWQI0aPDgQAaJ5F6PAveIgL
	 sW3cZqOFJm2yYAsZJkawTZ66RQZQKR1uaUprjeqf5JTkEdZlEXwFNTPqbIIRZTwBrXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIo9fRQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DE5606A31A;
	Wed, 23 Dec 2026 07:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIo9fRQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25DBA1F000D9;
	Wed, 23 Dec 2026 07:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012092;
	bh=hC6r2X+5K9piE+5ORY8u1PonXC7nslSDdvknpkwShHM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GIo9fRQVexSxb3Rfcui5bmNtb7xZSsHfzGdtAxwrEl4bVCtvl7IYaFzIwoKGylbTQ
	 H9uND50zbRexQUOTDUq4FezNUtHiv6iftAPZODdaCg1IPRqjkyVSfOvMJ3DEP2JKG5
	 ZPLnXGkUxJrrw4aOeeazxOKlllh8+wn0Z65nEyRIL77+ftijmKL8mCs4HqKAB/18c8
	 LY3KZj1bf9/cU6skqlBWP+CanI8Ui8/CqrcfRDOP+EnyMsj0peTSdXFQ5MbqQ0tIji
	 zj4L4qwcdbxMS7CE1n8KBxFBAb4dgaqDGxWBFZoKaAVD3vz27SYYNcArB0nRM0RZru
	 wLYgk3OsH2QYQ==
Subject: Re: [PATCH net v2 01/13] net: ftgmac100: Program AST2600 TM register
 in ftgmac100_init_hw()
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:10 +0000
Message-ID: <179801209067.179043.7696626707497671758@kernel.org>
In-Reply-To: <20261219070147.2228631-2-william@wkennington.com>
References: <20261219070147.2228631-2-william@wkennington.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message and the Fixes: tag point to different
  causes, and that affects which stable kernels get the fix.

--

net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()

This patch moves the AST2600 FTGMAC100_TM_DEFAULT write from
ftgmac100_probe() into ftgmac100_init_hw(). With that change the TM
register (MAC58) gets programmed again after the SCU reset that
ftgmac100_reset_and_config_mac() does on Aspeed RMII interfaces.

> When
> ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
> RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
> reverts to 0.

[ ... ]

> it is programmed once on open and reliably restored after every SCU or
> MAC reset.
>
> Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")

[Severity: Medium]

Is af350ee72e9d the right Fixes: target here?

The commit message says the SCU reset is what clears TM. However, a
comment in ftgmac100_reset_mac() says the MAC soft reset clears all
registers:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_reset_mac() {
	/* NOTE: reset clears all registers */
	iowrite32(maccr, priv->base + FTGMAC100_OFFSET_MACCR);
	iowrite32(maccr | FTGMAC100_MACCR_SW_RST,
		  priv->base + FTGMAC100_OFFSET_MACCR);
    ...
}

In ftgmac100_reset_and_config_mac(), only the SCU reset is limited to
is_aspeed with PHY_INTERFACE_MODE_RMII. The SW_RST is issued twice on
every call, whatever the interface mode:

	/* The doc says reset twice with 10us interval */
	if (ftgmac100_reset_mac(priv, maccr))
		return -EIO;
	usleep_range(10, 1000);
	return ftgmac100_reset_mac(priv, maccr);

This runs from ftgmac100_open() and from ftgmac100_reset(), before
ftgmac100_init_hw() is called.

Suppose SW_RST also clears MAC58. Then the probe-time TM write has been
lost on the first open of every AST2600 port, RGMII as well as RMII.
That would be true since commit 137d23cea1c0 ("net: ftgmac100: Fix
Aspeed ast2600 TX hang issue") added the write.

In that case, should the Fixes: tag point at 137d23cea1c0 instead? As
it stands, stable kernels that have 137d23cea1c0 but not af350ee72e9d
would not get this fix.

If SW_RST leaves MAC58 alone, the Fixes: tag is right. The "or MAC
reset" wording would then claim more than the patch actually fixes.

The code change looks correct either way. Could the commit message say
which reset actually clears TM, with the Fixes: tag set to match?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com
