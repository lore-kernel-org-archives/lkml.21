Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475774;
	b=JZ2BzihAPaGip6pI+k9n2thisdHgQU1VQDTGvWlvthmacyhHHplIN/J5eEhc33x5YGol
	 4QGtv3ZPHH6RllvXwqzOyk38YeRCHTwQjRyqLQJ/8IIFYQhvSch6vcL+as8obtDHWvXu6
	 9yNQdrx7C3CXlTqC7Iepp2vkdxedXibeu9ufzUHtJTzK21dRLBZQWa/dQ81vQLGBbHO54
	 B0sQwF8+nQ+zdbyKB8nwGc13v7PM+XZKgqChmurGNzTT7Cz7BpoL741Cjc+aFpVLfdcMT
	 kO4cVytavqqge57/kPhq5sQwNA0Jd35nyZ0FUs5OfWg4F/y/G5dj4ihG7IHs77W1Ntg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eM1JndQOVuasev0w5PZsRY5yv+2HYvinkHuoikjFec0=;
	b=CbMKTvSv4VFR8Tupqp1fiSrEuKtqcE9x0Nsep+Oh2F0x1vYn3xVIRQ4xQSMmPzSdlHri
	 chkSFbFMNabfPznJk5gAVO73DGB8OoDPymNe0f/8g8zHtp6HvW7aL6eQDvnjKtWpwBN7Q
	 lETkJrvfogvkk14BB0OUMrYjWZBzUqRYcFLHH5wvv0kCvV36GR/vzUOYDVJpvjuzS26Iy
	 GJt89RdIul6rLbWIVtwddqIR65fRh61ECsCAb+oouiBbaHAoJYmktSnZEY/WXTFDnOG+L
	 IIPr7Y1ygEcoyVUaAT/Eoo43IPfRQyY5xfBLl/2tbhLCPJVI5Iig7x/lxJU/k86BOOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=banE6ywd;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7ED4606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7ED4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=banE6ywd
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1549635f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1796475772; x=1797080572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eM1JndQOVuasev0w5PZsRY5yv+2HYvinkHuoikjFec0=;
        b=banE6ywdWGEV2I7DL/04/OO/6c+916rqmiqsaRUDEcXQs4UWCtMRlOzk/1PRu0ZqWC
         Ll9oQqFBMS78WSum5scM8T3M86FMo3NJ1TRI/Ll2UWkRlJwM43riCND96FkyfWlXsdbK
         tlSv13lzxpG2ahfUFBw0yuvk+P7s6Z2nx0Vl8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475772; x=1797080572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eM1JndQOVuasev0w5PZsRY5yv+2HYvinkHuoikjFec0=;
        b=oY/NiaaErj9xgXq6F8IU+cFwb3RE6zgiEvDEwmfyFreT3s3Z66I52ljrnxjQVIWCf9
         awDp5/kcfuk/cTm6n5s6aNoq+1wnPZH6rTJeIVp03nAQxC/6RPmi678S2f/YuWSWC7SD
         psQsSLiMbHAIOPSCwVg/cD6pkO2wQnDfufiSxlcE7P9hva/l8MCUICTa0qTjtyObZqdg
         T2gKWyQ71ZzhIbJfSqST56yITbNwB/9zjiIgNxPGaPTh3XrDkWBh+0iR+cnOlk0xiu4L
         qRpuHL9ZPL/OVudE/5XhSHAxinaiAK1OJQBpIHpOpB2TAbBEjTu6Pbn0E1bF7VEcA+yy
         VR5w==
X-Forwarded-Encrypted: i=1; AL+hErF2gxZFYp9ZM1M/bGHGaUGn3R8PLpL4Mw0tPvlu5MjQQqCxu8MF8hG2nr6FCcnnCAnuYJZg5FOsNwMSocw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1AOpmc2J5nN1Qcty8BM5HR6lNy3oyaHtJFVZEe1iLWUDBbxPV
	cVT2a/rta7QnZHyeR1xeif3RIzgkJdV13l5Oqn+chjzph8Bj5rFUlSssv2A1zD6RPz8=
