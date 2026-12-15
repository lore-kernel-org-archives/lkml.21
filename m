Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362126;
	b=zYmMdlZaO5wDDP8VTZR6vEltxg5p5ZwUp+6zZH6nlvxU3sJLRwTlQreJRQcffu1Rbs75
	 qdmgtianBd2bI4A9KQh2yLHysfE+U4tUgq8bplQckrSmoc/VDmvI6/r7KS+TVpR5NrF+o
	 HFYD+6a/YqY44rz1fDoYBLKrcpCw7g7m4uZyYdOlm5MsqNiMeHeSW5oJfqF8XbnZ8b73F
	 jcfppzy+1uSvbR683oYBcEdLCAhCvnbpU5l6uUFaAlS96AnJqPvHNVm6l1MMVEcVI3Rtw
	 ULXd1tXzxSpHZgm2hqI62yPxHTyvJPIpncHCHbXdUJMvb0BcyskB+uKKK0IBW7/x1Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pQGBrP35PUGB6YLXWQQu5Q+UHwepgh9XAlAEZpm5wbs=;
	b=oShKjHUnqjTxBjdJYb3gdpd5VnYgE4w3DAUyvhZLU+kbpxDWklbb8mwOy8scr1RLUT82
	 hlNNSGFFipDWVm0Ia5dm5Q1jVx73feW93A7RAGN3wP4AXWBsd1ALRuchSTqhTn2ydoIkO
	 YGae2yzR0L5M4Z3Ew46nGHoZ18dvEe4uF0SSA9x+N+oqJ3Nkw13Q82ZJ7y5oqxXS2QbtA
	 dz6b9cQXm32wZaYRwsg2mr+2TW1+tM3LX2/CtJBmr4LL0Q2hoCRSqWca8lJq7mYDiHp5I
	 8xnQLMlEforPwr6MZLWkKXCH7RBRk7T23L4jcYsOX7p0C1YPfz/ZZ7V/6Zg944XEsvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBP7DZAG;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663B7606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 663B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBP7DZAG
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-923e8a3a857so10355896d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797362125; x=1797966925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQGBrP35PUGB6YLXWQQu5Q+UHwepgh9XAlAEZpm5wbs=;
        b=sBP7DZAGx6jZFcaxdNKRYdjvZu0D0hfq3qVO/0FjPRw2yQTU2fZVCHzCmTT6jMkA9m
         kceTNRT/+u4ovm/liRDvYll37JIgcaPmGRBRYzuBE/lWRfsMWFa/5ZwLIY49j0rtoYcs
         dFhkXubDb3Ga7yaw9H2LnvCpayRPEKTLao4lrv4db/YYPI8AxIJQQVhIn0/ehN6CXX0Y
         ZmmALx9GaEAdh7dT5nDDKwWdTwZOk03DZIgXHnMRNydcK/L5FahvQISOCmZSeiAH9S+d
         qsWhlK2liLHvcemI9ytUoNNkGpC8NM+5jNpNb3lXZ+j837V8pUNk4lsD8fPjWwhzYiaw
         IPyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362125; x=1797966925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQGBrP35PUGB6YLXWQQu5Q+UHwepgh9XAlAEZpm5wbs=;
        b=S/i/OP99Z+M1yi1cLxmf/7wlWNEXa0Iujqa4xZRWVOjs3L/XonjUZsewrbJhFiBYdt
         PJxDttIAQ6FPasOlzSB4AeOkbXYyq74UOTdUzJlm6DFUlgGF8T60SK3dasSnEpDsixYg
         +jAbor1GRJYP92ilyrxNXbkr6Q1dX/kFLWP8dSiyvXKl/1kTs0M4kF3FpfXHl1PJuFzR
         WJFgF5PjP+yPDUmHFT6zcXeyUndEDd5T73vJ7xqotYWSukNbJ9JdV4AeweISkTsxD4D4
         XBUwk8fnqt+dcVxAiwljDHfP1i6acKFvZtQ1Um2fjsaW7l+ceVKC/gGZFYOqI5yWPI8U
         cVDA==
