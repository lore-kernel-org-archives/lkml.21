Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535913;
	b=G1WRK7C0SievwMprF7Fs1iENrKVHsJQPbJhmIRhX5qM+kNJHEEx5+GC6GHLVRXlV0mlV
	 DxsgQ6/7xRYVaw0baXDU+XDJQLmXjxgR1HT6uzt6QX9WB5GLJPAt3FyIoMIl5d4M8ZTLh
	 NNQR/yeDMv0SEqMzzUk8e5k8LjaelDygEyZD2dZ3SjrszSDqz3TkxJngv/nOwmYTiE6pX
	 UYNlvWxoXFMcD5jubiQ+beMX8ov/qlPwo0iqJov7gpA3NPjwx29YTHylHeo8F+J4bdm4l
	 kCqjR/rvh8U7DxInnhgJcHkAL2bF9IankAdujU2+ejWnzE4mJ02TEEKyFrppIdtzv2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
	b=mAhXK/zHQP/urtmwmdbCLNHIVDVM6G7q8/JU71wB0WGfBTf0TJOekTvPdc35E5SQxGv/
	 zi1hIf6yCiKv9TnA+molTcZGCWDPpYoN73OHdaDyhx5KGyqcDljFUGVuIt4FqttVyKGxY
	 5EQVi27qMBy61d5mW2BEG/vE38xB/BC92yR9bt8VmH0nWn0OxbY54s8yU/rfbii1By7oP
	 d+o2Y9exB3EDFXyl0f5IvbJcfji7mlFs+oSufUj8HQjybxgDfNPPRTRNtikevFN8uUFjk
	 9kpotyU/O0u9e2v5kk1lR6MuxJRKW3iKtAl7+E746IMFWiGGW/oPaEBvKJPvgqyTN1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hz2KyFvW;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4AA606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hz2KyFvW
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b589050416so2345986c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535912; x=1797140712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=hz2KyFvWPtvznS73v+M1tt5XW7Z8sG1AfLzAdLbGxjpz3c4G5abKLWBjbeIwlfXKX5
         7EXBEi2uGsRhw+weEMRSmr0W0zyPYzzgiiA411RTxR20uCSuIQX9BEPUdejVTO3N8GP9
         V4i7dTaAU6pTSSw2zjPimLQHsGM/V40lFollhgOJYlsjHdOMMKVOuE4qCCf7XgBeaZHr
         SYWByd0Obo31YoFMXW+LceFqSuNClQEMrSSfb82jsymGFKN/rfIgJEm0ucO8GeOl9GNR
         FEv2IG4X/vrZMPefdNIrRT58BQUNemO/8detmqghHbynvqggp7eBe20NoSvZiRFrR99f
         UA3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535912; x=1797140712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=LJBnuQiSB4yX8IZl/a31YOduiqjOFpeI6AXbLqYfMUxUywRcY/FFrHjahxA656yiex
         37MQhDr6/eyOTnBippKhiuTNRN6zFdABkkuMNAAZLr3Y/EpiseLF+kmb4nq0UDoEyo3J
         HfFfs71kmpkvPzc8FpfqOCrDcCklhU99C7FlrEsDKhUAc8d5FYgZRWA6dkpMrMDxiWfn
         0iM6SEwqN2aN0RSJQ01xlfsatmdz4F3XP/CIc3sQ5Tb/SPOS6RbXrmdE+vEDz4vrdb4b
         Z8swKf5VC7YGU5btdh4Bo9gPlZHWpYFmhaxs2ob42k3XHTYptFTezy9FURyMzTOyDHr5
         u0Lw==
X-Forwarded-Encrypted: i=1; AL+hErGsipVZJGPwy9spB11oX4CGWkoF27pUwpBYm/VJcR6tL+WZkMzoXWzPnVGOBm5HPulvefNAMTsptDHX5Xo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yt2vP27NA0/f79b+rx9k3SW2da9MHfbY6vcx+WMxmibDCJ8vs
	nA0W3P/DMqUkmZaeroteFy8WtbquGj2uJhUHWEfBPptUtnxCpo2ljh8g
X-Gm-Gg: AZFdTZcCc5Y2txzeOXtwKpOS67LNH8JDkorurh2MtsdYLxJIbU0InfjozarxvNxjTje
	QsGj8/Jct8np3Tdvn1cSfK3NaToF2V8kdoZhuYnhGFnYYt1yWdYpE0BrX5vK8NvVsIm8d4gV7+U
	sSNNLZ1//r4eC+ztN6fd3XSqmIUdC03CYV/8ENjCpRUNZiIoqx5/wPxB2d3lCluAtkvWEnnlolp
	5p3Rzu/fPKHFiw2q2tthW2RyaQ3UcWI/+JrAw6fRzViaIJdEOv4U8NJEnP6JfiHAwDOKJCGAtsh
	4Wdvp8c1Swc38p2DySKBFWo9d8/HfhtWpRXfxA9k7kWn5/IHKX7Ns5SEfQ7DxTe31G8qLL+SfLa
	rPjs3RdDab0khUk4dWDsUzOmj1mMVnr9a3gsomEivKjhdoZirhLBm2lmlkaaTO0JV+UyhPME3dT
	kGblWYNESffDbUd2WRawh//Uol1lbrPSguBX4YSvGtMfnbgWKvWFKdqExW00fp/hWwSWCSoW70U
	n6fK31O/PozYYIH8sLirkigg6pV1rOwgNf4XFUrnoJDTNwPPYXlVSqgxettZ09PAiE12ZBlgEyu
	pjZQDJdCWO3seitq1/hiUkFcpeAkKHlybbJqIpKY80hoahNFqf47qEtDexz8Wv5KjKY=
X-Received: by 2002:a05:7022:e80d:b0:1b2:41af:c21c with SMTP id a92af1059eb24-1b5d711b4d7mr8911924c88.39.1796535912267;
        Sat, 05 Dec 2026 21:45:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm23377865c88.14.2026.12.05.21.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:45:11 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: Re: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Sat,  5 Dec 2026 21:44:53 -0800
Message-Id: <20261206054454.2995902-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <2026120538-morbidly-rocket-6fc9@gregkh>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <2026120538-morbidly-rocket-6fc9@gregkh>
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

On Sat, Dec 05, 2026 at 09:21:55PM +0900, Greg Kroah-Hartman wrote:
> Your tool needs a lot of work, please be more careful.  I'm dropping all
> of these...

Understood. Please do not apply any patch of this series. The same goes
for "powerpc/pseries/hvconsole: Do not read past count in
hvc_put_chars()", which I sent today to replace patch 1.

I will be more careful, and start again with one patch that is tested
on real hardware.
