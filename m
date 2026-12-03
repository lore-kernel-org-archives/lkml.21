Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302278;
	b=Yie1m6/8uIXzwnK5TO5o2tJXPaAdZH2+Cg/Nnz3sk6MT+nHPcXJy0IBhJzbpbCCZUGLd
	 gBRDHu0jOv3VVYv96YnNLpAcq5xOzSgmXm6v/2cLuSatQg804Siykwxdq9a9YcJwFuriI
	 lnu3lAndAk4M/zvp8X7mGT7kG3xgpNwtJripgdfPQLu6ixFcpUcs25J8P65gWgEwKnZ0V
	 GSo+5hCo9NsufTF8f1KlBY7YAQ4/h8f4RyQXu59qW2GfG6nDRmzecd2o34i8PbzbwiKdZ
	 Jao+GKQ/aKpVXAvHOKTZJP0U83tMtVJYoEnwYB1JE6fcvtDktG+cdK6chcviJI6IWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q3T/SHuI0WvD+aZCFAIoh0QbbmOIuWtq4UuOiuxpEjE=;
	b=XS80qYmXN05nKhaFVxfFW+bPTRt2C4kozubRd5CbyGJmWmTFbxjFfxCyCywDcbh0Okku
	 u2/yFhB8tLJ/eNUeDGllwzZTBeQ1KkuCJ6ghCdAewwC5RmI9Cs+tCczK2y9DHZjpmz9kS
	 NFcQaXwaBkU05sR1unPqtR2rbLrLbaqXB2Mdl4Ht8msK0an99nAQlxIewDHZM5Mb7CKUA
	 g+NLczJ4FbagGS8AIw4vDHUdahS/MLyTqRYZzXo6B5YDQ/Bi+Qu7vbGSlIG3X4ngl6/xu
	 lsY2/0ggbuDM5lm/y0J/ppdrdxOxxnROHLNl9Q5XIYu993ZK6RDHOoaiFG9iCSaPnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMrJElo9;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488B1606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 488B1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMrJElo9
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso111147805e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302276; x=1796907076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q3T/SHuI0WvD+aZCFAIoh0QbbmOIuWtq4UuOiuxpEjE=;
        b=PMrJElo9KtsP6EoIhkB+zAthlHzHT+cTqNNGI23BKlEvepodnvH/JHPzT+dJugVb6j
         Beq+CcMwA54kOvSoCzGwNHWh/VlepYsw5QG8ZdIEatGyGvvWVjPaWDOhgt8T1E95uLw4
         ehRnqcU0czlQd+KlILnyaoMxz5BUNX0AHedkv5Bl53IP7gX1KwtXLOoQGDTW2qWWc3EZ
         3nt4Vq9YaWwwtZfhlXfLgP8C3pJFFTHTWvaO6zE0LhZs6h9pBR+k0tXQPIA1GZBVaVzN
         MVQwV6FgD/J+D2YqFOCcYyIDMaPCXq39RRCX8DtnX3GkGPMFBqaekuySIVgqOqAMgg/6
         erwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302276; x=1796907076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3T/SHuI0WvD+aZCFAIoh0QbbmOIuWtq4UuOiuxpEjE=;
        b=yy0AZWdVSLDnpFheYAMyRP47IPWWgV9tL8FbOL+2TDhV1fM1eTH/reMXagSughV5la
         zTrNmoNTSqviKOrFdJzsdn+W8fYP9QzI4sXGDHCyJUUYN214eGJVGox0VSUa6uj/0u6m
         10GRePb/KX7e8Wz7HVdFm9ugr+yoJvaBZVo8DKSXTODUfQXAj6vvg6F+RdoSsg0rs47D
         WDgtiqVll8Km620V5lK0739hfjkG85irwPAr4+TAb+fupiDEFSPXT6e4KKS4Cvhi4Gjb
         O+IhnbssObK5JbmpFAEn0EkkSUewlvnROVLxFEZbJBStMMg2pEFXHibRi+Qe1f8/+EpZ
         D38w==
X-Forwarded-Encrypted: i=1; AL+hErHlSrKl4fvhLDE1yQPHp1WFJHJXiJH3SzHRn6+/5kOoAFDk2GrXyG1mvr2ZhP6z58oqn+Pr6kVBEZuNejY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9htqA5UOfIm04tv1oIhl5mg0T1QqBoyMAXchjlPmTW+hzBXMqa
	hbXQQybaXDLbCx4E1KNOFAkr3lcfxEgplcsm3MgoUtQ5JaU4moakuib8
