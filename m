Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990408;
	b=p2HhiZCknFjc4Dw0aFQdNqPtlOpxKjHk/tp+XB+HTSQcFu5tTwXd9nDT4x/WpS5+hOrW
	 SXfDCLfCHPbP9AfHCjTGbzPa3q0RH94ouvTk1q7SgY/tsN7kmyUMKzUA5IRvg9HMbqvLw
	 MqGk6nXedx3m2cgWEQwzTIfqhqpoYcputhpL04Na7FzxTYUW6/lpdbtvh+jr66Gp4KguR
	 9jud5cjID/b1uiggfk8S8ZdJ1rfBN0lcFvGjTpCCcttXFCRvqpAtJGCE9fKbCoF97iMMC
	 ZxUxJAOt5sEosNNjOGP8rzqsvvzAR+YHrb8+dchRAfBuxFSJ/MQ5PoxE6a7y5XpaHvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990408;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=16ilLFYBeEaLiwbNRVE4nnnMuowLdCaFrPxDUsOQmgU=;
	b=2nvoXNXd6OJZ7KWIUq21yuE1lOHw8QM5YxCPn+Qe0LWrsljboG/Julovj1TJG07pMdrr
	 o60w1fzPmnQ43XrzrJdAX1v+Cu8sVBbXazyk4/kRao4V1nwpSJ6G14J/dBpLkub0XzINK
	 NI+ukK7WxdcKOd10ZOb3NhJezAMOS3d6VUymrIEUT2DySzXXJrJmxmTdM7cED+PcDONv8
	 wWwSKAR1mKZCb3UUI0VEfWovXDta+uhqKSYm88X3yLAhaJ+Erm+aOi3QHANeNCnzph23Y
	 tOJhTk98I3NSPIdILMbhrSaj7WMvKtGRk/967yA+Olb6qV4jqn/1R5lxm1FYz1dr2Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4BF606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4BF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57fbeb95fe9so960290b6e.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:00:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990407; x=1797595207;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=16ilLFYBeEaLiwbNRVE4nnnMuowLdCaFrPxDUsOQmgU=;
        b=TB6vGncPXx/1sg+VR4IRmDtAvUkIKCeOkml1hv5jBh0HYVxqXmEEWSZiWCMHxcTp4w
         VbM3xc0qfwJnT426Fuduy66xgIsyKXXmdfIci4nvyzoTBjzKRmkLi2ERF1rVTBmfEVmJ
         3MPd9e1Tq9hyzmhDISe1h0TNP/0C9VjtQ0R9JkwUYu64ElvIYw4VPJu3If3CkorN+6Uc
         ToZxgL3z5iQNo+k2DMInwGI0J8EEto19jLLapWFgUW14s23Nh42GywwnpdU2KGygZwyH
         XcwiMafp5RpKZyvxbny0GUit/P74+aTfYkR/KOWijobKUQ61I2OgfAGzJBdFRWB6lJJ5
         +xUg==
X-Forwarded-Encrypted: i=1; AL+hErGrbEthC2/gvFsMk365NHtgJ7IVWroZ4XkeVt1M06bxIk7WeBr81Ll6yx3CQgqqcKH9HgrR4KTAf+dJSHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iDNM/SUWE0gokcCPWL4RQH7M2qT0JzkfmGLB/4n2T9rWe0VkP
	Nv3Ud28xr9mkmoyYNZtOiDdI6/Znf28aviKBxfiuigs4pFGdhVunBoC04hnYNmE+XmIIFfeJJpu
	4JNt4WaVK4UbTiBKrRQYJazvIw6D9av6PtqJdHZM5zBDWTATPcaOCeEG9xxs=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:538f:b0:4d6:90d3:e183 with SMTP id
 5614622812f47-57fc6346b8emr2350063b6e.44.1796990407662; Fri, 11 Dec 2026
 04:00:07 -0800 (PST)
Date: Fri, 11 Dec 2026 04:00:07 -0800
In-Reply-To: <CAEfrx+Cgqv4kqn=LyUGYSCcLRY=-Fp=NUpgaPU=5YkR61239RA@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1be5c7.77af066b.f53e0.000c.GAE@google.com>
Subject: Re: Syzkaller sandbox validation
From: syzbot <syzbot+88fa0dd41fb7ef4d9f47@syzkaller.appspotmail.com>
To: spannme41@gmail.com
Cc: spannme41@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: https://github.com/jordan-edgar2002/syz-passwd-sandbox-poc.git main

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

