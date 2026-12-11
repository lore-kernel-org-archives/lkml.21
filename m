Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971935;
	b=faMm/t60myw6wVYU9/NmiLcOU/t9GPQiRLv9b2tXTzUqxk0PvJrcgeZL2JkPJrhCUC1c
	 kqKxpLTBnnOq7n3VretzrG51Pgcotn/8zRvrN2VrtSNAoCDQNsprcgBXHPSacdjVvvN/O
	 0QSbXk5lTlGz6zIXwmWGgH+z3u4ca9TdeMoN70I+u6C6GHAwzdzWz5x9vSXYFn8Qn2uv3
	 2TjSaCOApaKmrXeHPFKmVtu1dtUcMKFvq/ZVQ1myrf0hPZlltjQJOLbQo0u40U833R2Wr
	 3QJaMN1OOf8Q3SyWSTQJgT9gkHA9qpuazg2UIA4pIRt0oYXoyriqyrYGWJZ01mnwIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971935;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DqoCnPUmDWq+1ekrEBjZniLIg8I7D0PjPAkBXBE++Xk=;
	b=EkrkfAAOr4nlvxTqQzTzJSvUJzGq3SG53oKV74h5/Gsy8BcJ11+R3lDc51K/duH8rIT1
	 /ZPlRm/gn3bQx9TVSRpBa9pdxKBnUMPXdDmgEl2quAaPLJkUmapVDX9jHHtutX+s81A+X
	 BY4Nz5LqUuXvJXh+1SVK8YYByLh3hnZ4YaEQHAI1VstAhgoFxKPzQ/Wi8pUzLtzVRw2zR
	 V5CDhLg3nB/wDuj2f9iX5P2d/R+sMkBzqaGcVZ7qopkmodh/GjLJcLnqutX45/WtjZIKS
	 jGLIaFEEKLGpUcHsrmm7XaXcQfBobIbl4kgniObzh4peu33i5ljjjwLS3qrTwpuNWzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=T3RM6HSU;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168DA606A31D;
	Fri, 11 Dec 2026 06:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=T3RM6HSU
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 1814240E0225;
	Fri, 11 Dec 2026 06:52:13 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id vfHEehf7MqzN; Fri, 11 Dec 2026 06:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796971929; bh=DqoCnPUmDWq+1ekrEBjZniLIg8I7D0PjPAkBXBE++Xk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=T3RM6HSUZq6PtUmy6jg0QiqyFfbb2RxEUNkNf8IBt+n/W01ahQFXm3Psr0QdMDI/4
	 jdiBwXdduI4sup30bbWeZPGfLUztebBUHey74Q7XkPJUE5eZZTKYgIV2A6Jp/iNQTS
	 Z0cEidesseZIDljH5gM9Q6SFpTtpjGbEe6YXw8KihdrXBTkmCtKXP+lGqE/URZA/AH
	 ZBXtwWXhSjQ9mCLZ9WUVElzl5LnwxlrguNZc7YkeFeSHUoZ30LAed3xxag7HVDXIhm
	 kUNYgl6wQdLFxRhnuKcWBQVuqLvKpOlrrUqcNFaUuWqIK7h9yJeOOm3BRG/lFNcj6A
	 2t7BaJ4lPZgTcJhRFJ0eyUaz6CRYFqtlTyzNoG6jbO0J53qznDayfYKGsa/PUzFRJ9
	 /zimnay8Mg1q5zvIT5XJ2XqJQEmsH9k5qUaOVXGn9KO+XqgZudHqllZ11IH58FN3Kq
	 9FKXgyG+OS+mur3F9+8LWn06QeEitVW5O4Iu6BVLNxIyVtNxuwqQH8GBsWMagSxNF/
	 meIPmx6CdHlQdziLlf/6jzkfaC0puLDIfnIul+Iz63PTGwQNxaeKIDkxyHa2UaKrre
	 MZ5D+NwyXsXT1TroW2huHQ/kp5G7NEFyBreZqiWzL+MgtomThNS78JhLv6TpMpgR0O
	 /or1MOoqx22+gC/2WlkMgjA8=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id C675540E01D2;
	Fri, 11 Dec 2026 06:51:54 +0000 (UTC)
Date: Thu, 10 Dec 2026 22:51:51 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
Message-ID: <20261211065151.GGaxudh9xevJw45GNX@fat_crate.local>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
 <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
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
In-Reply-To: <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>

On Fri, Dec 11, 2026 at 11:06:21AM +0800, Ryan Chen wrote:
> Add support for the memory controller in the Aspeed AST2700.
> 
> Unmask only the ECC interrupts and mask everything else, rather than
> trust whatever mask was left set, since the driver doesn't handle the
> other events on that line.
> 
> Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
> ---
> Changes in v9:
> - Report errors through count_errors() and mark the AST2700 as having a
>   single address register.
> - Also clear the interrupt of every error whose counter is non-zero, so
>   that an error counted after the status was read isn't reported twice,
>   as reported by Sashiko.
> - Retest and update the log below.
> 
> Tested on an AST2700 by injecting a correctable error with the memory
> controller's error injection; the failure address is above 4 GiB:
> 
>   # mw 12c00000 1688a8a8; mw 12c00080 31
>   EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x406043 offset:0x510 grain:16 syndrome:0x0)
> 
> Each injected error raised one interrupt and was reported once, and
> the interrupt status and error counters read back as zero afterwards.
> ---
>  drivers/edac/aspeed_edac.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 76 insertions(+)

Sashiko has a question here:

https://sashiko.dev/#/message/sashiko-outbox-262515%40kernel.org

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
