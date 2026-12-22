Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930805;
	b=1tSy9TKDmGU/OddVP15x94tII1IaP/g1R28XMXM2X03GV/frD+0wXui0sjsRKN4Buke5
	 TLK8zRvDDjIUfZAgyViPaLofEYkFdsy1iK9MnxKyFuaRfnDc5kzp5GNCbaokFpQ3u+iWO
	 d7XY4JuyvmtAsi+RmPni16Fjfi5B7HOkizl/4KVCsviZhX59W6b9TnLVDQ6L+9IZN1+Fm
	 0E04STi9EnvX39gSSFZkt5lDcfo7ArexWSIXi8NK55B7rEp7UnzMDlejaaf5OEGmkX3wc
	 0O9LFKWnHi1GGuur5By/JQ/oj7BSetIKN9nT2IQaR0yo0RH8W4HbZM0CM0c8FkFleDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GqMvNRyrQ+61imEUCqS38EFYkfqcKCafU4D0EJjwLww=;
	b=tstcibVcoyFzNUdPfCTCmY5SE3lVXCGhrrlZne+kCHZI+lLi8QBLFS0koBu4/7m701xP
	 LDoyrj1gBxJ85i0wPb4eTT4Dn2gjdaCQYgIvJOHcvNq1G/79Dc8yJHE8R6wKKSyFSvsjX
	 O5zqIKiU83f+Q03xzSjcgGhlR/LDrD554PU1sJhN+RxeeclLqyG/fV5SGlMsd7X13fRQJ
	 z/yCVhjQWhJqvGiXyuNgg+GWJ9BL6TO+lkUQTGtxslG4BcbV3j+qLANqmO1KUOCagRJlX
	 a2aoQ8aZoVvxe8GpD2y6oTxfo33UQq7/1MoiNDmjxFiblc86wfcojFOpIMXTLkOUvnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRzl67pn;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FA9606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2FA9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRzl67pn
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3117f9b9e64so50356eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930804; x=1798535604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GqMvNRyrQ+61imEUCqS38EFYkfqcKCafU4D0EJjwLww=;
        b=PRzl67pn30kDppUhlM2FY7Lu2bXH9NCV4TsW1g9HJqgislTipZb7JFVzbyC4sBlcmF
         5qBipFiNbdSu2gdVN7B/LjvSGsJmwgjfciCtIAFeOdA/HNAXPyL98iGMcunUBskg3wyu
         NUhH7ktq1h0/K168lxhDmQX79GYVFkmQ8o4CitMUVkOlxOon1up40BqSP/piDFRqwlAJ
         8IZkPPC+je5locB6onn+ejW20IhzNsho7mZqvaPO8SaM8Ie+5LURm6aX2AFjHd6vEJNi
         rhdoGHfxmdaM4WB5+rowHoIpGJUypKvYbUkaLH2DvnPsKvASTbsSbdEtzxY5kUME9AHe
         IhpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930804; x=1798535604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GqMvNRyrQ+61imEUCqS38EFYkfqcKCafU4D0EJjwLww=;
        b=hSeelcweKgR0MfSN34es0YHPfxFx3fSAwgKP2BtbXgQRQuMi+43rrKnF/Tyo7RCMmT
         t0iOVpU7csAIuxroc4rhpbunT1G9kl8R88mNJo+hVCrhmlgsPcm4wQErMusgH8ahuWFC
         q/8UGImhWjF5NL5Jd9TQTVCQZMwyzN5BXuBC8SpFElU4InmG5H9NGOgGo4YYlzYbamp3
         Ez4sbFo75K3st0QTavpA6oCnvCnexjpW6uJSStTOk0aiGFpJdi69zYIYm+t2Ug3k3LRZ
         Z+Tx/1CiwqQpPDzIyhCVMVBHnbskpD+9CpTWdOD4VtRtrtXaPEjzRlqtVSAVKAcDjCIE
         9FLA==
