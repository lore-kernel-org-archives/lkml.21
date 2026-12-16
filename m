Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439041;
	b=UEHZkMDyaoHYinOrbY8BPe1pNDxf/YfXhsdetYng5Jz7b2ek1v07Gh4iDuW16K8LLEQJ
	 hNQy5IMxeGgRnW3tP/m6vPj01XWTtBu41CgGFeDfOZ9YcbnSeD94R3gQr9zzgfKcs1Nxj
	 nf6mSoH8eYG4Brahn79no+fEX65Jj7ipc0aGzYRIut65gtdLxGACoD5g3rMRc/NS8eYz7
	 HJan6zTy2u7GlXYsgg0jrRf+tXF28WQub88/QyU3cnN/q7laxuiNyVsB/5aYczeQ0iBzi
	 CzDTPrzTCGGQhzOk8CmF97zZcn1gXGlN9GoQ0RfY+KSLRb2Hte1vEv4FCIcCeKd/+FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439041;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=5EdWNUSM9aVKm0Ft8Bu6SfqPlGKTFU/gVG2jrdVgOYaKznBY90SkbJL8uI2GKbvdYQCg
	 3jXycRE896Rusm+QvuyMkkE88GwFsTC+e23i7JAew9dWROBjfvS4EDBNsvvl0q3Ls89cz
	 3SpiZKPuc9VsJLQHv4x7c/DAzQCZ+BseS0ubYFFqrr9oPc4hIn/1SmbB5kNB+RVNC4Gyo
	 u+zZaQWo42x/FQahrz6BT24KJPs2hUGhZfDKHS1iM6qfxqeu7A1Iztu9PfHIdf1RR0lrG
	 LHjBhpk2p1W0FslA/V2lNGIxCxJYWifrXMWOeXIYvceh3+XG5RX6k5s2oR8qj9eDCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF6F606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6f4d828b9eeso1526863eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:37:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439040; x=1798043840;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=bs28ucZfojsTqJAqTovHteRYSjk5kOIxYrmYC21uXyTha15pwnNT661hDKB6+OgHs1
         oLIugyrdJ7zt96HgOr7g0KcM/o2v+zTYzWtxptTWHb+YVE6UuQBKDP95QMOrVR14BVSX
         6RF4UDbGvMgzUZmYoeMEreoCuLMLfymrxDvf8niyCXSjxjYK/insAmbI4oNzzrMUKgma
         EuV7yMUvgN6+HhtoU4GD7pGmk1K+gJ5loZ/gJGihMxn9WVWd0/li1uSYfhlO1fu57MuW
         lLHbhBdTEXE5vL/mfrHzulExjOsT8i9amNHzc8p4ESOEShA8P/PwQZVVS+CRSlS3f6yA
         xlQQ==
X-Forwarded-Encrypted: i=1; AL+hErG7RWROpkjcChEX28/Z9a4PU/v4keQx6SzWS63zbLWItP8OylvywANoVPXyK5q9Nma06m6cJrTBIF+Zd1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNg+1n8MLeCkumbW8sn6JLhH6oB5Z900I1gET3hxyfq3LeRWR9
	+sVOYgk5944afGlhgHzgEdZxeKzuRDFKsTKKwuD5YFVCDN55gFIaC1EF3qxJ9VW8ei3MxNwdhoR
	dktKrsUJjOcMnDYORlFr/QDePEhSShkL75Be1NkpAL27ItRm777E0L+MmSm4=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1345:b0:71b:c1aa:6ea5 with SMTP id
 006d021491bc7-71f6a12d7a5mr2589526eaf.57.1797439040521; Wed, 16 Dec 2026
 08:37:20 -0800 (PST)
Date: Wed, 16 Dec 2026 08:37:20 -0800
In-Reply-To: <6a6f4b62.13bfb6d0.1ecdd5.0270.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b22be40.7c3e3350.2473ef.0000.GAE@google.com>
Subject: Re: [moderation] WARNING: proc registration bug in jbd2_journal_destroy
From: syzbot <syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com>
To: jack@suse.cz, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rkun422@gmail.com, syzkaller-upstream-moderation@googlegroups.com, 
	tytso@mit.edu
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.
