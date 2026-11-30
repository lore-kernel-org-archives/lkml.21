Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037166;
	b=vy05XOIYvkoWiB7N7dGi7gSey2TlF1VBqBRjqGT0wDZ7MVPedKZVQIjsMSNo/6otllGw
	 9qnMi4N+rYyntdqUPWQyJ+BMNJlytmmp7DhhotDY3hYyPIFq5LtJ8+cl0X7Lmte/ASS3e
	 xCRpWyPxx4vxVGxQvUG8qXlxWk9WIHCQ/fkURLI8G1Y7K7y7zBZjzC3sb6IycAxCq34Ji
	 iH/5QSL9orEQ9MJEGM5i+ZDurxQwzcJO/RrxQ0qkIeuMw30UZ9ZP7fhVt/Ss8ILGRjLaB
	 0kjl21LS85370spz6YQ75eoh5QAE5ztcSpeDhHuHUD/otKbVC8y/REhNVgnNi5rXE+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=+u4ca99rF9xfyluq7A9fgLidTONUYg6HyaIP5S4qJ9k=;
	b=r/bg3Ym+w7sle39N9FJz0/AJRXl08mzGzjlC/9S+qnFfzSmDZRs8Dg5pERAQKgydU/ZO
	 zsvP0nVPly8Qm3Zq1wDl+QqNSv1oa9OE0fsppMIJjGah/Y2/2AUGEObg3tJL7pDTrLEtW
	 RAsDRS3oafIoWTA2/90+98Z0W6Dkj4FfFOJnPsYhZHMp+KniVk+ORJHfz+r4MoBaxHtPB
	 n/YVNVSsE47zVo0DLihmAetZsk/IdLx8FmulTmRUPXLl+5a0D8V6bgRc2HOtH75cbinZl
	 3ioEKy/z0V4qU5U9EhGVs/hACbwsOcC92ozMHAp2KIBLAIMVb+NMIWZSXPzQbzq0BAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzW7FG29;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7846F606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7846F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzW7FG29
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so80831955e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037165; x=1796641965; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+u4ca99rF9xfyluq7A9fgLidTONUYg6HyaIP5S4qJ9k=;
        b=mzW7FG29KT2XKpsrt/wVPQ96WZKjV4zjBCOHv+w0WVnTm3H+h2cDd0pEpbGrh1PdX6
         ncNghyzDTKdReltJcN0EFilg35LTKECcLF5J6KtYBEuBlMg9i1g3e/ya47JmSPn2kVWr
         qDUX1ejyIe66DR4S3bR4RQYx21rSRmwSS4nxxaPrmV+8vC+wUi+Q2wRmaBhEi15sp3nJ
         385In6Wjd4OE2BzexdChFeKXZCGnuFPOEfMfGscV8qYs6Jo/s1nPEHpmvRR22yTinPIq
         9zs4vpbXR4VUAnS8O78zUvZ8E92dU3GpflGEFEXkzerU+IqZ05g//7jdapfuQc34oa4Y
         3h8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037165; x=1796641965;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+u4ca99rF9xfyluq7A9fgLidTONUYg6HyaIP5S4qJ9k=;
        b=g9pKDd+7uCZL/9MkEHdKGtcsRlZ8EvRDdgjTehF6K+EcaXGOOdk0Jwjz5Xnc+naDWt
         VwOcIUlVzUiL2PKXusd6YHJp1nFDjqxkS7BHeojt7q+bqyQWMA/U3wuhcFGgkwMi4kB8
         QPL1UfVsF6eeDGJ4YfPgDA9o8DDEBVxa+2t5Y9847e92c/7N95UfETUKsPJiCNvEhSNt
         5YsfrdHgcSlWLm7ygmQTbIuzboy5BOeMQeaIO2KWDzZwCmiOYh7R1Lulojo2jlP/PpZz
         9G1NVRkFzxAgjD0pGN/OhD0VGX5LW1K4ujsgp3VQJz5kpn1mGT7y75SrcXL+kq1/FLwl
         CSoA==
X-Forwarded-Encrypted: i=1; AL+hErFK6HDAqomq6dcNsAizC/BzL2PdI6hdfmZOG86hMlO/L7y9v1SNJi0xRVd/O+T03xpPiXhmS3SyVB2OpX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VLJSfIE7DLrlHlNhyDA3K8oLfsjKOINqmuAHH1KWfaVgs0jVj
	3PQDC7U4a4NmseQokQQF6g2H2hXFOpWDSOFX33M3i5C/rP7Yy1eaQq0=
