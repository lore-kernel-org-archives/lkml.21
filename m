Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798848042;
	b=VSWmiiXptg+g+FFGg1gDcvosn8fb4PEwbZE6sbdpdz+SJvGv168FOyqX39iqv12qYkKN
	 WPoVLqiO47xZl8z/d5cBCvQDKadIHKJ5dlXynkDzmybn+ltzydyXxx/T/pY9spD06fHoq
	 GZ4tqkHiePKXlTRZOTI6Gvh5LkZQHJooqQz4rkf3EOg++1Ew89cWxK23esitJP0KWPD0I
	 Q0GcgyE5NVDmhuGTdcnhnLapD86kJP8LQGfRcnh+0CklJEvWrGo2osC6gWrTD7LBHsy2E
	 VU2icOGVKgLd+HhpbPAlRj+Bn8ollCrvqrvNXf4LL6ZdFb3hNPJlfxtVaDsfqoFmLQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798848042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxwwekMjX3W79vB+I2i5n+0RlubULbOW2rzCkEyH5JE=;
	b=emmD171dq5P4/J2BhO0ZT65hxqUWlb4VpsRe3Owvt9DA68Ad79+a8vYJ3mgMxDXIJD4x
	 kzf3VhCnRENGkXDzTs8tb5XcRwuY9LVuj2p5W5Hk1GrjrNWnq1iJTaL6ApV89/CtKRHz7
	 mcNiEqdPUheclJ+n/ljEMZY5FovcTTLm1TPLW+iWrv/klSdgVa/gMtKuVczwQvur4Yfvo
	 lNdBrJuSlX5aIbbY99WzruKIFTO4H9gDC98SHFvFsEfF2sUw7SOv4A6I6fIyNd9NwGMW0
	 SJljBisRUIJOA9iob7TG29F9wsEcO3tW8oL+XMRrj0T5r9BDosO6k8sDCQ3F/CP0c2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akTCPgCG;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AABB606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 00:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AABB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akTCPgCG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f13c94e364so4049163f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 16:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798848040; x=1799452840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxwwekMjX3W79vB+I2i5n+0RlubULbOW2rzCkEyH5JE=;
        b=akTCPgCGeX/q78ib1cYSXUBwYVgZwmgETep8WSJqqLUu3i7cvbQWDPxYuUctx0ERbp
         fviCoxRxX562p7rbGQPW1XRAw5+94+2J3tomGBipZbbUzJDpJVIzkoevuGwFuLW8kNcT
         9WmNIU9mTuPm+5+PaoxAv0uEQyhkSEoTSnH7DkRvso4mKfpsFxuqcHhC2/58zLDdSc0r
         NUiLrXb/0LSFOEsFxQ0DH3IXPTlJzPVcI2uufK26qsbY4aJV4lmKouLh6lI7eabrTZeW
         q2eE9aVsJWeOcQdwcjZzRg9565YrbGv4mGsz4DOa30No8oedhPG7aBnt44lsPgHNqqy5
         THcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798848040; x=1799452840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxwwekMjX3W79vB+I2i5n+0RlubULbOW2rzCkEyH5JE=;
        b=fVHeBG3Jy/65vb0IWiAiS+uerVbN0bd0JIFDjIfeLBr40N5jSkUTWq3mCGmbOcA8WZ
         hmmwEDauZeDO406XwqEw4/+1DdR6mfY6cBXhlNZHAntdnf7uLP9sgd068GmaOoyvx+1T
         iMUl6a8GifMgsZVVO8ucO9ngPfKibALQweSnOx4CAZDWx65TiDJVU/iSVGbZNg0V+DS+
         0+5f2hltCS25LeYOFQXEYQGWjSa9pHclWXwyuf8kE0BF4DzDGiY7CoGa3Prapd75xW2S
         3BIDWYA07V/J8uaeXm+/9zR7lY4rQUPV56ZezSjYZNYJSdIRDTmQRqoyfLBaAtNI/R9Q
         nkeA==
X-Forwarded-Encrypted: i=1; AL+hErFvEwqcTOMWKTn2hvVUY019bEak8qcHacBBzkfcRuSrJ63yrk+5+PBQ2krqYlDyw+FE2yjGUVXJ2p6cH8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq++FGMRnFqhJeEz8k2uwyzEaPN0w6mRCAtOu4r808b6MoJYMV
	9qW1rHPKsRct6cN5s1FTuivSJ/MAG97qZECYuEMgKFbUIWVr2c29aWWv
