Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280764;
	b=sW8FrDlYWHC7hyry93xqad7bp12ZJt4ke5ApfT0mbn5vF9cr6Wl2MDs0KoyIbMViGcCU
	 6M6fvq1jKLYxjcG6wATsyg4/UoIYbII0Y0+zH7c2VgRABTHKdEtTFgXmIB2/CuUud1XxG
	 bef0f+/hFfvXY6Rx5V4uy3Q+UzJ/cbId57px3e78HIc5hPQBZNlddQvwDiMPBzftrf1VA
	 EKJ5drpVCxbvEekQf0kJVQglrTvVyLfFFPY9ZwDT6YvgER2PVPhzJjzPItH+hTnK6dD5d
	 /062Qc2zOmZ8i6lXivDPcWYqCDQ1wS3OG3gSsjI/az8qw9KSXFIa/fFyPS+Xb3BtsUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SQtcO4W6aah7hAMaJXURSog2nJCZQHGlNU48WTwJbRk=;
	b=oFO83zKg3XzRRYJ2ZSRzBU5jBYXgrKUSkVUwgTZyexy6XZhoy7YndSQofvOC1gPR+uXt
	 xEuwIN2oXo5QwbfV6w1y6FYiUVqnec4A7sBOsLPzhEbeX2zv0qlJw2MK4713tJ/BiH6WP
	 8z4RLG27gIAGa1DLN+K1do2QK/zeMb6AMIfo5LgW7xVbxVhpjB3Jzy8+k5F+g/RyZQVOJ
	 KYgi7SaL7o6Z/XSoa4wUxkrj90w6ojE482MpUbkdd4HkpsdvJVZZ+aGosz91Pl5VEoE4f
	 8nFMOrecRoE+F0s+5v1GOenbwUMcOWNx9BdPHhkXdHVFoKAS05Sm8ucGGGC9yIa9Ksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdILQ9nV;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C06E606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C06E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdILQ9nV
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so320685e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280763; x=1797885563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQtcO4W6aah7hAMaJXURSog2nJCZQHGlNU48WTwJbRk=;
        b=AdILQ9nVh7a7yS8+HJUVK5hqoEyZCErU4oUKlNUgjfofW4k5dJeUbpeluXxmJ3DtSL
         3FAGC1GZCqVtvHlkTiBstBDbyoYY1RDWKU6Ug7xV6gJwvq/YxZ6khmKzXpg0k7/IMrcb
         K1Ui604FcoCr2vMUNuyekuJDOWA8fecqY0W9c6G/BwuWNgYbnnValEly+zjvmsQ4BcOg
         HlfDzYqOfrc2Q8Wq9wXa2AWJcBntPb0DRUaXzAvs3RunEnXda6B+ILrkR8GecXtL3ZbU
         QGjcv4UbN163hGoymCn60USh2h7QHMB95XV3lEcvamaz4maiiKEzpl8imZPeRBB9XdPc
         fuOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280763; x=1797885563;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQtcO4W6aah7hAMaJXURSog2nJCZQHGlNU48WTwJbRk=;
        b=NhduGyuhg1H8Hvtt9bBkbXp6AsGy62mzI9bGbQ/0Owc3oXpQ/xaUKF9Sp9o4fk2RGM
         TCG83/Ue8npkVfU+WXKdCsrOuKDwVmQo6J8/wUvoHX79m49+xNDct6TRE5P1VFhryssQ
         7aXjswE0q3jnoMtu1CwLaZIL99C5fHDcuZ8EYht47YroOKmI1oQmFFXC82+gWVx74Z9v
         j0GXT/7Fvj7L3U64MjL5w36pqfD2ZL5AQwX4b9gdi8c2Jdb7NhvKn9XKGZDBOjKKjkkV
         JLy1jL8tzBbJQURUS858aA94aBsmYxeT1PcSh0VHsQx2Fzo+RrV9qfOYQmi4bUBK/ZLQ
         ko7w==
X-Forwarded-Encrypted: i=1; AL+hErGx2O5y4yhzHkwzQ2VAjEFZnc5UqLWn8N35AP1tguoPczxJ8SQgIZCJoBV/5Y18nC8zq0WBqbMeBZ1990E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ReVc0fpVcce3PDp2kOm8Yg5vCzvLeSTcDTPKruVdRI9Hzdo8J
	t99MmbP414cIrwdcKNvwtJGgtTGNaaQMzK0MFn9lD4aVEfftSPpRtB4=
