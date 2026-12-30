Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595776;
	b=m9xKrkERthbQiNaDvagtDLOqN8eUI4Wpn+xMG4uEC70Nnb8EV9wiTQncNVt9yd3sD/QJ
	 dG8m8DkHxYYZdeG1cUZMATB2DZMFTJCe5HcdRbp6Kr3Ly/ec40CkM5uq5JlZkkJmUZu4j
	 BgZg+dj+m77gEBPziCICQQ8BhkEGgJJ8YadBolWWbDoIeNUcC4MbVqFqij9AdkTaklXWx
	 7nXA+rkUdL6pFc9jvk4b3huM22TVsXsb3Qo0xYtvmIILm5/+awRtYNceUVfMNDg5uBXEL
	 Ni0YYG0KKJAdXPcyTan4s7VrmMCzBxPeaf/FXZQAirKmtS1enpzfH6JZKWMS8Lea+Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595776;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=tHlI2MCHPFthl9ymKpYPGUKM92uXvGlwxo3rBuQQUw4=;
	b=nSfHrt4sE6QqWDtjbOxHNQYr63QjFNbgoGMOLOrCNlW2dpZn8iYaVSqnZzyDRmVDgjGr
	 WzlyYKZbTFa2+7XTZ4xU3dZW8dTUK1joiR5A7tLmQfia92G1itD26QxL2UgkaQ/cIB/R6
	 PF1L5Z6y6EQ/e4kZR2gzTUJaSz8djNL5akxCMcXesKGC7/yTqNwFFnR8v2Du1uiY4+qXo
	 LBXmJZfm75cmeOAJ6p43RQs6A4wEiRYrOW/NpAHIDwZ24Ba999B0R3K3fkRDDlEzkdvy8
	 btw9VTe9589QooIjUp4yVbxw7Sq+sYbHXDc/tZpRENMzizzMqcY3I/SD3527wyaFqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248D1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-451d80641efso6044713fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:56:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798595775; x=1799200575;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tHlI2MCHPFthl9ymKpYPGUKM92uXvGlwxo3rBuQQUw4=;
        b=pbdq8iaRoc6+cDhev9wZLu+yOI5EShgyQoupc2Mwpj3HYoStO8W1m1rLz9f/piq4Py
         MdQCwihYPcUYnzTDeqG6mlFjQPaVLeHcx3Zp0AZ7HBo42NM81QJA6PnkU0e7+vT3ccE6
         MtoEZqPP748/JVPAv5OyQk8/5KOcuHjvzr66l55EotjpxNUUTm655DycD0ClT/TNyUCL
         qturnY3+vAcv5IyREV+BJuu3KPMJb9PiBr4OwMW7LKbATFmjQTQE6WElKZ1aVWd3oh3I
         LyQa5RHCWbigoUW2P9BDzk5FhKkl4WnXbkUIvmZ9Z2FvVV6OlH57UN29NoouIXowe+6d
         C3Kw==
X-Forwarded-Encrypted: i=1; AL+hErGD5t3PhLS2w0KYlTFoykXByy2LVwH6XGPBvGlIGX7cB36llYkVfCM8dL5xOl5U+IT4YSzE0Q3Hax6ZWRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF27AXS3+LyVb2YK+ug2vWnfTvT2SCCikqRgW7oNfVMRN3WPWlZ
	mXaeVVTh6GvN1E4CzP/kjpP41Hp3Xp+7GdIPjta5M28z3Xi3IaMiel2hqZC9RRmLNG20cgxE65Q
	wq1VUOaSuFseKr6tKHnynjNstnWRZvomwazQyF8pA0EnZaVo9MsEYEIb+REY=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a0e:b0:594:5a91:6fd1 with SMTP id
 5614622812f47-5945a9171ddmr6753522b6e.46.1798595775242; Tue, 29 Dec 2026
 17:56:15 -0800 (PST)
Date: Tue, 29 Dec 2026 17:56:15 -0800
In-Reply-To: <CAFx2xQ+msxBkX+Dp5-4+mX=+urKWsxKYO4SLm_bC81gzL4yfMQ@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3464bf.cb0b2b3a.6cf20.0082.GAE@google.com>
Subject: Re: KMSAN: uninit-value in dvbdmx_release_ts_feed
From: syzbot <syzbot+01d4620886bee3db0e74@syzkaller.appspotmail.com>
To: pwnhaven@gmail.com
Cc: pwnhaven@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://github.com/pwnhaven-afk/linux.git blume-canary

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

