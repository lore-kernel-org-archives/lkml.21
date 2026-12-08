Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720642;
	b=NvW7QpvVeFZ98iOs8MKrKqXmg/FsFSpN+cJ81ehlzTouwwTT7mWI+/FIbtjFxP09z+VU
	 fSArws+zz0SCbDH7hkdbbfpDX/hgG8E1851T4NOGgT7RAzhLkZ0afGLnBMoT+umFjEXJx
	 ZhegSEUK8RmJtVyz99NLreA9s4v0uGk498FDATAiQJbIp0O9O7EvSciIE5SyyioUf7GvG
	 7BA4YDsCzrMuIfnXTpBsjNurVQA8ad5MvLAIhmRFOqY4vtqwcCqwFR7iCSIuv4a8x7410
	 ncB5jaJMioadchyRBmoJXjTQ6THWtoau6gV0gEC5J3rUABWRSjpG55OatbX73foX5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
	b=lcXYkNWMHsn2JpSsUK6c33Qs1vwAiqDv8X/nXapcKMkVdmS2yydhpSKfh2RAvT+Q2jqs
	 pz38MkZIKiVcLLaIvt1jUyiW00VFkU36HfKBQYzGNvl+/VTAQ7qamCr9szi8TlcRohBG+
	 Qy6+crohLR7EbZ+C8apCOVjqSOSPCNyvLby5nVMMZX4ZCNhGCvaxcEy4tyqi7705JncOu
	 3EAakOFPZgo1gNQ11B1rf6RCjwaIMhEnuip+Uzzt5PjPHjx3RrJsScjH4yQygg//FwLQl
	 5vmpvwAQZQXZZOHULRfWCYXJtPbL8eFPRGmz6/2VnnV+YIxJvQ7Ox7PZU85y/Ceg4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8EqfxY9;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA54606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA54606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8EqfxY9
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b59dfe466bso4906085c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720641; x=1797325441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
        b=W8EqfxY9pbDNxR+V3ZiJPMG3gVa5/1m2fYpySidQhhr/up99LCmEfY/SkfFPJngWTG
         ki3ig5r4YXpQ4/fI3HcVR5f5j9SSzY9rNp2CNc4xSsI0tj8HQf1Xfu/ggxsb1yz6f9UW
         PKI0vzyvn1awDFK6Q+1BdWXXNzFNOS/0bNXlvZeD8IjZ/Yi9kXsNFnrzY7cVM3eseqjj
         LAi3CPQe2x5Tt8kXXkZDJY5VsKKDGGj8ivu8PT+biZLRP9aZi+aTaCkx9pGDjRSx2p7J
         rTTTSyT4xt3rt8aoCumAdt87MDVnzx6XvmzBl/SBc8nGl29/p9poQYTSS3JkwvFfy9YX
         ccRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720641; x=1797325441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
        b=TjCJ/c28PslljNVu8Qx2LUzl2/o4rpuvU00dyjmcGv/B3jKGH6rT4ElpXOBsss8Khw
         v3Q+8ecOXmVHO+2mIzWTzSg9h3A4iXDXkecY01XPxGm0O5LsW5jB8jjx2s9Tb2jOE2/R
         fJWbRFBDS9V78ohrwhXQ1yiv/Vc1OzCtBmMK4YbnC5jy0npnz0in1gq8MNMadS1pHO/f
         qLGHpg0mo2LKNLJbBccdNOlRi2wbDvClIWRw5APzIO4hwNu0NIf/eoRCmeTnyE7XGh2x
         qUrOo1JeC34EE1hjuw0N//IAHgEvpG8GiLfVNVl3OCtV+EuYKAcFHLYg8extn4t/ZKKQ
         +etQ==
X-Forwarded-Encrypted: i=1; AL+hErHXBxftejgpauUhRzK8orGC2IBlfLLbzeI1yN/FxuLNy2MDMr2MAczxLouZqStrNsw5ILKOfK1/5caQOvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ltfD1PS5x85o+dKeBKvjArWBuHgprIxpWLkxyR14qJBGSTLGa
	G+JK4uPQeZyOrk/Gp3cYB/QdDR+HQWAFA0LtPmjY+0KLiux0jgPg/8Ny
X-Gm-Gg: AZFdTZck/QOiaG+WldYorNy0Z7eJwb66q+2HN5KZMXO92ai55wmMi3qjmVSzF8q93DS
	646hXFb2MA4/mOgggSUOrAxjQxgdIJIKNhUJeax1NaM5AumaLksSLcWwRKvradPrQ1YHopRcqIC
	AUg7pFmGE2jALUtummp3W9gAlKX540+wenX+iUGMlEFQKkJdhacEqyLh+4zs+iaoEdoba4eaxor
	8u4TRfb37XI8TGdSd5O/BVeRBqNiXOVwHyXtr8ol01SHXQD0/m8xxGE1CqogOIGJUsz/MQCLHRZ
	CJCT9iMIGiri6EUoWoe8yX+oK6tzSu8PeYSd7GYHd8rU/xMbEV3cL2ZvPeANRSqYnp8z7Cy0eUC
	xc3qh/03wVS14NIZBsf92DlLkFqx1jhoVggk/g5cH1gVE3bmrHeqOXjSPEjRPIFgxc2e6T07mfG
	7TLPRKWXq9VN09yiZCh1u1z9sYx2zBZ9qqFnWdVxtGWnSUhdfzGMAzE0iY6wL6ijflExyEaXvqN
	dg4AqY4cqmdbmStp/YkDdwGuKiPdn9uJKWCfLl6UJ08i69tALV4yqGtqfkczbZUkJ41kAFw3RsS
	VcQoMWsoopXOMqJVdFJs7aHP9OJrpRYvByVBb6PC
X-Received: by 2002:a05:7022:6ba0:b0:143:297c:276c with SMTP id a92af1059eb24-1b5d7112baamr19059796c88.33.1796720641171;
        Tue, 08 Dec 2026 01:04:01 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm49979049c88.0.2026.12.08.01.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:04:00 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lee Jones <lee@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:03:50 +0800
Message-ID: <20261208090350.214321-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207094544.Ax0LCyGs@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <20261207094544.Ax0LCyGs@linutronix.de>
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

On 2026-12-07 10:45:44 [+0100], Sebastian Andrzej Siewior wrote:
> This looks like the right thing to do.
> The two irq handler
> |         .irq_handler = pm8xxx_irq_handler,
> |         .irq_handler = pm8821_irq_handler,
> 
> are used are IRQ chips if I see this right. Shouldn't those two be
> registered with IRQF_NO_THREAD? The commit message had something
> about setup_irq() but I don't see this.

Thanks for the review.  Both handlers are now registered with
IRQF_NO_THREAD in v2, so they run in hardirq context on PREEMPT_RT
instead of being force-threaded.

Regarding __setup_irq(): the patch does not modify it.  It is the
caller of the ->irq_set_type callback during request_irq():

  request_irq()
    -> __setup_irq()                    (raw desc->lock held)
       -> __irq_set_trigger()
          -> pm8xxx_irq_set_type()
             -> pm8xxx_config_irq()
                -> pm_irq_lock / regmap / ssbi->lock

That is the second atomic entry point into the same three locks, so
the commit message mentions it as a call chain; the fix is the lock
conversion in the driver, not a change to __setup_irq() itself.

v2 is here:
https://lore.kernel.org/all/20261208090233.214120-1-shanshanzhang711@gmail.com/

Thanks,
ShanShanZhang
