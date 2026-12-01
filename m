Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117518;
	b=AxwMvNW/RwnMy7o766OH0B6dBgTw7ZyNKjjb74Udt2WaUFVL9b4cvsC9X6hOdYHSFf98
	 93jwRovmbC8kKSTW0Uqz7MMH/w1bqHb3JXJZvZOuDj4RnnKRRHdWhyVrR/nR9HQCIrRez
	 QxTIQTa5H5iF0hotoyH/F3ukchcgZwxgtc+sJiJa+dT8nmiT7BIIAVr+TM2dAM/+/8XGG
	 AD4zx/XhRP49laICivDy9M5p6728eTO6V7aW3N0i5iAIB1tJ0+48BYKio22sojGrB7HUw
	 emOFwBA8JujJ3XxfxIXcchmtyPqnbAR8vCx87uk8f1rYibjK1MGO98qPN5NMz2SjfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IryUuAMh7jB7U02IPkqvGNxqJhWB5a2Y1oNYchoPPAg=;
	b=m24BsyQfTDZK/HG2lQTVla9P1KPo7a6bFIWhkm7JDzD4x/JphwMdY8wc+Edl9qZEM4ho
	 ikEK5zZSE3TjGLSxCgUp9Tcja5SvFBm57yKzGSl0NS6oIRT08WYt1xRF7Od0QhR1X7z46
	 Txcoy59PsT2+xfHR/W0iG7mfARzn5b9ivjpzY9Z5//LP0XQAf/Sp/QNqdSNVPDSVIlgLw
	 T3yxFhjX5otJss4D4DnW+59wmn0w95lrUI8JW9yCO1in7XhFIS1QHdr7TU0MGmXUYKFGQ
	 c+uyoDh5HQJHutIiv5N3xU0E7M7tCeYwowJWALQu0+vfdcSet2z8zUiB+Hro37a6jXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYPbQ8hI;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895D8606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 895D8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYPbQ8hI
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b40a2025b0so809175a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117518; x=1796722318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IryUuAMh7jB7U02IPkqvGNxqJhWB5a2Y1oNYchoPPAg=;
        b=cYPbQ8hIH2FrHlvcy/iM/OAtAJZns5omy+Vd2FBTLzV+t29QVYJfSMkMfHr/Vjz+zL
         Tm5k06+2hjF/Brp2k36v92v8k/dEs1JpmfWM0D3XjR4z1/jTjKtpgWLojVKWQk8MpV+2
         BgnaKGVWZD2q61sUPUBPJHnbcJklIYxcXUkVBFSgvRv1Wgd6cNZrXdKzQwrbd92JSaEX
         HcDOwNp7bDVoUrHm272uAZm1I4kqAWt5GR4SG2wppPHCKbi+tlb4yI7TFPzTLu4mdJuv
         9XjfQuW4/rWdsvuyfBg3oVxQBL66Sy01mwObGyPvx7MangFtyAY9kXRatiAfEJdBLga2
         nS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117518; x=1796722318;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IryUuAMh7jB7U02IPkqvGNxqJhWB5a2Y1oNYchoPPAg=;
        b=x/TyTjdzP7yKSDrBBoZJavL8pU8mSN+DeWhltYq6TP9qfo89U+LvXnE8QjEc1DOGfG
         phUozDcmn819l+DGsoxcstgwP9Y9gfeupDrWUVsPyCsskYDIut3Fzc3fr89pAsxmvZjL
         Nq8wLjhjuRcGO1Qw5zeBUxcNnN+sKiLkjBhG/FQBky3zWYM4n4sN/1D5xtt0IxjYCxWA
         0YdlpfYcUwBTHoKuT6T/P3hrtGt4NWzhQN84UlStRgI+f6xznmGwrKBMUplGbuNNgqKA
         +KwWKeknkLGJw/QK0nuzA01qzvOJi05bsgd9ubWoDy2L6ZT1ydSwxnBK3/Exn13Z/CXZ
         xmXQ==
