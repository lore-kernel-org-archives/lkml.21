Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458870;
	b=G4yR891s8+s7P9LBEO0pLGHZ9qBG557e2evnM6xeVKQMaEh9coUj+4oSCDRAe42UbtDv
	 a2IA3vKa5ntwFAeoDGeXOS0y1VUTCFSkQJChbc0eLpCu5qHVOaEC0X0X/9USbGmRQZw8J
	 MCDF54UB6o17I79ur6FwWqiThoAOiueXjpaVU6gSAVWBEnZF4TCaGupvp79agEWgDsiit
	 OpdU5DoKoYG9AO8Gt6eWskb0xJejaXh6CxkK9PPqI+QiOgvgISdTcrQzkG1MYcS+yx23m
	 mU1+AQZjJEQyZd2NSzY3X04eONlFXSzD3FYRzzGZIPIBQr+BSigUhbHuhP63Wq2G4DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
	b=xz8Gg3C6/ui5ueupGcgx1jbRVAckZxRQ5yaxxXNiA5s7izEEeYDVImU2rE74wqW6NjKP
	 XUAmkwUxoJXmCOQIwP69WOo9cTZMXF1hS1aRKu+ivUdnM1i8ohqvRULwyQF2/Aoq8CXaw
	 RI8AN1S8g0N2ERIHWEMDkOMWfy4003r1iwW9LGY3CPm+i54RXtcpupEea+AcVXN9nZW5A
	 rCXX4F4pazkAv1XKUuUvQAywoCt3YmhWrwFCE1eQR/wG3ts19fCRmmztSYoqJb6mKbfN+
	 jvWGVYefZk8Or4+/+rDNzogKxOkTyQ5uoZYBlXmsgv5bl7oXrQsJ70iqn0ExW51Zclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oi0DeXuT;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ECD606A685
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63ECD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oi0DeXuT
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385d8a00598so2398099eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458870; x=1797063670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=oi0DeXuTHKYdxr61ebRofuKkx56pwnEDdbM51efv6wPCmD5CtlaxsUWlf66ls/NWDB
         k78tTS3s9dghBeiWvEsZWWiZ+WycoSyxyfZawpQMJK3tb+VFN4OtJG4Rneihe1bbQs0X
         wskrMLcvWxTGrlqcT539qnylmYRXHeeePc1R1HjZugvMo4ayY9h9cfHIxqhT1a59MbpU
         vH/yeIergJF9lZxX4qbB/ICxCF5SBIx17XaB6cl+NnkMKGuu8BMpFj9Hj26qF3GQlhOY
         7Ply71V8IlsJYJbgeU59UWBLjVTotCcNwtLh7oUFj8Cpgt9//ddRPV+8koZVDs8TpkNG
         51hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458870; x=1797063670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=xpi4ALn9V8demwuEJarhMm1AaSq0FZcbIWvJyMRj5rWZjyfimdYuPRW3wmZJotMYsX
         c1qnyxEwWm5UNhTyScXS5rLK2qRWZ0ayTiJdmrc6aP5Lhd4FkFe7YPdAy7Kog5RK+wff
         hUicCVa7EALPwoY9GM0gzVExu3GIfIH/u78U2QLnSx+ZXc3P25Pte5Zu0zt0zV18c/5T
         w+Yk/2mIaJyF/sEQDlEHgubRrtLwEzGBlDTW/wUWaOhbbgwcEqw66GTxxF6hkyBkclKY
         YKzWTO3h1Fp4LHfqwWKgsowEEOl2cjZxNaJBeYWTgJSMbeCTmw/XPmfriUDJu9GbDnjn
         11oA==
X-Forwarded-Encrypted: i=1; AL+hErHcp7PNPPg4Y3SXFHqaBlPzQw6CwrH/B13ZWsJXxCtwbm2FoVXQPbOOv6Fj7H98H7MtKsCFbmaZgdOPLbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtYSMQNZBmWx01bCHvEt+sTCSOB16hT3PxlEJrT3QSi+5YBbvx
	auqQ5tgQ0O8sAZBkgH+pxARK7FJzgkf27aWUSlcd4HOTI/nvOUDv1WVU
X-Gm-Gg: AZFdTZfGyYFOlwWTXcdvkWaDJhNY0BGfULt+v8XX6K05WBjrTJL/44OTxecGNKSvoRc
	/KXbuPwD6jJQVvjWtkdl4o00rUtHtLP8jl9iJSR+XwszS+WpxXyyfTCio/e/Y9Ndr6mPI62xjpR
	gpuZnBmD8COlXPsOcfJBS0Ss4T2zB9l4SRsUspDxUvva/dOVX0Q1KYRRKNKIKZcuBsXetB5/Pp6
	hK2dZV+8VjrRMOiqQA5ll0eton83uHlSrsDiYGf+MjnGMb4yxn7uoxqsi7k5sZf9197WgBVmZw/
	EPa89mP6RakZywbtJqiDJd/3rtdsdR/sPXKgRqns/HKJ7s98WoJ14usr2kYz81YBtrn5esmJIIL
	6UX/wvpdc98Xwu9AIfaWqQ7snTrbAXKfH61uXR0xvtcLn9WoemVF1n/B0JcfaJJyYfCxxsAItlY
	wcfNUnTdrS98KAPLveuQ2N2QQX3gslwimM8GxKNZ2n78eg8tgBvNQUEOItYcIBpCDYypJjkEgiu
	hZwLhr4eJ24ATMzZURxAI9HNmXYViIA2s+hHZLCqkkEB6Xexmqn5NqeOno+ht2H3908Bs85Wzp0
	2Pj8L1I0G8MlLyemnlc1+cnUHnyXq0Nq5PR1b1FsWymOfJTG4y99eCI+me2CLOwRtYA=
X-Received: by 2002:a05:7301:5f8a:b0:387:4e3b:1f69 with SMTP id 5a478bee46e88-38752139c13mr5683608eec.14.1796458869570;
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm22511426eec.7.2026.12.05.00.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: rockchip: Skip PLL lock wait when GRF regmap is unavailable
Date: Sat,  5 Dec 2026 00:21:07 -0800
Message-Id: <20261205082107.2597142-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251172@kernel.org>
References: <20261205064016.2525825-1-praneethb2002@gmail.com> <sashiko-outbox-251172@kernel.org>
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

On Sat, 05 Dec 2026 06:58:51 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can returning 0 immediately here let downstream consumers run on an
> unlocked PLL?

Yes. Please do not apply this version. Without the GRF there is no way
to see the lock bit, so v2 does not let Linux gate these PLLs at all.
It adds rk3066 PLL ops with only .recalc_rate and .is_enabled and uses
them when the GRF is missing. The PLL then stays as the bootloader left
it. I did not use a fixed delay, since I could not find a lock time to
base it on.

v2 also fixes the comment above rockchip_pll_wait_lock(), cites
9be83448951a in Fixes, names rockchip_rk3066_pll_enable() and says that
rockchip,grf is optional in the bindings.