X-Gm-Gg: AZFdTZeZEVxkmDWwRghA8rxksCBG+ETerH/Y32XnNPNYD2TEdGhNzGqCpXYIKyOFK01
	eTg7uMI3bsZyt1N1VDw3rxFck5CossyyQ4d/goMdqRY+UZw0hEw7o4X3lerILBvXpB6XyxNyE0S
	a4dbOw+E0A9XmUXOjGFmxnZCPxNBFR+HdNOAw1kE8N+y3n7AVhzXJ5vSMCehI0/VNWItlZlkbok
	ajBCG47PADEZUv48Ko5ck8qU1sGoiiR9RFjoiuFvglAGkNv3hNGNn7CGk/6+2GIK79c4P+AoUE6
	18+cPuW2Rpjot4p9BjNSJOx6FqulWbp7do8Ho74q7AksOnJR2k5QNej8A065DC8TaIhqbVgW253
	IjGJm4vK02y1r63h7YBmoEzhSst0WS89iEaYy0SH3XI9CGT/Ps8LQb7joQEC6Op/eDZ1sbEJHVX
	UIemvWBa1f6PmXp00nl5BVInDgVIws4b5HNrc5zKQmRv8IxIqXoHibkuoKGRf/tvp6RcKQjvu8P
	gKDm3+tENrTD38H7V0CNonqL8gp1pStZV6qolQ9GPcnX99phRCkdMOX1ElnGsBxXeeNASWeEmUH
	TeY+otWzFITOocL3pTRcoI3AEquUjom80d7i+SMmX/KKRE6HxEQruatTV53tnPyy676hE7INi5n
	IrSJU/RMwtOg53U4DkhL2JW3UFXA1Ld/kkvJwo8rsm2hsAeytmLm2YgvoSHI3U74=
X-Received: by 2002:a05:6000:2204:b0:4f1:4b2b:660a with SMTP id ffacd0b85a97d-4f14b2b6b39mr52670925f8f.17.1798848039790;
        Fri, 01 Jan 2027 16:00:39 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm79286285f8f.1.2027.01.01.16.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:00:38 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: Tomas Leypold <tomas@leypold.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] usbhid: logitech bolt (046d:c548) spuriously wakes system from suspend
Date: Sat,  2 Jan 2027 01:00:29 +0100
Message-ID: <20270102000029.311512-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <5a6e9d44-52ca-4707-5b72-66d92dd799c4@leypold.cz>
References: <5a6e9d44-52ca-4707-5b72-66d92dd799c4@leypold.cz>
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

On Mon, Aug 10, 2026, Tomas Leypold wrote:
> Tried unbinding each of the four interfaces on its own, only interface
> 0 makes a difference.

Hi,

I have the same problem with an MX Keys S on a Bolt receiver, on a Lenovo
Legion Pro 5 16ARX8 with S3 and kernel 7.3.10 (Fedora), which has the
ALWAYS_POLL quirk. I think I found the cause: the Num Lock LED.

input_dev_suspend() turns off all active LEDs. The keyboard answers that
with a HID++ event, and if the receiver is already suspended by then, it
signals a remote wakeup. Interface 0 is the one with the LEDs, so that
would fit what you saw.

This is from usbmon, during a suspend that was aborted just before S3. I
did not touch the keyboard or the mouse:

  465.56  the interrupt URBs on all four interfaces are killed
  466.96  interface 2: 11 01 0e 00 00 00 ...

That is an event from device 1 (the MX Keys S), feature index 0x0e, which
is LOCK KEY STATE (0x4220) on this keyboard. The zero payload is what it
sends when Num Lock goes off.

Other things I checked:

  - With the system awake, sending the LED off report to interface 0
    through hidraw gives the same event after 0.5 to 1 s, 4 out of 4
    times. If the LED is already off, there is no event.
  - With Num Lock off and remote wakeup still enabled, the laptop stayed
    asleep until I woke it with the keyboard or mouse. I have only tried
    this once.

With Num Lock on it does not fail every time. Some suspends are aborted,
and others reach S3 and wake up within a few seconds.

Tomas, is Num Lock or Caps Lock on when it happens for you, and does
turning it off help?

I don't know what the right fix is. Could the LEDs be left alone for
devices that can wake the system, or be turned off early enough for the
answer to arrive before the device is suspended?

I can test patches. I used an AI assistant (Claude) for the debugging and
to help write this mail.

Lenart
