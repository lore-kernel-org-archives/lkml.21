Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970291;
	b=HE+UqBxS46apuAUjHlaSfr3cjibCkk+Q/Juj2Wt5nOpKn30Q6vm28gPP1mPpn8bhWLDO
	 bLrd9Jq70jh9Ph5o68ijdrZ5HbUOaCQMeiFnBwkPNHwy00PipDlGFG9/XVvjlflq4ylxO
	 Nr25a0oa8YNk2HXCHDHK4EV1KYgRG1qqpFB/Pq27KJ5YWTICwSa47et4zOCeA10V9regl
	 cingPf/GMv4wJsTR6IgeSpym7tpN+D2kTJx9KajkfJfC3s1RNwdWpU+C3hGJRO/Z+5/EO
	 OtGRM2Bl2rOutqqm6CnHslDlG7ErvT5udCgeCJsjm67N88/NWaRo6ufUZB13oETzrSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
	b=jejjnURsoDVHXj65pVKH6QJe1YrMv89todmzMtSeDqCOuAnf6KyuoN19p3NZfOC9CsRY
	 zloibMhnZ6I3ZbBCFzr42eEzMH9xU+X2xeLz8vYmusHdUr5R53yFC+mN0bCUO/p2L+NOv
	 s4rGAFqBrEFw8+j3L1LTAb8eac7ap88ph+ztr+ng/EZNwH7fYqkrQ5fkUjqPx/77fqyak
	 pCOFZdbN604Sbw8kPkSiuRVpSowBw8YKqvFJfPpius0B+xDlVTd4sBZt8s7SzSiG3UC0L
	 Bp1exrzJaWIDuZJg/uKJ/OV0iUCe+Em2/em7U/zE2wLlJT/nVr0XuCzQhdr9wVp+EiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhMXdH2z;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0328F606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0328F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhMXdH2z
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so56242825e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970289; x=1796575089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
        b=IhMXdH2zmgDCASadZpBtwJnYyhuG8X2dPU/oxhX2YwZTjIaWEc7ORzWv4G5inZ6s5x
         y2wmqWCUH04EKxNVl5L12n/AAh39J5bvUpiivjhfgdEOAdhuAz3iwnc1MKwRBTgVEy7Z
         O+JPpsziiPPMGZu+tg9nIvqss7aC5lki+wO0ZuVrjo5PwHlFJ7JOhA+2lasgHzZrL9Ac
         Sncm7383squ1b+Y2r0JDNxinZasdK8rKY24asjQ/E7fAvD890tlz49Co90H9yakSMK9h
         us2a+/vrxmRpH+MCFUrrAc9cVUpU0kn56QuPvKs/vGBx9939ARG5/rBV9ZaPZrfhpxk7
         euig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970289; x=1796575089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSpo/LkAQ/H+wVvjPeUMXkIh2ARkcjT4tlKUYf6VrL8=;
        b=RufwKWLi0yE2odcGJNaisnf4jio0CBlMzzOUZ3Uy6LckcQAZ6OYlVK3l5Vf64lxmu8
         KZDwwpT5BETDMi57DtcUFG/B3gaolihPFLpOu0q0P9fM3bVK1lTgPKnX34z64rdwxLtI
         58fYHdi/0XXvAHyr+CDtD+Lc7KyYWv7djjaejW1uW4rLCTXXUXf9G5+XsQIKVcJvXuGP
         FhLz22wm50fx5eX/JfwZ7kui9r4ev2r6VUQ9dZVz2mDX/qAQA/RezM8eB9+YrsyK4CnL
         D5+ctCC2//GiKYuDwwEhcHdzFxsFPcQOZH4P/1Q7VRveWxEoMmqtXj9ez2ifoghf8asj
         b10Q==
X-Forwarded-Encrypted: i=1; AL+hErGoX3p+NWHBPah53jySM0n3+jgs+sEjkr5yN9Gq9OTTsbZUD2sSbg7mIaNhbqfk926DWLUAeh0C55AcFh4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B+7vGmmhS+wXAEyrZ0ZqWGdFiQR7BiyNBS58YVNMdxaDA8E6m
	JjfOF3wdQR+ezoprzGCJwTnoHY4w6KfQQhdIb1yYD7fKSkZ/foXpfVWh
X-Gm-Gg: AZFdTZfY+Jb6cv5GX4S6xhvJY9EJiBVQjwiODtkM5mjH/fbRcVDC1USnijSpX/7haD4
	CTANY05oICwfSsVZbrq8xhPupsEkEgBB39MHhnLZsB1Wit8tDZzc3sIYGJg1F3oCJZuoSQPcNXP
	61E1brMGgj3hBsslzVupguIGFn/LvbgToQwvGmR2YV53e4qL6Tz7up2EukGwfiqjHJIR3LFFCOM
	McxysWaKDoFrECPQWCKBTz/yz93lo5ZFOekiUOIZwtp747upMRjwnuftoaNCwnpYdJBd9Mne4gM
	OawZSygzme5rw9Qgn5RqUqaMhfd3nzbKTcY/17MSbDYYMit5ms3S+fF0r+K0S/G9p2MiQjwsC1P
	ncApwRSelT7iR1NjonQQ+MhVUfUV/t/c8L1g07FNCb8/LYd1+WXCYYBuLK1HxvM0SH+2l4sOX6c
	jISH4M8px/ZxyYdEE1Xp/S0JRDOHdlfVeeq7x0wZ97geeJlhz3A5iaCK8tzQ6J1whjEkmVIQRy7
	xtPAi60eRpytmZq5V0p2WufiNrViHDldnzY3drqRJNrZz+TOV06RqU78VtwHpiHjf69P9xGVfFy
	0o5PJryizUNfrTe/m7UvDisslodZsuT7rRPu3KRDqw==
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr599783345e9.27.1795970289183;
        Sun, 29 Nov 2026 08:38:09 -0800 (PST)
Received: from localhost.localdomain ([104.28.179.233])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm900861855e9.3.2026.11.29.08.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:38:08 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Niko Mauno <niko.mauno@vaisala.com>
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	michal.simek@amd.com,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	jakub.turek@elsta.tech,
	andriy.shevchenko@linux.intel.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] serial: xilinx_uartps: fix oops when disabling RS-485
Date: Sun, 29 Nov 2026 18:37:58 +0200
Message-ID: <20261129163758.146604-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261113145000.17691-1-niko.mauno@vaisala.com>
References: <20261113145000.17691-1-niko.mauno@vaisala.com>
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

Hit the same oops on a Zynq UltraScale+ RFSoC (XCZU47DR, arm64) when
minicom opened a uartps port. With this patch on 6.18, disabling,
enabling and disabling RS-485 again with TIOCSRS485 on ttyPS1 runs
without an oops.

Tested-by: Eli Gavril <eli.gavril@gmail.com>
