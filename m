Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324286;
	b=n5HDl4+1QgGlKe78dumTjXHCRPb/+1rX5yM4z8NGvGljBpIlknuU+xd27Cj34SspXusf
	 JZvO/ywn00qWjWk3u/2/RsCOtEQiywM/pzEmdtvb2opIPyqj9TlhrmpyS/41QEUjq5vKN
	 SUirGWruzqB7i+J7KJfnUF4VhYtZnGiQfXJIcRC1ahxnehpGYk44EpC+7X3SJTpfip/yB
	 Khk7muGLykrTJk99BAF1qafFkw79bah2iVf0adfW/xVuVeZZfPwGwk96s9VECt50MxplP
	 EfePBX10IuRCmdLLWhRk5DzNEAVQ90zZ0hTNG3//UW01bBja3ksk9GFnEL1kiDIYRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324286;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C9f5prAP8aM12XyG2SwiwOApAQmOaIi+HKEm8g0itEE=;
	b=F7zhaT8R81VMreRHa7yvfahTsXLBFtxkqnNS5givVWQMA9YnyKH5n//bwAkdvRhJTWrf
	 /Zzq9OsUUh+AjgxUEFiPHs7xgD/E8z2ElnTIaEPHLmILQV5IDM949TlbiCvKjI0vdqrDK
	 aZ+ET7zDNrYkEBw7T7vhIUf05VfuyfqHcVrGCE4H4DiFzPDxlL5LLFDzEKoXvYIChFwsn
	 GcO61+CoukVW/yFbgRCUhDDtEs8GG0dU68DO2y9wleGCgiDRBK/4sfzYzTQ1/c64SXQRN
	 zYq69u82ZtewhJHvGy3Z0xQpWPy3mCnBosHAeSS1dAqANIsw1QQKCN6NMF9o+M3VZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="l/Xu1c8t";
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B4B606A31D;
	Tue, 15 Dec 2026 08:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=l/Xu1c8t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=C9f5prAP8aM12XyG2SwiwOApAQmOaIi+HKEm8g0itEE=; t=1797324285; x=1798533885; 
	b=l/Xu1c8tDVrnSukR+P/tPLIg0TkQHNBL8vo19X0jzPgJ1OUxOzQKBfWaGs2DwVJA7e6mlKQNFTN
	fybAmPy4LPzUXZyBCRzB+Sz7TCjPomLBYdqZvBLtlNr6wM1z/Qzay0zsRw0jdErPn5jMuivIktIQg
	VtOI6ENbQicLWdcZ7peuYfFixchqjIitZZHS/qN8FeBXGi30WY/dvWGz75OOanj9fsVRQr5TEcaQd
	JTnMxub5Yw6mjaYB3hffWX1Sy6Yq/XQ//Lw5lfqMhu7ZgshARItrCwRu9RVsz8W/rt4WmT0ZsFlpp
	EKQ2enJRmaoagmFzc1yqAH3dhZsXsBWNCxHA==;
Date: Tue, 15 Dec 2026 09:44:38 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org, hns@goldelico.com, pkshih@realtek.com
Subject: Re: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
Message-ID: <20261215094438.5e24f6f9@kemnade.info>
In-Reply-To: <8248c901-0e3e-42be-a0b1-937673f849d2@gmail.com>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
	<86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
	<20261214223048.73385bef@kemnade.info>
	<8248c901-0e3e-42be-a0b1-937673f849d2@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 00:43:39 +0200
Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:

> On 14/12/2026 23:30, Andreas Kemnade wrote:
> > On Mon, 14 Dec 2026 20:06:51 +0200
> > Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:
> >   
> >> On 14/12/2026 18:04, Andreas Kemnade wrote:  
> >>> Most of the code can be reused to support SDIO cards with the same
> >>> chip but having s in the end to indicate SDIO instead of u for USB.
> >>> There are several SDIO chips which are only supported by out-of-tree
> >>> drivers. This driver seems to be the most promising place to add them.
> >>>  
> >>> As an information source was
> >>> https://github.com/jwrdegoede/rtl8189ES_linux.git
> >>> used. Testing was done with the Kobo Clara HD. containing
> >>> a 8189F. In the the above-mentioned driver it is treated as equal
> >>> to the 8188F. Tested was association with a WPA3 accesspoint and an
> >>> unencrypted access point, iperf in both directions, system upgrade,
> >>> pings with differnt payloads.
> >>>
> >>> A RTL8188EU stick was used for regression testing, Performance
> >>> was comparable.
> >>>
> >>> Regarding firmware: On the Kobo Clara HD the linux-firmware file
> >>> rtlwifi/rtl8188fufw.bin was used. No hint about using different firmware
> >>> on USB vs SDIO variants was found in the above-mentioned source.
> >>>
> >>> Development process:
> >>> Initial implementation was done using ChatGPT under the author's
> >>> supervision, pointing it to the above-mentioned driver, the commits
> >>> reviewed, After that some manual bugfixing and rework was done. Final
> >>> commit messages were written without such assistance.
> >>>
> >>> This is RFC, before any further cleanup I would like to know whether I
> >>> am on the right track and SDIO is generally accepted in this driver.    
> >>
> >> rtw88 is a better driver and RTL8188F is pretty similar to other chips
> >> it already supports (RTL8703B, RTL8723B).
> >>  
> > I had my head into 8188f.c, so I am practically producing derived work
> > of it. rtw88 files have BSD/GPL dual licensing. Is there any policy
> > requiring that for new files there?  
> 
> I don't remember, but all the files contributed by community members
> have the same dual license as the other files.
> 
The point is, BSD allows binary-only redistribution, so if I take GPL
code from the rtl8xxxu driver and put it under Dual BSD/GPL and then
someone to reuse it under BSD-only License and then only binaries get
redistributed.
So then we have the a GPL violation.
The only clean way out would be to have permission from all major
copyright holders in that rtl8xxxu driver.
Even the above-mentioned driver which is a deriviate of the vendor
driver, is GPL v2.

> > Or will I just run into a massive backend and  the only
not backend, dead end, typo.

> > solution would be to duplicate that driver and strip off BSD licensing
> > in that copy?  
> 
> I'm not sure what this means. Why would you duplicate rtw88?

duplicate things that are under dual license and have a GPL-only copy,
so anything added to it but derived from a GPL source can not somehow fall
under BSD.

Regards,
Andreas
