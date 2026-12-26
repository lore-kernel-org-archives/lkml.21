Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246599;
	b=E8i10nePkbvJeILMfOa81BBy2ugSH0ZGRt/SnQVk3tMcYp6X5PKctxEJO7lYAom9aY5B
	 4IamvCWqMgAp0IJXsinG7IC6cD3qSVzPctCJgjx6x4jbMGvPWF0gJ1BsCzZ8MS+OmZ7Cg
	 6/poouBMzi5Lgfy/31OrH5pDYKn4Da6pvrHhBIMI4MSv5kNPunOXHZy+RGjnED84rsYks
	 a4RTLrznZUpeb3aSfBfopGDZAxNFsHcVmB/1vIBYbHKDgrdRuArzPavPfaFLLTyiMYcOS
	 GMqZ9/WgGLfo3/rVDqRfUFR0K9l7lPcdNhpAnN3eAJCBrmDUnXblLYEKJpitdCv65Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246599;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=kwYSN+2kRSdSFWs5/sHiG2aRd5p9n8IVwm70KfoUPZs=;
	b=UA91UF2HPyf3pLLaEnR4LZQetar4QLvBMrn7nNWKw8kwXaDY1X+r3DwEkzOoS8nO2ASc
	 KIEujdv6FXxS7+hd8+QvWsAnihZUEG/PbdkI10ng6haNbzLK5M5UfLImcpyxSWGJ3CLad
	 hfZL4QtV874/xVfBPfaMYVuwDcrbdVqqsw41zEcREXThuI9Y3whuKILn3KQTtAslZb3dI
	 RnHC1veSfcN1JQ13Us3wv8wYw9cYk7ttV7xnFwh5upbBw7P9uUEHFoeGWZtAh35qAxP6r
	 0roRrxU1UgFrLi5zAk9yAJsaZF97yofjZXrMVGU0ZKyZ7ipBrXZlc88byiv+d4uYLGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b="W6JWK/9c";
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5FA606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=W6JWK/9c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798246596; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=kwYSN+2kRSdSFWs5/sHiG2aRd5p9n8IVwm70KfoUPZs=;
 b=W6JWK/9cB+QVHJXxCvc3vjeyLVL6kl/p1wrdqpytyD9LdJTe2ZDtxiGnHw/mctDemKOG6
 X32Ix9o9SY68m7iM/BumeCvF7VUnLDBAaRUEARII9KgrCBoTFeZl5FWGC2fKss+aUdVUeo3
 r8l6z+yri+dvQL6zprtxrKd2Z0GCiQhRufr023WMeo92oUgOE5u++xtjJQOdFapg999JndJ
 lkGZtfE7ENgWGwGbEZ49ChVwbnlW7ddxZVkawhINFah8X7Qa+DIZQbbUz6/Pmgx9d8zvQMr
 8di119fsTXmb5IiCLPlSPdGG+FzXYswW7VU/WAqermfbd3Ojyih01dzKzc+g==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xhG5I-AIkwcC8pU4M-JgVg;
	Sat, 26 Dec 2026 00:56:32 +0000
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
Date: Fri, 25 Dec 2026 21:56:28 -0300
Message-Id: <DNU97QCOW09C.3BNNTY7A6SD21@schn.dev>
Cc: <jikos@kernel.org>, <bentiss@kernel.org>, <linux-input@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III
 Wireless
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Ahmet Eray Karadag" <eraykrdg1@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261225023726.105514-2-eraykrdg1@gmail.com>
 <DNTRTNI4VCVK.WZ6O03KDBTRK@schn.dev>
 <CAHxJ8O9=Aiap7tGk_+iowNPwRYZzxD4v0Jxtvegk1Q1JaSTkow@mail.gmail.com>
 <9c507c75-a912-4028-9aaa-0731e833b0aa@bmak.me>
In-Reply-To: <9c507c75-a912-4028-9aaa-0731e833b0aa@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540skc-_IIGZ4
X-smtpcorp-track: sWaha5T0fQyX.mdT0Y7nQK3tH.-Lu2EAIDbZX

On Fri Dec 25, 2026 at 8:17 PM -03, Brian Mak wrote:
> On Fri, Dec 25, 2026 at 05:02:28PM +0300, Ahmet Eray Karadag wrote:
>> Maybe the button should update the ALSA switch instead of sending a key.
>> hid-hp could report SW_MUTE_DEVICE, and a snd-usb-audio quirk could list=
en
>> for it, update "Mic Capture Switch" and notify userspace. mixer_quirks.c
>> already has both parts: snd_dualsense_ih_event() listens for switch even=
ts
>> from a HID driver, and snd_usb_soundblaster_remote_complete() notifies t=
he
>> mute control when the button on the remote is pressed.

SW_MUTE_DEVICE is currently only used by the Wacom driver for disabling
touch input from the device, so using it in this context could confuse
userspace tools into treating the input device as disabled. Continuing
with this approach will require sign-off from the input/HID and ALSA
maintainers, since it's a non-trivial cross-subsystem change.

> I don't have access to my main setup currently, as I'm away from home,
> but from what I remember about KDE, if one of the mics get unmuted,
> while the global mute is active, it will turn off global mute too, which
> will impact other mics.
>
> Your commit message also states "The headset unmutes when it is powered
> off and the dongle reports that as well". This would mean that turning
> off the headset can have the unintended side effect of turning off
> global mute in KDE. Imagine a scenario where you're globally muted while
> you're sitting in a call, using another headset, and you left your
> Hyper-X headset turned on from earlier. After the auto-shutoff kicks in,
> you will end up unintentionally unmuted, which can lead to some pretty
> embarrassing events...

Brian's claim is accurate: checking the plasma-pa source code confirms
that `AudioShortcutsService::handleSourceDataChanged()` disables global
mute (unmuting every microphone) when global mute is active and one of
them is unmuted. The scenario described involving auto-unmute on
poweroff is also accurate.

Best regards,
Sofia
