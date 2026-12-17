Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542257;
	b=QYvu1Z6j0JtyTkikD8BQkrYMjqs+KmEgpy77ii5ogotzoMR3B9lCcOxZ793dqwJupCzR
	 CeG6OxddEdxnU7R9rD7b92/aupevkdyPWFn71Ee4RGOmXUBjjNamuxoLlU3jcpOI6Dt5q
	 bdMcvvg6aQXEh+i3/EE9heTH6S1UNNqxbeET16/YBT73ptE8Tf4YZBKQyDBaax7W8g0Gv
	 t6vzgpUeNh/U03IjFg3otvGRn0/a2BUqpEwExTna5tMx9TpJwDTviXwvER0ICoLujehH4
	 M+yodVVNtkEogssS5iaHzAGjVwKfi3vnKB6BBB5x/HOQvx1OaY5Yg7C+9ANXfHU2AsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ujqFHAVFbBL4NdPweGRwzF7yciDVCMJy4B6oaJpBpCo=;
	b=J2IRQF86B8JyAnAwy4BcPT4KXbCQm/Fgr04URLWxjO2bK8uYokDu0MfLrLdcbRMGeuGE
	 sjPvJ7CsAwOfNWMUQ5LMOKoFraL1mR4t3PnodRhNyDQ0Z4iSodMP5gHMQM4WOjafgSZGk
	 VcegwZNLzrLZiskkkBSS84JS21DvNBkMhjyezd5xgM2GukTZxAXxvcwGRBeyls0RTqlMk
	 LgqRj5y1Mpkd5D1wIbc8nnkiugcxsF4oFQ6u0LVA1tbUZF1RSea28nqJwiGzUght9gbXi
	 LQhULvL1pB9FFBf9xd/E7ZyLe5iBTcrdLKeOcZGlJgk35IYs7r7eCtLMrKb2Qj1XRww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lk6NXMkA;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65705606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65705606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lk6NXMkA
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so697334eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542256; x=1798147056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ujqFHAVFbBL4NdPweGRwzF7yciDVCMJy4B6oaJpBpCo=;
        b=Lk6NXMkACfEI2LyAckMkIV8NrUzURDEsWEx8VbAPAtPx/BHiaXiAcswy4niP+xVlj3
         APX4ctAUKjddo5i/B2SAV7VwQu5OUrpHM/PA6rwjfriKZ6+m+YoIlLf5AcvbDGjeGN97
         S7y30SQ1iaCKBr5W1MTTIamk9vR94nfS5noICkHxN9qaidzs5rcnKYZPySHJ9sBi7cib
         2gOaxM/4ZjT2xxIRqCCEoeUbWcWWz5Z72loBBldVbgkBpFtoGh1E4tjUhZnAmQnRTbZ9
         iGFFBBJOZpHdGhZK7N3EvTUmmJtOohx/6yRr2Me81a4BE2JoAmqOmi2w5ja8y0/02SYO
         risA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542256; x=1798147056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ujqFHAVFbBL4NdPweGRwzF7yciDVCMJy4B6oaJpBpCo=;
        b=LTauDswz1cEcgmBQmArJeyr1rHp8EwVcuuU5Svgi0BmFIGaGouIhOD8CHXqIoyv4++
         6VCHWi5IuHV/CE7DpSdnRAl4WeaLBu4s5Ag/ek+032RcY/dCsg31NdAXOgUeM1Vg/gts
         YgL+LMN49fw9R2gSu5YLZ7Lchrk4VXm2S1Ogc71Z7V+SDjc9j5LpG/MkMOvb1SbcIRYU
         1bc6QC1csxjrI4B1pPRIka1OncDn2eDk5tqAk2ZEfu9tfhIMrI8xjcJZ8+6E15VZZE12
         vNSR5UILJfC7RmP9HWG4Oc4UI04gnZo9HfGFm6MwFLNSNx1ZFamSyc5Zc/n2iWYIb3f0
         b78g==
X-Forwarded-Encrypted: i=1; AL+hErF6V2hVjPDEWv+01Dn7lRyMYXx3rcKdPBGjqizQNal7Ewz2wmuURsqqYfrVnq35TzPfK3v8oMNl5P+or+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg8GfdbnLoB8Kkg6bdjLfIUAgVCaZP1qxJqmpJ2M4595jLUQhs
	7C7BhOSn1gp6hlNHThjxz6Zjr9ccq5zhTNEmEOGKuzsnud774YylhZ6p
