Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118141;
	b=hmDcJRVnlzgCfIifd0aRHrSxhzdsEvBkojdjweC5v2zfy3njF5xJxQ+y/uNTJ5FkflDN
	 t4mSRt8yRqGnziGFOAVQa9cw623QeY+wp3ckgS9N3rqzxHJQgfpD6A573MRvgXv2f2Nfz
	 Vsb1Kqb+OlqwkAbt9marDZHEQZ/fVzSNHuon/FVQJNZ1oeQh3/Kjn/IsZ0GMp7Z9g+gWP
	 Pno7FFc4QAZCfvfZmWNMaA6PUj0hQSfwSPG12JmwPdTgN27zu9ZEvhI6t1IECUrBkJBLK
	 H+YhrOhygheP2tc4OCmfRkis3Kb5QgqWWBwAsVjdNKxOaHx2vOnJ1d5cbkts0Q49RxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118141;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=rvRWo6dqGXMe89+3JrZryLztGAtqp7HKO+XlafHV3aw=;
	b=0DABEilj5fVCYJpbr3lQZmw84j5hxcTZR98aEyWfEYA9iJQBUlA0wDrOLIec12qCJu6W
	 Idd0/2W37naG6i+2oQtiOZlOfvXnx1Uu2X7Cvt+sH4UvV0iDuYj3F0ClOhLSfMohipCVD
	 UQpMpK/juAKxu6FsiSELGTh78UYOnmHLU/JAfb5eMUwOe+aJRm8t6YcFBoPq8dNjDUxxH
	 26rGLubROA9S2rQg1D4KkI0rwL+BeKEEVDucNQaz5VNLdV38D4ncNMOWRRYni2FNbDrIw
	 DZpwT4iDE8XFzSoXFCYb+30OR0trfGhsqMUFblGW0HjnLy35FTbgaq7A7bgHEeyacJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b6kr1ut5;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8DD606A31A;
	Tue,  1 Dec 2026 09:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b6kr1ut5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2BFE24E417EF;
	Tue,  1 Dec 2026 09:42:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F1DA3603CB;
	Tue,  1 Dec 2026 09:42:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3811F11EA0B38;
	Tue, 01 Dec 2026 10:42:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796118134; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=rvRWo6dqGXMe89+3JrZryLztGAtqp7HKO+XlafHV3aw=;
	b=b6kr1ut5+5Ytxy/Y5fRhBuAYhOd3vyMzVZf/qleZQLqfksKBHeZAtSFNRUWXQIRmEEn0gS
	a2Db1e3OCAQHqVROCgFApPTI6K8cScXuTtXBWKIZ1lI8yC9aw7YCbJRv7fS8aNwo3IUw93
	l9IijLVci+1SsSVKAOHOCce141rv4YYrf/kiDofla7XLH1lbPx0kBivNLSBFDvqLRsziwC
	lIYpCW49jUVrv0avCIJIBV5KU0344h4NQI+1yhFwty1UR6a6sQYOOEaOEZPBWTD3AHpXME
	+tk5FOktGozTNMhR4WEsA1i/UhTmyrHV3JPfK6iX7sPseGy9mcztZjZn6E3GhQ==
Message-ID: <0cbf3fdb-3e8c-4bec-afcc-203a5ebaa786@bootlin.com>
Date: Tue, 1 Dec 2026 10:42:04 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
 <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
 <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/1/26 10:24, Joseph Telaak wrote:
> Hi Maxime,
> 
> On 12/1/26, Maxime Chevallier wrote:
>> I haven't looked too much into that part yet, but this seems like a shortcoming
>> in phylink itself. Can you look into why phylink behaves this way, and
>> if there's no justification, maybe address this in phylink ?
> 
> I looked, and it is on purpose. When phylink gained EEE management in
> 03abf2a7c654 ("net: phylink: add EEE management"), it kept the old
> behavior for MACs without the LPI operations, since those may still
> handle EEE themselves and pass get_eee/set_eee straight to the PHY.
> Disabling EEE in the PHY would break them. The same commit describes
> providing the operations with no LPI capabilities as the way for a MAC
> to say it has no EEE, which is what this patch does.

Ah alright, thanks for looking this up then :)

Maxime

