Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739757;
	b=yNNi2UJykelkw6k1O/gOq0d+2fW7K4ggf1dVewScPaJ7ojx1E7xw/PEqtKVvjzt/Zwqp
	 Ym9q8jCyEuh6z6vYXDJmP1PmvJPfGeB/CGRMimzMPMjnXQVbUpgR4XwoXg6dKoKkFvlNm
	 8G7o2cd9ztEP6PfzyUEUadOB4R1aCG8vpD1LBP4fOJl1HBkEFxoWt1oF/puZWbZdOaHC/
	 dA33guFj5PFLrKiu+UtKrVfuvKvOyu+2UDwYbKmhGKmB4q1XAx3ERvgevG5R1OVO/neyJ
	 zXKkKTQuDBiuxccg7BSFOBFY+9z4DzzDFkmTKv1TYQOPIU2QFVC2qwgMIAAjoX5jDRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739757;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=VStTQI9tqGb9dh0NODIIkiybvwFHmuPe42Wk2mhIbuw=;
	b=0WTf6zZJPtIYVTSPvOsjCjbWf5HQp24IUOOgiCaIbuMpBpiYSNmFT9DQ9QcZkosg1+Z5
	 ybmmy/P+Zmq8/Qwuc3iDLKr9TdNhBSbwXpOxCYlcRZN0tJDUO7WTwcvguiJ31+kpH5idz
	 ksfpyFUsOCqpxF1bwn/7Mr4Mp7/62keymOugPHr3zo3c7xsjnlLpwZC6eAmAyA9hnUiFb
	 /M9PVM7tN9zlzMf1aRtCWmmkSiUjdiQoGPRXR+bQC9J6XSXnn77D2YOesRq0VC1cVEsMK
	 Z5WqZ2ge8hXOP4bbrUDakR+4E3gse1K4tuR/HZ/7lFJxaqWnTGBREHyXAg1+ZF2GStQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=SfTmG2OT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sNBj1prO;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5622606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5622606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=SfTmG2OT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sNBj1prO
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id CDBF91380311
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:22:35 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 09:22:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796739750;
	 x=1796743350; bh=VStTQI9tqGb9dh0NODIIkiybvwFHmuPe42Wk2mhIbuw=; b=
	SfTmG2OTDHRGh+HWpbSUvV+PFuIr1w97xQD0cY5ij/Br67egvS7355dV09TCOqLn
	UY7C68i7rJR4+Ki3Tv0+kjDHO7QdIRY9OCPnoUg8KCeZIOObxnwDUbdYB2nHiCKL
	eYNyaoKc2X3PCBsInWN6aSkIkRmLpK3BQzQnUgK/IVgo6iColZpLl7Z5EYgEbOzS
	qktCWu69b8D6n63veQw71l7oVk/Az2sJzRoZGhgyvRBn+IYa2Sc3JgWb8MRuSieK
	eUWPBNRvzwRNiyEEHHXwmu22GRoPRXeDcFG+4NbEyVMeQrXsHM4ZYc6m2Lsq/Usr
	SULDNJRhBoRsgPp8lNhHgg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796739750; x=
	1796743350; bh=VStTQI9tqGb9dh0NODIIkiybvwFHmuPe42Wk2mhIbuw=; b=s
	NBj1prO0Rkup6WOnML1vYNILAtxyhMZppy75t2qdFccPTF2ZkjpMgCC7BsCcjXvh
	zhpatg0piCk3RUDqESYaTLCvLfdifa+CWYOqot1stzkqeOpS2lhmdjnWunvv4gSr
	9Qa7AG+EjpBsbGNvVZG0EIRdM+NZAPr2fjGVG1w5Xd1Fd3hjfRN+BiXWUQkH+BgF
	/Wp9PgzefsiarbG8qgNeMziU/B+6tWfDzIiXaVG58WL7J1y6uF1l2ejXvyGEOpgz
	bLJQ55IuGRk6gxCJdfL1jMvKKxWXSSLbT0mvdmytlZXSdipKfyGn+o1O0OJVUS+h
	cV/hHLsSWq3GoTiXuLkPw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796739750; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NngrNOTFRpXbgAo3F7Ww9EP8WBadDPJEQyyDldP5v2g2IEd
	FPK0C3UR7ybg3nXiT+yfFrYZ9eN7zbYXbRc5MtWvglD+FBJ42oBoNUyMvZtVIefL
	CaexhQk2LtN86T+pkLoJfh9WOhdiMU/ZMvIf6fknmlAIX65bIF5akYzad/qzIAsm
	OB22I28Posz41cSelAjDSGNYwm8h9+9hb/n6YNdYHf+w8J0ZXC9r/Ewu8BCSFqW6
	6zu6SjXpPagKrT50w/SHujK1jJ2QjQ9P7Nrtcm1lXukljcwyBqbl4y0i5mD4ZJSs
	p49UdXh5FCSi57Lwli/83D4siXp5JjLG4iuiG6Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iNFH5gxknUzCDkXjuyRi5wpSixATMbZcguQsnfMMzAw=:PxFn9JnfRc3eUTt8na51w4IrHSRIysWjWZZVwY5SZS0=;