X-Gm-Gg: AZFdTZce8vXKIzY177WXTtk/U/z1ruF20qYDUSqsiOJsZ6NpGF7sNVneX5vnV2+Md8F
	Y9i8KWtTr9JZ3SaTo/FaOqIx9BSv7ix50DtaFoyywr6VFLrnDMggA7Hf4Oh4LPih9kQ6ijUc6TJ
	bRUACkcIUqsGZ+LGZ81aPRauhMI9ahAMDXTeNEmcvJVrZq5WhOmuWg/qGAuWU+ffV8MqSkIBW6T
	T1uWNy2HX6BW4RN/2yisBZ0dZQmP0olfMZQQ1djulAylrmJN/9vo98AQBxChL18P2qM0CWtimAZ
	65If/3vwlvQynvBXETToENnnPLafD+i6Lmp4G/KBUiSOsTRVVbOWDXU/1WWiDC6er2fkQlxBfbB
	3c2j9FQDe9iJrk7SwHHGlQf5pyM23xpHDcjkGjTsIBmQj+HQ4NtRQ2db6+MWgxukNVirfOYnc+s
	Uu6Nx94+TMFxR3ieHG49/Yfzkf5dr2puU93vief/UnT4E2bbkkOUuKZKrSc0+FoC94uuXvvgyTL
	ulL3XC7rquYKmAI6JbcniwDDyZjg5pK4An8kxe3K6pGiJwK4aboXCIEuC2Fob8IIqoWpgW5AnMz
	Ky6RkAvYtcXiJaEin/DnXxw9xm0ubr69lw1GrN+lbrmuRDK3vy5JhorGCfgHaMaAqoK3dMA+qGI
	lvnlMGM3a46Fmzxpzw2jeq/NATkp9ZJqFEYlL3ED+YiyY5d2xKQo3QvB735JfGiVeQGJ0yM0TjI
	Q9M0vZjQ0wLJCy09ZjqtYXCg==
X-Received: by 2002:a05:6000:240f:b0:4ce:a021:2b5e with SMTP id ffacd0b85a97d-4d1ead4f8b9mr11015173f8f.38.1796475772334;
        Sat, 05 Dec 2026 05:02:52 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm10907139f8f.49.2026.12.05.05.02.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 05:02:51 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: sashiko-bot@kernel.org
Cc: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: Re: [PATCH v3 1/3] usb: dwc2: gadget: restart descriptor DMA isochronous OUT endpoints after BNA
Date: Sat,  5 Dec 2026 15:02:50 +0200
Message-ID: <20261205130250.341855-1-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <sashiko-outbox-243551@kernel.org>
References: <20261201142920.49830-1-vadim@yuzi.co> <20261201142920.49830-2-vadim@yuzi.co> <sashiko-outbox-243551@kernel.org>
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

On Tue, Dec 01, 2026 at 03:04:39PM +0000, sashiko-bot@kernel.org wrote:
> - [High] usb: dwc2: premature DAINTMSK unmasking in
>   dwc2_gadget_restart_isoc_out_ddma()
> - [Medium] usb: dwc2: synchronous request completion inside
>   dwc2_hsotg_ep_queue()

Both are right, and they have the same cause: the restart of a stopped
endpoint ran from dwc2_hsotg_ep_queue(). In v4 the queue call only
unmasks the endpoint. The core raises BNA again for the packet it
holds, or OUTTKNEPDIS for the next OUT token when it holds none, and
that handler restarts the endpoint in interrupt context. So no request
completes inside usb_ep_queue(), and the endpoint is never unmasked
while a giveback has the lock dropped outside the interrupt handler.

> - [High] usb: dwc2: infinite completion loop on stale DMADONE
>   descriptors after BNA

Also right. It needs the BNA without the XferCompl of the descriptor
before it, since XferCompl is handled first and refills the slot, which
is why it never showed on the board. v4 marks a descriptor host busy
again when its request is given back, so the loop stops at the first
descriptor the core has not written since.

> - [Medium] usb: dwc2: race with dwc2_hsotg_ep_disable() when dropping
>   lock on BNA giveback

Right as well. v4 has dwc2_hsotg_ep_disable() and
dwc2_hsotg_disconnect() bump a count in the endpoint, and every path
that dropped the lock for a giveback checks it afterwards and stops if
the endpoint was disabled meanwhile. A USBACTEP check, which I had
first, would miss an endpoint disabled and enabled again while the lock
was dropped.

On the SG2002, with a UAC1 stream from the host and a test hook that
holds back the function's requests: 100 rounds of starving the
endpoint, with 250 stops and 250 restarts, all from the interrupt
handler, and 200 interrupt holds of 3 to 40 ms with 304 restarts.
Capture went on after each, with no interrupt storm and no port reset.

Testing v4 also showed that an endpoint stopped with nothing queued
kept the held packet, and the packets that followed, at the head of
the shared Rx FIFO, so EP0 and bulk OUT stalled until a request came.
v4 NAKs the stopped endpoint and drops what it holds into a scratch
buffer, also when the endpoint is disabled. The details are in the v4
cover letter:

  https://lore.kernel.org/r/20261205130225.341741-1-vadim@yuzi.co

Vadim
