Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197537;
	b=KYj8/iAw6lcvZZsSSw2eo7srXcNlUU57iY/m52Xuw2H+9RwzKWPs4fKs8v4OMpiM2+zl
	 xuOcSkA9CPNoqTgzqNRjufah1nuNKTNwfLtz/rQtvxtAOlIZpTrFgErO+F2mFbf67Cxit
	 za4r4LKiqhCeGLEY0IuWedIQJb4t0B/8RQQAYGNO3FNJ2QAikOnrr2SLk4fODy6A7KxnW
	 zv47ajEq1H/MTtZBfPiyv8zXT/iICSjTx51mTGmEIF5ESLdpig0M6IaT69N/s/CDkX9ni
	 bSQb6O+mGQ4zADDhD58gUDG0Nnpsk24Bo/2F8uPjWNLKFNgOZ9qkOh0DFU85scwyTBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197537;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=zK3oK7XR0N84xI+rEIieIglXtXNAqBm955TsVWIaaZc=;
	b=pjoQZbU1oR5v6t6T/b8O8YcsFgj+LIfNUOUM3EQ3m3P0DaZMq/FHz41gLdmjoFKyZ0Tv
	 i3UZkRE2Xp5IUEOYzdUSvp78cnWbPphI5VPdOQYScZxwZGNHmDlx4rXvxD5R1Ar64+WTP
	 g31EJ+v7mKQ4PFXPLtihwLwylfKDTdEJR9rjG83l+AWPl1C26rWI6RTiKerReSv1kiL+s
	 7I+5TeXBMLPVs6ClT50AOg4ROolpaSfHzTrGcZKhkQQY2dPoHxezUx4qzOjtITu3rz6bf
	 hq1UMCj6sXIrm71h/383MBn05Zkl9+VHs7hMQxwDOX3u2ibXR5oYJkdwRFqM9pVDY4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=BSVL6w5u;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D286F606A323
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D286F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=BSVL6w5u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798197536; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=zK3oK7XR0N84xI+rEIieIglXtXNAqBm955TsVWIaaZc=;
 b=BSVL6w5ukFAYX6OxvGVE1QH06fWC8aGZjbbJ/E+5izWgnEo67Xk7+/oSnbpEZm+Kx788G
 /11ToMU9Pdd+ACANU3EiRE7RC48VWLkyPFjfU1w6yRfNCYRqd/9q+8w6sKiwbeJ3X5iPuzF
 CkOSOZRJwkk42gvwMne3Wxb5JPkSquxZb9VIUtXqsvgMaLOwPWMop36gCrQk6dnBROoaUy0
 84gjsoOtMoaVZr6lNZjVfD/DGTJz4sIXamJDJgQHLokI0qDfZ5GU+ZtEAod0LXlQWTPltst
 PG33dEylM/kRHqaQLYmXhJvgGPA/7CPyzozRd3SkV3bnwwMKgdtG/zO/oIfw==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh3K0-FnQW0hPmtIN-3R4H;
	Fri, 25 Dec 2026 11:18:52 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 08:18:46 -0300
Message-Id: <DNTRTNI4VCVK.WZ6O03KDBTRK@schn.dev>
To: "Ahmet Eray Karadag" <eraykrdg1@gmail.com>, <jikos@kernel.org>,
 <bentiss@kernel.org>
Cc: <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Brian
 Mak" <brian@bmak.me>
Subject: Re: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III
 Wireless
From: "Sofia Schneider" <sofia@schn.dev>
X-Mailer: aerc 0.22.0
References: <20261225023726.105514-2-eraykrdg1@gmail.com>
In-Reply-To: <20261225023726.105514-2-eraykrdg1@gmail.com>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540skc-_IIGZ4
X-smtpcorp-track: pP7raVwDzpN7.AzNRoI-Ouwq8.SZtO0QfQGpM

On Thu Dec 24, 2026 at 11:37 PM -03, Ahmet Eray Karadag wrote:
> The mic mute button on the HyperX Cloud III Wireless mutes the microphone
> in hardware. The headset reports the new state in a vendor defined report=
,
> which the driver ignores, so userspace never learns that the microphone i=
s
> muted.
>
> Handle this report and emit KEY_MICMUTE. Userspace treats the key as a
> toggle, so only send it when the reported state changes. The headset
> unmutes when it is powered off and the dongle reports that as well, so
> the state stays in sync across power cycles. This follows what hid-hyperx
> does for the QuadCast 2.

Hi Ahmet,

I previously tried to implement mute button reporting in the exact same
way, emitting KEY_MICMUTE, but soon discovered it was not feasible.

The HyperX Cloud III Wireless exposes a hardware ALSA "Mic Capture
Switch" via snd-usb-audio. When the microphone is muted via ALSA (for
example, from GNOME or with `amixer -c Wireless sset Mic nocap`), the
headset syncs its internal state with the incoming request, but also
echoes it over HID through the HYPERX_RESP_MUTE event. This causes the
driver to emit KEY_MICMUTE, which makes userspace (such as GNOME) toggle
the mic back to unmuted via snd-usb-audio, triggering another HID echo
and an infinite loop.

Since we can't differentiate between that HID echo and an actual button
press, there is no way to reliably implement this feature as far as I
know. As Brian's reply showed, it is also debatable whether this
behavior is even wanted by all users.

If you find a way around this limitation, please let me know so we can
discuss this further.

Best regards,
Sofia
