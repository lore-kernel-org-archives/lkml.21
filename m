Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782898;
	b=zUk88HVQOlkkupmsGWwulNO0WHbFDIoT4aW2n6RJk+Z+JFQsc7YfacWsMcVeGSBGxeLf
	 kAqrXS/sCQH3TOKnozvnD4R63gphg9C/emPGJYkuCU3muF2nokXsgCY7C+Ig9grPAGaid
	 fvERvGPYSJokiUg2yQxjTf4wxlk8Ei8WQR10FR/eFPg+QRcpEA5UEnFYDqASPWaej2UTa
	 6fOSdvrrFMWFHekxwFxfKmWdkLHf+/pKMnYi8o2UGDpfZhAl04WURxM8I1npUhNWcfh6H
	 5zydrEfpx8E+KEaUg784V+xvGYKoL8nJzkrTP/W3Mv4kFcWqHvfCoTWIB5bRvAku/Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aOnOKHmIwF0QcDcFLWT+4c0l3MaUHYdpZbJeRdzwZww=;
	b=FAL6toUpRbQ1GU25NLXQRkd1zlirvfkaZBIQsopbO0glJGwW69ZseaO3S3S/GkjdvWoi
	 Sk691FPZp8BqyUu0fy1p7bkjR9Wi0T2o/+vBfpw70UTZ+sitAzwe7xmGkvMgKtV25h91H
	 fpeyevKhWvb4CUSeXNYDmiZTHLxQpzblS45LtBij9AgQfVa+kQzsNyv23i4hLk15erCqy
	 geG24czG1IDp8J2G2f0ZFONiDhkRXRir/nD6MkQU/qxasB1EG6kgmVitKkzwOMwtafL2A
	 tNLC3rArrDc0ksUTLI5WwGN17fiflBYn5vnVt1HZWU3EyfdD2/Ip+du3yCKd3dU4pEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Liuo0I7m;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868DF606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868DF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Liuo0I7m
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so64825685a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796782896; x=1797387696; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOnOKHmIwF0QcDcFLWT+4c0l3MaUHYdpZbJeRdzwZww=;
        b=Liuo0I7ma2QnaGqmxQAjUCY7g7i+K6inMEbe3yF4hV6t4vG8c/8QJ+Gz5dfBgC3rgS
         hudxZ+gCl0ZBDJv4X6GtshSLv38/V1cYo0lQ2QlZ5fUM+xSgnHLXAmbmEGCgePtsBjHi
         HzA4xZh0tXii5OnY4JdcbInBxCfczZzLlajD+ufrpFm2GqpG2MyWjjR/6zbEMScqac3f
         s7t1RI/Jrh/18COEJ6UdS7rBMoeBc6ZMvTtr0Q2SjBmyuK/Kf6b9ripI5HPajnh7Tjs0
         xUMOTDaIgCQLYZcG3vUYzaaEwf4pMfwvMp3KWYc2jxvsA6AR+dcduVc2K8j85DAX2kuC
         a4xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782896; x=1797387696;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOnOKHmIwF0QcDcFLWT+4c0l3MaUHYdpZbJeRdzwZww=;
        b=m30n2sCc+FvVz/ydd5b0DeZFG2mUnXxadswRxCa+ig8ElOs95tTpqjAxi7zKzjqwHv
         T2R9r6lxlFldC5DzW0XbMJmwmCwVGdOZumHE6N6F93k00ZhwVRvTEoH7+fIbyuRboh6C
         2r0Kac0wx7GI+2x0YNJE/ihnMM1SXk6rvuhC9W8bJQ7dMvdq7+YoH/UOhUQBotQ5e4xB
         lKwXF/BYLhSThuVCTcxX8rNuOhVZ72A48J7rF/uvY5+X3+KKvgt3ST1P9R11JbUXmLR6
         rPYkWv/u61txJAgVbSCvRF7974JxEB/sVWcDZuCYow9WA6za39u7RlEMRvvcPa2bDJp8
         piPg==
X-Forwarded-Encrypted: i=1; AL+hErHsltEhoRBDi8bvR+TKGjVW2oH1fxEqhS+NeBKZ4qM/K6N1QH7kXwsuyUWYu+f1gj4mP4AE5ZCnc4EzqKE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ziI3+Pc1igrcvbC5xYD1/7lqZHEJ71B1OBIPjzXkOx2Rfll50
	xYduOmLLmSOt5AYTCy7y7r0fiPftD1Q2/Uvzj+G3Um9X6WIFpFWMphpwGy+4Lapp6iXAiA2NeVk
	UNZKDd5NZBA==
X-Received: from qkhb20.prod.google.com ([2002:a05:620a:4f4:b0:93f:6448:7e42])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4483:b0:94a:a39:6fb7
 with SMTP id af79cd13be357-94ac2d4d108mr264340285a.46.1796782896298; Tue, 08
 Dec 2026 18:21:36 -0800 (PST)
Date: Tue, 08 Dec 2026 21:21:35 -0500
In-Reply-To: <c5ecd118-e175-47d1-a885-0ac2690cc2f8@lunn.ch>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at> <c5ecd118-e175-47d1-a885-0ac2690cc2f8@lunn.ch>
Message-ID: <willemb.2391518bd5ad5@google.com>
Subject: Re: [PATCH] net: ravb: Honor the promsicuous mode state on device re-init
From: Willem de Bruijn <willemb@google.com>
To: Andrew Lunn <andrew@lunn.ch>, David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Cc: paul@pbarker.dev, niklas.soderlund@ragnatech.se, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, upstream+netdev@sigma-star.at
Content-Type: text/plain; charset="utf-8"

Andrew Lunn wrote:
> On Mon, Nov 30, 2026 at 08:28:55AM +0100, David Oberhollenzer wrote:
> > When the device is initialized via ravb_emac_init, called from
> > the ndo_open implementation, the ECMR register is initialized
> > with a configuration that has the promiscuous mode bit cleared.
> > 
> > While this may be desireable for the default case, this device
> > (re-)initialization is also performed e.g. when changing the MTU
> > on a running device. An interface that has been set into
> > promiscuous mode (e.g because it has previously been attached to a
> > bridge), now silently drops out of promiscuous mode, but with the
> > IFF_PROMISC flag still set (leaving the bridge to no longer forward
> > frames correctly).
> > 
> > Make sure we honor the state of the IFF_PROMISC flag from the netdev
> > when initializing the ECMR.
> > 
> > Signed-off-by: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
> 
> You are missing a Fixes: tag indicating where the problem started.
> 
> https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html
> 
> 	Andrew

Since respinning anyway: also s/promsicuous/promiscuous

