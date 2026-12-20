Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.228.185.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771446;
	b=QBTiRG3cOQjGAOXQ+ZBWGo5ME4enXzLQGDVsXCDtxCQ47XDp1roCTK34giRszUJkrvqD
	 45D/GinrwycJUSmBOnIxMVy4g8WuGQnKgqQWK2y84JZNwtxhvjDAidK2wOrvyEiFq/f9T
	 gFkoS1gy4qgLnmDH/UyHoRw/j29GN13sq6jWFVtvbQygh0OQPuOUwZIbFomWpJ/e2UJzz
	 B5xiJjTzPOGowZOoHcUu8UU7VqaozjUHnD2zQP3GNctA9fO3sRZyrAyC5eRIBb+TEMvlc
	 K1DIgf/OSGcgwkwX9mPmzCQodyvfj3YvAQQGMLMfktDErj9ygMSpX6BN63MB1NAcITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771446;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:X-Smtpcorp-Track:Feedback-ID:
	 X-Report-Abuse;
	bh=qFxSBx1/obyhndR+bq68tk5JjI0KfjiH9CR5N7tPfZU=;
	b=sHxjOL6j8xHhL2CnKDv10lRoNvsKWicp3/8CP1DiI1rKWpxasUr2zlT1kl7ynDLpf8M6
	 PTo4ayURkHxGStZEaIsbv9YqldIKIPlNW5SM4ooV0W97LxV9MvA7bb40T+pSj/Lcofxau
	 5ZN33tQ6HAcVnzBZjcwWJ6Tc+rSn4T6WmTwx3bcVuG8wuyOmZTreADmHvKgwWMdjBgyyI
	 eY9WnqPdkL02U7HH12L4fzhH/QOKa9Mk19rTEr2tN/rCTPDds5TDxkJYNBZFbxMepaVtL
	 kTXdFKWtcHBRi7y36JZdwCMf8bLnO23lGAm9vXwnSMq62Jpy0kbvmiLFSgcYJ3N5Pzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=w589Nne7;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=VTfLmGSe;
	arc=none smtp.remote-ip=43.228.185.178
Received: from a1i434.smtp2go.com (a1i434.smtp2go.com [43.228.185.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AF4606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40AF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=w589Nne7;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=VTfLmGSe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=smtpservice.net; s=mi0c40.a1-4.dyn; x=1797772346; h=Feedback-ID:
	X-Smtpcorp-Track:Message-ID:Date:Subject:To:From:Reply-To:Sender:
	List-Unsubscribe:List-Unsubscribe-Post;
	bh=qFxSBx1/obyhndR+bq68tk5JjI0KfjiH9CR5N7tPfZU=; b=w589Nne7PsQxcDqOLOpM1tl8JG
	PjE02kaAXPgx9DtECGsoNtMRhF/8n9D8bN5uqV7r9m+NUDlhCFGkpruYIglB+kuzYgV1fKgwLYPit
	XKU6WTzzMsdmkhHLriPOBr6gli2XwG0+k9bq4hW5K2ZFoTs+ESwENqe313v0zNdc/1TQKbkLTuVcP
	8Wl8qcEXGTQBAI8K2c88zjtVXnwmqlNeFycoLVMgBTlOgSQhUfFEHRwaIxy8u/OFHiGmttx1a7Tjs
	WyWBGtP2jqX3a0WUmW0tXsmFBUgghwak81yGAPif1AhN/3OJyzzsxTFUj+8uVEtMhCzvtgc3jHAIH
	SYbc/4xg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1797771446; h=from : subject
 : to : message-id : date;
 bh=qFxSBx1/obyhndR+bq68tk5JjI0KfjiH9CR5N7tPfZU=;
 b=VTfLmGSepaHQc9ioVeUpiSQPw5XnK9bZpW72xnKy4+0qbcLZg/Sue91iNmhz+REtZg1Io
 FO4gX/y7/TEp1NYctycVCfd/118whLeGt1FzwIKEqwF7rqVMXbLqmmOdLU8xrL2GMHbFSsL
 8EA78NnJz9fQpA/nqgBbMdRYaRf8KALPnw1Irwpm7ztFAC+CP3xOMk8i75I1C1IUCKV70Ei
 5zr8/kwiTQxPvn8yb8zUfJW/YqFKxx2fVUZMwKQjE92iIInVDGkcSYJ92AHoNWmLfYgpf9j
 qpaPy5S0CpZu9JJi3yxm7V4jk8TX3h9xk78bbAD5UyVPg3rJKx+F0sLT/+YQ==
Received: from [10.45.33.53] (helo=SmtpCorp) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.94.2-S2G) (envelope-from <hskim@dilluti0n.com>)
 id 1xfGTP-bD9kkG-PP; Sun, 20 Dec 2026 12:57:11 +0000
Received: from [10.40.244.132] (helo=dilluti0n.com)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <hskim@dilluti0n.com>)
 id 1xfGTO-4o5NDgrrXY8-eqkz; Sun, 20 Dec 2026 12:57:11 +0000
Received: from localhost (<unknown> [10.42.0.2])
 by dilluti0n.com (OpenSMTPD) with ESMTP id 44e7dfa1;
 Sun, 20 Dec 2026 12:57:03 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
To: Greg KH <gregkh@linuxfoundation.org>, Linus Torvalds
 <torvalds@linux-foundation.org>, Linux kernel regressions list
 <regressions@lists.linux.dev>, LKML <linux-kernel@vger.kernel.org>,
 linux-usb@vger.kernel.org
Cc: Thorsten Leemhuis <regressions@leemhuis.info>, Philipp Plocke
 <philipp.plocke@delta4.net>, Augusto Caringi <acaringi@redhat.com>, Mario
 Limonciello <mario.limonciello@amd.com>
Subject: Re: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS ownership"
In-Reply-To: <2026121915-grant-food-0328@gregkh>
References: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
 <2026121910-collapse-unbeaten-104d@gregkh>
 <2026121915-grant-food-0328@gregkh>
Date: Sun, 20 Dec 2026 21:57:03 +0900
Message-ID: <87tsk8p0tc.fsf@dilluti0n.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Smtpcorp-Track: AsKsOvtmX-aF.3E3trfRew8PM.XDrtdAa3i9u
Feedback-ID: 840244m:840244atORciv:840244s5EMniRu6s
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>

Greg KH <gregkh@linuxfoundation.org> writes:

> From: Mario Limonciello <mario.limonciello@amd.com>
>
> This has caused some unexplainable cases that the system warm
> resets from S5.
>
> This reverts commit 5550405351199fe78f4a3cd606c07f5ad7220e1b.

FWIW, the reverted commit also introduced a boot hang on ASUS TUF
B450M-PLUS GAMING (BIOS 4622, Athlon 3000G), with xHCI controllers
[1022:43d5] and [1022:15e5].

It hung on

    EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
    EFI stub: measured initrd data into PCR 9

and nothing further was printed.

So I added the following command line

     video=efifb:640x480 earlycon=efifb keep_bootcon fbcon=nodefer printk.time=1 panic=30

to get the messages on screen, but with them the boot
succeeded... much like Schroedinger's cat.

The sad part is that I had no way of knowing this commit had already
been reverted before spending five hours on the bisect
(v6.12.119..v6.12.120).

Anyway, I'm glad the problem has been fixed. Thank you.

hsk
