Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132004;
	b=LABkkcFI011qUEnZDJuBIG1xgKeZtv5mikyELoGDn3jawP2ns9Yabnhb91h0Rbgml/54
	 pv8HS3i401vDi1bUsEEuLhAnP3jleysRxAlZ3ChKi6KZ7sr7a3IOqCyr2KKE3y5jCrQN+
	 xkbWgYxHrCaA7Zc4dMc57wG56eEzKvpP9J1UdafYtgwSqbfK0bowqTko3hz5gaMtcSKuN
	 P8q7HYZKVeDiOWz0u9ymZXKtIHiTfUtUxVCODaReCSoFZZKYSy/sV6Aa9gB46VzknvYo+
	 sBlt8WRByg9UeWe3kNLdi5ks4FJj3ssKc0Ect7g/IKtuC3rNm3Q5hRYBUPSDQTOaCBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132004;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=psCsU8MrH8bziOYSUMEn04QsojcCNQhtux8murjdVLA=;
	b=2PErGu2q2IRgGmUIeHy9LgXaJ1xDGrQw/kRglrR7eMMgZE8VBa1NL901PznvlczLDvFn
	 NXuUozhhsu6ismo4y83EyyPMogUljOfOnbVxeOBYCarVhmMHxylTNCS/3WdKwpKmtS+VN
	 djijBjBYB//hExyAaqa8EtF9uTthCOv3ZBURaLKaLoR8dA+kA/rnjrEsqLkvfGlvtVqTv
	 HgkmsGeFXhOfUeT/ZGVtk1uGLzJf8ht0LgWJi38okzvtDvuEoilupQD/5dqtnWrBNSzol
	 48XhVpltlxh9qpSxNpll1TWllsT1canCp04UnxjRv9CPsAwG19I4bl+GMZ/aFpB7U6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB05606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4db3db8687fso3236105b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:06:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132003; x=1798736803;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=psCsU8MrH8bziOYSUMEn04QsojcCNQhtux8murjdVLA=;
        b=pOYm2BFAuaV9FHUgVaqf7FqC8k1OhxhdYr61Wu630f6C4HU4d62fapIaWsPXBrtn8h
         iwRnAAW6rWe6buteQcPVyquep2m2UtFTVr3mNt/a8Q4w/3O2GunuSYCOURF8waexyXmo
         IxUk7b799r13fCxtRPKNRV7EpviGE6yQ6oLRTPkIVkv++mddx9x9qACr+owPVNkxXrVn
         Bc+Hf/9173Dnn0sV+Ona4W8nw9YL0vD3V5qfs3qCipjMi7sslqy2m1OiBD8+DBzAFT4b
         15UMNctfMaGm/nfCU71WLxlFO7WshaQi9xLFC5gNhz2TDMq68nAIDR85cIPCbZVDkSZU
         hCGQ==
X-Gm-Message-State: AB4q+uFE77vkyp3xeouRi/T73NRUpNla6dUNJ5X+0XN9zyAC3Eu9VFOI
	SMx6+wwpC6C3cCPc2FtCf3m7S2AVvXGYAjF33fsAEAg4wD6RjQng5nZI90GZDATh2WUNq79KOU1
	Nm0LI764jdjDofjmq75Y/Pt7fzEOuNQU3VWe95M/6vcpEKDLJfpj6OK1abDE=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6415:b0:589:2288:60ca with SMTP id
 5614622812f47-589a2d3d3b4mr7647549b6e.29.1798132003210; Thu, 24 Dec 2026
 09:06:43 -0800 (PST)
Date: Thu, 24 Dec 2026 09:06:43 -0800
In-Reply-To: <6b10b1a9.8744ccba.1c9cf9.0098.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d5123.7f7ffe79.20474.0001.GAE@google.com>
Subject: Forwarded: Re: [syzbot] memory leak in nfcmrvl_usb_nci_send
From: syzbot <syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

For archival purposes, forwarding an incoming command email to
linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com.

***

Subject: Re: [syzbot] memory leak in nfcmrvl_usb_nci_send
Author: ahmetbilalyazicioglu@gmail.com

#syz fix: nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
