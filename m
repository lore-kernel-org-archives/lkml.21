Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.11.79.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511221;
	b=oSD8ynFHzuyQRoa82pxYwcrisoDyQtpqb2CpTwL6QhcBYZMe0r0A4n3xBMDVKsPkhoUZ
	 mdd88db2lJIzUTUsgQB0dRVcFTF8rsEzqyFYGd9vPvQvcmXY9fSwqQzvTlSbN/bzkSetZ
	 /Iwwn95tmlq8mjz/UShLFWS+SbV71P25oSD6MPcxt7sy/38BLHlRF4FEl6x1uehw4LixV
	 05jYCbVtKjms68nzXjWf1r7sM3mBkRzCcgQWvSDKOSykF3/jbundwudfAv25uVBY+DwSY
	 AtXgvMS7xnQtXDPr4gcbAmSZjBWKHVVg4HcVGsSMsWA4oKLBuhrNvtAHNi7L3rH82oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511221;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer-Info:Subject:
	 From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:
	 Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
	b=Cil3dpH5mKJ4xQrInxelOaF6Is0fpHW+xp7ihBR4dKImO90J5JlnOU4TWHM1fs46CYrW
	 fUhENqqk90OmhcmQrLanrANa9FvzPZ8dUKJEaUJyPeh1i0H8AjZMhSniRNyrgV7Je054O
	 UO8wJTQZaza3AUIN4WDMecy0FRIEJAibuivY2GKALGxFV0/GZQWHbq2cgXnzhJTbW+3z3
	 oz2jrAlU3nUrKXMw1ciAOMv4CbVLvFztixopxrKO6hd0pw7wvTfrBTUeZgPwZW4DhM3S4
	 ud5ASCbruUqWWFf9JrDzSYlrrd9cM90RqjglYvTVnZcKQ9OXTL6GGP+vI+Y5zpzhAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hatchling.org;
	spf=pass smtp.mailfrom=mta.hatchling.org;
	dkim=pass header.d=hatchling.org header.i=@hatchling.org header.a=rsa-sha256 header.s=mlsend2 header.b=hRXGAASP;
	dkim=pass header.d=mailersend.net header.i=@mailersend.net header.a=rsa-sha256 header.s=ms1 header.b=gHGnE2Fn;
	arc=none smtp.remote-ip=212.11.79.130
Received: from mail130.mailersend.net (mail130.mailersend.net [212.11.79.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93083606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93083606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hatchling.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mta.hatchling.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hatchling.org header.i=@hatchling.org header.a=rsa-sha256 header.s=mlsend2 header.b=hRXGAASP;
	dkim=pass (2048-bit key, unprotected) header.d=mailersend.net header.i=@mailersend.net header.a=rsa-sha256 header.s=ms1 header.b=gHGnE2Fn
DKIM-Signature: a=rsa-sha256; bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
 c=relaxed/relaxed; d=hatchling.org;
 h=DKIM-Signature:X-Mailer-Info:Subject:From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
 s=mlsend2; t=1796511215; v=1;
 b=hRXGAASPLXWFhf2Np7qPCa178DM/hcwMSsXovWqir7D6Eu4lnOzGrwvm+cMz+3rJgpU75Z9B
 HFefYGltHLeXC8foVkMl1Uhmk+e/XJ52zELUxJNpRq+I+Lq/v+IexAlsEciF4Wm5/nNDGiprdUd
 7v0kC158+qsdycT9QYiUYRe8=
DKIM-Signature: a=rsa-sha256; bh=OB9Zm28BTwYIaQSsGGmc9ugCM75XWsn8YyMfqSY6GoA=;
 c=relaxed/relaxed; d=mailersend.net;
 h=X-Mailer-Info:Subject:From:To:Cc:Date:Received:Message-ID:X-MailerSend-RecipientID:Feedback-ID:X-MailerSend-MessageID:In-Reply-To:References:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
 s=ms1; t=1796511215; v=1;
 b=gHGnE2FnCrQnuene/wP5RhLICrMZtq+fho8B0DxR3ohxAmDbNYwXGb7vrb5U+Dq1o8zlcjjh
 xM4I9Ss1PcLTERgTzyOP5i2RQstypWVrnQqhNt1IJIKiq61EI8BSuSLUet8gu9SW7foAT6t29yw
 A7V+xOQGJOWXjNGFWyMOwjE4p7HwuPnEeuuk/rDi7lqmbkJb9ps74wbEuIogteswV1AYdb3mwiF
 7cAp3GOOgr4qrURuocm9VqCqtwcB8UQ+VBFb1csjiXxm5D9DqUtK2TOjrA/a/HbasP36Pp41pLG
 Cla794SCmbWfU2FaTH4GgRRs3K9piGKkfDUdj2Oxj5wxg==
X-Mailer-Info: 10.AZlZWY1xGd.AZlZWY1xGd0MTN5UzN.Abp5Wd41yalJnblxGQ2dWZy5yalJn
 blxmLvJ3Z.gNhJDOmFWM0ATZ2kjMhRzN0M2M5UTY1kzK0MTN5UzN....
Subject: Re: [regression] WOF compressed files broken in ntfs3 since 7.0-rc1;
 fixes exists, but are ignored
From: Senjin <senjin@hatchling.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 ntfs3@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 Marcin Mennemann <marcin@mennemann.net>,
 linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>
Date: 05 Dec 2026 22:53:35 -0000
Received: from 10.8.6.187 by 10.132.0.99 with http; 05 Dec 2026 22:53:35 +0000
Message-ID: <6b1495ef6ecd30f524d6bfe5@mailersend.net>
X-MailerSend-RecipientID: 6b1495ef6ecd30f524d6bfe5;6a28fa140e692a474c395a59;r9084zv9678gw63d
Feedback-ID: r9084zv9678gw63d:MailerSend
X-MailerSend-MessageID: 6b1495efb64cfe4a8189b502
In-Reply-To: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
References: <43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info>
Reply-To: senjin@hatchling.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

(Resending as plain text, my first reply was rejected by the lists
for containing HTML. Sorry for the duplicate.)

Hi Thorsten, all,

Thanks for picking this up. Marcin's patch is the better fix of the
two: it is smaller, handles the case in ntfs_llseek() by falling back
to generic_file_llseek_size() as before the regression, and also
covers deduplicated files, which mine does not. Please consider my
patch [1] superseded by his.

I tested it on 7.3.7 against WOF compressed files on an NTFS data
volume: without a fix SEEK_DATA returns -ENXIO and cp produces
all-zero copies; with Marcin's patch SEEK_DATA/SEEK_HOLE return 0 and
i_size, and cp copies match a plain read byte for byte. A regular
uncompressed file behaves the same either way.

Tested-by: Senjin <senjin@hatchling.org>

[1] https://lore.kernel.org/ntfs3/6adc95fc26efdd1658b01fc5@mailersend.ne=
t/

Thanks,
Senjin
