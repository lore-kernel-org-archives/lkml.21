Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168430;
	b=4i5hTRUuRCDPk18UGWeE3HkM19dRzaEUHu9jUKGC5unr4NVh8GcrGhec5Ye7+RBd6+Hc
	 HS42PSznHCODZrNy4Aseegf+tSuYEgLt7ksj2FJ3UWgP1nVaZM3rsiIQ78geePPuX8u6P
	 js6PUjjSDz9xibfM5omhZVdZZWWhrQ/9iisUjXMgLTAT1lQywVpMN2BYSDYUYBDwJcjww
	 +csLpwKISMGee/FNdz2mwzKOrp9ZS1QKrodEyoho7P745CChz+/TkPMb2MwAvHkCIXZwF
	 uExNdpaN+IackAFKVWevtvn5K90RdPnZ5AcjThqGFki7a8O693VQLymsWpQvj29xshQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168430;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=UR6eqh3yA15r6sKwNTtNAbyjAqsdmn3caj8JfNzYZiM=;
	b=3gZYs6Xnc2jzbGwSYrgaFEg7vOU6w8RVAzQjxUQHeZxGlydv/LMsOjarwTGsFhTdM0Mi
	 u4NCD9nI56bdVMuSPUXETAU2m8AE6YE+CbjaBVQ2RgUWwo46uijdamGl0A5jwInxVguE4
	 RbuP6y4SMO2R67700FwiaoIy5lxmPpJRHLxxZXu2mr5wwErqJLPD8k3NJhYmWDgzumSj3
	 Xro7f16sLM37X+oGsLr23fPdS8eJ9fJsa9DH52IwLz8tV5T8og1RXxitP4yU648mjTLiH
	 d3YBWJvSuTrnZ1oerAeg9H6zPr5bBtako8DBBJfwiZ3/05NOkPOeQa7ONQ6PX0YQ4Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=n1tUQSxn;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4746A606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4746A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=n1tUQSxn
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id YSUOxZthS4vCDYXSXxMPDe; Tue, 01 Dec 2026 23:40:29 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXSWxLLOnVgiyYXSWx6rJq; Tue, 01 Dec 2026 23:40:28 +0000
X-Authority-Analysis: v=2.4 cv=RPOzH5i+ c=1 sm=1 tr=0 ts=6b0f5aed
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=zkqkiKoCPh49ZjRIWbMA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=UR6eqh3yA15r6sKwNTtNAbyjAqsdmn3caj8JfNzYZiM=; b=n1tUQSxnAvlv
	OIVc9M77L6Cs8lN/3oEj+ShI9IpyDhSF/yvYxep+/qq7kn1KHHSb8QtoR2gxPVDq/04HZ3bd6zyiX
	r64JklhMoMTphMLqQMYinYezIy9jHwx5LfvWtaWb4PMia4y25hh7c0EnS5yKpTwpL5pCeALMW/o0a
	gDnZaRWlSNB3oR4PHLRRACOim4HCtSP0ksPle+3YxwCWGEhzfvABOp6XIF4rAHOOsfyqNsJ65+Qz1
	6Bsy7KgHI/Q5wR3dM2VrS4AnTay8fLi9iKesiOwZQtfzrjpYjsOiGB23QRWe/L0AyHi3bwdbhUBpq
	UBNR+eeHxtoVHhvYGgVlqA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60332 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXST-000000035DT-1tDc;
	Wed, 02 Dec 2026 05:10:25 +0530
Date: Tue, 1 Dec 2026 15:40:24 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: watchdog: maxim,max63xx: Add
 wdi-gpios
Message-ID: <a975d731-fc45-412a-acb2-202361a91ea9@roeck-us.net>
References: <20261124050118.87944-1-pepe.schlehofer@gmail.com>
 <20261124050118.87944-2-pepe.schlehofer@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124050118.87944-2-pepe.schlehofer@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXST-000000035DT-1tDc
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60332
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 37
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDQkgEnO+HRlq2pzLKo1dg8kHo6z13KLDMVFGu4Ozib2R3wR/jFiYjKXxWKbXthSJkGRAyOxxkusBVtmgUm6/N7musry4BzXW/Cuu2PLI7I92s3OjM9w
 r8v5T5VfIl+BiyTUq4V6yRO+vEdvZoEtAeQLjysQuxuK66rRvUE0LCVmsUUmwYnWlr0JgYUSm1VGk/GBU+rxPPYIHUCRAUFeCbRu5NVfXmlUYigig8QVZnvN

On Tue, Nov 24, 2026 at 06:01:16AM +0100, Josef Schlehofer wrote:
> From: Pali Rohár <pali@kernel.org>
> 
> On some boards only the SET pins of the watchdog are mapped to the
> register, and its WDI (watchdog input) pin is connected to a GPIO. The
> CZ.NIC Turris 1.x routers are wired this way.
> 
> Add an optional wdi-gpios property for that GPIO.
> 
> Signed-off-by: Pali Rohár <pali@kernel.org>
> [pepe.schlehofer@gmail.com: rename gpios to wdi-gpios, reword the description]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Applied.

Thanks,
Guenter
