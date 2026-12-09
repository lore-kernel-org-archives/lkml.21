Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796811531;
	b=J4djkUXZVXVkOFtmy9kO/5rsLdU4IbUmO7dbSOGqoIhKyofkW4zcedgvtJO+n4tSlt+h
	 CiiLwd/+5JGWcgkiP9p5buFJcAX7tw7gRavHr9zExLR0NwhXPAwxn5Vl8GRH08N1ab+zB
	 0lzwHGQ+kfgprxz+H57JxNcYKaID1q1iy9OSIUFQg64nW2z2coRqr8H67sVFZZnS44mBU
	 UNePLkZsYr9eHXWKQH1ySKMPVkgS1WA5sZLpcG60LpiCivwwB6GnxExGPsaR57bksp+IL
	 3wkojzZErU2zt6KEr2qtPuvPvnMjOepWhFuyBRpPyA1JQ8rsA7nBqdA7E7fxxVPK78w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
	b=X33vsiaQGpdZCa0IjXCKxCn4Yq0xw4N1/RgiZwTqw3Nf9O13CBEcItyMHLvjdDGndAdb
	 Rpxv1MxUmaJ/ZG39rk3G6zhiq3UiLevSIDvNNF6m0JtH2DZOS3ynj2yR0dNbuiUJoSrFo
	 8tLyhPNyeIEm+ks2dpXIMCW9kMLs23HeFrvHdHiiowguSrgVb9Z7ns3nC2YSHGyVHqwb4
	 0wIaB8dSUdnvT4H0U116RVbNJQuzDqBZ5+zn7FCVnYDgg+gXq9L2K9nZar64fMGKC1fNv
	 AJuTj0D7Y9VpcgoeFZz6re0Pg54B4y3pmct6oeXH8OBESgVkC2pV7T6Iy0q1hR7in8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=D3k8tzs+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CD1606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15CD1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=D3k8tzs+
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1394976c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796811530; cv=none;
        d=google.com; s=arc-20260327;
        b=BOwQHtSdwxFciykHZYiGt7xQpht6sy/sl0/DwvCwPwEIJbH9AlGIgkxlNerzCBFVQP
         WHfTwbB7xK5KsI9SzqZgBehVCL0BMeTBnApjcHzdsPCqp7wb/L68IGdfY8O9RDHnyoKP
         fQRtKMKURFKqjH7Y4mf/xixhWA+x0Q08sgCCPceC3nPDTHP6n+9nPRGXHfO9rZjm4ycN
         /gkNAx1N76M0KrcWQ/ciWhBTRebM7IhZDYMC6BHcuGc552t4CjlxbK9UpTbuqF55rGib
         uuGIV7SkjHsG2VzHE8fy+DgE2Tzc4gswoOSVJsr3XXPZjX1yp1bGCXM6kSpvuPXV1t8t
         Dw2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
        fh=hPqoITOUzeMXM9I85VSkLbOylb3fLz9aMsMUT2WfhHs=;
        b=BBsZvZZTJyFzgcmas8ccjYrIM7m0pRRMvAoW33LK0ZIvo4ZD12VfCb93xFRz9ZBmAi
         ptRGZQ2FM/zVD+S6O+yIUHtVeR4EBK7cjeck3LsW8CoQAAEbvnQTHG/HzXMHW6V+9ibU
         fbqBtCyPmXdWbLtvKW9QGz1X39CXsqntLY/wDKj4mdmxMTNqd7uhVWwVmv2OOt6Aib7L
         eR4Y6DvoKChnMI6jBjiJ8uWbixQg4Gs2gpL9IRd1dHF6RKk5Vh+kWTcahcwmKo9q8LnI
         VLK+inna5oB7nNFEwsNyY5KsQabmkRpx7KQuCMmJgtIpxP/unp2Mq+GnQfhvQldmQB2H
         PprA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796811530; x=1797416330; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
        b=D3k8tzs+B74MqVhJH4Pg3nciibTROn570gaGtNJw5MV4gd5dt6kPy8g6HOnu/UwMdd
         wtERz4R7FhURHV+HkU16v1iqw5prVjWwdwh4sconLnFFTphDERBEyAaN6q9xk9LFvJoP
         48eAoidHYRUlgSikMFUvQccWm8uzL2QSby/Fs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811530; x=1797416330;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
        b=gc3jr6lQX16+yL+7IExvvzOwXofgMy0itPeOB83WsG3hCh77cvvoouNP4/W9H0po9e
         sr8T6ZaLgn0cuqZIjFPApW7LXO15Evz6e59i7dTKHWTDBCYVIhxdMnap2sT/FviFdb2M
         DAme0bVLseQhD4BQvyOtP8LHKsZOI9BuSdT8SUQO0AUhwdz9leB1KfkLt7fGkG2m5lwF
         Jo+9MT/OLVyfV6w+o9ooeifH2Zj4ioxddywv4oataL32A+dASQl+M8wJ3HgLlpa4NrBl
         8dh6htwXJ39BiG7hvbEObs+HK+2pY9nKvwRghhxAOkWLKWS2gslQoh7A4AaV7cTlSa1E
         as8A==
