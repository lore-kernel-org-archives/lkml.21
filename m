Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302631;
	b=XDSEjpLcOFf9iT4dwd2q5Ev9bYX2pumb3YGBML0E5AOVGL/nkRllKR8Fy7dtrYwQm1UE
	 g3doQJUrD2HHSitK7Eve8XM7rcJJ4fFYQm6/xXMqNkOsCsR7n1Wq92tzPG9ZXc60hJGHX
	 Hp60EMIee/fv82Slr5p2Dz5NdZRGl338zLDx9VCsgNk6+AIQr/CPigKakoJpDa/LfX0cs
	 yimgJouVpx8O70OLuFTzaeSERyyKXSpKLTZYbUgW5lAC8YaUm0wobfXyTIXDGQXvr5hoR
	 X+kOOIhkvENi4c1BpalB9yhgXFhijnAlsLBcwZHOkqKsVFCgIiNOPtLibt50oU2pKlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302631;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mihx+3RreTsn2xZLfRE4FAXA1dBf+vNwIfgFKes4FBQ=;
	b=V843epjvWyQSGCV8Z+5IqBC+rhauIT67rIQ/zfUUtq0mqFXe49kfOumFpCP8CiyzFc75
	 UP42EwAmKkaLoZgqg7xk1ETKF67oU3h49l1hZE4wdGEHY+rCMYFELmwIOaVV8tMQN642q
	 qvyWlr7yd4mSNzlCf7hIZ4r6DnYKigasKUowFjOatDZUo4VJEhTgtYeAUcxauerhuZEYv
	 aWhHCDVe/8OqXAMQM2acBOx6WNK/Kl0WBzVgU0n2RaI/h+WVURy2DDFXAoo35hvKZ8die
	 4mzYNbe+LO8cR2l11ap4aLh1DMunWOIyb3gAfIx1hr8iF4BSKHzxzZvPGRXpn4cV0Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iciaHchY;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECF2606A322;
	Tue, 15 Dec 2026 02:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECF2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iciaHchY
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0896F40E0232;
	Tue, 15 Dec 2026 02:43:48 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id XJX4U63ZMb6S; Tue, 15 Dec 2026 02:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797302624; bh=mihx+3RreTsn2xZLfRE4FAXA1dBf+vNwIfgFKes4FBQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iciaHchYwPQ7U1ft67c4b3TChbRpnpAna338c49aHcpiSCEj4WD4jiFlIUzZXGmyt
	 66wrnoqMcCFA0Bh6m+tZaaQ6BxjOpzaeOMeElBYXu6Du6KBaVexhDgg058LjuZjauv
	 CJQLx+mH4ocurJbQTJUecTC0tbukgo0LpAes9ePIN0iOrls4u4Ydpx+4UYsnkGQ/XO
	 wrpAdLCXz1UiwHoGUjvXxOs9mm7OeN2Js/9jS/oK57TUvefZ8D2lxKdl7qCIpm9C47
	 GaJyOJTsyvXsE+HVAL1ScQMCp2iu6LG0nKWGHs214dhvAGkvGqe7x0WfLLccqp1Qm4
	 RncOHEc1ZjHgZMqqPJc7tRYZWCoydJsv5Iiu19oKtv2hPUFOvCtJlDm6UzVCm/NYEg
	 jyYNcyQ4gdyB4078ik72h0dkDirCsdKRltuo1nFlmDtTQfgHRrnp43AZH5rqk+lCxE
	 tDaEfAJNiSD7juTUw/6HEHkBBNgsooOA/UyzaY8rkwn2TK6KFw4gwlCRPY3FTlmspL
	 EghJi7xt4LQ5udeJMgW5fFuHUvuoT6EYPacb7GIdmfsx9hsJ2SIALjI5gB5GtOSOTt
	 ipvmsPThwhTU8iB9gn4e8GErofvsXCdWCProR0p1Vw/2WRNYR8afJxdS2D3Ldbx5Ky
	 JrtC4efh31V4wgUUJOLCwHwU=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id A662440E020D;
	Tue, 15 Dec 2026 02:43:34 +0000 (UTC)
Date: Mon, 14 Dec 2026 18:43:31 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v10] EDAC/aspeed: Add AST2700 support
Message-ID: <20261215024331.GCayCpUwda97K2WjVz@fat_crate.local>
References: <20261215-edac-v10-1-6cc6b1ed3f41@aspeedtech.com>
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
In-Reply-To: <20261215-edac-v10-1-6cc6b1ed3f41@aspeedtech.com>

On Tue, Dec 15, 2026 at 10:11:21AM +0800, Ryan Chen wrote:
> Add support for the memory controller in the Aspeed AST2700.
> 
> Unmask only the ECC interrupts and mask everything else, rather than
> trust whatever mask was left set, since the driver doesn't handle the
> other events on that line.
> 
> Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>

Ok, applied, it looks like we're all set.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