X-Forwarded-Encrypted: i=1; AL+hErGBSzupbjpFm5M8Syey4VKqxoyV2jHjq/ZoWzc6F1vVf7XxnjQDXeSnZogCHpJHfIqmk9uw9qPoLCB0rT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8s/CeQv4Ar3c7Bubq5GUX6lnSLVML64i0Rs+I0IvEzwY4J/GLU
	mzIM39jSCbSOf64TiIN6GMExBTVdcxWvpHK5mgHX/x4GCCoBrWhyv9jD
X-Gm-Gg: AZFdTZcS2rXeumEA0KVsUNJhuVUPS4SuP3MxYVRpUEQDmPQckN9Oe9Ed6/7Ir99Srny
	/C7zUCLXhlzSAEy9rrlyfad8+siVnOl0x9pFSASLYUvu+0cqqyPPbEDkY6cRNdluiEtZ2uWgPFr
	FTp/6BFsdEz1wKMFopQMwm767ZirOPY+W+p8XILCWw94U8hXJ/XB3hTuGPWXMhX/21qi/g2TM1N
	vgCI8VC+E+u68Mr9shdd1lBo7AUTM4j4rr2A8LJrVpw62IlwDCmCg6FYVDWYk1VkajYb7uHhLT+
	qxDGkN2mcDmgf03SzerZedkDH2SNsq7f+38SsvaQHhUQzSkNnZXsDbUARhi5N1e93KuIOnbCDrT
	3m9IqtK5TM+yKqm/BOCCOszaG+aBSWv0yaXY9vU46aFnkUr9lKVtJ7x/3FglaJHrbhy6q6IDrZp
	njH2Z2JmHkUYQLjot5phZdX4/r4ACG97VD17Di9R3Xh30oSzxL1Y5WXYBbtktRzbkXkFiil+XOZ
	pDToEXl7APo7CqnmCW6hFAJidkpzUvmXukCRkHCj8gPbW7ttb3un4do6i96rlnL55ZoyH4aupWS
	2CQKKeSQrxVK4gUAvOgqPWdUqt53HULMkP9YuNsARNT9T74=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b41c93c24emr23651806a91.26.1796117517816;
        Tue, 01 Dec 2026 01:31:57 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:f19c:719b:b7de:b33a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm57819114a91.6.2026.12.01.01.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:31:57 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: darwi@linutronix.de
Cc: bigeasy@linutronix.de,
	frederic@kernel.org,
	john.ogness@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zixin Wang <w1355457260@gmail.com>
Subject: Re: [PATCH v7] Documentation: real-time: Add runtime tuning guide
Date: Tue,  1 Dec 2026 09:31:46 +0000
Message-ID: <20261201093146.807098-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <aw2VBdwgmYWvwnN5@lx-t490>
References: <20261126114102.615558-1-w1355457260@gmail.com> <aw2QbdKENwxOIu_L@lx-t490> <aw2VBdwgmYWvwnN5@lx-t490>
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

Hi Ahmed,

Thanks for your review.

On Mon, Nov 30, 2026 at 04:04:13PM +0100, Ahmed S. Darwish wrote:
> I think this should be 'expectation: enabled', with a severity low.
>
> Then, integrators can have the freedom to use rcu_nocbs=, or not.

On Mon, Nov 30, 2026 at 04:23:49PM +0100, Ahmed S. Darwish wrote:
> It's nice that we're linking to the official docs.  I would also advise
> adding a small real-world example related to PREEMPT_RT.
> ...
>     isolcpus=1-3 rcu_nocbs=1-3 irqaffinity=0

I have sent v8 with both changes: CONFIG_RCU_NOCB_CPU now uses
expectation enabled and severity low, and the CPU isolation section
includes the four-CPU example above.

Please let me know if the example looks right.

Thanks,
Zixin