X-Forwarded-Encrypted: i=1; AL+hErHFbC0OCfk6U+8AHMXIeDHZTp98UIPENhQW3ZcHDHv40FM+UvqxwSGS0hfLpM6Zq2iVi4JYbwZ55/ptd+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ2agS2qztZ3Dlz/deQSNP4laJvkO+dw6kPafOnoK7hSzadmro
	UnmQfrVdjYEyX9a3CeKVKzXuNN+1UUobWOtrffgrtX92NJVeajWZjKXP
X-Gm-Gg: AZFdTZfaMw68LlR9fpZ9IIO6RjSV8SBT1Gu+IQJC1Ppg9UXPbfeoi/B4StH2cuJvjDf
	RF2QrhpCyZwsI+R4L7lVZn7lfdrfDanmuMHR/5mGnHG6eWC5g4WFeuOHwDVsP+o64RkESjgUcSV
	JR1k+s2uWs1CysGCNrC1kV15mvtKV7Rw6ZEsG6KOfUtGPgX74wIEfZbFgB6BjF2crT9sg+z94dz
	+I5BAs6p4CeBfs6Tr3fuiqabY+gPr7V0KL9AoLQ2bkbNWc0RB92sv1ctMFA8Pz7F98Tf8KnZ0Ek
	8T5xtIwj+SCD6a1jDgUUxIffxbGDKIC/z/uhf9AEADfwTn1HgYlr0GhUamOEgo2nUlIK4oG1zFO
	0IWf02Qir08G3JmdBiv5OTzpI9Hm5BDwB0vguVWxievQx3xIWhgqUZKwW+RD/MKZbeSbXYFUOd/
	QKBxc53x3KeRpOjgmdqOy63icK4lLQU7SO1RAwFiJ9/nc1iEyMIk+gY0ukViEgoYkCdLcH5sGn8
	4146O3FEqY+N3I2FnvTpf6ZXxu5NKflTLaTsd4G/ZVpItLEqa2wM4NG4BC4uEGVefljfVa93v97
	0lHvMwWUu5IfWwIjhJnqinQYBX6NaSPD7uYRViPHB6w/0CE5kOrlKnVFxA36eI5ME5qskJcjeME
	OIA==
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr2276104eec.1.1797930803601;
        Tue, 22 Dec 2026 01:13:23 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm32196274eec.29.2026.12.22.01.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:13:23 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] RDMA/mad: Wait for the CQ work before destroying the MAD QPs
Date: Tue, 22 Dec 2026 09:13:11 +0000
Message-ID: <20261222091311.3184508-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221091240.GE15982@unreal>
References: <20261214170657.977974-1-zhangjiayi1014@gmail.com> <20261217123922.GU32164@unreal> <20261221062547.894540-1-zhangjiayi1014@gmail.com> <20261221091240.GE15982@unreal>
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

On Mon, Dec 21, 2026 at 11:12:40AM +0200, Leon Romanovsky wrote:
> On Mon, Dec 21, 2026 at 06:25:47AM +0000, Jiayi Zhang wrote:
[...]
> > ib_free_cq() cannot simply be moved before destroy_mad_qp(), because it
> > warns and returns while QPs still use the CQ. So the patch cancels the
> > CQ work before the QPs are destroyed. If a helper in cq.c is preferred
> > over using cq->work in mad.c, a v2 can add one.
>
> Your AI got it wrong, MAD can't hit these WARN_ON_ONCE() in ib_free_cq().

With the current code it can't, because the QPs are destroyed before
ib_free_cq() is called. That sentence was about a different fix: calling
ib_free_cq() before destroy_mad_qp(), so that it stops the CQ work
first. Sorry, that was not clear.

As a test, ib_free_cq() was moved before destroy_mad_qp() in 7.4-rc6.
Deleting an rxe device then hits the usecnt check, because the MAD QP
still uses the CQ, and ib_free_cq() returns before it stops the work:

  atomic_read(&cq->usecnt)
  WARNING: drivers/infiniband/core/cq.c:325 at ib_free_cq
   ib_mad_port_close
   ib_mad_remove_device
   remove_client_context

That is why the patch leaves ib_free_cq() where it is and calls
cancel_work_sync() in ib_mad_port_close(). Is that fine, or should v2
add a helper for it in cq.c?

Thanks,
Jiayi