X-Gm-Gg: AZFdTZeXmxinjZEeG7rox8ndLkrMXRaogSSCn1v5VJx4peI331tmuvxt/NZRllYPwmG
	9NBFEN6EpxzqXYgeszD9LtXvTSHz8lb982pBdh6XD+LUhvcCOvqJUnny0O1VwcOLJWJRjqhgXd7
	HdMYhPTDk/ZhTNrBdQYRO8j8xUVsYSGGQX+gAjS48RXKHkvYZ4EQ7tSxTDA/Pmbt21rEJljp8s9
	2eOF2ImX/jchBgLjlqUHhNC0B32KXC8FnKfIEacDgFG0S6Pswto8kukyUrQ6D3LHY9yby42rQ9R
	LKM4xGttkMQ1X/NsD4oeNLA9H0EVk+lWRGwhWthF1ygZtzV4fuUTuX0gXjtvfxdFBngOssgTJUd
	qB6WCiv6/zSCtcxm2IfACUduEB8t9Y2YrLtTMMMGSEy9EOvUWWlJfGTZ+JdCXMrlpHJhD1/wOs9
	w1HCFGvkzo08ayPQW9GOwWlPNe8696CqLEBuS3OsjWPecZYaSrsEYhpmoHtL/TKTOHNJguYkeJG
	vJ1xoYqZ6tPM8G5yt5sskGFi4IEbMhabQvZs9uxQRrix+frFFQExUgkQ6gEURA5n7rsoLuzSHpe
	Cy797ctAkf1rhuBpcz4253QmfhMahJqMZd3YT6erKOCiv5cz8EnmuCczlLCkDQI+5FI+KPE7stA
	IAribRQ==
X-Received: by 2002:a05:600c:638f:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bb8881a2bbmr614522255e9.17.1796037164772;
        Mon, 30 Nov 2026 03:12:44 -0800 (PST)
Received: from smtpclient.apple ([151.35.252.201])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm70131340f8f.59.2026.11.30.03.12.43
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:12:44 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/4] mmc: dw_mmc: add central watchdog and convert CTO
 onto it
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <bf549398-4d4b-4944-8cb5-8f62c9939c85@linux.dev>
Date: Mon, 30 Nov 2026 12:12:32 +0100
Cc: Lee Jones <lee@kernel.org>,
 Shawn Lin <shawn.lin@rock-chips.com>,
 Ulf Hansson <ulfh@kernel.org>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-mmc@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Content-Transfer-Encoding: 7bit
Message-Id: <A31CE74C-6AD3-4884-B0BB-F1D7726B283E@gmail.com>
References: <1787817486-137277-1-git-send-email-shawn.lin@rock-chips.com>
 <1787817486-137277-2-git-send-email-shawn.lin@rock-chips.com>
 <awRdY6Xw5scc5V7-@venus> <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
 <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
 <bf549398-4d4b-4944-8cb5-8f62c9939c85@linux.dev>
To: Shawn Lin <shawn.lin@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Shawn,

> The CRC error case may come from the abort command which didn't
> disarm the watchdog. Could you help test the patch below:
> 
> https://lore.kernel.org/linux-mmc/20261123191703.179283-12-lee@kernel.org/

Tested on the ROCK 5B+: plain v7.4-rc4 against v7.4-rc4 plus that
patch, five boots each, alternating.

 v7.4-rc4           "Data timeout, state 3" once in 5 of 5 boots
 v7.4-rc4 + patch   "Data timeout, state 3" once in 5 of 5 boots

Tuning succeeded in all ten (phase 59, 69 or 70), 36 to 70 ms after
the switch to 198 MHz. The warning comes 0.4 to 2.5 ms before the
"Successfully tuned" line, and there were no other mmc messages. So
the patch does not change this warning here.

The message points the same way in all ten boots. dw_mmc prints "Data
timeout" only when the data events are the ones being watched, and
state 3 is STATE_DATA_BUSY, so the request is still open and waiting
for data-over. That is a different case from a watch left armed after
the request has ended, and it matches the one boot I traced earlier.

Francesco
