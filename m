Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344696;
	b=RYN3ijvieAEPpaxYV4EkU5FqRrtELImNGSKzB+LTYz89SHslbTnhnvWkcLmKirALACvK
	 3ApxWTNeCsHso1Rku6MgeEFWO06/wkOuS0VsrMIvbP3HqA50yVFArhHVJbsy0NcHuoTkq
	 G1EPu1xDjFbx+XpItpBZwIkiRLAA0D+JZyU57tU+iktVC9GTEE3MOIiWUtwpAQgrr7hoY
	 EYi4oR6wMayGrlZfKOTKFPXRHBeUosEMRFMuz4T39gvuFdXCXs0dvqzckIqKCh6XI96dG
	 1EuRCEKYMwTi7gZQdLN+OOe92KQhyUwOloT8vruza4GsRI7CYXrwmp40ZPLPKcdEJjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344696;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UbWcTXAtSXQWM83sdWbOpgye8JNmrekUYGD1s0GhsQI=;
	b=o2K6KBtDUELMq8uL8toB/Smn+ZaDYaiQfdBx/ObAlfXAGtnYEncb6JS1CjH4Uh45Mi+B
	 l0MXErfvyIioSXp7XsJoLUnDjn5pg5A74Jz1fh/Oa0noKspCU4B1g2Fhv/4OCuEBzIYaJ
	 YcLnF4qdJyuzjpGDyojzLcu1XWdYIoCqou5QwN4lgxd0HNKMQ0IUKuHpUA4QsF3pdq2mp
	 pYXu+wcPI6WoooPpnAYGqXrXqq9CtCjpkaI9D0VWKr+xejQtycXpY3g5nNAyNUBIzT1MR
	 n6JdBanRVpmxEhCL2VnTSaLiBn9P1awg6bNFCj7UNud0XjCc/qJNlbpJaJ5j+81J0PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="MN919g/D";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C2A606A322;
	Fri,  4 Dec 2026 00:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C2A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=MN919g/D
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 82BA840E024A;
	Fri,  4 Dec 2026 00:38:13 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id pZfb9P2VSpga; Fri,  4 Dec 2026 00:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796344690; bh=UbWcTXAtSXQWM83sdWbOpgye8JNmrekUYGD1s0GhsQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=MN919g/DkwIKsBX/SuIBLShE/oKxxzfE+c0FZtbVUEenB4+WkDAUcDsnv9rigOj7D
	 SdhI7GRsV5oLutHTdOJqAp+X4dwpLrB0nhfBov4rtdWtqJKATfPSQqQXUeZbA2syAa
	 CIX9MFYpNr4a3O0p020UoIqIs4pu64qhPuBH8EzeyAEDaLasg6h4/KUdtrH8Re+PLg
	 y9lNCDJl0xUggxaq4tYB7/sOMWU7kSkkFzRXJd4Rr6BDxTDqxUtSvAvTUXdWmwuxwr
	 l6C5E/S9bb5v0WAfE+CW2tQBdF59pcE7OgQidZO9s4oAn2jFhKKw6cdlr0QOuh2uoL
	 jpkppWm6qThVVp1K4WWFuCHsyfRDOjOgeZD70a1MKvlMb5EMQYBzbqzhn6WIDplf3C
	 WjDQkQWTkcdW8ukqnxYn7VUImIJPsf89KQlNmab/TriF0oSIJORJf6HsnFolRwGC0l
	 LtMyUxjEkLeMs/r97JupTc4NZEFR+KFgLcQhI4LgfozWuAif4EIm+vz0Pc4I/WmFJd
	 1treR2gJ4sDsPntW8XOfE0DVu4jIb2IhG9wkkCpa/AyYAdFhELtZqQS/96jKFfPgrY
	 H2/rbAP2pt/0MmCFpwsSsfDRYnw4HChJpzvZ8cLBV9lblqixCjpLecq0/qCdTZdcrO
	 KD1+GRFASCos3bIspS45aMjs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 966BA40E0140;
	Fri,  4 Dec 2026 00:37:56 +0000 (UTC)
Date: Thu, 3 Dec 2026 16:37:53 -0800
From: Borislav Petkov <bp@alien8.de>
To: Dexuan Cui <DECUI@microsoft.com>
Cc: "tony.luck@intel.com" <tony.luck@intel.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"x86@kernel.org" <x86@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Kameron Carr <kameroncarr@microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Naman Jain <namjain@microsoft.com>
Subject: Re: [EXTERNAL] Re: [PATCH v2] x86/mce: Report unavailable MCE
 support at informational level
Message-ID: <20261204003753.GJaxILYWe-nBosYtkh@fat_crate.local>
References: <20261119185811.565606-1-decui@microsoft.com>
 <20261124021820.GDawTz7EeTyDB6SB8G@fat_crate.local>
 <LV5PR21MB4874944AD14F3ACFE673BADABF4A2@LV5PR21MB4874.namprd21.prod.outlook.com>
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
In-Reply-To: <LV5PR21MB4874944AD14F3ACFE673BADABF4A2@LV5PR21MB4874.namprd21.prod.outlook.com>

On Fri, Dec 04, 2026 at 12:14:38AM +0000, Dexuan Cui wrote:
> Some internal monitoring tool flags all pr_err() messages in dmesg as
> failures. When I looked into "mce: Unable to init MCE device (rc: -5)",
> I felt using pr_info() for the unavailable case made sense.

Put that in your commit message. Because I have no clue why your patch exists.

And drop the

	pr_info("MCE is unavailable\n");

print.

No need to say anything there - either the user knows she disabled MCE or
machines without X86_FEATURE_MCA are outdated junk which no one uses. Then
your tool won't have anything to ignore and everyone's happy.

But srsly, to go to that effort to patch the kernel instead of teaching your
internal tool to ignore prints, that does sound like your tool needs to be
taught to ignore prints faster.

Because you've probably found yourself in a whack'a'mole game already and will
soon realize that wagging the dog simply doesn't cut it.

But ok, we can do it this one time. :)

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