X-Gm-Gg: AZFdTZckpnzUF+d85fGyAwSKQaC4BOBtqqzLT0HVma+Scii0T4JgDy4yLiFVoPolgh7
	prkvAVjbZnspxNYyTDd0NHSvGnH8CgQ9LfPmbIm1aV/rgJsc2BUU0t7lDsq5FiBQdgYwAWqJlR1
	Lq1+FVXNqLND3NvK9ACpqSYkZ/i+8sM6cHTBYlAym8aKHwiwCJCYAoNRzChMCdlR+saM8dTmrEf
	X1huHLjWjr9vIt2MEph36kNRmtL04x+uWl/UiOGyouXKCrhEceOg0kGnsb7GYzuEVzLN0WuvAcy
	YTz1tiRRPhOK9uym8v9bHF8SrTleO6rcMEdJ5VbZFOjkEdLeKlFfN/7r5l0HRHyshVY8g5Hx9Ew
	jamB0c2co2ex1gvRH4GX2xzwzMbWJgiomFBMzC0bVd5TVQTuIIyWdIWcpwp+YCQO34X21hc7nyM
	mn3YZd+5pG6iRduf4Z+Hpu6lzKYwJr4j5SpV40JpyyhJ3a6irqNeccGvl3HN1or56t6FQF1EZNZ
	9pZN48+3kSKSzfblS4/5OSPxNZugwoQNv8wOjqK2okVM/7WWM3995D/QuR7kKoGf4bvSrp6zqDW
	KQs1BGJTsDGVXqu5Oj0NBASlpbAIBGWvDoRYTT8S4c55fS8PDWHM2Ac3nZcly92yGTWLjDGq
X-Received: by 2002:a05:600c:8b12:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc34d2cca6mr152510695e9.12.1797280762559;
        Mon, 14 Dec 2026 12:39:22 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8ba914e7sm3116865e9.2.2026.12.14.12.39.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:39:22 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and disable burst transfers
Date: Mon, 14 Dec 2026 21:39:13 +0100
Message-ID: <20261214203913.140479-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-2-gianfranco.mariotti94@gmail.com> <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com>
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

Hello Andy,

On Mon, Dec 14, 2026 at 07:27:25PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > All valid registers on the FXL6408 are at odd addresses (0x01..0x13),
> > while all even addresses (0x02..0x12) are marked Reserved in the
> > datasheet. In addition, the FXL6408 datasheet explicitly states that I2C
> > burst read and write modes are not supported.
> >
> > Currently rd_range and wr_range specify { FXL6408_REG_IO_DIR,
> > FXL6408_REG_OUTPUT } (0x03..0x05), exposing the reserved register 0x04
> > and causing REGCACHE_MAPLE to group 0x03..0x05 into a contiguous block
> > that regcache_sync() attempts to restore with a multi-byte raw I2C write
> > on resume. Meanwhile, the read/write OUTPUT_HIGH_Z register (0x07) was
> > omitted from rd_range, and setting num_reg_defaults_raw without
> > reg_defaults_raw causes regcache_hw_init() to issue raw reads across all
> > addresses 0x00..0x13 (bypassing rd_table and volatile_table) and to
> > snapshot pre-existing register values as hardware defaults, which skips
> > restoring OUTPUT_HIGH_Z on resume if it was already 0 at probe time.
> 
> I read this, I saw in the cover letter that you have a real HW, but I
> still didn't get it. Does any of this (except maybe Hi-Z case) doesn't
> work or work in an unexpected way?
> 
> > List only valid odd registers in rd_range and wr_range, include
> > FXL6408_REG_OUTPUT_HIGH_Z in rd_range, enable use_single_read and
> > use_single_write, and drop num_reg_defaults_raw so the Maple cache is
> > populated on access (priming FXL6408_REG_OUTPUT during probe) and synced
> > unconditionally on resume.
> 
> Yes, yes, but no reason why. Datasheet may list reserved registers and
> so on, but is it not working?

Yes, multi-byte writes actually fail on the hardware with -EIO because
the chip NACKs after the first data byte:

  # i2ctransfer -f -y 6 w4@0x43 0x03 0x08 0x00 0x08
  Error: Sending messages failed: Input/output error
  # i2cget -f -y 6 0x43 0x03
  0x08
  # i2cget -f -y 6 0x43 0x05
  0x00

So when regcache_sync() tries to sync 0x03..0x05 as a block on resume,
only 0x03 is written and regcache_sync() aborts with -EIO before
restoring 0x05.

I will include this in the commit message for v3 so the actual failure
is clear.

Thanks,
Gianfranco
