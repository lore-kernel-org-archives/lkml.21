Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076352;
	b=adqLl6wUWU+Gb+C6OJxNmM6pMyquyqtWPIeF+0nIywhDS1fMnwMXpSx1KpYHSPR2FXMo
	 1SVRo8lUBgiepwZPfVxP9ABOSvYfVfDwHaKJtFP9hAIbcQrWlXTIu3gOFH8eLqYIY4LT+
	 ohlY8PxonQOsfCJ1v1RZfXvonbyRk0uQmD7FE6M/6HkjUUlQJBDwkyJRYVDDsg7Y7W5mo
	 DBCpox0zHVduL3giESbr9KZbFvxIfiqjjR5n72eiyW9tGmt3wXW/Y2BlXKvSlOslIKHJS
	 l9QPfO0TiBodIDCh3ZBAAf6Xr4lU3u71ts0JDO8+A+3IrX/+QLa67volsuaxvsKPPzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076352;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=48OWsNHrlxa3INyISY0LF7euqtNop38Oo6f/rLh4C2Q=;
	b=i2Hs9m9YjzxRFf96PuamI5yp8WsoH0bfzfZqiXrhpUuCybPhOQPz7U99/A5G6tQ8gCF9
	 LkbrgP8ohOut66VDHEX3t2KwwtiB1XkbhY+WXo49boPfJYSQsjZn/687jnipJNvhztoP4
	 ZdijjMed2bpIZut5FWNYVttYEDokb6m0fMoVqglKraN9yXBOTe4+g/sy47oitYu0N5Ygw
	 Xx5umwTE3pqNL7CgZOV9vm6PrDg3Zggkuqn8/2QvCnzb/XjnTGze+5zdrakuvT6falIfz
	 gBt0ermIDe3JRjApGl+uoLBIpcyo98XuvNlYkIIl6zbIfLD9BQrEOYuTQ4AowfXYciA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=j7a6c3dxevhbjdjkjsegd4bzfq.protonmail2 header.b="nqth/xM4";
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE260606A31A;
	Mon, 30 Nov 2026 22:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE260606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=j7a6c3dxevhbjdjkjsegd4bzfq.protonmail2 header.b=nqth/xM4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=j7a6c3dxevhbjdjkjsegd4bzfq.protonmail2; t=1796076349;
	x=1796335549; bh=48OWsNHrlxa3INyISY0LF7euqtNop38Oo6f/rLh4C2Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nqth/xM4RLp86D1GiPglz3XRPTm/lBCAP2W+W0dvryJVxcB0E1SlRUApo19dGHxhE
	 xA3lh5TsiqJg0uZy2YrsA9L1wmjPh9eZ9qWdBEBIUy353Y0dpX0QiSYoOBOJQ6eJbF
	 rQ4C7yTgXHGIFhHptVMAw0dNZRh/tiKk/3STx2snZK2OiDoHe4bGsMZtlWHQX6x/LN
	 HcNmX6ishpxPPV5tgVm/iaqE8MIeoMH8VupqxXW4OqPTTyAaxEccn7RrNAB7C+X/jZ
	 FJ/k4uiN2q7prlLxphLH9/24uLA0Ty+694RsExuwIK64CI8OGoURpg4VUihputIeAc
	 BLeqnLjm/ryuA==
Date: Mon, 30 Nov 2026 22:05:44 +0000
To: martin@rfdeck.de
From: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, Luka Gejak <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 0/2] wifi: rtw88: honour rate, retries and bandwidth of injected frames
Message-ID: <qXLyqIih9VvrA-qaOl6f4MzV3V83wUjp-0OU3CmFAnCCSlS_xkyQdMikPjVKzTWF6xryglhmlvI3Sw9ifP6XECOMaK8LcQydwyin-OdiRT4=@proton.me>
In-Reply-To: <20261130221610.Horde.eFHjZseA5_cEXfOmVYWbspd@mail.your-server.de>
References: <20261130221610.Horde.eFHjZseA5_cEXfOmVYWbspd@mail.your-server.de>
Feedback-ID: 201311995:user:proton
X-Pm-Message-ID: 6a857df5efe8615bdb1b22503b77b65a9e222c1b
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
Content-Transfer-Encoding: quoted-printable

Hi Martin,

Thanks for testing v3 so quickly, and for the Tested-by.

> - At 80 MHz only with a retry count: with --retries 3 the frames arrive
>    as VHT MCS8 NSS1 80 MHz, also with short GI, and most first attempts
>    are among them. Without a retry count, i.e. a retry limit of 0, no
>    frame reached the receiver, although the TX report says retry over
>    for each one.

That's odd, since with retries the first attempts do arrive. Ping-Ke,
do you know of anything on the 8812A that behaves differently with a
retry limit of 0 at 80 MHz? Before this series VHT MCS8 didn't go out
at all, so I'd leave it as it is unless there's a known cause.

Ahmet



Sent with Proton Mail secure email.
