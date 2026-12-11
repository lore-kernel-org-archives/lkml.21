Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968743;
	b=tv787Su51HlS35rPdBatafDd9lBeQN2ZmbVXPHDxpk6e/J/w0yfaYjztqi73+1vMSY9e
	 N9cPAcPTRLY7voSeXQ7vJASkOpA/da4kEhbD/SrGsA+WaeeeI+EMWJAMBcip3TWiel7Om
	 IvwN5S7uSGwNRakELD6AsXpoeS6oSQksVGDK64BP0qrGccTNLpiVU80zsphi0rs/mAF7Y
	 oknMP2A1A9ZSP0csrcljNfuZ3SYjf8Figvu/HG3rzEHAzP75nI/BXDJQcGuPE2NtIjJ6W
	 idX74SYBTJ9OBxaeIGdfDSBT8jcNYSOVcQo7nc3tKJb3VNhHWfpaXIiyh9zmBj+5UPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
	b=d/5xgDOM2tSt5qnEmuC93MO1HQCsioThWo1iumTyR6oin+HMFlIdqmX8BFXTxQBin0R9
	 LQ4uP/DtLdPbOP/oJ/MXwRj+1PFSrns5shnl0bojWPaAJSM64TlknmYq0SRFSGlHYjl8V
	 bLdPRPCUFf+n4ZkeX8b5yHUWk1kMxv5hLy6IcDY8tcMKmXNlProLP3/9D905peEAWr5/h
	 r8hSpY9MH2flyhfxY2rc0PcrhJNjc/qqvXig/Ryzfv4jMCnx+lQ2hp749sIg95izPi72i
	 hfVayKVXDEhPAePGEZ7X6VZHT84KVzlsIZOUYi7QjBCKGme0E4FhESEs18DnXKptK7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pT0rRvo/";
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8F3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pT0rRvo/
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so1299455ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968742; x=1797573542; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
        b=pT0rRvo/sKrc/z75OajxKOt9/V0EV5wNFqKUGvokZrc2TwDZZsaBrb3o+XU7seFYyg
         MU954Z56vzNt1dbGEJZr0SndoxnGy5aCLAss4+OnLYeoGYOUSrsZpR+nF1rHA1hVqWh7
         DMNwOWHLXNTdIcMUv5YP52L7oUKCSzvvipKQBgFP2jMnEk1VSvGjYf6p/C84b6MkYEWm
         tiVjgBvlNQI1jbCrGauE/BRXm1VwYYcGgCQm/wP++Kz+3FinHDH0loIXoPf84vGx3Sba
         jkC9kTKoz+ILXkJbr6qYPvc1zILT5M5cN5jZot0L/PDHndNmzuQs7ygMHIXeRiCFgPdz
         e3Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968742; x=1797573542;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
        b=x6TIxXlJBqpRo+lB6ijuEJDWDpXUG8v7AejAIKLuVKY00+dnV4xbh+UAxgZ30OVEgj
         UDvRYmlzQhEyPx6k3PqknnvCqVpGkEbHnAhAH40ferYk0f7jK+iAULf2Zm8tvhuhalzh
         zkAtr7YUOxRLr2a57o9DP1AL+4jPdpijuNv0wqCqLHq8CfD3rmXWGLizBKTXBm++7Ne7
         Sxkm+mMkqS6oBq9fcGB0fCcb9pKiVD3NeG+sGNAnKbXmbiDbA33/wkQk5YTV24c10JHR
         fMlKC//URTu4wMcvnFcgAm4s1qVEPcrW8S+Ca+GcBWI8W94jz3L1t/kvsuCxCZou+R2t
         /xxg==
X-Forwarded-Encrypted: i=1; AL+hErH8pqnB7E6K0UYsC5Gz0/iOkk57Pvj0dkCQY8gaUCXoRKiOaboTihwCBNxlbzaYMHhZHFro5Ud/FIiTfnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmfGDZfhSYEKm7Gsv02yaEmbNv/XvunQiQgnZoADN47qVJ9HfX
	5k6AzMVPBPPH9dZH4wRJGzTlew8NO+Eu8d6/2WJ2iRIuOUhSRbWXU25O
