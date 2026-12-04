Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346406;
	b=b2xVY9CNK/4psvfd5OhyK+YkCim1Rg8s8jHSPcOaLL4NTVnH16ot6j1ELoXHbj4TQvh3
	 mmPTTbmbaoqjhcIv2zd5e1h/oAJeWF0VqZufDczYNn5UwE3rX4XLgFvvPJ4l1fmLJB6QT
	 tqr6JIEMXQCgwcvTWCjEj+/REYxcM5IGbzJJAvPbVwZB4atSoBA696H9UMy5sGlP5hLO7
	 o9CzfHmo9LAu3GQP9HFwg3txgz1RzuKNUDYkaBO4kXwsXbu1fAg3T8fnk0IDbDmTFllxh
	 3Nb3Z/ZzmSF34Kv1W48fheNbP1jA6YltRpbAtey5yx/T/41BM9rhcSuLolwiSSeIqkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
	b=DX1qVwBO4Kw57sgv62dk5Ctip4XUZ0MRaSV96baA9XJ/iUKrHS/kZRq4aAh+FDmfDKyz
	 zda1xV2dcp2ITyA7VnlIDEtPbivkV7sFhepaZgdNbZkRvmglIwsQA0yExHSH8BSYXWjYq
	 LZ33enfhkPdm4E1vcadA/8CNZrQKprLJA9AwrSpZt92YDhYyZNUgWH3Xksq9xSK69EfJO
	 XoRx82KoTQGyPuXkNXw6d7RS78bxHCVMGoGClLsBwT7/aE0MIUd/cWeZYfCfAtw3hl9Qo
	 f6UKiFdL4dkIVb34bNJmpW+D2UyNIJZBi8KDk4sVAjQGV7oSEBJ6oiC1s4alM47e3Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIurAobI;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6006F606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6006F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIurAobI
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b402824d07so113111a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346406; x=1796951206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
        b=HIurAobITv/pBazfn1q6b8JrMXLxGlCLwcmSQm+6y3wdhEUQP6m2y7sE+aCCcnv93G
         3gsYA1F09v05fzl5FK47bc4K37SeHgkeBR8+i2tqKn9Fzt3hsmyE2URwTvL89qptf9+h
         RfYfJSTUGB3iO0Ys2S3SzxcElEnJpOHU1U/seaY2B6nT3uZaZ63alWdd4iPuUHzyZx9W
         sj+mbiqd8TxbKXsA99ExVOufupKUgKllTYdbZDvMP7AOMQUvpBKUYoPp26kfyZql/rSN
         pDdor3QMn3ntbcbOQF5GQ7mPe8RceE9hh35xB7c2WmRSlZbM2q+rCyiG5kqJE6jd0gUD
         2h3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346406; x=1796951206;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
        b=CXDf6hlRlQzqJrnHh5RjNUfj83GCpiyS1KPyEs+GRkEcB1CgVVXHZyTmh6Lyo4+EXn
         FAGsybaZ2EPrDWtnjN8306/6Wk2iiDXS70XKl6kpS04EbWF8iuBbR6jdrK0CT6e22nt2
         ROGmd91LNqjvOidmWkAazNFHhDwAgwejD/lO6AoYOVtFMeut8x/64fCkU4K5ZIOvLYwg
         Y9xtFcIBpLd9SJc4DOQMG8Pe7btPTgUSdcBAtS3ivQkV6nMqDHpra8L6+ifr9dQFJ19S
         vbXqX6UJ3CdxYCniYTOLMjeLIHSMDFaXx1OLESuoeEnwDXTrvVnl9fRjmRru8pJrIF9S
         qu9A==
X-Forwarded-Encrypted: i=1; AL+hErHkBbbndQtw91SvkvkIKKzBnTyzTaXxhxt9Tgw+kC7CLjItSPqCEWqMIaN7ZN9IfxGq36/JuqLtrZCa6Jg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VrpYn+WtcCDG1DavFiHVFdBCbyr1t0v7tkja9WBd03TllW2jX
	gR67a4U9ijo8gH/LCPTuwYgGu98wZ7LtUaF1N62MtpJf9XNfXM4rzZ/l
X-Gm-Gg: AZFdTZcjYgri+kRE6v4cPhK7yJiPGPAJM7GVBohddWsBgTOPOhnexbc51J11fxfQhal
	/UKifQeC6IC1oY8VayKLVCbFIPDs9ioEvmHIxpPzYpn/CQpe1YxGNo8XPnWodzhrKKCdkPEVuV9
	/LO5k448iZRN3/7w6L8PR6dTcfzKnRi/Ari92/v2rWw5DDmebgNX2i+R1xg3p5HWAmcasWRB95i
	j7qiP/URKau3hcFBGdhTJVyGhBOfKEb6n9Si3amleAFznODe/FpjGmmICyFa3E/B9UVPfbNC86A
	25b/I7FpFBv+W7yTDUN2gQpqRDN1/5yJh746xUEThNDIt+2zr4eUrYFaEvzy7zXH2vvvjNU2Hwb
	1mnAhmV6Qx0o0QhDg44h2hyDkluYzVMnTgZigpaqqS7l8jt2LZHhJgeIdV+nb2CpCV4bAHAPv3x
	DYYEJNYZ6gksmRhcoDXZMmy8sBx97eHMUnOh6L59Ktau+tGRzSihbo1jk5MVYoxcpuXskoBx/mV
	0c2GzwzQSxmpt/dyf9u8VXir4TTQFTP1PdbV4wu+d4JJGKeR5ji742LMEGHPbeem+AHbRh7RHve
	BMWkjDSJLoWggPRvBt+7lavMECBnUG/B5NaKCJNZLtSYrLGV84q/gyZlYefpppHXQlwDmHpZQ9M
	3U3y0xGgwGj0k1iEV8MGfNMG8FezTSps/tqsCoevxAZ5pAQ==
X-Received: by 2002:a17:90b:4d10:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b5e0649161mr295296a91.18.1796346405637;
        Thu, 03 Dec 2026 17:06:45 -0800 (PST)
Received: from localhost.localdomain ([183.96.175.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm428128b3a.13.2026.12.03.17.06.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:06:45 -0800 (PST)
From: Joonho Lee <mynameisjune111@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: linux-sound@vger.kernel.org,
	anton.yakovlev@opensynergy.com,
	mvaralar@redhat.com,
	tiwai@suse.com,
	perex@perex.cz,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v33 05/18] ALSA: pcm: serialize linked buffer actions
Date: Fri,  4 Dec 2026 10:06:39 +0900
Message-ID: <179634617928.15491.11328437719356026660@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <87zeunx4t9.wl-tiwai@suse.de>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com> <20261113-fix-virtio-snd-recovery-final-v33-5-13a934ad5ece@gmail.com> <87zeunx4t9.wl-tiwai@suse.de>
Content-Type: text/plain; charset="utf-8"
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

Hi Takashi,

I checked this on for-next branch, so I'll drop patch 5 from the next
series.

Thanks,
Joonho
