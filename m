Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453829;
	b=iPV/7W9412ofhC0mbkr+GXvmse3SfN/20U/Ug2ZmVYtaR/M+Qca1NIIpyCoSOw+pNGMB
	 8oVJyYcCWy9xUw05w6t5dK7RX7Eh5E+RzM1/iTrbARJMsvl6KL8hF3eT7UtZWH1MJ0s7B
	 44QdxeRvoJwlAWn+kxrngQluH8Ttp8xSm1ntDuOxFOB5uHPJxIIjjihKgFuvTsJ9lsyOs
	 EzdiB6SCOXR3ubseFr+ZjZzFioG6KjFrMr3xBUv28Un+1lHNdeaLHKO/nO1dVerRxIXvq
	 GjCHaZFCinkrPln6FNL+Eml2TcnSy5PfuaXx3RvP7uqHLjTosrlKTevO1GyHqjshXXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453829;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=ZJiSraRpOSmi/NeLlJofdNJeUKQgG0YFRz/g9KBfdlP/BXCZ0hIlEXxUTraScpP/kpOI
	 Fw7IiwdjXDrcyciYeBN2FIg5scQaRPP3LEliU6FPwalBHtX/SMqEJOg1B0/al39wP+MF2
	 wbCi2umNybOW1rB/bA6c1a2uVYL6gISQNw/0fnaqyI3uS3VuKBpoBaBR9IUt+Qw8FEGBE
	 2LD+60q7eG4GnHtt91dh5cZNUJygmOBfXVv/49mEQsheapoqlHkw+suVwpPXqZ2X47xOZ
	 hcEIabbdzY4UyQjGXlwvqEEw+rxz27OrBX6KehW43eqJZf709fCLtSocpyy/HfX3UKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8071D606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8071D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57fbeb95fe9so5733018b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:30:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453828; x=1799058628;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=r8pWXeHKO5V2grtLV28Uz4+ZZ3jgzAOR3fDF7Ymf61W11v2LKLjzPi+1pHp3SF7f9U
         mHeU70gjGmrn8utjMA0MWX/zp8Ilb5iqrNb0e3nsPYspyz8IknO9rODRQQ+7gHTlJiTr
         EMKN6ejOk8fhih0unwekL2psIuBF1wgGsWQzt7nDyJyNXhrPqvRvrA5Tx+W0oy08aWde
         ITsLVk3UIVSPHalgoRj0AS1lDNdgNboNQ8pts07NtJQvx+WO3AA8Yg/ZzBmJ14pSxsEv
         ncS4w8yoSM0yDjTwrTpAl/ypo7+Bne/tZ6AF447dwMUJWPXMiTtTMj6RPcQPK7jUexx9
         UHnw==
X-Forwarded-Encrypted: i=1; AL+hErH+cO5AUnXtK35WIrp7USmVxhPG1o5Tjct8LqGr/LtuA8rdv3QDO7ozXqbwMRI86n7zis0XE/vNgN6exL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZY1EFnRBm1WATIyKVsQgzRjiRSu6isdPwdptqRYf009tKdwEH
	SQ5HwJIdKpyeDcimwWzxiiNnG8LC4oKPkJHKqwVQOKeLTMTBn5h++Ev7cckv7i/MWFj2MlhFvq4
	LImnN4WWTboA0JAkPi6KAQYoJv+09WUDoaQ7uJqHSQmV5+zTlaaTzBuVIZCg=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1310:b0:580:4669:9eed with SMTP id
 5614622812f47-5899d8ba5bamr16828559b6e.59.1798453828638; Mon, 28 Dec 2026
 02:30:28 -0800 (PST)
Date: Mon, 28 Dec 2026 02:30:28 -0800
In-Reply-To: <6adfd148.3a3d6196.2ecadf.0026.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b323a44.00b9346b.be1cf.075e.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in blk_mq_put_driver_tag / blk_mq_tagset_busy_iter
From: syzbot <syzbot+106207df4f48565a7c02@syzkaller.appspotmail.com>
To: axboe@kernel.dk, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-upstream-moderation@googlegroups.com, zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
