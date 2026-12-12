Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068447;
	b=ibSu/o3uKNPEkQmzCXjlh6ouwwf1xvFmZdK02m4j7CshBP3IV8mtGwUwe1DbNJHAoc5a
	 jwBoX7Xuc6PiJYLbXAFcSfhALMyvk5xcogKxvO8HBOxzp8AiJluw48/PXe3Szo5GX52SK
	 e8shZ/VebdV6lohss01OgmyWpigMnDfjlwBDlBhw8oWFQ+EU8zJl59WBsVVAuPlsFX3Rc
	 w8pnwMl8YVyAvfAXu/ocDk1eIxbFu+dP0DFqJpD2v6fpGm0Owu8in+JxsqBl6nIoDp7B7
	 iEZRbytj6YMpj214sXjC0nREvyVmR/qFGSF+r5EeU03Mc2jwKwqBhq4iBJ8Ff1xLIJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068447;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=EdyqUbBm65NWlwT0ODmg6Z4o/ndmgmpRjZ7WnwkuO58=;
	b=ueKHQt2pEHJowfxg42laGulqKopzQjSyCVh1q1aSipPDR9l7db7J+hgNk3vl92+5h1nw
	 dIhxux9+tjN5JdYQhOa9aRSDbKPvAqPQ7NjLaoyC/Y+MrAgBJBCFmXPvEOHVMZoZ6H7gq
	 6xjzAIoCVUC+dfyebPpHmAD8RG5h5q5UhhbxJ3l5mN0aHhAw7EUchpCXEmItMja2O6gb4
	 pdJ06VEYtPvxsbd6itGp0GtvD4rcBgTob+E9I3e4jJU3qMbkVaIo7pKSCJ8IKKScsbg2J
	 eyIUhU2L8NFoL0iYB6ZnD5LiRbcSM2OW60Sci1284cUmrnEb86TAMTNnaLuisRI97dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE2E606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad7f06ab4so1580403eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:40:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068446; x=1797673246;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EdyqUbBm65NWlwT0ODmg6Z4o/ndmgmpRjZ7WnwkuO58=;
        b=P4QGyI/31dmhp0I+E+hRv5MyMOxbz/63XFVgv88di2lvs+xbQeT5QG8Ar0Y+azESeZ
         9LWDec2Ot3kfgThxDV6UyMBWWSXlcMCJ8BzpBhQzrmNziZJqKMwNPpEomQEWdML5Pz9i
         9V2zbgw2RKEFo76XZU0Eub0+QoeLfwopj/rkYlH0gozz4X3fZkmGW/qTZrN+Fs4hysK2
         abAKEl0Xn3/1Nc8FXAt3A8wLtyTejaz1ZSs0hb8X73IcBGhyTLKo7AI45VoNHjgoVdDQ
         oJX68nd0ODHtKNsqWc6p+aGZh+HcrwQwjRUTu4/le/hpWj2ORh6KSSbWoknd0S2Shs+5
         Eu9g==
X-Forwarded-Encrypted: i=1; AL+hErHVPp8Y+6N7LWAJQOtDnFGRL7cWc12rzIJvs/RzUHeTyLX/rVTf49zpRkuz0tjMVlFZuuNibh69m/KOulE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VbeECKv06fI9hgqxDAU4d8wHt7pm+nGSXDgJGIroMLyYARPqR
	VrZ0CT09RdsbRIU3hPK8V+K7AZ2lSxmsa38bviUjc6SlRGSuFFqwIlE4ndCBJ9Prtk4ZswmcEPH
	14jVNK2FxU1GDUyC7TPFYBBKhVZZMF24WYkQCckrl54nCNrKbYKW7R652YJw=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:60f:b0:71b:cfa4:c1c0 with SMTP id
 006d021491bc7-71c623a62f2mr518184eaf.46.1797068445972; Sat, 12 Dec 2026
 01:40:45 -0800 (PST)
Date: Sat, 12 Dec 2026 01:40:45 -0800
In-Reply-To: <20261212094020.70703-1-vineet789thakran@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1d169d.77af066b.f53e0.00bf.GAE@google.com>
Subject: Re: [syzbot] [usb?] KASAN: global-out-of-bounds Read in usb_copy_descriptors
From: syzbot <syzbot+debc5c305403f180c01c@syzkaller.appspotmail.com>
To: vineet789thakran@gmail.com
Cc: syzkaller-bugs@googlegroups.com, vineet789thakran@gmail.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-testing

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

