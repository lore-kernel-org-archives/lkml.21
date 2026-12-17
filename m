Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528958;
	b=wq/4FkscoyHdL31H4L3rvgbwZQh4PdpA4l1dt3nLvr9iJKZXP5iGU/mgrqUmvmSeRdNa
	 NM/lEayWmuSp5xwqNO0g0EXkwNojTMHaHxdJoRmcNVKwkdFYbrM/GsSIpCfhsGrdLvddH
	 0QTGZwGs45LNCD4cRXLsyjeR3vBFJiyWlq8Gfx5zfxmccil1QmdRgXXQmP80/+xIGBqss
	 rqsF8bKSo4bvUs3tnHjGUFIhUadZYvOYvx8X4n3b8Adk0h0bCFB9pwfHEbBH26j0p7ETf
	 bQ1thf6MwVoR5aTC6mYgnG4NZsGPDNLH+T0KTxUWu3oyBYWDniV0dsadpR0xy0LTH0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
	b=D+Bwnm48w7nF32QeHMAklolojoRUzBsid4dqcU5fqq9lck9ydigRSiIyiabFPGtRXxoL
	 TMlvcqUS+bQ8oKAztSIadhhym4re8hPo5LSuxOISviD1WdsdK5nlaQDgi8So+car7yXeg
	 n9rLIWwenJiYqsKEcc8eu0ktamm4U2B9FSAf0ALfA9fYOdFekzHuXmF0GJY0gJNKDApQc
	 zXwSLPiV7Bs6ivMP9P2Lmbj+K5LHQpwIboqDfY2II3uMho9d+W0mJCh7mAibsduqNj+9K
	 QoDl8PG0IykkwxW/LjEF+Hn8GW7pKiK/rTPuQm+LCzCTv2k8owZGcBiMXB0EWgg7QWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqzQF1bC;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C288606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C288606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqzQF1bC
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e07f81c279so806712b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528957; x=1798133757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
        b=WqzQF1bCqvzLxsys54ZPA1fKxZvpnJB4QjmMAMdek0V5UdWqS/chj1IeVSt/MaZKY5
         Do+y9YT9OfKzh/IhN7wo8quJNK0QX9Vt1v7GhysXZQdZinfRupKeft5+KMZYuZO3PzRU
         55ro1sx9E3qJmrUikm6AN9SabfUys7BmasVj370+QA01wvPCyYAVjFDoo0/DEE7iX83Q
         +BmVMlolICHhSJ1tb7jKOJf1Xaw0EqUtJjkx45sgrO0jDAjdaFWczuwFn65zI6A8eobX
         Buu6KffN+flVtNBRDQLM/68lDJormVi0RhPUuP0l5vG3IxyK4SQ7U2WlO+0tS4hpNRHW
         tzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528957; x=1798133757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
        b=PRExDBo2gyziiot/aR5h46AZPBX/oPyldxlwA7/xTIMmMh8VunlLb6e166YRmWTgI0
         Ys1BnK2Q8XphjexPgXWn3ISnP8ckWyfXS1BWfAfR2RnWf/FcsZ9MgSAi4pYibsJHS6bp
         sophZ15VqwBoTa5VUEEEK8wmF5oqIocUzi5OEUFSDbg3qlS5U5JwSdQUaIvdnmbL/ou0
         13/9koirNFuW/xNmwBEfG45AqO2usyvvpYHM8WJ49TJZ8YSGvjoS8zE8BO/RFClpw6cU
         NT9X3EZ0W6bYN75by/kj5dep7dFemTJp9dorIdsFTG6xqJezyF/4/+lU2oLnl6oJsV4w
         uUqQ==
X-Forwarded-Encrypted: i=1; AL+hErHPkq814KJlcIU8Ka/Hq2sXZ5Jls+5E6hrowH9rws8oVRT9Farrbb45CVUH7rsygYJzqdNca6r3a9qmbjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv68tFlhef/mDUXyyCfwuPx1T6Plw7MPVWxPxaMVW5KUEaoM69
	cDnzJfx7f91Mv+VnJkSrhqPlXy2TIYDvQXrjdQJvZkpwT5v6+DlgfFqH3bC5nT2T3cXQeA==
X-Gm-Gg: AZFdTZfEOE6xnXfd7VGdsMyNbbpvIaWbHOwt+0qRPGAtd77qRxe952JOjDcmfiFfn6s
	MZk1jF/R9Pz7BfS3t9LfzzTMP7hbUss8Q5AWwr6lpF/5ByNxIphpmPP00uanch/AgycqGEac/5r
	QgB1H1+di+ghY2xDCYKGh5LeW5h/c7SkA8XCbo8wrwTfyjnm8aJl66c7OT1cT+OOrVc4s9cxXE8
	O51hgb3P2jKHvAkRlhLRc0dxi34RkcwSjp2Pzga+rtjVL2PeAUNtwpEITmjFxTLOsPpPbzJR0MY
	bswFr6MKfLpAdGYtWtLjYRaXIUkNRNVKi8oysWdjqo1sPxBpzpayebyD9qnE6aOelDp1Lm/RhWE
	WCNsDlvpBHm3aoliajNXbC3EhogVRrHDDzvIwB7OWeWuPyH3qfB7sCJfNofoKHHdBljj5O8AKbM
	r9StEt/oqQxqo6VjJiHOx2gowsZGoagO9UUozy/vT46CMYQTih7n8NpZxroX5uLAnr+9SmLt6NG
	mEy22pZeMs36YK5yqaqu31lNSzZ5zhlmspMglXX6BlLa82SXSponfwz1qS6uhMSlVL8Q1zw0Bpo
	GKnHllAU/NBigY6rUBSOThLJP2mQGAlg4IDFBh9Xls3EesrP4a9A5h67ni5GoF8osaWPfHbOJpF
	RPtu9Yg6C
X-Received: by 2002:a17:90a:1189:b0:3b9:86c9:3997 with SMTP id 98e67ed59e1d1-3b986c939f0mr344844a91.19.1797528957340;
        Thu, 17 Dec 2026 09:35:57 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm17071573a91.17.2026.12.17.09.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:56 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Thu, 17 Dec 2026 22:35:36 +0500
Message-ID: <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211065643.14520-1-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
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

I hit this on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8. The tablet
has a dual-DSI panel, and a 4K TV at 30 Hz is connected over DP through
a USB-C hub. GNOME is set to use only the external display.

After login, GNOME turned the panel off. About a second later the MDSS
started taking SMMU context faults at an IOVA inside the greeter's DP
framebuffer, in its UBWC metadata. The register dump showed the old DP
pipe still pointing at that buffer. In the same dump the DP CRTC state
already had ctl_0 and LM0/1, while the encoder's last flush had gone
through ctl_1 with an empty mask. The faults did not stop, both screens
stayed black and the compositor hung.

Without the series this happened on both cold boots with the TV
attached that I tried. Warm reboots were clean. My kernel also carried
a local patch that kept the CRTC resources on colour-only updates when
the DSPP need did not change, and the faults happened with it in place.

With both patches applied, and that local patch dropped, the same
sequence was clean 4 times out of 4: cold boot with the TV attached,
login, the picture moves to the TV, no SMMU faults. Replugging the hub
in a running session, which turns the panel off the same way, was also
clean.

I did not test colour changes on their own, such as toggling Night
Light.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # SM8250 (Xiaomi Pad 6), DSI + DP