X-Gm-Gg: AZFdTZdUIiQMxOXcdL8XAIv1W27HbIR5ETNDF+wHW1hEwgMBauFERAzodRdczp6sD0W
	fBIXR2pqxLF7kzTr372lXaUAgeeHf3inH6z2RHPgs9ojNmdAXjI+RywBk8q13X646Lh3TkXz80/
	kyFF4t7yylOJ/jUFC94C8luwd+UI0LlTk7fzFAkMGI8atPMKgNolWlifjS1yq73cqXbsms88n9K
	+klybaFl1SaNmF+vA374nJ7oHfsA5GHNaVqPclhlFO2txMqO5qASMNXpbVFodtO/17cZ10b5k/C
	ZTsNtNuYlgnsstOEMBYzBWOkdMa4EGl0v1MzgT2j7HCmbuKdpO3IegGojSA7nhAU63UCmWogVRm
	4P0ykD74lmciaoV8RI7iJulNFofBOTroU8r6OabL2f2zjI+Aiokg27UpT8sjW/xpRKbMz1kbAlW
	uJ9wq8uRPUORhTP7AW1WbZ0O6Yjn4ZLk9Zv4KtadHB9DLDIuSl9QPefBKrfIqn/qulKE0PmbJUr
	w7aot8qYvNNomt27IrRdzmFPB+HsOd4IOp40tblzYqT5YNS6fLkbzXZN1FwjC8tEKl0vaTRqdTW
	NcfQfzck5ApNOBUpwm0JKa3Qssfh9A9FiKImPnGqW6DG7ofZ0xDRQta86+1uc/VI0StifKkXMYB
	EQ/yFOESsIJqZBpmt9c8fmqtNGv4mFB0Jf8ftSnJPO/pJfw==
X-Received: by 2002:a05:7300:2d08:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38a725c88ffmr3707273eec.14.1797542256483;
        Thu, 17 Dec 2026 13:17:36 -0800 (PST)
Received: from elsa.tail30d8f3.ts.net ([2804:22a0:6629:3c00:b73a:1c88:ebf3:2484])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm4179113eec.29.2026.12.17.13.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:17:35 -0800 (PST)
From: =?UTF-8?q?Guilherme=20=C2=B4Elsa=C2=B4=20Coelho?= <gocoelho@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ernesto.salvetti@tambosi.tn.it
Subject: Re: [PATCH] Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
Date: Thu, 17 Dec 2026 18:17:27 -0300
Message-ID: <20261217211727.1831891-1-gocoelho@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217210957.1804194-1-gocoelho@gmail.com>
References: <20261217210957.1804194-1-gocoelho@gmail.com>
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

The notes below were meant to go under the "---" of the patch and were
lost when I added my Signed-off-by. Sending them as a reply.

This is an alternative to patches 1/3 and 3/3 of the series "Bluetooth:
Fix LE on Barrot 33fa:0010 controllers" [1] for the scan hang. With the
LE Coded PHY left out the controller handles extended scanning, so
extended scanning, extended create connection and extended advertising
can stay enabled. It does not replace patch 2/3 of that series
(Controller Busy on LE Read Remote Used Features), which is a separate
problem that I did not look into.

Testing:
 - Build: bluetooth-next eaf13bbb92d9, x86_64 defconfig with BT and
   btusb as modules, gcc 13.3, W=1: no warnings for btusb_main.o.
 - Runtime: not tested on bluetooth-next. Tested on Ubuntu
   7.0.0-44-generic (based on v7.0.14) with btusb rebuilt from the
   distribution source plus this quirk. Before: a command timeout and a
   USB disconnect every ~4 seconds. After: no timeout and no disconnect
   in 30 minutes, discovery finds BR/EDR and LE devices, and a BR/EDR
   headset connects and records over HFP (mSBC).
   The module used for that test also carried an out-of-tree workaround
   for the Controller Busy problem mentioned above; it logs a warning
   when it acts and it never did.
 - Not tested: LE connections and pairing (no LE peripheral at hand),
   and 33fa:0012.

Tool use: the btmon and dmesg captures were taken on my hardware. An AI
coding assistant (Claude, Anthropic) analysed them, searched for earlier
reports, wrote the change and this text, and ran the build and
checkpatch.

[1] https://lore.kernel.org/linux-bluetooth/20261031-barrot-le-fixes-v1-v1-0-30e2089882bf@tambosi.tn.it
