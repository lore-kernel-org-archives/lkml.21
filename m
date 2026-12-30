Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619601;
	b=xEfefReHoJkYK9SyaD4dL2Md2c/Ig4Qx0Hek/aTDbS6MTIUh0xNJ0vavEEe5bx+qQW6I
	 P49tB3zaUb/48mCq5E0y7KLt16PMCK3kyDeVkcq9g8R4R4O/X7wN9UaARo2UFx9DjDoTs
	 H4FrD44/E6fvmA1j+KqGj/kEF4xE6+pnlOmYQqXGAJjAOHUuECAYxNtJNZnENHZcmhsOB
	 yWFkisr8inb5WztNA3gWl9kKLKFSFNi01CV/CDg7Yyht7BuCzAnJs01u7cjGNbgRLMhR2
	 sjkR8SZDOqu8xRWLAir2k8NN1dhg0jBNMJhro04uryU5kHUu9zYio50jIe866KCe21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S8yBiJ4QlkFsH+96jfqcOVfg02jd5fUUSuP5c/yBPLI=;
	b=q55WU5/eOHbqXpKWi8lD0Ui+nzi1u/R52Ygliw5d55tlG8Z1weEDOlT3zqm0AAvEBmn8
	 BLm732ktN4PqjuKn+DhAsC/qxbCkbBtjZGKQrQZVowQX7F9c8tfHyjcfk8QBu57qbR88Y
	 KOwf/rgxZwZrdQXVlLNbbdKwoZ/Uvo2IqNjowjmNhzH5ITOZMT1ruxSR086uHiQ2QIjZE
	 bTgGwkGZ5BH58RQPp9WI0PCKHt7IBHLlrzbgfXpOKyp1xnZzVZpEdeVCA6PhrzDNbA3lk
	 UvjS+JcKYJzcbGKX9moOyc8vvIx64OxdkuaWdEBlbet13WlQohLOOWqWgHkspxyqbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wF1LNpLt;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B98606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wF1LNpLt
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so48156975e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619600; x=1799224400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8yBiJ4QlkFsH+96jfqcOVfg02jd5fUUSuP5c/yBPLI=;
        b=wF1LNpLtYnlqHvteeKuR/91TArqMY4RrV3SxQ5bwHHl0ZnlwYbLLTOjRUEodI39Dv+
         gAJmmkApj8NPwt8MMvr6Rql5MhluvqTs8ZcYDjrzGh6k1SE1Fn2rRccukTIfHuD/T5KT
         EMeXzHmoU12Qm/ng4yUYQBzm2Rvlh31XuxEHbDyHEt39u7dePhOq6BIOO6ZdHBiXc9Av
         +EjU3aOnNZh+XuB5AnQAvzB3YRgUXX+Uej9/q2SFsKaD4mOGupBMRrlLcMvOyxmKXxhR
         N0nG36sCm9OLMljbQdmqfeM/1Tnrhnwmm9oNqWZLLjCPtaHHob/dA8ppEGxDHNY3mKLU
         xg+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619600; x=1799224400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8yBiJ4QlkFsH+96jfqcOVfg02jd5fUUSuP5c/yBPLI=;
        b=FhGWT9YWmBFda0V/XCzJbLrRYELPThz7SodAv9PG7f05XaNS/TDPlNsh8PFtl7cWaw
         d7KFXoFtd/86+l08ui4wVSigOLrWxeHua58xPbbg+ZdVefSbK2C+FM/P7TKNXDQYQ+bd
         SXAD4pEtLsF1T4DHmIfsAzq2IC6Vdv+QxyLfcV5z9dYxAjsjj+C2rLPCnEaqOe+xxMC3
         ov050tChPr0GHLf8hhemNqtVkk53cmONicXPhyNGcFgV2GDSjLYttc1FsJhSFZ/wMhK5
         t7a4anzWwar/lVv9eIBmWFDnDHJdWiAnvYQRtkcDWLtMrXwLu2hUjQIHdzcOOFzkv0cK
         M8ew==
X-Forwarded-Encrypted: i=1; AL+hErGaaowvMGB6jysWqAUvm3i4I2NUxthcmeFrI5r5XFKrilxxkaVwbpuPEgnz4Y87grGBGPJCvGfRsS7UzYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGieSF03NxMagV/aUcsTlRfcu+fqfKXWSe0LVWmZJ6PkNKeTg8i
	6Yd3eh04EwnlpBOrhCSHz5CmQGZkDQXyAKLM296ma/va2JNJU5Du5/9vYLyO+IM5VWM=
