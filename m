Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606130;
	b=2v8xH9oKSp/EnBUqrcAe1FZQZp8QKTrABCEa080Y2X4cyouBTUZa08H31ORgMLNFFBb7
	 Zco/MWqBpgnqiT0lbmvJ/zevIlIZ9oga8ERR8E5Oy+3W5LL/2jWif3Et0hH+Y2oB1T9Cb
	 emKhdv4V1pAIcCvk3nZp4b0h0A4Te43GyH9qVZr6ya6xlQuOUhKGxelAyRZ6AD5wzfFqn
	 aYRjlnx8HT5TZpe1t9+kv7sit8hrbjVo08RkLY77mJFborXHiYw+yqllI2F0r2l9J8zI/
	 VVl5SqcJwtzilf/VZQKySGD7WpChh7vUAE/pGt4MM6su1w7nEUoMTm50w/gbge465LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606130;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WnqRstNGMIIOptHfb5rTYS6KPiFevXrcEdYDqh1B6XU=;
	b=uDeN2NxLvUxWOqqXlsfCKUqmGk3de8OZ13fvjP7lOFSU3/PdL3eAF5zzd9XmMAZg+z26
	 JT9R2BgFub87kW9pUoxynHojWrU3MB4GeMN1MD1To/O93CWQkrwR1TTsMgwUmeu8yl8TC
	 tTsaFknBxYwiKPK6FJa10THwHl00n0RFhOcIBYjlu0Cs8BcuZaCg2pTTEWaoQKtAv60U4
	 XjkcP30icPZvi7H9wcjysgBGPNwLtr7Bhuj2VDYItPDVRekd2Uk2yqxNtz5SVGbw0/r2K
	 oYyQciShuTjFtpid0q6YtbFaBI+lU6fIJiS9BTeHl7BsRfzq9xp6+y05A9LM41SMIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=IvkGnLeN;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3859606A322;
	Mon,  7 Dec 2026 01:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3859606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=IvkGnLeN
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id B517B40E023A;
	Mon,  7 Dec 2026 01:15:27 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id n0HBM3gnl0NS; Mon,  7 Dec 2026 01:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796606124; bh=WnqRstNGMIIOptHfb5rTYS6KPiFevXrcEdYDqh1B6XU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=IvkGnLeNWN9IEEob8IZrrEzlBDYxIAasSWiMV+0KzvkQZjCVVrwsDCn0fZhW0nRo9
	 +ciKCxnKpxtn94csxB1CN5wxlyMSrt6A6wlFS1p7JP/BahgNfSdjJsNP4w4hvMRDtf
	 JlsSiWOJ1XqwnFbjaCBJGAs40IPuEo3BtX9UzvbPlARMNQnVqb14dIhUGhlStDIutz
	 GVK3gbZ2/lP6WoiYcPKMexTpq8gyiD8Nz4C0Ahen3se2UE7K7Vw/lbyDbgn8uBabZX
	 JkpNUApLN/vzDFQG8rAGrPvVzt+ddvgC8oRbvFPHvFx4dT/vYDaj1oDqTMG3H2uDF0
	 3fc9X1SYvXW4mE/DQgmXWROUY3QdQkALep+EKG/YuiC96YcDHpsQZXtRbLnsAElp3p
	 athkixYXXWplMKog1GyEZzegAsA2rnyob3zT4l5xY9a1y2lKmeP8N9jlQz+T8Ahqcc
	 Eup1sy3NNqdX7oAucQR3p3vf/0QAdQPaNjOfAtBIJp1bUdyxFi06mui2j/CSvAVMlm
	 UIWy+lR1/na7je67y2p4FJlFE81k12lO09xsvUi4p+3oNYJM3UPyh+4RXeOVS+N2Kl
	 ShOFF3+c8E1ANZTjQqji+/jDhJWn7i5mt2GL0rxUsEl0ZTjCNeK5kZFnZGQD7MfYGp
	 vW8/tZfDoS9aCY8mNCUdsLqs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id E86D440E0252;
	Mon,  7 Dec 2026 01:15:12 +0000 (UTC)
Date: Sun, 6 Dec 2026 17:15:09 -0800
From: Borislav Petkov <bp@alien8.de>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>
Cc: "Luck, Tony" <tony.luck@intel.com>,
	Stefan Schaeckeler <sschaeck@cisco.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Message-ID: <20261207011509.GDaxYInVKeePRqcpkU@fat_crate.local>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
 <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
 <20261207005355.2257138-1-ericyunlinchiang@gmail.com>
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
In-Reply-To: <20261207005355.2257138-1-ericyunlinchiang@gmail.com>

On Mon, Dec 07, 2026 at 08:53:54AM +0800, Eric Yun Lin Chiang wrote:
> On Fri, Dec 04, 2026 at 04:05:36PM +0000, Luck, Tony wrote:
> > What's the use of an EDAC driver on a system that doesn't have ECC enabled?
> 
> None, and the v2 changelog should have said that this patch keeps it
> so: without ECC the driver still does not bind, and it still logs why
> ("ECC mode is not configured in u-boot"), at info level instead of
> error. What changes is the return code. The driver core reports -EPERM
> as "probe with driver aspeed-edac failed with error -1"; -ENODEV only
> gets a dev_dbg (drivers/base/dd.c, really_probe()). Returning -ENODEV
> with an info message is what i5100_edac and synopsys_edac do when ECC
> is off ("ECC not enabled", KERN_INFO). altera_edac returns -ENODEV too
> but logs at KERN_ERR, so the message can stay at dev_err if you prefer
> the check to stay loud.
> 
> The driver is probed at all because the sdram node in aspeed-g6.dtsi
> has no status property, and no AST2600 dts in mainline overrides it,
> while aspeed_g5_defconfig (which also builds AST2600, MACH_ASPEED_G6=y)
> has EDAC_ASPEED=y. The AST2500 node is status = "disabled".
> 
> The other way would be to disable the node in aspeed-g6.dtsi and let
> ECC boards enable it. That leaves the driver alone, but ECC boards
> would need a dts change to keep EDAC, and an old dtb would still probe
> it.
> 
> Which would you take: this patch, this patch with the message kept at
> dev_err, or the dtsi change? I'll do that in v3, with the reason in the
> changelog.

Neither because you're not even testing it on real hardware but using some
qemu contraption. And if it doesn't happen on real hw, I don't care.

I'll leave this to Ryan to decide.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