X-ME-Sender: <xms:ohIYay9yp8ZRAs5rM3L-lF1HrH8U86MkuLVULRdIAe45nVS8vkp8TA>
    <xme:ohIYa9irxOaQYNsFnH2NGBCqAimpKYrqhxzcon85CUWAEUN24r1Q3pPEFLo1TabNS
    9nkmmXGhNBqqSPI9MjkxjhmLvwsDY4khksv1kBcE89ROQWFJFJjJ_qq>
X-ME-Proxy-Cause: dmFkZTEXc9QdNyJsCfsoMh+l3BzWzMyv9LGZZ7k+BpjKvHdCPmTyPsKiDzotJz1cyRKCDR
    uCAnQHCPQUV3esq0Y6Ho+1BwsjCTK8OdQqJOV8ZuJm8Ti2xKIubflv6LIgReTMa39/iZKt
    NmsOOuuiJiqCMx7as4zhyCEO1fE68/UpjTq6ft4NCzvt0EOl9t7rMXsSf9W4D1FJZi2Bl8
    D7OFKEdPfi0KXZfl4wxKVKZIsFrt9UUtk62mGIrcM5E6/dHSNvRcTxUVPLVmJ24EtM/Nvo
    Km4r0GXvZUlJjZWgMgmtiD50sUGu5BjZ1Ud3pqia040Cy1PsciDQd1RCdTzrmBT25O9aqm
    pZS5eUmiuPi5FagvgLEHIE8zgRljTo8g2jQ8VKcVzEpvr/updBYCdlzOwo/XVOcB8xvvJq
    qL12M88k3alfpfNWMe/ogUZMyd7TvVuttCPCzlLaNOhDAfZsTugL3vJ3u1U2hbh3VnieAm
    iCHbk6utsEDsJLjiIMPwdJB/jIFYm40G561Dr64xnly12MX3q/wWSQ/Qg3+jG9yOvn76V4
    OEcjNB+vMDazi8a0n3er+sEl7YH/YaLsmiJ2PuxP6zVlbXy9ISwHqg6SIf+jimRg0ijUFV
    CBPv3lXF51zx29TgP9k++Po9TPA0DW2YVmpsE4YxOTS/avc7XckLG2qnv3Tw
X-ME-Proxy: <xmx:pRIYa3UL9WekuyGdeNSd9SfFO7f6wqOKsgEs40l_qIqlPy09y6_blA>
    <xmx:pRIYa3vQe5zbkbQfC_z_oOsciaNIqYqYUP4yOCGeV91tbN2keZiByw>
    <xmx:pRIYay5UA4P0loxOzUy8-g2a5t8_4_qbyoO5566FErscV9zQgwO4VQ>
    <xmx:pRIYaySq3pZAp7M7Q9ajK_WkTWp06ohbU5dNY3CgUKnm5YzUUJePWQ>
    <xmx:phIYa4Kl7LDwDzxx0L47EL37XdlHzeAkIRnbtnM3O5c9s_0q6rwqjK3U>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C3B0CF8009C; Tue,  8 Dec 2026 09:22:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AKtIxnh2bvN-
Date: Tue, 08 Dec 2026 15:22:06 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Ulf Hansson" <ulf.hansson@oss.qualcomm.com>
Cc: "Geert Uytterhoeven" <geert@kernel.org>, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 "Danilo Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>,
 "Saravana Kannan" <saravanak@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 driver-core@lists.linux.dev
Message-Id: <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
In-Reply-To: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending
 sync_state
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Ulf,

Thanks for the update!

On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> The message that is printed when a supplier is waiting for a pending
> consumer may in some cases be misleading. More precisely, when a supplier
> represents multiple providers that share the same OF node, one expects that
> it's the provider's device name that is printed, rather than the supplier's

... the actual provider's device name ...?

> device name.

... than the first provider's device name?

> Unfortunately fixing this accordingly isn't straightforward, as we don't
> know the provider's device at this point. Instead, let's improve the
> situation by printing the supplier's fwnode, this should at least avoid the
> confusion.
>
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> ---
>
> Changes in v2:
> 	- Moved to fwnode instead. - Saravana.
> 	- Updated commit message and added Saravana's reviewed-by.
>
> Geert, I didn't pick up your tested-by as the patch is now using fwnode instead
> of the the OF node. If possible, please re-test.

Same result as v1:
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
