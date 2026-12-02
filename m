Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248068;
	b=A5ifbL1bmThYWKuwz3aJOtZVLtjJ0h6DsnGVevhH2PBJJ500wkqofMeCh2XK7lK31jKg
	 6q3WQzJDaQcOqySRf2zFf52kwCWJMBvewJHRoVn3WMycCYBpEz3zkNWn7vUizU3eBbN/1
	 caC31gkOm5Apl9eniOoFV1rXfbm1FWaxkH8MIsZwYf04RQLyCnpT+CquCMDY7Q6zzR+pW
	 RVo+G44L2Uovs1n1Fo1fkcbmHzHH8b9e0JSFaI2Il1tYFYIwY0OELLhe6ve60+b1e2QBG
	 y81XsCVr8xRVAMH6WDaEfWNvT3KnL+eknqbP+08131xyQ3xT0wMJ5TDUWxwjPofSaaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248068;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=0g9G6ee0XMc3eMt6MjaqQAHBKJPxGwzF9cwdXRsfyQU=;
	b=nuonqJlCkBY8h1LQtwe5jFk4v15sZRPpQJbvFh52UGnKhVb/Yxcm6JFE6IO9uzumFqD1
	 nIBhWqe44z8xuAo3aQwxXlr8c4h3B9OF2Q0zD1TPd/QHX98o2amC7MyyzlYUqRJ1oos7o
	 CUyyntMrcGq5Im/G2djH0BWftstveoFkFFcHEFcnwPS6C55CnZnxSo0Ef3QA5TPJr78NP
	 ZK2rNUQciIcb5WUaN0hR84PxIMAX5IlgaQuJGKsqQT7Xg4PneyyZWArwg9zngwKCaTpCT
	 qspC8+TuxslOiDwtt7tC7+qOjI/To/bqarYr8Xnsh/Sf+5RHNP0adfK9072iSqh+tQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UP77uiNu;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF56606A681
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF56606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UP77uiNu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CB1841A18F6;
	Wed,  2 Dec 2026 21:47:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8FC3B6075F;
	Wed,  2 Dec 2026 21:47:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E90C011EA1C0D;
	Wed, 02 Dec 2026 22:47:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248060; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=0g9G6ee0XMc3eMt6MjaqQAHBKJPxGwzF9cwdXRsfyQU=;
	b=UP77uiNu/fd0LBQ5c/PsbuZ5KeoorptFcmweZ6pU+W6FITfkKiiDfAfql3pwEooqpygUEv
	DHoi6BI9YNS0txrxpFlCMS6sjruRnYGkYoQeNcBOuFzEWevAhr7fltqxR5a8P/GyCFbkXV
	2puLcpMFeyX+bcVbUlyTqarxac7a8rIpUU64xXhEPkp6BEvi9+GGuUOSkQaRHYrfeEbDcj
	YHVyZnQlq0TpabmLUAb5AvCwfEFA4koU+ioG0TxPTdIBCNq8syROi4ccBimNKJcrXWAvL2
	FM59l78DF1VKwcOlgb7k0fRSl4wHXDGkDXHZcQRak4wUnGaudfuCbkSvc0M4bw==
Date: Wed, 2 Dec 2026 22:47:36 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Defa Li <defa.li@mediatek.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, wsd_upstream@mediatek.com,
	mingchang.jia@mediatek.com, yuhan.wei@mediatek.com,
	hao.lin@mediatek.com
Subject: Re: [PATCH] i3c: master: Disable slave events before RSTDAA
Message-ID: <179624804545.682275.2979161056608462752.b4-ty@b4>
References: <20261106062236.564607-1-defa.li@mediatek.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106062236.564607-1-defa.li@mediatek.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 06 Nov 2026 14:22:10 +0800, Defa Li wrote:
> Bus initialization sends RSTDAA before disabling slave events. A hot-join
> or other slave event may occur after RSTDAA and interfere with the
> following DISEC command or the remaining initialization.
> 
> Send broadcast DISEC before RSTDAA to disable SIR, master request, and
> hot-join events before resetting dynamic addresses. This prevents slave
> events from disrupting bus initialization.
> 
> [...]

Applied, thanks!

[1/1] i3c: master: Disable slave events before RSTDAA
      https://git.kernel.org/i3c/c/32fb252ec333

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
