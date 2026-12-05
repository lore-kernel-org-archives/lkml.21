Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452548;
	b=LSPXhZQG3ZNUwi1mQv8M5YoxINX5jAXs3IPsbtnOmpwXph0BLFUIiqEKRhRmkAvAF9ri
	 XW9sCYG3ZfLfEx1UeTgX9Bx5g0VoTqTXGrEFLAKqozgPTz8NQlD0CPZMyNbjT4vVFLpeB
	 k/iG94agZzSqcJMUAZGcTX+98eXhJrJbu4+TQud5/jcnym2g+cXyjpge5EF54DpvvOiNe
	 rT2BnvAJXIdRWlHUZripecqmMQycpKMlS26BCgupwF22wZTLhUv1JE+ZWzFCgQdpcWqaZ
	 dkiAzL1rhZuUKCJkd2cIQd0fbPugFLECuXBcndS3YwiDGs9D/2VR4rf5rQpxD86UOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
	b=CCMgZgeuYXmp0pNGmR8fjscCjsi6q+UyZbVT3FPesvmtapl0hlfVQ4+YG3ug4JiHEdW2
	 DMRYh79AxPpmrnpaXgir2HTe2B7QeTAEtHTeyphBudOVHn4+XLQyNF77luRMk+d/ISiks
	 PzWHs/eYdzWnGL2EY7xN9yG5RLuhH1Xy4N1Ahj7Q6fzTBOTyqiOfdkqB0lCP8Ni/a4LMj
	 CJlf7tZQDd4PUG7jAqBLx8mAYDT1bEo+hhs38yJBju778VKn86Shj3u37Q6F80lmTSKDq
	 fHKg6f9ZMxcRPeLf7fCuMDEQP58uK0La1Azefh2VjBV7PlKZa3Oak/3iav5pJGgXc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ner6pFzo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1831606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1831606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ner6pFzo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so8722eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452547; x=1797057347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=ner6pFzodK/85/66YJFkMyrJhNksRI+HGBrXcaACPC31vBjhP4ooh9J7jz0uQ7LEpC
         9QqYzew9EMcKCrXf4WCBRlaPtwMf/5JQcVaZBZccw2rqBJR3PYTTCafThHC2ODnnS7KR
         cYNELdfamvg+Nz+F89wF7GawRwWTP8T/7RiqJzYC0RLfv7YrgEYi8iIf+4R/5aGDV+LP
         EmQ2LAa9ovNQIuGoJTeMt5oFv6J6M8G04dE+cyhHf2pKU5O0icaPkmCKE7GYYLDzY6hJ
         KlehYvoM/BSB1mVSxiAmT8GU0w/XEfUcu+W8eIfIRH1ZblHEuUYBH8X/7pxHnr4U+Le9
         LwrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452547; x=1797057347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=yiYFWhHTYZkOf1WKgougzM7yzmBLqlVs06/zXWYfrdPJwOd9tOs3H1cl4rQd7mhPuL
         pHShvZDBq+MAUp8TMo7ABeohs34EQFtuvkYes/u0TUmKh4XHW5nBx92n0JyoUeFYv5s8
         OPADjkA2ES0XJhqbaxrQSP/bcBDyht1Kho5kur74HauwCFTDOaEMP2ksmOesE0Ob17WR
         sb4LtDl9/izPjIx9pWnNNlp+Nyw51chqdLGjkuuN+Lyv22gXT/O00fFO2xv+jenMQDbL
         ubM39tkr1zqbYfCJWpU+6vabrsLuc1DOk9SIzspBPkeuLn0OvL3D4XM4VpGcQ1tyC7UE
         xYiQ==
X-Forwarded-Encrypted: i=1; AL+hErF9y9tzqB1VGayLvyxiTDMwUUzywmAfnHLHegVekM9U5YdHRGvTYVurzLxqNF7vJ6tAi/s8a2FwuVIMO80=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlvdXsNLqPuat8txM6mTqVtwT0ekKzIf+nkkPUrHMI+NVXPRxJ
	0fO7drlXSZvSAFuRffaflaFF03NZgiZBOypop4HZpQodHk0u3jgOWG8t
X-Gm-Gg: AZFdTZcWqa8OAog9Sv1SBukmLFeiHKlhHOgpLBjQlMJWx3O9rdnVavveNjCyFxtrK0D
	gB0ilEZaQce8M3iAxeC8gqGcvGkshvYz+K0VHauXnICEg8IA4hvWgAeHtBDeQqw7PYa2Um1UjF7
	5WJaqklC3y9zfK3YgCVEztzbtrSoR5as6JyUiITEFdcSEu39OKp7WQWQgqwf6BQi9i66uHsWCVq
	oarCYnEHUMyaA5xefGc6e0RXfFh88gvp9tlRYOTJ6d35i2i25I4/FHWJCG0S2gFjZX7teNqBBpk
	vsDG/sj7Xn8cKKaIZShE6z/2KO1CyHFPERxzKcH7nh+13pmm7CxgYgAjJ3IiQTsKrX2ZbOejYKk
	TII1w17gzkqVfdQyaTO3Ab4gxmVW/m7PPCMASTWhjjkKd3E6BYn6t34FBq24Jv7fW6d9LG20+I1
	OERevnNVv4jrveoCp5/hSIEUNmEf+1INgSCn9fUCgGLReMaZ7noAJm83FBBQ0+mcrLmVXU7Fbi+
	Z4zfiReezwD0vORRTFk1lNGimjYbDuFXNs0pY7qqg/L01RAuPs5rkBw3SX55x5a0Ad5pmODZASp
	LKEiW4SCaSz+3t1Kh1sOQ2JfxUS7J67mVQ65hqJI9ElbZyMtxWzqi7dI2BpEhgso7VQ=
X-Received: by 2002:a05:7300:d084:b0:369:21a:dcca with SMTP id 5a478bee46e88-387520dbfe2mr4070830eec.10.1796452546997;
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Fri,  4 Dec 2026 22:35:32 -0800
Message-Id: <20261205063536.2519566-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

These 4 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f).

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (4):
  tty: hvsi: fix stack overread in hvsi_version_respond()
  serial: men_z135_uart: do not release an unrequested memory region
  tty: atmel_serial: take the port lock in console write
  mxser: take termios_rwsem in mxser_set_serial_info()

 drivers/tty/hvc/hvsi.c             |  7 +++++--
 drivers/tty/mxser.c                |  1 +
 drivers/tty/serial/atmel_serial.c  | 15 ++++++++++++---
 drivers/tty/serial/men_z135_uart.c |  7 +++++--
 4 files changed, 23 insertions(+), 7 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

