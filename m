Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803369;
	b=paAZrBGyoeJrsf1QER8DwrrPE5mJCQaM8os3JOrzmBS23Hr/MKp3fTaA0m4dT8t3GsTr
	 nEU3ql/vFbUoy3+HTwRwwjHvyv0WpOPmBwDDwZVVy6q73rejxOQBUNTmAGYeOw/wjfOPl
	 r58shID7ynFXub4a6b7bAEV+HRB0J92RNi3m3FwKfFhZhp14v6IVfFjh9C+oCQmwJQIxM
	 6VvSUrTEb+NeIWV5IIFU1+O0IEBJFLoqsAqFFr4TeqB6FBA2T5AiGZjnGs99LTTKgxVle
	 TKOz72pSanT5G9v3xINfF9earVQbVZl758EVcVBPzIxWjl/UvGdLQ/cRzyc2riNPVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
	b=OWFw12sHDJwFitxpCjnSUJ8sNfcryr/D2TWD4o4ReNn6PLqkqKPzHSr+978Akk3ZYuuN
	 ATMPvqBwnWWFa4RbY5Yw1ooD4Nk14GDa+BPoIEeeG186InlYkORrRLaKIzYOcI3JekdMl
	 Z1M9ix2zIYXjUAq4oFdOTwUsz97ruJ3O0DaRkkevRipXbRvZtz5n9w/E4y/hbg5FON4V9
	 V4/5S4wgTDZ0SlSyEDQPPgAWw2/Wi1hq7IZSooie7xyjzSxFeOXM9HDYntPnu2s9a7b3V
	 HYo9MYuZ1po6P7FMa2MG7IUJcXeSSi0W+fuAlLF1NhSwMYh+OzWjS2y1iSicSWiJW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JZbZVTEi;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF05606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF05606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JZbZVTEi
Received: by mail-pj2-f9.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so183905a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796803368; x=1797408168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=JZbZVTEi3M/MzhV7Of2q9R3YJSAf74MMMMNGxPPMzjGfJL+OUrkbIzLwiQ3RiPuj3t
         ZnHQlrmr01CgmMJ8ELK16/665EQ4onf7C8lUXHzVWdWeIsd9aRMMPFasWa/jqSpZWxUV
         xOfD3GSAiyBoBgbxysOI6Q1QRnDuOxRZS55Y5vr9Exdu7VE7NIAsRxPCm1jBAuofgiQ2
         8zT4um8of3W2G1uroMOOUd60i4Y5V8RdV8Gx2PC0Y/AWU2EiAX7ONW4DuSK09NuxXGRc
         8ZMmDrp0GNRZQ7eWtRoBd5glTzYGM46NQrD6Pp2Suku9bFOve+gLkyMEulSiU5qN3TR1
         gG1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803368; x=1797408168;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=KkD7tKncNU+m5KNopZhNBqoZ0McfVCILC+w6vm1BSEBtQkx+kU6FFgx5vQmFsW93XK
         jW5vMBQRRMLZu5qDzHfFo7pj0zL4wKO8FQ3t1RmDBWaPYuf9pTXpALGIFLdoJf7N3TfV
         B+4CGiS+srqikmlu05s/vf52gYO7CWo8N/F+Y2AhQUjrCo/bzam72k0w2gvuUCi3Gw8n
         SBOzjUBxTZkvJjg/8TgA4v0PnMm7n4+NILb6A0fr3bn1NxcWvAdvv58kc2BAmvjIMH73
         F8qUnQSTLpgmGnhGksMyfbfnbDIh3yoMDKVSXBniW8LOgrJcDEO+aU8ifls3xjL9U8pQ
         i/gQ==
X-Forwarded-Encrypted: i=1; AL+hErF+eGb0mK9Pfiq+Ik7tLED+8NfJC5rIX8EeRYG+yptJSYOM3KmD/P69jEawiTvfkFg27NpbfLyMeuNNy0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3VOMSSK2Hh7Io1c3+vBHktqOVJLhEvKRlxOol/ZYjL4doVKaC
	nOde1Q8urJfYE0HvGAtFx8p54u7K4CwOivTOT440xjd+a9FqaxeEL/VfuVHIBDc8QQ==
X-Gm-Gg: AZFdTZfGZmbCIJPePQeuhV6ML05JEwEZ7ZE6kSM9eOfKkF6B9NwX6dndpWOapyj0l5Y
	HQognGma+EqS74hKV+HUfWjhodxWf4HNsnm14Te7RxV4HG+Zmn/3xVpX6RDRU0gXpVFzA8CWtMD
	w9jgCksLOWku8oCkmlvOEcZDX0DyXxpyFOo1pX6KjWwpKLVQVLVJW3/q4auJBmhdEvefB8WfsMV
	vSGtP7ZZqohuuOPIMG2lZ5I6T8IBvXNg7uogiVf5ONKYMJuw6BmatREn4zH1vmBqTBUCb4SXCSf
	pbBM5ZrYaxKitiHv93+8WpiP2pfIbsJHgsMWM70JQxHVRtpDMUwErcL3PgUYPQGD7tBK0CrQxGV
	BfHk33WTJB68gew1YXvLvzAir42wdNbKw0rH/NPJN1OO5uUrjTNUC7FaN1r2NvcJDBVY7rUfIIA
	bj5gl6YSDvCnoJfz2sQYJIVjJsJu1cM3QDQxJ7V7Tuy0u/uoA3sYY7FXFMnhJ8uwEtBTrOQsl0I
	Vluy74fK5wLQHSFUWDyacncuIdjDEFVbl6J+pb+rJI67kLip+yEY2toRIsfUP5LEL/dBEe7mAUp
	nqUMeGVf5PtqcDm1JMrKXN35IYRzcYkxMhBFEw0gcaqJPVcbzqgNblK51vVugERJx9TnlbjPYUD
	XJTnzqBnn1qWxByjhNIzOMevY7Y68q+gwXdDYal93
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b86f857ca4mr2337923a91.62.1796803368094;
        Wed, 09 Dec 2026 00:02:48 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8733fc8b9sm1225639a91.2.2026.12.09.00.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:02:47 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Wed,  9 Dec 2026 15:02:41 +0700
Message-ID: <20261209080241.628879-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axFXhmo9SIPVT_F0@arm.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com>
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

On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> same problem with a 7.3 defconfig kernel.

That is true of defconfig, but not of kernels built without ARCH_QCOM
and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
BeagleY-AI, and a 7.4 one does not. For those kernels this is a
regression in 7.4.

Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
with the basic approach; 2/2 does what Johan suggested, dropping
generic_subclass so that the driver's probe can defer before the
device is configured; Sashiko found no issues; I have been running it
for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
not been reviewed by a USB developer, and USB is not my area of
expertise.

Bartosz and Catalin would rather not revert, Arnd has not commented,
and Greg offered, as a fallback, to take the onboard_usb_dev fix for
-final. But nothing is queued yet, neither the revert nor the fix.
Thorsten, could you help get a decision?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James