X-Gm-Gg: AZFdTZfCpXlKCFo19oUTXX245rGecEie2ybpasup0eEniwi7WbQWBgkb7HaE8bp1e2v
	/bcvP8k1ZPJr1sFt+G2rxOZmApm9uQKPGx+TUvMXG+4vDXxcZ4ja1FdZTe/JQKZpyEv+QKr6nd9
	saHbxAzHnIrUdMT7F/WY2KDipgnZF3+5vSCdARqlLJrc2QDbmYQnVoc7D+DdDkDPJ/+RVc7zdPX
	E+18biV/nhaKnRr1Cb4z5iCmLUZEHFWc+rpaC47GbwOt8bIoVSfvbKOO0GRZX57Fwo0XDZcsdnU
	71A+4B/6IFNcky6MM3Iqj1mikqoUI//AzkUU5guYELe8dokJjQRJdSlJAy9g3rpnN4IqLYfz1TL
	4UES9GzLAM2OXjLZiBBpxdZY+1NQMkBc6UVgFOokNP34RcKf0J29NctTleBLP014osW4dGWOPMe
	aGXj00zKbLvzrjaODLzNMvQiihhmDVadSdYHKtseaD6tBRiKqi7rfmz7vI/89N7BJ49FOrSxpii
	33U5ciLWGAW76AjkTAU88EBHww9dZdweD8qRK/MI31K8krajqqAHN8ycL8zGXYwGVRxp0JMMv7Z
	fL2gC4vU5x5bFfVIiBsXs426+Hzw+T7AsCtTMVPG5oauGwwi+IxI+KlmtgGPmnw6QwYD9Y7Ujct
	PvTw0Ptw0xfdO8PY2Ig==
X-Received: by 2002:a05:600c:4684:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bbe5d90e18mr20797735e9.21.1796302275502;
        Thu, 03 Dec 2026 04:51:15 -0800 (PST)
Received: from ahmad-HP-ZBook-17-G3 ([185.224.3.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm76430275e9.3.2026.12.03.04.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:51:14 -0800 (PST)
From: ahmad baghereslami <ahmad.b1995@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ahmad baghereslami <ahmad.b1995@gmail.com>
Subject: [PATCH 0/2] Input: drive the HP ZBook 17 G3 touchpad LED through RMI4
Date: Thu,  3 Dec 2026 16:20:43 +0330
Message-ID: <cover.1796302238.git.ahmad.b1995@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Dmitry suggested [1] moving the HP ZBook 17 G3 touchpad to SMBus and
driving its LED from rmi_f30 instead of the RMI register backdoor over
PS/2 in "Input: synaptics - support the touchpad LED on RMI function
$30" (v3 [2]). This series does that and replaces that patch.

Patch 1 adds LED class support to rmi_f30: an LED device for each pin
that control 0 selects as an LED, using the on bits in control 4 and the
brightness bytes in control 6. It works for any RMI4 transport.

Patch 2 adds SYN3040 to smbus_pnp_ids.

As discussed, over SMBus touching the touchpad no longer wakes the
keyboard backlight, which the EC did on PS/2 input; that belongs in
hp-wmi and is not part of this series.

rmi_f30 uses IS_REACHABLE(CONFIG_LEDS_CLASS) so that F30 keeps working
when RMI4_CORE is built in and LEDS_CLASS is a module; I can turn that
into a Kconfig dependency instead if you prefer.

[1] https://lore.kernel.org/all/84b917b9feb4a934e67d0e8f25707cc1@gmail.com/
[2] https://lore.kernel.org/all/20261114090808.2572722-1-ahmad.b1995@gmail.com/

ahmad baghereslami (2):
  Input: synaptics-rmi4 - support the LEDs of function $30
  Input: synaptics - enable SMBus for HP ZBook 17 G3

 drivers/input/mouse/synaptics.c |   1 +
 drivers/input/rmi4/rmi_f30.c    | 113 +++++++++++++++++++++++++++++++-
 2 files changed, 111 insertions(+), 3 deletions(-)

-- 
2.53.0

