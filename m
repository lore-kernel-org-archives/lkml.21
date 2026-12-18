Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614968;
	b=0kSCk/XUiuJvNrbq2ryPzfmjtOIy+LhRqR4xP8QkuFXfKxMci7x/Nc28z9v+Q2Zvz1Ay
	 1JyaY+kdk7dAejXBFqPDSNo0gkqlGi2va4LP/vEGxRVUg3RLA3T60iLY/waYUoXogPXft
	 FjwjBMRcmwHu+8Cb/jLpaivzveQcKxi9I6KNvT41NIfGSlSzhEzVYSliPA9sZjObD1i3A
	 4VbdrZIVhL30mNiTzYsinzDTcyj1yjEgzdERi+UCN3uQGBZwjqvgVZmqVuVT/RYK92L0Y
	 Thzf467iexSA9ptAIXzS7/1Y6xCEt7fyLgae5KKXEuayRZEh8r65DzAJmLrfCBsbKzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614968;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=tAn4WBZf0vL5pY9ovh94/T8AaSOcVPdkkK6tl3cD0AhCCPDQD3WWjShqO9AMJRSw6iR3
	 lmuv5dh8XfO3KyP2W/N0tr0oBgr00/Cwiv3EpdRIGi3HtkCojuIy3w1XgHYSN6vBSezXi
	 w9u2Kd+n/OUlJN9+AbpfMdLcYHtQ2ZBP/ZPaT3SSjc7h83/UPR2quCffKCcHQMDc2o+b/
	 JnZb0xt4ucRwHM1sLsKuEpIRSajM6aZH2rYx7nSYODdOpCWr34bZLvOavsm8okBAUuQ3B
	 a7JqrkcQaPkZ8bCdG6icxfXiadegd0w4UVkdAanVqonOxyRoPxXQ33+5t07L9dIcLTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED03606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED03606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-847e2926d94so2653918a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:29:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614967; x=1798219767;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=MSSPjBRPr/2QfCZsbcFX3QnMBf5PFpN8f6haYj5fnbLtY9JRdqCiHsjTlbasfGn4St
         r3qBmsROUPGyBFqKkCP2SZdlIrVSnh5i/z3oBVf0N2LCnszL/bktphh9Riz9St7dXff3
         d/bfRklhyPC4Im2RP0HlDiwJfUn1Lw6wpmCJiXOCX/HrDRcEvgqC3FKBjKZUdUG9kZ+s
         lkGGEwbnYgmpJYwzTug+HSbUL4XpcALGSa04FnU5LJw05iNYztR975RCTp88Dl1AHsh1
         kVxGb0Nki1EN3g4YTX8syeV4H6MpQyYpR4URIf5Jhrhi9lgdXwG8PWt/fdCmdFrf9p04
         Qq7A==
X-Gm-Message-State: AB4q+uGFl7lbO1yW7KlSr/NiQw7zTR5IgN/Sske1EglJCFjFdvkQ5vJ+
	9dbldVmU5/VYuygn9V5xFPrcTTI6YFZbLAFAZeJVuBZibvXnmy3czO+G7cZfDNtybl/a/XlVru/
	rau+NNs2RxI6sJCkUZaGV5mVf7aJdwnfK3OXWcUnBJH2GbyyIvpXCgsAhqfQ=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fe7:b0:56c:b022:adac with SMTP id
 5614622812f47-583c00da5fcmr2368147b6e.26.1797614967292; Fri, 18 Dec 2026
 09:29:27 -0800 (PST)
Date: Fri, 18 Dec 2026 09:29:27 -0800
In-Reply-To: <6aa70858.f81106d8.2ab401.0038.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b256d77.32c8cf76.1cd9ff.0002.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in __rb_reserve_next / rb_iter_head_event
From: syzbot <syzbot+530af6f1e5c230588975@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	mathieu.desnoyers@efficios.com, mhiramat@kernel.org, rostedt@goodmis.org, 
	syzkaller-upstream-moderation@googlegroups.com, vdonnefort@google.com, 
	zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
