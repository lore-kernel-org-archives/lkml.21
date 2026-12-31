Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694381;
	b=m+5xJs3y6NuqKpFZZeQjjrV1soC+qWHr1cVDSegguOZNdbVtXs5GBmY8ymrQBqxG3y+3
	 JSfbEkQ0BRdYNnrOMgRfPNko1ytBYtaOpU8DLIjZe3koV9nHCNXkljfleFEozBZuMSE3s
	 NQjFRJhqkMSWwLuGDD6o2sUt43U2vmJWPCTgcrwvJockoG/W8BH/sXxzBicV1EVqkYmOU
	 pcCIHRia/GpRWtilbxmI8PkKxfy1x6SPBZ3fgvGCLy6iBWhNbnIEzCdTJji4V68ZZsk3Q
	 iQcB+BWx/xAGhB1Pg2tgqXPgWnxn68KK+XT9tCBvUuTOHMjUvTkok6Ynq9nrjFJy8kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694381;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=q2/ENKYcRvcZP9dL+QRyr+Z9C1BddxlQvPiIpS55CGo=;
	b=RWwRzHQYGtMXwbe/AvWsGXK+rzYx2+Ggcp7uZg3iqJLnOH/1LEpm68QTFP0d1Rqx1f/2
	 0JCoE5uXl+pHN8fjYsNkGfFK4K6de47DmgafjgcwcpI2xBspld+Qmt1eDdZ9f0cES61js
	 TfaCIMjlq4I9zP3FGyj2O7Lj7sGtkGutAjKKqPiXohy9B4XxXufVGLn3OnK4FcTVJKk61
	 03Om0g6UTm8UPY1pIpJXM9GkW34uxJpS+4/YKluxoCS2Dj+LzwCAlZdcdV7lsfMOh19FF
	 DfddMHN+pobE7CBGYjSsNTVkrQvZtmj/S5OzZPeqmMIyIIrqoMemYZR6GQDo1DsJrqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6E4606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A6E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58891a2cee5so7801945b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:19:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694380; x=1799299180;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q2/ENKYcRvcZP9dL+QRyr+Z9C1BddxlQvPiIpS55CGo=;
        b=UunWfKhPufBaCEWdQ74jp30Fe0WLOUn5/5P65SmZwuTtlh1luo979I+LU1m5XmKHT9
         f1DJhhXYcWHYq1YTmX7mLx4KqdT3yKTCx+7HkeGChXb4LLLQ3RaWFty9jPq/8aul0yoI
         HmaHKoVQ9d2z7E015rxipy3LW+RTj/R6MPKHZTI3hcvrSaxOV6cNHg/CX5bd2Edkh+dP
         yOzq9rBRU/IJqgVWako2BmQiJOQFOl2MXHjNYjgk8alwgpRsM5F+knERWvNpkTh0+KdP
         wwvBBBjAldWEOppt8d/aX3QcM+HRRBPi81BW/ocKRjB+PL2+lUb611dATUZovNJd1piE
         nBiQ==
X-Forwarded-Encrypted: i=1; AL+hErHVfi6Avz9jGOBMPJUy4v8nHO2dmDXgw0d0CwcAU2sH5DkBXAyTa85m7q76BYPGoI14XUjH1cIXYvYvj7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXYoyuOOgdGStAY6fCY1UjDSgGAT/xl4FHWt8ieFX3wGF++S+l
	7ZSNUryLXqP2ynvoueTRrd7MOBqL4F6nI0CDLMVHodsrvVMURoRD/jYrwAKuefXC7E6uo5IpSZd
	AfF8SIBzx8TIjyG+HSHLfVq4kuqmWOx28Nccap9zHMDgd99RVW4TmUYk1Asg=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5087:b0:55b:f88d:6ed4 with SMTP id
 5614622812f47-5899c7bad9fmr21296342b6e.22.1798694380095; Wed, 30 Dec 2026
 21:19:40 -0800 (PST)
Date: Wed, 30 Dec 2026 21:19:40 -0800
In-Reply-To: <CAGC7YDKbhQPh9sH3-5ayo1_WpeH2pAeQv6mXgF5WpESZnVjvNg@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b35e5ec.2bb10d91.2b21c9.0285.GAE@google.com>
Subject: Re: Fix recursive lock in dev_cache_fw_image()
From: syzbot <syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com>
To: ankitkhushwaha.linux@gmail.com
Cc: ankitkhushwaha.linux@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>  a79543c10b20
