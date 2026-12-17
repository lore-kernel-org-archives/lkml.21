Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511466;
	b=Toc2Jsyws29zZc7jH6PZCF8m0cntDC4Wsc7r2++fwyppkDVDqKMtUUxAMngu30zb8is3
	 Jtyz/vMDWKK7TE1tsStCI1kSI5nAT5JJ5jPmtZECC/vvZjAl3T27EwPWxc+6xveFbCDSZ
	 ya5cSJFdocrrkVv7nhTzJEE34DfkGMQ/UhlCNJWKLpsWXAgMNmJlEysA+9HKTP2whV7ub
	 m1zHV5uf2tCsG6WVpBGkRBWVY2tvUo/UEoFJoFXnioANtmrLgLOn3Y7CdkbTqBRd82B7o
	 zJyG+zoUI+MkhLq5oo73enaDCPPfRmscFLuLvI0kEgBqAddcmHVgyv5TJrOT/BjqYWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=VXbZHVjK51AYBlnA+EP52X3b/dExpQiHNQOIva3CaUODbBy7pyTH8o79TmEVQHBNE6zg
	 Cx8uQwX3BPTYfSVY/RVm+cemF1x8dmDzIn/mBKhHoDMlh9bPl8VYyE+Wm8O8W1qeBRS+z
	 nk8Lpc9zIRptgUEDYJ6JS4/NrMO8zvYY8agXZFGVEzTRT6ACm844nZCpVKFEnK73CRruG
	 PNByA7EXwOwJrLqPPuTBDKgaVLgzu+xDPbeJ3s8KIusj5+h/QRdYFr7S8D/QjAJ5gq/yO
	 CcVfDhBhiOLMhDDGIbXRq/k0pnPXuz1LFAA+DHVg6ulacAkYE2IQ5VGD/oJqFCdBzbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E70B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E70B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5804343488cso1290224b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:44:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511464; x=1798116264;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=JKLLx7olkLS9vqpNTQU5peixmHslamlUifzWR9rT6U/sJ3QUwNMBs+C8n/kI+mgrHi
         1oGPFZelZxz60rwX4/SkwnSeUz92s3owQomMOJyqPPyxqjUwrq6LwzBcaJeZbGz71r2A
         nDnX+Bq82R1ZBHXL9+WcoWXYOt/SpQ/urLTqsdTmuwN6qI1GyuhHJDG/0W1aRlSJx6ou
         C3rTS55UGM9Ry9mAyXFwOUyF1R90RyqJALHg1plZtdRpHz48x+Q8I0I0pCe6KpXkeCGB
         RAmMTy2bSJxKgV5Mi1KF/UF8FFAAfLj83s0fUQ0Dv9K2Lxpt8+vyNucwoGadEGv4k49V
         Pabw==
X-Forwarded-Encrypted: i=1; AL+hErFvLOBnjxh7ny9d8LMaLLLhHMXlqpzWBNbNWxMsASMPTKdfExWGGjs4rOdmSZHgIqaog5p5XXyCOyq2MD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXpfMTfIso8oZtWDOS4goGZhi50OAqLEnqtiBN4OzG3dmMyDQo
	pFtlsGvHh7E2UGc5jJt6cA3S5GSFVbZxjWpnxsEUN4N866oz1AkIbVrddxLbqcP7TDb8CosX3mc
	LZrgR/h+HZcAefkLadMEySZIWLr+HUBg5szYsqtpF/E4w4FoPov/PSuOkyRo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5396:b0:546:306d:45eb with SMTP id
 5614622812f47-58253934882mr1941638b6e.35.1797511464691; Thu, 17 Dec 2026
 04:44:24 -0800 (PST)
Date: Thu, 17 Dec 2026 04:44:24 -0800
In-Reply-To: <6ada0534.d964d378.2dbccc.0041.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b23d928.85da8077.280ac3.0009.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in __stop_tty / pty_write_room (13)
From: syzbot <syzbot+b80089f747a307017a6c@syzkaller.appspotmail.com>
To: gregkh@linuxfoundation.org, jirislaby@kernel.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	syzkaller-upstream-moderation@googlegroups.com, zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
