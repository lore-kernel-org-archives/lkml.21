Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504503;
	b=zhPj9KYqcHOnD2u8CQUEggT/fizissGQN4XpiPGNkscQcgM2pv4ANsI6mD5wjfg4JCjE
	 Npuo85qIwENYE/CrqUd+TpzYNsO3XnfdfL4vRZKfQZgXYQKusc8eZTtEHsof12FWzmc9U
	 Qb6lG+fYmiChOLoGpl2oJxRyUxUk62HtbLRli1G3+Gg80SBrFIm2exzllEClhYnj0cgRj
	 6eZ4+erktZo+2n+vkJViJqOKDoBwR+6/M+/fkdHQXBhRBs7b6SO/Lu+LXlj/sdCBxlEq7
	 OyDzIGwbeANfNSo8sDy6QGtXsuhxpdxnvR6jrUTpttiwYzz5MJT6CM6ehdt0L4FrTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504503;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=LTZbWtPuFoPD0fDyQsBinQx9RIqLF4Kvzf4nKVkd23Gt/RP9aFJL8LoIlm2CRmW3PNmb
	 Ma8cq6uz20vySkBMbCTDTteX0JkknrUHZMkcUdI7jK6afOswuSb+t4tFE+Kwaq7uyJzF7
	 hNyr6ss4JeRYQQTco25tpSsmIM90CiA1dNbSiXwbxphNRhYNtX+Zyyi+tOnjsikYf+et/
	 ttRHq0pRyqAXE1XGXQoyjHlcSqbBbfAxb72RHfzXC0ilANM8LRok97ZcGhNXt4DJoF7Ja
	 40gnsFY+tcodg8wY6+hHTz7QTqW4wbrrkHl9k0B3++OlDunp+0yQLaeNZcS7s/Vvb0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B185606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B185606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4a7de733fa9so591181b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:48:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504502; x=1798109302;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=vLSUq0uynkP3Ztz67FqQQeJqzhO2iunp5aXstw74+dmHU8VM02ZY4jN5aPG6QZlTTe
         wuCaDsNYCkjVD5Wfwvgx4xJ32bctJWgfz+pQlQzMtkDTp4W+oPcdEE8h4jDUT5jE4pe1
         HFxYBXWgu1Cmre1TSItD+1oKmObCRUX0X8CumXtXsMGKkeaarxSO9jZmX+/nM+d5YIzX
         czOsMpYTMZCHYxdD7U/SQhHafugFCRxghxU62rQkAfOsdOTeYmEZksWLx+wUHlGwOhqP
         htm7NnUy5MDUyTIkQLWnmHutx142aHJCUfp+OGtn0Cs5TAlq1a5yMO5sQ2x7D8cJW+Ok
         qPrg==
X-Forwarded-Encrypted: i=1; AL+hErGsvHzH7SaMckPxSycw59j4cc0nr7FiYXIpU/Y3DrDNx0EhbUO+XS4mpkixnn1yRzxhwO+Om9MJaKSv9KQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgl7bMtIm6yrfF68OxIsgBns6qY6lV/cI0b01QsAeAi9/PHiXk
	ICCur8N+L2DRBxU64Qy/3r/9Fz1V1lAhqPRW3EfqsjvpwouEw814gJqB5ccHRA+w7JhVZRXkfBu
	9IOs1MzVSRTD593tCAx0bTIjAIBZRhgeCWt0cmZ0jdIMryZ/a4zNnOF7t7b8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1921:b0:4f1:7c39:8a7c with SMTP id
 5614622812f47-58273dded82mr836260b6e.62.1797504502204; Thu, 17 Dec 2026
 02:48:22 -0800 (PST)
Date: Thu, 17 Dec 2026 02:48:22 -0800
In-Reply-To: <6ac347fe.26669fcc.325d0.0000.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b23bdf6.85da8077.280ac3.0003.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in hrtimer_interrupt /
 print_tickdevice (17)
From: syzbot <syzbot+0b91948d3c6b28c0d4c7@syzkaller.appspotmail.com>
To: anna-maria@linutronix.de, frederic@kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-upstream-moderation@googlegroups.com, 
	tglx@kernel.org, zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