X-Forwarded-Encrypted: i=1; AL+hErF+4I8oRWwD1D3ZwbZIBubyXrAPE67Ls41+svHFiPgCN3CyHj0kjkyrdwecKXenoY/8UAMoyxeQUMY71Wg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/j9Kb8veeYg2+hJK6KD69IC12XcGM62EI102x5jfwARIEjmCX+
	Vo3jNCGtqJhu30pOEWkNWkzmn1LotesCDkgtrYFTANEheCTucvtVTPdmjyEZClLBgOZiSlUYomR
	KrzoaoLNmWqh4NOFDyUIcFcOSUWjnNDb84khpWDIljQ==
X-Gm-Gg: AZFdTZfyEu1WMU7wqeZgWO2wlIO/vIOAaSzId/exOjQvaUqokb1h37fb5deUyTQhaG6
	OR/uCcz21BIXwmBWgja6VmQrDBsBphyuGgmpA8dbtknpjK+j4IYqGBuuw1Zjw1ojriV7bM/Whas
	GmNVFJ6VWE0gi8DFIYe+GFaKA4hZx2M53Bmj2h8BGr1PhjdC0eUAah9aBnLYPO6s7eptBxRgSM0
	xfEt8ynHerAyt4cTD53f3vyYUDj4tw/HZZMsat6Mm4AkHx50QEzb4qNET9nGMn2urDzS4UN55Tw
	hTUDqrarCbmMetPTfnhjIgTfNj2banU/CkyPbjW6wdI0pOdTK4Bh+nGgCdIrKtsild4+eHJ0IjR
	zaWQZVIUKh9MDG+e1mZtLs7Eyu1Ou8klqjqa0EA==
X-Received: by 2002:a05:701b:4247:10b0:1b3:a22c:7f37 with SMTP id
 a92af1059eb24-1b5fe8e31f1mr1892462c88.39.1796811530132; Wed, 09 Dec 2026
 02:18:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208073144.2257688-1-emfox@debian.org>
In-Reply-To: <20261208073144.2257688-1-emfox@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Wed, 9 Dec 2026 19:18:38 +0900
X-Gm-Features: Aa3M54og7wvC_i5CfKDcJrkLwyDnZKWL5LA1czDoD26PfC3i0zS_GqBQDjXFJcU
Message-ID: <CAFr9PXng9w7uwU7ZA6Aff+2mGsfU=WmSn_sZOVLrRpWzctvfgw@mail.gmail.com>
Subject: Re: [PATCH 0/4] arm64: mstar: add the M7642 SoC and the FFALCON
 65S535D Pro
To: Emfox Zhou <emfox@debian.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, arnd@arndb.de, romain.perier@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Tue, 8 Dec 2026 at 16:32, Emfox Zhou <emfox@debian.org> wrote:
> Everything else is deliberately absent. eMMC and USB have drivers that
> work on this board, but they are bring-up quality and need cleaning up
> before they can be submitted;

Are the IPs used the same/a variant of the ones the related MIPS, 32
bit ARM etc chips used?
I have ~700 commits with drivers for almost everything on the 32 bit ARM chips.
It'd be nice to get some of that cleaned up and mainlined.
From what I remember some people managed to get my drivers running on
the MIPS chips too. :)

>ethernet receives but does not transmit

mmm I hope the 64bit ARM chips don't happen to have the same issue the
32 bit ones have where you have to manually flush the memory
controllers queue for DMA to work properly.
I have a memory somewhere in the back of my brain that ethernet not
working properly was how I worked that out on the 32 bit ones.

Cheers,

Daniel
