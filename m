Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789035;
	b=dYOfHEW14KJLUCk6ePwZCijR3ucq/e5y0jhNM+ChgirnxoHPD8gaJDHRs6nhHKWCJt0T
	 srS9hspnM2OBWThoH8yRpT9ainOAWb+kkbU/h7ScnjNvu4KAV/vrWxfOtu0p4AIl0gSAR
	 CdrdobRaNWbj7FvwyxLIpAOdhzosypfraB6rBxq3SsuIGB9tw8C1H4KhV+19y0UYa0mv7
	 ejvkKvegN/1lh06nMKK8BBkobMEQKxW03OfXsARXqSU9qLUZybPUAb72KNFj/e+b0btJl
	 BEzoXUeCgXP9D7UNqZVbUJ8uMqfS4+9kZj5dGkbyLhJp7i2518iArq3uZTm00GqebOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jy0fQ0xVn+CI4KNjUeY1VuojtZDoYtDQMBSOLnDEAbE=;
	b=3Rq58y2V/uz/Mo6eb6MPQF19Ev/FE81mNSPVu/C15Nc2rZyBCeXTq9eEemp71nqev0lH
	 q0G+/n92bqhcvWM5BbZpDB9jT/sfqZCOxIgKyYsN1fZcxSsXvYsju1eemjECPilrWMRoA
	 zHLT+AvIr3J6Lkzdk5AAt7RuVsYT435UiKRUhvKs8nHDjG88lPLu5NmqhQlL+WDQMPCsD
	 ENhgGI+fE8EJYed6Zj9crlYD8/bzo69zoZC+TlZnltgbJ3b3+ugQvbWg3Aiy35lVKv+0n
	 1540tT5+ReV62pfT9eIPaxrOOjD36f7OepoG+X9isodFEp6s0QbyDsY2rNRWykxiYsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O4Rt+F0/";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC55F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC55F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4Rt+F0/
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8663b9e669fso1708938a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797789034; x=1798393834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jy0fQ0xVn+CI4KNjUeY1VuojtZDoYtDQMBSOLnDEAbE=;
        b=O4Rt+F0/5U8Cb+IDeCn2OQzD2l8d4R6wrWHTjtccKRrLj4GyK5aYXrMZ4cMq8V1gm3
         MIa6ulSBkWerZLDlJvUehJfAYFNpqOtjRvFBsWESAXgUM83eHWK5hvz5OGA7Lvrng+kG
         hVOfeweJhbhcRgoK38jjvgX5zgB/CBTx3EpAr5r1xzUgEaBhmhenHKvoWZM9f9jBtTfo
         FUBajr2xrRR3e+phfXZ0bglTt19fI/EEKCZoLgNd3I222w02FaPhHn2EWTSxlmuWrocv
         D5BZkIQrhpG9n8GYjJ4an7vgdrk0Cig/0W62GlOEO0T9NBaoRZH/o5TBbMJGNJXpNIuN
         Y1Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797789034; x=1798393834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jy0fQ0xVn+CI4KNjUeY1VuojtZDoYtDQMBSOLnDEAbE=;
        b=MWygO+OVdTuX/JQb4vX8/808z4ObyjJ7fcyzEboWIxFNi8Rj0qrjAZWdlXj8qBPRoD
         jabs8XBp6W+Z1mxvOIGfXpnnB3Ri2yy8nErx4yU6AFeN/zq11Fb6cgIGYVeqMLYYPZrN
         Exw4dBVCQTHmz98tqwSdjeLy/izfAF9BHZWWcHZvBUdEkK6+Y0IaKv1XXdoJeLLbRoE3
         giHmXm9YaSqyorpDpu1KWsZcd+k7bINzvTx5+AWrTNj8zHxmM/KuOzv670fixmMJkaXU
         OLtTMhvpRQax+TEmL/nTfrq85swgtFFQTtT4LQoIqLVGPPBMdW/cH40Kco9QOVbGaOcu
         rLUg==
X-Forwarded-Encrypted: i=1; AL+hErEQtU+06vQ5N4aM8Xf7Noy9vOYHEOOkprJtKWNAvg7v6RRp+Gsou/RKitoUBWKOG4nasl4XWXVPmc0OARI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/Ebo0lBYzAfCWm666t9VCdFkDIUQHwVcpoiOxk7ZgzpgHEcRb
	tfL5ze7xQjVNhsYk3kcwpFnjXSEqYa+1fB0yO1CZ2WBiShh0cALrp/JF
X-Gm-Gg: AZFdTZci+f+RYauNZjmSjIoFD694vAMpl1vyw/9seXjXmcetjY54Po/LsD/20b5Dfte
	j1KaXywRJCIqsN6xDWuHGe3awu4D12Dv4x8xm4DbGpvzxaAxYKIzGyjA66icHudGPQw8iJ96q5u
	ZZG6Xygxq+2nmV0lHXDhdSiy1R94+zXEjbGlYH7xi1fUmfRrGLGNIB4awmrFQdsJVzanNDc1Ruc
	QRTMUOUHoV2FV3pTbY3RtqPrAfFwWWgkb9RGs1/HB2JgZEdY9mHp7FjN6nf7yCI1sspGHfD7Kft
	fw31RvJKySkhItEn+ITf2dBCn0x4ytWPUyEtAFaAjzO12wW1D0XzjwPDH7brtrHRBJ/jBxb1ioS
	ZXkBAUu7S5YU1Gl5gS4X4m/bCbRI5J9OFiuHTkjGEH+cwrtaO5thMPpSj6HsEo7pUxWU/Her3fB
	dzGo9DSVbsyIwOCUALp4/L5NtfBvVj45pXVeqWMONa6rWU130yJOkM1vrWJR/AzfQnTDa0HBcWL
	uHnVDTHZnk9LcBk/Lp3rRJdXtlfvrWWOxzTZTLMlUi4xHNGDLHxldlF+vicdRSdUGB8ismGnapt
	yJjaTBdnDwGxGavHKUYuLaVmICFLW3Rfx1FwVX2T1MoHbSq/l8JQfgjTHQ4G5Gz0XZjMuhPefYP
	AObv2lzVqZixKd365k/6paMde2xq7M5P2ezCtOc4IVw8=
X-Received: by 2002:a9d:65c8:0:b0:866:61fa:ec0a with SMTP id 46e09a7af769-86661faee91mr1317411a34.12.1797789033735;
        Sun, 20 Dec 2026 09:50:33 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86666d21a8bsm1164256a34.16.2026.12.20.09.50.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 09:50:33 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: simulated instructions leave PSTATE.BTYPE stale
Date: Sun, 20 Dec 2026 18:50:17 +0100
Message-ID: <20261220175027.44518-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <undine-1797561505702689503-84fecad887e9b8d6@undined.local>
References: <20261214184053.7427-1-od.bjerke@gmail.com> <undine-1797561505702689503-84fecad887e9b8d6@undined.local>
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

Hi Masami,

On Fri, 18 Dec 2026 11:38:25 +0900, "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> Nit: maybe the flag should be cleaned in simulate-insn.c instead of uprobe
> handler. (Then it can fix kprobes too)

Agreed, and v2 [1] does that: it resets BTYPE in the simulate_*()
handlers in simulate-insn.c, so kprobes is covered too. Sorry, I
should have replied here with a link to it when I sent it.

[1] https://lore.kernel.org/all/20261215104727.74721-1-od.bjerke@gmail.com/

Odin