X-Gm-Gg: AZFdTZejG/ZRkRpr9CFABycPX4mO9diaYjIbnAYBVeJb9L64yvAJHet3yjOrPPwIaxY
	G2fInpR2RfifHo0GSu3j7y4cZB8HS3ASsfB0Zw0A8VabvN/Xb56FRoOzkonodde/8u1ksbK30hm
	kdhrVs1mHISDHQKf8Um/rby6Aam9R7ZjcKugBjIU30ZdHoi16RBiQO2XbJosepmH82KfIvZn0N7
	gdNuR8943Wa84J2Ldw4AqFX6YwiP3Az0EgJM1QWq7mAmAJ6ayatZogYIaHo13f3OvLKzSHFsTiJ
	SSAVRQuhj8Lgp4DSRclq6/berb2BN51vKFayufdjj4pUJP+xl4niq14gbtyszaPc/TinNhu8h5e
	LzXUMSCvO4x/1rvIdu/koSmp27ujn3Qorrj7r4MeXpVlbrNX8a1ESAV1I+sgFLyetHvq1SET7b6
	l6LXDVmKt7S+sMhhtZ6v4wLYhZSVnW35L5GgG/kcLo345MtnlvbU/I69bpKihdAW6BZGFUKo04k
	VevJnncwlwi0YgNsYIeeOmiRWtTSks97ygz3OkH17iEPjAHBXUAoLPJKSMq4WbEHIxIDLhYixUH
	jCu9oD1f6ooNkjG1X/Q/1Ru4YMdtk2GjC342xYBanokjZRCI/chrNgERH1waDtEPAeFAeX1Ys34
	Kpc74VSOg+ggRoygMcR8G9pCsw/ZgtlDtNWuJHzJSHAu9WvAJm/xmphclW/tc3vguZi3C1ofgwB
	f3PIX2FkzCu6oiKcKkjvtrXIM=
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr376269655e9.2.1798619599859;
        Wed, 30 Dec 2026 00:33:19 -0800 (PST)
Received: from MYL150-3871.localdomain (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm843782205e9.5.2026.12.30.00.33.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:33:18 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Michael Uray <code@uray.io>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: Re: [PATCH v5 0/2] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Wed, 30 Dec 2026 09:33:04 +0100
Message-Id: <20261230083304.1393-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179856777125.3973996.965430780445936474@uray.io>
References: <20261229141946.941129-1-nithibert@gmail.com> <179856777125.3973996.965430780445936474@uray.io>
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

Hi Michael,

Thank you for testing v5 on two kernels.

On the extra bytes after re-enabling RS485: when RS485 is disabled with
TIOCSRS485, uart_set_rs485_config() restores the modem control lines
with set_mctrl(port, port->mctrl). With the port open, RTS is set in
mctrl, so the direction GPIO goes high and stays high while RS485 is
disabled: the transceiver drives the bus. Enabling RS485 again drops it.
On my board I see exactly that (GPIO low, high after disabling, low
after enabling), but no extra bytes, even without tcflush() before the
requests: 300/300 with RS485 disabled and enabled every ten requests.
There, DE and /RE are tied together, so the receiver is off while the
driver is on. If /RE is tied low on your board, your receiver stays on
while DE toggles, and the edges on the bus may be read as one or two
bytes in front of the next reply. Could you check how /RE is wired, and
what the extra bytes are? A tcflush(TCIFLUSH) after enabling RS485
should remove them. Either way, this path does not depend on
UART_CAP_NOTEMT, so it should be the same without this series.

On the missed deadlines: I could not reproduce them here. With v5 on
6.12 at 9600 8N1, 3000 requests out of 3000 were answered within 180 ms
without tcflush(), write() took at most 0.2 ms and tcdrain() at most
29 ms, and 1000 out of 1000 with flash writes running in the background
(tcdrain() at most 27 ms). As your passive receiver saw the request and
the full reply on time, the direction line was released, and the time
was lost on the board before tcdrain() returned. Running the test with
chrt -f 50 would tell whether it is scheduling latency.

Thanks,
Nicolas
