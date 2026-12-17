Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528002;
	b=zaDzPAkP8urx9Co/EW2J+Z0CO0Gsy/+MoRSu4cfuEQx+3/HhLTBLxFZ3vmLook5/XuOU
	 3MD/D1mYma9SHN7Cn9XOBAr/WrhjX80DEZQRRAgbxtnuwzYHMdJ6tkSygqpVklROKN0l6
	 IoLaq0zOc3yqyrGu4bx+Pfa9hm5coJw+BIMIdCIUwtLPd6rzDPocn103z5WfQSMHj9N58
	 HQdc9dHZnYz1FXKG8ynjW2ec1Rc2nSCCRJK6rAI1I1HrEhx7p/qE3A0WGW/FHsKEqg/87
	 MaANM8uIoGAaXwqltt7LomvhTSDYLD16ow+7zjUfJnFLAdaLlRk4Zj59VbkF1eBOtgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=L4raDNvx6gP00YNMeLbZq0FcDcWdW8QX5kTYvCpWVpk=;
	b=X5+ha7Rk0/I1j4cgoH1+NMT8PBbuKGNmJzk40zdW4qer3gzGn84xy9JW/Z3xCJkwzImk
	 TqbFtKA2vbdDIiDbmbkfpQbc8YUYnVD+N/YwJEDOtujrOh9tY41Mg94jUz3UT7inUaUah
	 /Z5xug7Z49AzBbGZYfOXvZoKMIshHJuVBKDhCkj4sYSue4sWcQmrIunUydKyvcdq4LrU5
	 Beu1wQsfDghEywyC2RGWu1G8GDdip0mhOqGszxUN/9ixbYgOTCeIciJ1NmdpTC24W5FJf
	 GzUMAWz4xSUHBgY4W1cf6dCOZL9RLyC10Czy/j69cLLg5BnlaOfgWY2DUUHpLqW/FWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QCNy0UFo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4973B606A31D;
	Thu, 17 Dec 2026 17:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4973B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QCNy0UFo
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 38CB7202965;
	Thu, 17 Dec 2026 18:19:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797527995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=L4raDNvx6gP00YNMeLbZq0FcDcWdW8QX5kTYvCpWVpk=;
	b=QCNy0UFoWR2pmrKHJBxmrtrAhgbITRNLDQQEs2swLQ8U7B+Hb5a34WD/79MEdn0qWpf1pR
	NJTXPysjyrMlpK0SmFEd6pxeBPFDCcRqrfPHJj3U3JtwwXOKXozYk93nzKmsY76ix16w6K
	X5k6D+ib2ZkRqweNo/+EfP/6lT2Ri3n9H8p9oI/XfyrFj8/zupAEEYmMLgPnm9kgBufL0D
	BmBwxawDH/iwlXa2ZjQxeRHArT1UZF23GC3ABwLN+a17r0t+ft0JjJte+v7wO3gth0nyCw
	sUAdDsm1fKFuhmWO5FnLMpM73oDTfjsyCswuM/Ml8OHMWXgD9xtsJy/W8mXVzA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797527995; a=rsa-sha256;
	cv=none;
	b=FZvkSMks5q/U8VccI5lVmiaP/h7w5EALPhU7/3gttIVYU065F1x1IPkH2EeFef12hld4S/
	g/Dnblmd51nbyx8HcqOKQozTray4hnph4fK0gZBUCD+/dXaYN/c1PIMe5aQiYEMWS/dL1E
	FBUgm3xee2McYrrNJT2U8ingXpbWX60ya/FVsp5hFBFVfB2XqtCMDf21DVEKYPCG/XUcg1
	k0QQ2HaMs1wG0ZIiOzHf2CgZ9U/09Fy5RgJ6VOttQyDyKuWQDpURyBwFq5c/4x+x8C0l5y
	3RzReD0D6GsrvcoxU8ikIFM9Ui2+0Qr0y4B28xjeoawm1ad4oDcUdEAhh06qjg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797527995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=L4raDNvx6gP00YNMeLbZq0FcDcWdW8QX5kTYvCpWVpk=;
	b=ed7QASZPvr/ZJiLMoHUEZuAUtjkFSsbXbzZsSQ1j780Ol4VjSUrPE8KrLIuDK2wqH0uM0I
	hW/OOIsLjg7LcdZRHNdAyT/lyW0vFYDWd9gMvf+GtDCWkIh9XuyLYh0HzJyHyjcFoHjQGA
	mIhEB5hmSwp5YZ+jCvJJMyrBsh6xBaWf072L9saGvqvtvjyVXS4awAwksEkLj8Jtthwj95
	278ntEEGBvTcpTviM7jbnAMUoxFdan2Gc1fHgsKwe/yLVhtbST99LhlPjouAoRztFG4n5I
	oHf36KljLLQtQAFRbDsXhZFALozWyvwv6Fh4ykxJOXR41HveC6tlzcl5kXZSZQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 1D7761BFABC; Thu, 17 Dec 2026 18:19:55 +0100 (CET)
Date: Thu, 17 Dec 2026 18:19:55 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 4/4] net: pse-pd: pd692x0: restore the firmware state
 when prepare fails
Message-ID: <ayQZu5FKwHrm1Nn6@pengutronix.de>
References: <20261212203813.2704048-1-github@szelinsky.de>
 <20261212203813.2704048-5-github@szelinsky.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212203813.2704048-5-github@szelinsky.de>

On Sat, Dec 12, 2026 at 09:38:13PM +0100, Carlo Szelinsky wrote:
> pd692x0_fw_prepare() sets fw_state to PD692X0_FW_PREPARE. If sending
> "ENTR" or the download command fails, it returns without setting the
> old state back. The firmware upload core does not call cleanup after a
> failed prepare. So the driver stays in the "update in progress" state,
> and every op that talks to the controller returns -EBUSY until an
> update succeeds or the driver is probed again.
>
> With broken firmware it is worse: the next update sees PREPARE instead
> of BROKEN and sends the download command instead of "ENTR". The broken
> firmware most likely cannot handle it, so the later updates fail too.
>
> The download command error path does not reset the controller first,
> as the "TPE" timeout path does. That reset sends the bootloader "RST",
> which a controller still in normal mode does not expect. If the reply
> to the download command was lost but the controller did enter the
> bootloader, the ops now send normal commands to the bootloader. This
> patch does not handle that case.
>
> Set the old state back on these errors too.
>
> Fixes: 9a9938451890 ("net: pse-pd: Add PD692x0 PSE controller driver")
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>

Looks plausible

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>

> Kory, can you check the case in the third paragraph? Should the
> download command error path reset the controller anyway? I do not have
> the hardware to check.

Yes, it will be very good to test in on real HW :)

