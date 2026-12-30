Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596790;
	b=l2E2Tz4SwXYQlmjfOoOjn5OEzrZwR5kvl9JK45dPywX9iHioU/CfUXaOGbNaGu6h61nB
	 uZYIsUvwHBvN9lJF34PhNiJKGak/dFhtOrlLYpwlXryCxhdu/wnJdVt2Z9cFfuepcb5hN
	 7604mToagRjBzPVyRNeFGZQ4zpl5VLovWaLNIUstfZh1RjCm0XXEoWloqmNG6LJhGMRKU
	 fEu5iAJLWrIk6Nue0WjY+IQOsaqIMu466Leh30dH94MiQWsRZBL431JR9LpcPJ4BP4Wyc
	 qyZVVelVhSKFrNjdjaOxenxZni25IUbCxeBMnD2wJSuKVvwVbAcHN+f/opCiGRbVy1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596790;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=tHlI2MCHPFthl9ymKpYPGUKM92uXvGlwxo3rBuQQUw4=;
	b=IQ3OJBdYCgkKHOaOyMJu2sSmIxA/hCQdx7xketH7sUZ78rci6e80STMi4t43MUSdsrBm
	 TE3p6lozfYAO7sLnZzDtlJdtmJzq+K0c/pRqrubQc17kfG1c7GbdgbeviGwhCEjJDljEy
	 7dsf488m26/s69zTynyatxufa9zUFivtIlUAGkh55NATohf7gcC3NFr1xEMENK8jRmtWS
	 +Qn2hGKgo+579ymjDRsjRgkkRg1M5JQ4XvHbIpQOUsUf92t/++F5yJrPQezvBat+L36Ev
	 Y6UVv6fvkybeePwD452EmUsQjnKSc2GsnSvB4jqCSsKlsPTEwQabMloSQDvFLNpZQEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E198606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E198606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-451d80641efso6057977fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:13:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798596789; x=1799201589;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tHlI2MCHPFthl9ymKpYPGUKM92uXvGlwxo3rBuQQUw4=;
        b=0DUIBQB9WVKLt7HBsGN2HmUPQ/kilkTNJ4RZ8+XX6LF3q2ni9ivi06zkmGMlw0Qyn1
         g6Va6O4tGAsqL3R8MokX2ymFcWtlkusGYBiAAr8voHaasyB21v7exZ6WNhY4rXC5Fzt+
         ombEpJC35jzyeYf5byCKYAnDXV2GDTxzDcoDAjxut/JrBr+XQWA98J9b3AF3pMwefl4+
         J4At7yfJMix72sSYfdEZoLCUZ3qJNQkDxnYP0NDp+UNJMb/dDtdMbuyOU/hM4EUVvWOZ
         V0P+SEXeLqGzzuHD2SZ4OSa/X/PS3iN6ag3/RTwAhrMzHu3duGVlq+8vI6qd3vHWKdoe
         x2rg==
X-Forwarded-Encrypted: i=1; AL+hErGoDXIKwPdqdJTDo+TcwBn4KydUjkx1mp6RDMOLRQIH+uhiv08fv6jGkl3MwKoKrcqQgpYCm6EIMWd9hHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVVc8BmuoxE1LJ4cKyL9jSRFZti5e13+nXDE9pagiZDaplSz/F
	Mwx5xCThIXInu8eGeA7AtZi+lkjB07ecUczbwOgzV604LI4l/78a9ocFq65rHZh32UN24lLprW1
	gy6aXx6zzGyN6FNm0UwzZ6AT2uHLBo7i03gFN+aWjSIf6E/h6icke9gbczrs=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5198:b0:567:c44d:c1fa with SMTP id
 5614622812f47-5899c4c0459mr21561446b6e.16.1798596789280; Tue, 29 Dec 2026
 18:13:09 -0800 (PST)
Date: Tue, 29 Dec 2026 18:13:09 -0800
In-Reply-To: <CAFx2xQK41StOPSU2gh_P_DGtscJF5aiE6tUpT-MUcTt+v3WZ-w@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3468b5.cb0b2b3a.6cf20.0083.GAE@google.com>
Subject: Re: BUG: corrupted list in az6007_i2c_xfer
From: syzbot <syzbot+0192952caa411a3be209@syzkaller.appspotmail.com>
To: pwnhaven@gmail.com
Cc: pwnhaven@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://github.com/pwnhaven-afk/linux.git blume-canary

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

