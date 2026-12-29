Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584679;
	b=G9gU+dGqOa0tXMJuLx1bR5xSU3I5nQ6jUDlPVXouozIYe8wsuRYffeHzsMjpf8D/QSlj
	 FyuSHBm3rQRGH+iRlR/xilGIfCQKf3bej4W3byEKDWydFy2i/I7yVYqUSvFhEKjmZ4eKY
	 wES6jH04NV1LU5UdR0xTYL0HYaLFQ4UrO47d+OyQ4YR7HYjmQKm1CssNBNzpURlbrutMy
	 XeqJHk3EcK7cHjAjPnNqdtBjU9JzKSH53TlksA7KgmH+h3d1l59gBEw2WM3bOVHT1T3u/
	 +WWU2iiyF624OpGQyM4omT1Ze3xMU2nmub2o0hKEv19WBuVDPKbp+A3XaQQLpBxRSUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584679;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=ESBvjR8HpUfiHKZFa9aG1YLS0QBFNAY8R8I+wKQH+o2LvfysVyXcvtNp+dMk1IY3AbNi
	 Kgo4PivJYAJrp8R8LAnYXVLeyMfUpBJDotHMNUBIfmnkjk4Zo81Pd4vv/JQKeNH92QwEC
	 hX1Q2LsUdLxKAMmsqLu9jBDgU6RP+JCEZ5DF07vEghWOgBvnRMvO6Yf1nIjIEfncumTNc
	 ks/jzsdbrajTb36vcWQoabMWfa1zuhyH+mqMDwf+alOdH0oHzXV5Zhfg4F1MfLrDizhfP
	 IZSZS+7UhKTPkG8Qtep5WOm34M0YSEsa+ShlSMD0+yKgB76dnyAgIcN+Qgu30HOTY0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC93F606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC93F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-866571134fdso7196038a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:51:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584678; x=1799189478;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=CMsuKmwyi6EqzReGBnKdN33tUj/glDdOMpvnZ7JS0lxYTX/S7Eh4QOQTjTgwdqf+FQ
         2nr1SDd99TjH5NLz2Lc97clL0kqGf+h5XwzJ7MV0sMZ1I+AKmphxS66GT6NIV17EHTSX
         bSZ7S8U1mZedHu94+1rSDLf3JgrESjGDgMi/f8ZJ0MPzjXp+5PfWibUFbjbw7J5BrYSU
         mHU1rKgKj5SQEHee0CRhN+3ifmbb/CivQMs5K7j19ktb1P44q2H5eylO8BgZD0bHWxae
         6ZfPKyOQEcIaCczSuSsNiW59uJdRrUHtneZ/qUnMycY57uAidhJNdlm4tTIQiHzZxwcU
         z5pQ==
X-Forwarded-Encrypted: i=1; AL+hErGXO5qWNlm06MyhmpKnWzp8fSIXZq0Qae+DjVzrWwib6XEwh2LBSf5ZV56l2nJtdcflzGFpAu+bDUfEr28=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmaW4sTFNLo6Iva2ilxT+TWI+MygFwYSrcSXOVLWEpki1oJeEA
	IcRXl0kG9LcAAI41k7XL3amQ96wkkWp1Piw32rWJ81Zew8pb2k6ze2PcqZlFUfd0JflXTBq8//H
	PUdde8jb34Y43fMOCbDNMNwF15nqL9QROUbFHIYRaWFupHNDgbSqMnKB3NSQ=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f24:b0:539:4d53:170e with SMTP id
 5614622812f47-589a4a68f04mr20864348b6e.43.1798584677840; Tue, 29 Dec 2026
 14:51:17 -0800 (PST)
Date: Tue, 29 Dec 2026 14:51:17 -0800
In-Reply-To: <6aea6d67.1a5b5d80.143fc4.0003.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b343965.be6d0952.1f44bd.0021.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in kcompactd / try_to_compact_pages
From: syzbot <syzbot+212c2d1f47994035cf7f@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, hannes@cmpxchg.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-trace-kernel@vger.kernel.org, mhiramat@kernel.org, rostedt@goodmis.org, 
	sashiko-bot@kernel.org, syzkaller-upstream-moderation@googlegroups.com, 
	vbabka@kernel.org, zhujun2@cmss.chinamobile.com, ziy@nvidia.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