X-Forwarded-Encrypted: i=1; AL+hErEGWJge2tT3HwTHgjcO8p3Ec5Ym6neIPKWTpFdfyAK+Lkoy7olFBtMqAHItwmapOA9NQaSKm9qpFsP/6vc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFueKGnhr1vYQV0dSZXiRoi018zbOYZ55dfVNjQMcYWJlHKD9cP
	bB1swaSSbiwh0VRgFz94ZJrx2iZiRqr84dpir00w2HTOi9boC4pBDdXsaN5nt7N3
X-Gm-Gg: AZFdTZfk7WLYuVGaFHcyQ5RLnRe7BkzKYHulN2sIIWi83ui89leWJ+kFY2WLbA2xB6Q
	YL5AS96kcem4FWYAY8iQwmlewcLYtpkLneGrX+HW+9aBViLWTVAzkiXk2cOC/dGyIIKa6edJ0iv
	SLGr5u8OtYA/N9IYhMnplib1YojkRxeRXVboS1U/Jq+5zJmbhyq+pPGYgpOhVTryJs8lLDlnf2I
	b2BBVerUXkTI5JdLjdtNnn9JzdJkSGx13Jqk5kgJ7Xa9xGyIyfE1cdJJpMpfr2W8TKTaekN3m5x
	86+qYXTaTEIbQ9y4MELZFiZrH43CsicQANGYEFt0sjuB6NWV7KjLCirxUVemS0AS7FVt/ksFWC8
	gPZzAAx7Nm2+tIlBYhwhiGMv6dYJuZAgsp+jNEErXsi2uZ0dSOxUCn7egevkNFtY4qlyJCTLXvw
	BbpDTrj1G/H9nqOiRSlyCEiiiM/hDlEtoomOrZU91QIQofE5XIDz8RTIFho+qzNrsc5W+tQpA9p
	EArG/IHMjAV1Vf9L91CygdInGbeR3CBlSIKjpZ2ogSfEZSPx8egfSQD/bHaCzvsxqzDnSS7QNnW
	7uGLQqssOOmwYCfQbAQ6tU/D0sacdyLEqAM7INM/VjP2JArkx/15ndIGn1fwFoWgfxEdeUMyDGr
	KSco7eKDfh4ZbxnR8IKQUxmD9XcdiN4xMvtjPXw==
X-Received: by 2002:a05:6214:4303:b0:921:d3ac:379e with SMTP id 6a1803df08f44-9243590f5c6mr3416496d6.58.1797362125173;
        Tue, 15 Dec 2026 11:15:25 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be08asm1658486d6.2.2026.12.15.11.15.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 11:15:24 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: CharSyam <charsyam@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ntfs: apply the mount options of a remount
Date: Tue, 15 Dec 2026 11:15:19 -0800
Message-Id: <20261215191519.97545-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <CAMrLSE5h5iNiLbpxj_t9gAaF3Q+4RbcHZy7djSGzUsk9iT9R_A@mail.gmail.com>
References: <20261214223409.44282-1-evanfengff@gmail.com> <CAMrLSE5h5iNiLbpxj_t9gAaF3Q+4RbcHZy7djSGzUsk9iT9R_A@mail.gmail.com>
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

Hi Daemyung,

On Tue, 15 Dec 2026 10:25:49 +0900, CharSyam wrote:
> I created a context with fspick(), remounted with uid=1000, then set
> gid=1001 in the saved context and applied it with fsconfig().
[...]
>     BUG: uid=1000 lost after stale context applied

Thanks for testing this. You are right: the context takes the options
of the volume when fspick() creates it, and ntfs_reconfigure() installs
the whole set, so a remount that is done in between is undone.

> Could the patch reject a context whose option snapshot has become
> stale?

I would rather not make a remount fail for that. I will send a v2 that
records which options the remount names and applies only those, as
ext4 does. A context then changes only what it names, and the uid=1000
of your example stays. Options that mount(8) read earlier and passes
again are still applied as given, as you say.

Thanks,
Yifan