X-Gm-Gg: AZFdTZfgrKm7LsYFhX+bke2HdcJ50lv6CkFWWMNOyS2tyceJKc+sXiyI6YOVHz0rO5U
	6+0mI9P48opEi9Bwc3OZ4B03f2FU0T5PzpEMCztGLtullppRYFeXHSflkWXC4vMRxAUll1szeek
	TpzZENukVaS9qk85hbGqU/TUP5RSGj986EGJP/26YyJEo34/BC+mr4I/dBY2mxEfK4mJ+RNuimm
	d0MuYn1i/7Gu1k1dyEyCMpTzAo1V8BToEuA2FbxCh6sw0h0HQLlNLOnXR0ijSrIxVxIdLXNbN4+
	etkFAsgRus1ixCdICiFoRkL/rEyLlFJDit0KdOIlwJnLaKTTcMPOCMXipEMndzpCGOAUmYaTRCj
	AS5b1fWtZL8ANsD+Df81Wct1YLQ2g/aUmejP3oGZ9Lv/R8cJ11jx41QqPYgKF0C6bEmj7xReHc0
	6T6k2HVgXeHOUNQi7CniIQeq7URI3abwM5rE+sHILSoTNA9gjfdooVTFJu1RPB7YmugSrToI51i
	pjmPiUoyX8l9p76zpd+Rx+XLUtzqMsN74GUIbvtG/lpqT6eGHy8+1pbEC8Nwo7kvd/qhRH262SA
	aQ8qjnEQU6DC35Y+QeuFdrGW7VfO/XpFJx9K5k68wuq9dInWb39shfyn5NCtHPvUr4V7lNYHeJ3
	u/yas+4nmqz9kwEuyWZRFOLvpv4r2ldEaQxXg9Ia4oXHPFkOht/7VWXMNtKo8Pik=
X-Received: by 2002:a17:903:2442:b0:2f3:df56:bd90 with SMTP id d9443c01a7336-2f47bc4e620mr15767025ad.52.1796968742073;
        Thu, 10 Dec 2026 21:59:02 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a3413sm8673475ad.46.2026.12.10.21.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:59:01 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Subject: [PATCH v3 0/2] HID: picolcd: Fix output-request and framebuffer
 locking
Date: Fri, 11 Dec 2026 16:49:36 +1100
Message-Id: <20261211-hid-picolcd-locking-v3-0-c86b731a50df@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WMQQ7CMAwEv1L5jEXjAge+gjgkjmkMVVIlgJCq/
 r0JHDnOanYWKJJVCpy7BbK8tWiKFYZdBxxsHAXVVwbq6WTIGAzqcVZOE3ucEj80juhEDj3zkcg
 w1Oec5aafb/Vy/XF5ubvws6Wa4WwRdNlGDm2q0f1ftCqwrhvGZT1QogAAAA==
X-Change-ID: 20261211-hid-picolcd-locking-bee40cc5221c
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 =?utf-8?q?Bruno_Pr=C3=A9mont?= <bonbons@linux-vserver.org>, 
 Clark Williams <clrkwllms@kernel.org>, Helge Deller <deller@gmx.de>, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 Patrik Jakobsson <patrik.r.jakobsson@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, simona@ffwll.ch, 
 syzbot+912222e4cb82423535fa@syzkaller.appspotmail.com, 
 Takashi Iwai <tiwai@suse.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Mika Westerberg <westeri@kernel.org>
X-Mailer: b4 0.16.0

Hi=20Jiri,=20Benjamin,

This=20series=20moves=20PicoLCD=20output=20requests=20out=20of=20spinlocked=
=20sections
and=20fixes=20a=20deadlock=20between=20the=20last=20framebuffer=20close=20a=
nd=20the
deferred=20update=20worker.

I=20rebased=20v3=20on=20hid/for-next.=20Commit=207e1b58bd6d36=20("HID:=20wi=
imote:
initialise=20rumble_worker=20once=20per=20device")=20already=20added=20repo=
rt_mutex
to=20struct=20picolcd_data,=20so=20I=20dropped=20that=20hunk=20from=20patch=
=201.=20Patch=202
has=20the=20same=20code=20as=20v2=20and=20now=20carries=20Helge's=20ack.

The=20driver=20builds=20with=20PREEMPT_RT=20on=20this=20base.=20The=20runti=
me=20results=20in
the=20commit=20messages=20are=20from=20the=20earlier=20baseline.

v2:
https://lore.kernel.org/linux-input/20261120-mail-picolcd-v2-resend-2026112=
0-v2-0-d7531fa8061b@gmail.com/

Thanks,
Aveline=20Noir

---
Aveline=20Noir=20(2):
=20=20=20=20=20=20HID:=20picolcd:=20Move=20output=20requests=20out=20of=20s=
pinlocked=20sections
=20=20=20=20=20=20HID:=20picolcd:=20Avoid=20framebuffer=20last-close=20dead=
lock

=20drivers/hid/hid-picolcd.h=20=20=20=20=20=20=20=20=20=20=20|=20=202=20++
=20drivers/hid/hid-picolcd_backlight.c=20|=20=207=20++---
=20drivers/hid/hid-picolcd_core.c=20=20=20=20=20=20|=2046=20+++++++++++++++=
++++-----------
=20drivers/hid/hid-picolcd_fb.c=20=20=20=20=20=20=20=20|=2056=20+++++++++++=
++++++++++++--------------
=20drivers/hid/hid-picolcd_lcd.c=20=20=20=20=20=20=20|=20=207=20++---
=20drivers/hid/hid-picolcd_leds.c=20=20=20=20=20=20|=2031=20+++++++++++----=
-----
=206=20files=20changed,=2091=20insertions(+),=2058=20deletions(-)

base-commit:=2047d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id:=2020261211-hid-picolcd-locking-bee40cc5221c

