Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327516;
	b=uPPRNPaRcwCHHmTfBOuyTCJBCyrLV7OlBXi/plYXVJzd+6MQ9oQO1r+hdBXg+l2ZvTs6
	 uie0pCFf272NLxZHNwWyUVTL9Nv0QDOQFZNZofCpMWD8az9rkQxSh1M1KhUbdq0TyEoqy
	 hl/l5YbLIHzDoP/AMGy9xM0weI+GQCQQRO5ZkSlsEnNoGqKOonWZUaPTtuIpusQna8uzb
	 vGrTkoPHo7BptWD8PLhF9YY7HKdBlkKSS+brElu1+304cchT/0E9PK9Cy7WVmn9YCDz1v
	 6Bi1Uqaj3e1onxRNvNKBAxHnu2ZVS6KxtLDDm6EI19vIl3Om0CLxggTr4tKw+2wy+8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327516;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=HtK8A1fSdZcjOsPp25tyuZjdSLu9lSoPdGdsZtEHJZw=;
	b=OspMuVP7oaC4Gx2Ea/lpQPeubgk3uyHU20vwWomq6vrCaOO6yJ1MgND40RD85iEG0zbw
	 DJLHHN6NLA4ms1yEWOnuKqwVsJHnG2gPbX4rslfbB35u+gSGvrSljmo7VefaC1VnevuMe
	 1trHXMGhQWAtwjeuulV3Stlh0VORPAUOHfOLJ7MTrqnN/dsgC35bCLuWqEt7kxr8l5fxW
	 9GgtQjgu6JxsQRu2puVR/DX81PtieGpbSAuF+L6XacnxHhS7j9mST1Rdx8ruE/zdcafJM
	 11upxyAErL5JkI8p1tY6YkMZfMa0m2wMFz6CGC8sK6gAF/w+wScioCfFJZU5SeM4lcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Bd5WA5HY;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC33A606A688;
	Tue, 15 Dec 2026 09:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC33A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Bd5WA5HY
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 318DFA1628;
	Tue, 15 Dec 2026 10:38:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797327503; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HtK8A1fSdZcjOsPp25tyuZjdSLu9lSoPdGdsZtEHJZw=;
	b=Bd5WA5HYlhLSuazhRA3blGGt1pn6qDF31clmrbPBd0nCJKUT5bu1QUTTLHw1vNlxFgOYB0
	P6vABOAu0ewlTKwjop142Bsoz2MFl1kZaZWhDqha9VN1vsF+LzMLZ7f4dUvDW3zzoxMnO3
	jyO+E53dBDNwt4YqxsC37+eVGDAoHybYmvTQCGxH7Z3meQkNbnrnbJfUuYktFKQmGFlbCO
	2Fmn8zGoSFtGnA3kq2fDovM5fEnQCltLjkuTclxb2NhXdLi9FhsPzw1keFh/tQNfqzvsgE
	NrBXFQVF9LPpqplbWEXJPNId08YsKgbhWOKAQBaLbFKMKFad4P2aYPG5IafMjw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:38:21 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Russell King <linux@armlinux.org.uk>, Simon Horman
 <horms@kernel.org>, Kevin Hao <haokexin@gmail.com>, Richard Cochran
 <richardcochran@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Paolo Valerio <pvalerio@redhat.com>, Vladimir
 Kondratiev <vladimir.kondratiev@mobileye.com>, Gregory CLEMENT
 <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Vineeth Karumanchi
 <vineeth.karumanchi@amd.com>, stable+noautosel@kernel.org
Subject: Re: [PATCH net-next v10 0/7] net: macb: implement ethtool set
 channels count operation
In-Reply-To: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
Message-ID: <5d99d255fcf5b929aba179020a1d19e2@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Théo

On 11.12.2026 18:12, Théo Lebrun wrote:
> Add support for changing the active number of queues.
> Tested on Mobileye EyeQ5.
> 
> If the interface is running, use context swapping to realloc rings on
> the fly. To avoid introducing bugs with stale ENST config, we first fix
> how ENST config gets applied.
> 
> The series starts with fixes to the Tx ring shuffle done at link-up.
> The set_channels context swap also shuffles the Tx rings if it fails,
> which is how those bugs got noticed.
> 
> One pretty significant change to our context swapping implementation:
> the set_channels callback needs to be able to fail in the context
> swapping window. If it failed, then we keep using the old context and
> don't reconfigure HW. From its standpoint, it got disabled then
> re-enabled with no change to its rings.
> 
> I tried *not fixing* TAPRIO/ENST but that was hard, so instead
> set_channels is prefaced with a commit reworking how ENST works. We now
> handle close/open and refuse set_channels if a queue-to-be-disabled had
> an ENST schedule attached.
> 
> Same thing for shuffling: we use it for context swap failure so we 
> start
> by fixing some bugs. They are sent here (in net-next) because they have
> not been reported or reproduced by anyone.
> 
> Have a nice day,
> Thanks,
> Théo

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Thanks,
Nicolai
