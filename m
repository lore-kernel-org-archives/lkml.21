Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218863;
	b=Le5kctrOQPMqc6yIJEaxCrJr3SRNIRb7PY/eyRKSITLQDazCJTIJ/XPV06xEQF30nLLi
	 s20xd6T3m4ApotGfvLk/uPPRw5Wq+XJZnXExvsNS4H06mqWTdePdK2F1xpTaAR1ScmHoP
	 D3jTnwu7y55I8m2Ji/j8iSK2kA4CnUVVWWpxpgFg0hPfthVgku2H9zWrE2Mo5bHGIMEyS
	 6zcyBDv9fSdsAz32BRJF4H/+ykXBIwbgvAAF90aHtp8Fa2gPVupHnibCYvY8/EtYbVCzo
	 ZnaeJxphQjH8Ab27szogJdkQbXAnj0wMI2gyv8GldZfB59TzChpU8N9fQJw9t4nigKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218863;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=iFyZtRicBUCO0FByrNbA6GVPd1e04JKolE1t/eNBegLlw4o07DkjvD5ug3KOvZTjJQje
	 tfs/D+wfrG+osnHxmj1rYHjvICTVxDXMn2A1i5bA0iYVNnroQqN7DW4dr/6AWNM/MzCPB
	 NxlBaeTWZ0zDxEkx6saqJyI4UaNHUyYcjLYPrEkZElTBWnzh+iKhKbP/6UybEt+Zua32K
	 TX8ex+AApg9PXQGI+k1fZMf8i1GgRsUWysn3S50zD2jnBcNAINstf/7kA2wJL+hMlfKjm
	 cxBO4fvRs6pzUM5uowQIg9PCHEx6qP/pEXNRTHco0OV6wvAoKPB1nhKA1mO8KzItEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADC4606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so4157013b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:14:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218862; x=1798823662;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=YGe5zQ1imvhCcCqRtsfnckVJTXCG5wBRWW65bM4/o4dE5JOp/Xa+ATlbscNjVcDs5H
         EH1auCY7EMNFvXI/5D3abbWqutPePvH6rK1xdq55gUilidd36HGRfz+YWL8gYZeF9/q3
         HucPsSEBMRkiPXcI7TjvkIwlFo4DFWU3jTniaXvNLqVKSCnYQk+eeHIfs7BVkYdg4tIn
         GtZ6fKXdE8zVylAjBTf2L3oYV7J+7WoPjaBiF4ZZTWiGufyOeHS3QdYKhVMBRuaineWM
         fBt3IAShcO7Q5+V5RDYnrU9WbBaSCftxLs/GZpYYjycqasabBa117GQqdKvLALwfrKf0
         p/3g==
X-Forwarded-Encrypted: i=1; AL+hErG+95MbVaIrgkaMat3xniv4cPHVEjTcdiHVxHDD6+PJQ/h76NQ8J65hzcJnlXmIKoaFCNLNm3vivkg3Mfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLNRVVvO/Pw3Y9HbYSjmRYbleTDPFLYLkV2pBBEIiZJzV8LvWP
	qlrB0E1gfPgXf9kmnb1bm8scjpG4KyyOYGEpi2zQlMDhyVV7gRULy8p30ygu1Txc7P7fP6koii6
	alZTn0tEzpa/q0D6sHw0x4zd76zFIL4jTqGOhbvIaINSbvmrASSmLuUgE8O0=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c2cc:b0:580:3b03:2ac8 with SMTP id
 5614622812f47-5899cabe42bmr10538731b6e.34.1798218862059; Fri, 25 Dec 2026
 09:14:22 -0800 (PST)
Date: Fri, 25 Dec 2026 09:14:22 -0800
In-Reply-To: <6ad81456.de60f14a.5e5e.0086.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2ea46e.80a2ead0.1ca5a7.000d.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in can_can_gw_rcv / can_can_gw_rcv (6)
From: syzbot <syzbot+a6205fafcbfe69a5fd67@syzkaller.appspotmail.com>
To: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mkl@pengutronix.de, socketcan@hartkopp.net, 
	syzkaller-upstream-moderation@googlegroups.com, zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
