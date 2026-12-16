Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459010;
	b=vRDi3D5J0MiCsD5cJqQVZ7ti7SCV9lkvmlITE8JIWZa/H7XoZZjUCALjX4Xz7iTMRckT
	 Ft38vf7ItBZ1NkEfQrX/z1QzKPJgKjaXtHotjWGtjhsN3IYXqZ+7F/7gUk0f1tMiIpk/E
	 Os9eRxsYmV98WpKOQSe0Q8aLbDh7r0ZVUINgrzK0P5tJvfhKF4VAsWI/UnDABiVmxw5iy
	 IDHVh7wToMrc0iDKGF4+AMRgKV60kzMEA+cShu6nUJSyQctRR6k7wz9kw4bpZNRUqKwYQ
	 AflgyBqBjkLSaLw+Iia9PnAE+tMMuzTyT9bhbfHXHpMiWkTMr5amGi9iqrSKlTqJyvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XycwIs7F4qG35m04DlAZa2LruD168jjGKBPFzo3a4WI=;
	b=OxIVcAAB6UM1gEg+FjN0XfuztNvZjpmAF5X5uWPJUy6go47gFTX8//XELyThzOvC8V+C
	 H5MvDFXIlj6JOw6h3GKVo4ysmyDsycKNJiX6AEmzik2TsqHjxocGQJVMOpq++dncoW+Wz
	 cYMsbao0MMTk5M4/MdemFhxB35+c2H59HPzr/UW3bGIy3BlKvaNXeoV2zH6sOBnB2UzRj
	 XIXJNwKPb4Jr44CI1OAw4jHxmPISZbTnhauHvaM2mJnBirgFni3F6i6XbEn5IFJn2+sHD
	 HxVyYKiiF0k8HLwG4yVgQWPxNfjK4h8mbYN3cWP8OQ0dDBVb50qTHrnmrNRBTElqNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nb6FgQH6;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B550606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B550606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nb6FgQH6
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c521de65d01so26230766b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797459009; x=1798063809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XycwIs7F4qG35m04DlAZa2LruD168jjGKBPFzo3a4WI=;
        b=Nb6FgQH6bzKfIH83fK2yvaTkb2EGd44lB2ifFeRlvF9mkIMP4RUqiPmluvM4w5e7KR
         h0e6GA52lnBHwuL4FWF4l/ABMOlfI3rdguQe5BSVhGFmB04xmjJ4n1Ngf6FiYbr/jziv
         gKG7i7+UXpxJVSHyzYX5ydw8yXpcY0jt2PQU4fVgIHzDvOwCflhrgFMmXJvlvmC1E2Ov
         8HygFmTcGy+WnAxbVDbhDxcqTlvIK+h1QdGGkJlIb5UOcEcvpfMa9nxDMUGi3CRLMu25
         LFHS6Gv+A3vp9UtwJcw7bisOKD94O0SbZb6e1bR3pJ6SwzSJSPmqRFPi1buxzKHo5e/b
         aqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459009; x=1798063809;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XycwIs7F4qG35m04DlAZa2LruD168jjGKBPFzo3a4WI=;
        b=w9NnAW6fn6m6CpJMICMQkgRPt7/TqA+R/3Hnb9Kmsu8vrZ45jhBNtNRaEVBNUyR0e6
         kunUz1ON9WxdR8YaZPk3EhLoCQwGgNpATqSPwqPc5K5IjFQRoMQ/UakIeNwTCrDKbL+c
         Xg2NMLHi+Mec8S0YyNY3y7M7H8MHYSe5DBoGkK19f1ZqkMT51RvktoFKxk3cYkGX0A1x
         BSBLxUbVELvpWS8lP64Dk/n1I3gQWBfEt6ZGx4fyH1BJYYpOg8BpD5QHEinbZz0xf11C
         c2fWGcb8YnAChaiSNJ2LuNa4ghWDCb2E0QTiiJLC0H16XjLegbyamDbznKmT7WDXcJwu
         MjvQ==
X-Forwarded-Encrypted: i=1; AL+hErG1Eyw3fsLuKoqdy00ZtRiBqlINH1vIIEkfG7/U4DvDaVNr0K8Jwt3LPh7bjQ5njaRVD1NlDGi/aetzTX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzyEQSG5oebrBkKMOHbQby5b4Z2kSCUXrUzgcXL1uOxsXKYm2o
	Q9sRFsU2j+imwn6dBYzDgfAs5V9RSBAWmeeFRHjFA5kKrWc/iphbX8wrZiKjL3V1
X-Gm-Gg: AZFdTZdCFJv9zqfeNe+DFp2pH4wYiTnSOF6d8IG4+AhLhX0ZGaYlMB0E0GowNnHiZsS
	1hIoOqxXksdwTvomr3oD9nZJuieIZg113aj5BHFZNRfgS880SRtPy1DcITKFYJMfNUyqunxrRfh
	bvNLl5ukcPJMQ+Bd3DPlqh8G+tFdjqwoLcy8282JgCpw+XzC+NxGXYcNemHGzZm4l6YHmKDgk5l
	5w618QwZ5m/UvOnYutOpFZD+9ImrExEUatfhTNJZEjNqv7Kk/Zitum72xLU72v6bY5bNeJd2CAv
	RfAaXkST113tMUoClMLy84dHv+/BJwqSiSnymJyna0fpcAqPQbtF/xYgouojPxT8ZKrlpk6h+OY
	41DMJILrXJEIwNZOnhjagO6abzL3iHbilvWIZBg+9kqdL0+CRTISr29VuVCw66t2se+vYRHLvFv
	iUnm0x91als0YYk9i3kYvY6YJEHYAuINVVkZdGF/9bKBCWKSXrbowcdJ4QXkQ9xT8C1NOFkeTNs
	1b6IIYVU1I5l0jBzhvimt//MKnzZXiwST/Y8LarHw6BPP0RP8iws4vxy3Mw+DJfzPsTTKForoqh
	AuiGjbkmmi+J7Cwfu9qvSIFw28nYe7fRkBhLBGN6+MQMJsMNyCSzdBpq8dAXPiTzzu1H
X-Received: by 2002:a17:907:3d45:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c566e265baemr385358766b.4.1797459008450;
        Wed, 16 Dec 2026 14:10:08 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5edbsm116794066b.77.2026.12.16.14.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:10:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed, 16 Dec 2026 23:10:07 +0100
Message-ID: <20261216221007.321889-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com> <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com> <20261216203107.123295-1-wafgo01@gmail.com> <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Linus,

On Wed, Dec 16, 2026 at 10:00 PM Linus Walleij wrote:
> I think these could be massaged to handle also other BCMBCA
> PMC/PMBs with a few new compatibles and patches to new blocks
> here and there.

I tried this today on the RT-AX56U: your v6 series plus a small
BCM47622 part, and the WLAN driver on top. It works, both WLAN slices
probe from the new power domains and my AP test passes.

The BCM47622 part is small:

- MFD: match data per SoC, BCM47622 gets only the power cell (no
  clock or reset user yet)
- pmdomain: a per SoC domain table; BCM47622 has two domains, WLAN0 =
  bus 0 devices 5-7 and WLAN1 = devices 8-10, one zone each
- new header dt-bindings/power/brcm,bcm47622-pmb.h and the
  brcm,bcm47622-pmc/-pmb/-pmb-power compatibles in your schemas

The WLAN domains are always-on for now. CFE leaves them powered, and
power down by direct BPCM writes gets stuck here, it seems to need the
PMC firmware.

How do you prefer it: I send it as a small series on top of Lee's
immutable branch after the merge window, or you take it into your
series?

Thanks,
Wadim
