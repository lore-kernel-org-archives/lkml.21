Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945092;
	b=rMp8tMzUAA35uA0hDZr1GOVRAKACPg7Fa8ofiTAyGEWlukyXxlXBuVLg9x/zYU1SUj07
	 VeH8Rb8xTt0hiAHl0ToyX9ePZEsRgwTf+8PzA1q0ZTN/2bSZYqy7IpBGBsa1l0jvQxQcP
	 ztRnbK8lG5YwztdNXxQUJFfXvD/XpOCQ3Wtx0bt4XMgb0Obydmg/0k+nVcnk/oOI5/5ki
	 +FtlLIcFPar9BACCYjfJRRwiHUy1Vn4Z78KaCoK0YvwXkAaNT+1ze5qIpKsMChIDvCHnn
	 RYRek+e8YmlwXPqEFyWPtEezSR521hDtQrvN1VWLxTZMLpTM/u5l7AmOXGb5HoyOIbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
	b=tqcGx6RuJSWwaAWPQdBCn9m6KmQS/2ktDTOgHj9dFLVGVbSF8ZbCCb0wEU/Sgjwk1Ws2
	 6xZfbLInlUjo03Ia/JuLS4FW3Ye8KDzqlU2Pq9UIcOHeaD4LZpeFIjkHTLAhVNo9u6WeT
	 Dk3OU5+YjL0G/PVzLQJcMpM37yDAx3HqNAxDiSwB5xKPwvyC43t2EtW4s2d/xlotepLlo
	 En09wYdsTgESp0xgvFYPSRpzvqmLg8IkyKC/jRsga6+GeFxop4EIS0h2POVcPxBE8EoMO
	 W5J+kI9h+q2Rd9mJbPBpKNA8wRotN+QScUxK1llaKoe3UqhimSDoxUuXsQGNi2OOTrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U44893sV;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE42606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE42606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U44893sV
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so5733984f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945090; x=1796549890; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=U44893sVmJ381sImxQelEtIO8Xm+nb2nZXmMjEurDEwpvQjfSkmZqT9NKb+3SIopA+
         B6/5GhWRAYrHUczoKLt+ut+8cdx+CWHP/c3f5nksLm3ABmD+V74FOEPAXOlijvXNg2rL
         Oonhjw2N/BZqUwnIKKAo9YQ+kznyl8eCR9ItKIfp/Jngye6+MAZOFeGvhYx0l2QZZxNM
         ym0YvO13wUE/QEyuykg9B27rsHv4iJ/N/N716qiBZZOPPytJK+qiU2V6QdpgCBtWv5+i
         Cc3CsKiUCzlZCOVO0XWTJoOSjn32uOI5fvaNBxE+KvIckw3re25iYhUszwHCaSZb3GCb
         Ld/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945090; x=1796549890;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=FR+pX6fGZxNGoz8hK++VETFXCJmAPmzMhXaaMokFIpgxr08pDfPWNowiMf6znU2ZTX
         JuOQnejvh9UFxjCcdjmi+rW/NxGdXWwqvYuhfJUqjplJrJail9+QFgmO/uIRckVE5JVt
         pTtYxMXY52aK10CYqp5/5V92+rCrd86JgaMXppOYGFvNtfA56/DnSvT5DvBcm/b0J64z
         rOhowtuh5sCPkYx7pgQwExhoq4fhR5Z/kuW/Tw9mcEl3cJ+X9ftqLb+t3PypAUI3SXDb
         LGvplR8kyGkibjNzglHtcT2QKzNatORbYEyUjIfjmUXC3jhMe8C3XogAp4pKEiWAplF9
         2eyg==
X-Forwarded-Encrypted: i=1; AL+hErElTOWmU64PIv6iBH/YIO7tZtqHK4sFcYJwNyCgWm8/lIWXmvEAcwN7Ngy1F224ikf+VhGcCK4zYNCnV08=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7SHgoDCHveRsZyrsO/FcPBZ9TzSEA8F9F/NOn6g9t5S8drzCY
	5vUqGmkzEN2BNS1IFqpJsyVRoNTYoYnjQdGbjM9LQ+h/9zpfWCxgAxI=
X-Gm-Gg: AZFdTZej6de5CBADvZ5ZjR64xdg3QV80d9LP7kAFScKmMX9Cp+4jqzfwj1Q0czNNEGa
	YS91Qhv6w4M7+cynPD049BeR6A9UsdjV73Y5LSgTvScoiHLoW8Kk+Iu8AhmVP2RCczsGxPnp732
	vaueVuS9gLq1im70mG7zZ4ZhjNyRf3jiYb7MGomXMlxKhRY/ivRTycxG6fujJ9xhNeFEkt7vf89
	naFwlol6jt43qC05XAYQ1f6lUfNbOfaIpekbNF9+uv8raYq7993aekgpBaNfWwtF0BsR6kUzSRv
	9cK8HKHlPuSQdV8ndd9+D04p9dwa+YYGuSktVT/N9W50oYgKwWUjpTWhD38s2dChi/1Aj7RvTlh
	fbrsKJ/InZkZke0wIl7AUGGITA3EUkPhKk4CjB8zFWiDYylMRvW9cZ3fdnPG1w6VPDSsd5BKvEg
	740/DARw2t2y+y0Ryh0sZW7+i0diobhZBd+VWR2c+XEk7vwVN5aBbIoRamcS5qKPsgvI8kn966y
	rfVJY9wK0ic7n0g0i+tbDRxWNRCGDYDwP6KqP3ORw2Z5VkLPijZfvyeZvSe6FySHZASYVRQkYl1
	VX9Y1VhY5/MZaj5B3GJf3aMyuhasM+PhOyPLKZ5JcBLsHlAT3g1yGBtq/Z4/2yczqEu2WIM7Qmi
	s8HCH
X-Received: by 2002:a05:6000:40da:b0:4b7:83a0:6c06 with SMTP id ffacd0b85a97d-4b783a06c89mr35574659f8f.15.1795945090143;
        Sun, 29 Nov 2026 01:38:10 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm58407009f8f.44.2026.11.29.01.38.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:38:09 -0800 (PST)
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
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
Date: Sun, 29 Nov 2026 10:37:57 +0100
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com,
 devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <5B034F4E-F827-4115-ABC6-2FD7FA405E60@gmail.com>
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Igor,

Tested on a ROCK 5B+. The tree is v7.4-rc4, where the driver and the
binding already are, plus Collabora's rockchip-devel, my board and NPU
patches and two unrelated debug hacks. With this patch unchanged and a
board enable for the 5B family like your 4/4, a 1080p60 source gave
12 s of NV24 video with no missing buffer (720 of 720) and stereo
S16_LE 48 kHz capture with the expected tones and no xrun.

Tested-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com> # ROCK 5B+

I can send the 5B board patch on top of yours once 3/4 is in, or you can
fold it into the series, whichever you prefer.

An LLM agent (Hermes) scripted and ran the capture on my board, and
Claude helped write this mail. I checked the result.

Francesco
