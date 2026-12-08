Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719640;
	b=T1Jqa44F2G95fNx9VyQT7+RLbVBUKB5cj5p9t88hROUt3wFrMqs+s6S8w53r2uj1O4DI
	 HD+pKFcl6CgxbYvKRlua4c8c34TuQTW6qHWi79J9GqdyPrmGp26bUMbsoI+gjsxQevvS7
	 XTFrtrFuSPEBDYAvTIgFsF2fpUWzgcYYvLRfF/whrbuTs80l091qzkht2S8/5Et+4z/U9
	 WNgog0VGYOeVPPzpJ26cjKgXW1XbDOpOWjNmXxjowYbKUGzWYC6eonjeoAaxRi7SDc/B4
	 lHHmjWc75BIwi4j8CoxG+xI8++D7YlVYD0IJUdQlAU91s2ELRqyA9dc2g7TT2iT7P3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719640;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=RBLP4hOPYI5DPb/8Q6x38RO9plvRpZ4hHD3RiQsgnCQ=;
	b=JQFASHLOrezlBt54xcBENbn7TBPiwsosKFKmQ79ajgooaqa4WnC301+dQmOBBOqLsgaG
	 ChuEokuADMu1iE/+8TzbT/baHpsnjdRgxXHkKnOAunMQ6PsODNwVqyfK9QndRJed3APmr
	 sEJCJhxbQwDkEnKCPxccms2xt8IDj1sfXt234hik8BvbAbZrC7H6LNXaDZcJMzdjfsUTu
	 JX+uhJQJ3FJUcB5O9RZqpqzRlVjF8cSHRE0yZK6WA4oWhDWr3nr44qdgM1+lsSuAwJDSP
	 hfHJ2oxM5qBCndf4ODTspngNsYi7RfbKuyBYAA295bvYh98FchA/rdoJqBfYWFkJA3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="W0B/JH3d";
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BF4606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13BF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=W0B/JH3d
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jkCJY740WzKqX5;
	Tue, 08 Dec 2026 09:47:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796719630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RBLP4hOPYI5DPb/8Q6x38RO9plvRpZ4hHD3RiQsgnCQ=;
	b=W0B/JH3d4hcu5H7NG1ER81NpZrahLD/xuXenqprcQd8lKsDf3SJDZaBGKqA/TyG7Ip41zT
	uqeeM+p3JTz2VykNSU9OlJw+6BpOnczqisW1onsFVTc27TmLxK6YXl5ujN9SuP/n4MFyb2
	vvw/jjYAd75tdFKzFyK0D0S5R8PCd1UHbIbhF+s1c5cCtjKxnPqdy/4O+V13AF2uy5ATMT
	/6iGPtwFWjjTMWy6a32z8MZ6qwa3f/dbAONx6Egs3bomZbliIkF6CS6TJ26++lYBDHA0sQ
	b5xoDtgWeKHP5uy6E6oXbh9UIMqGK0yOQXiYmZNSvXGhTrh9iS8V4PHjjMkz2w==
From: Alexander Warth <alexander.warth@mailbox.org>
To: Ruka Yoshida <p5cn97m7@s.okayama-u.ac.jp>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/tsc: Require a deviating refined calibration to be reproduced
Date: Tue,  8 Dec 2026 09:46:46 +0100
Message-ID: <20261208084646.3072197-1-alexander.warth@mailbox.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <94734155-dc7f-4db6-a665-2f9ceff91c76@s.okayama-u.ac.jp>
References: <20260922091740.344611-1-alexander.warth@mailbox.org> <6f02a36e-b399-47d7-a7eb-18e59d667a14@s.okayama-u.ac.jp> <20261204072241.3374616-1-alexander.warth@mailbox.org> <94734155-dc7f-4db6-a665-2f9ceff91c76@s.okayama-u.ac.jp>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: bgi6ena348umerjkgxis4fe1a93aowdk
X-MBO-RS-ID: 9517b651c262af68fe6

On Fri, 4 Dec 2026, Ruka Yoshida wrote:
> Without the patch, the watchdog marked the TSC unstable in
> all five boots. With the patch, the TSC remained the active
> clocksource in all five boots, with no TSC instability messages.

Hi Ruka,

thank you for the careful A/B run and for publishing the logs.

> I did not observe this message in any of the five patched boots.

That is my mistake in the previous mail, not a problem with your test.
The patch only prints "Refined TSC calibration not reproducible" when
it gives up, i.e. after three refined samples of which none matches a
previous measurement. A single deviating sample is discarded silently
and the measurement is repeated over another one-second window.

That fits your logs. In the unpatched boots the first refined sample is
about 1600ppm off the early calibration. In the patched boots the
calibration message comes ~1.02 seconds later, i.e. one window later,
with a value that agrees with the early calibration. A disturbed
readout would also restart the window, but none of your unpatched boots
shows that delay, so it is the first sample being discarded without a
message and the second one being installed.

Since the discard is invisible in dmesg, v2 will log it, so the
mechanism can be seen directly. v2 will be based on v7.4-rc6, where
tsc.c is unchanged, and I will Cc you.

One more correction to my last mail: my machine has a Ryzen 3 PRO
2200GE, not a Ryzen 5.

Thanks again,
Alexander
