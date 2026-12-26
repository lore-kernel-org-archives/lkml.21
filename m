Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247909;
	b=ok+t30AVOHWkDdtmtJQaVbfIukN6p+zvE2FD5aa3Qui97JFBhphwyzLJ1dgSCTxS/NYg
	 Rw1BvfoZi0pLoYVxXdIpXPZ5UxH59cCAUAnIU3Bbq+eXKtRVTA+D88IkFKc9mqew2clxi
	 0N2SQmKXQdyWC8H8eAmaoZpocOQV598+0+J62Sq/mvA2++tPXqXPMFvjlnMvwWhhsQ8ib
	 AzpA5CuyBa760F9yeJLKlALTVIq8XLNWaiKMlEF08F/FyVxI3+GpZqYALfMacJsOZzv6g
	 dvFfi0iNUf9PuE/SBbZ4A75YJvITLuchD3nR/tKLxgkhXsnCUrq18qOjyG0TmpH6Dqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247909;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=MTsG0RF++orf50DEffTk7Nn7T30/OsADEwq8aEVUP+eOrJ/AIbb+9NykElUKK05Ui16v
	 qOMkCt6tPDxS9d+et4s4SmFzDLz00XaCbmqd8Ls1JDLWsezL+F098OPrh9rmCYaNpFIKe
	 5wH56RlNWOJHw4VPu4UtK80i/UvIjKsDeh509uH8JBYKaE5QvKttWpTEo2zFEEtLYxVUp
	 Rfi5GW3s2LtoC/m1h/pJww2PiiW+tOyyB3RVC/C328GgjwcQzBYG9HR0yYwS5CxoGksNp
	 ib9CwOV/x87sCQnHV+5ObVmDk09NO1ef4vV3B0d2GnP1VdL3vUTY0UwEF8wiVM06rXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CCF606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CCF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-72f754f5135so3502744eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:18:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798247908; x=1798852708;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=u/wWTMvOvQEswl+7iL5P4yhL2xdwD/ZQWsuSlug7EUeLRKWNgZiEzsM1CyVSz4QgWl
         DHBpOFUfCGZ5p99c/9ZG6o28X3Ljb3UEcbsIHZV75cufQg8x8uI7WZbDNX7xYO3h+rdg
         Nqqbk16ksy1Ommk7hhEqWXn09MmIZftb0y67cNTwLzYq4s08b1JMrJlhyfz+HvMbeSFd
         fNBNOviNXiQdmTsVp2T3D7A8J8HLBi63O5iWhXkKBGT5Hrc/tFYFNFj+oGm7j5ytZMhs
         mIRFP9PEjzuRZUARr3ygvNQ41zvcsk6nnfJH7J8ThE/Ob7ftnQdj4AbRE89HRZdFuQD4
         +VVg==
X-Gm-Message-State: AB4q+uEs/k+FJf43Wd2u0N2m+dp+P2clF84/mvIT2D+QrZHUz1GsjDMj
	fdm9b+i/cLwja22TPWryZDAeGSCjpsZqoym3aPfrAaoylq3Iiia43ZT0XOteWC4SJyIWTw5mjTl
	QXLYx2dNC3N/rqkNcu1OsEPtJs/y+2UuQx27OawlToVU4Qe6Qyz9PDFcuhJI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4441:b0:587:ee90:1971 with SMTP id
 5614622812f47-589a3a75789mr12272418b6e.62.1798247908423; Fri, 25 Dec 2026
 17:18:28 -0800 (PST)
Date: Fri, 25 Dec 2026 17:18:28 -0800
In-Reply-To: <6a906011.4d659fcc.734b4.0010.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f15e4.53970c4d.2a0f3.002a.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in cpuhp_bringup_ap / cpuhp_should_run
From: syzbot <syzbot+7a8157b6d979dc7367e8@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, peterz@infradead.org, 
	syzkaller-upstream-moderation@googlegroups.com, tglx@kernel.org, 
	zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
