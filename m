Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189603;
	b=cCEHhaMFYaeLQiFfrQg3eczgZv0Q9PsQPE5tSXwMvVHOyukdUcu3gyliCiq1iZ4ahhWz
	 5Ptl1R9jK3gsDCAvvtSKiC0H5bbPm8HkKaWGGdxKgjVrKTZFmdPo9C0UEUif0G0GpQKbj
	 r6wiSyvLbBtQIvpwRBJBMXCxfED5nkeDkqeoTWcoL6YvkdlH+2x1Pxrl1Z4SS8o9LLsTg
	 xLEFgalIWu5TlCJY35P4XFYc8wrCkMWUZjzqZTsvBsriXUqEh5MnE35mDFWE8BEaq3Wdz
	 5uuRKlsCvKHIBH9oua8mRpsJxi1+LvC8L25V36LMVgyZ/6qrMsE/56bSJffv7SdfuaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189603;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=3vrR40/u7N7GxyUSd9+ntRfv+5YAOMmcdX/Yu4BNYjs=;
	b=KLQ1aV9H6obZ9+EpJyOyYNxyTK+Zy3PCg125lBhu+ShqrJofcfnUKUSfruaUcLErtzjd
	 uF0P+GQZT4P1p1yy6KFlANHDiVe9BG1GzMnBbegSv+N4cmPR3R6hHumg+9LFdyvRxU0vx
	 aC3CKVIG9N4c3jrffJPJ5/nIWdjd9Qpek+YyIj/2yFahvfnQi3gQFxrSxREPT5n0dJLWk
	 vBCLudjhf4GbybUdjFJbprP+VMY7+cXI4Qh7JYHrcW0QSpkCf1DcaSTjBa7VyNfRsQzKi
	 RUZabtsZmGX7VyT5kZZWTZFBmNWn9ZMCVa018N7EbDdv5twHixu0N4JJQM0IZO6leow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D5B606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57ce46ad0c1so13349375b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:33:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189602; x=1796794402;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3vrR40/u7N7GxyUSd9+ntRfv+5YAOMmcdX/Yu4BNYjs=;
        b=aYV+qc4Q0/ztWmxe+wN2L2BIyFH6KCIXSmuPw+m5/8Ub1fj0fEV4ULuwYRr8RizI+S
         jGijkAqFVaSGE169ulwxa7q4bTqvVvW+6wsUqYKU0TBclGmTQ/5VUFsVJj6jNEXdxQ4D
         xK43u7woTeWvKJFd4Plw9dPdDNATsZ8drIlFET7+EbrxvCjjWDpZgnoQQd2ruIf5i6Hj
         5AyMHhKeZ4NvkU3q/AJivMN79YoQ7QueABy7blIl3VNG4B6oKkNlM6UfNST3WPGtMLdU
         xnyveA7XrbONQ3mZy3BWBkL0+EEoZfhOeu0T/PlXLzuHMq3p2XyQ0x7lM6uprkN35ADt
         xSyA==
X-Forwarded-Encrypted: i=1; AL+hErFCgC1EQ9fA+7WVHkIuAF/LZePAPQKBLBYt3X9qin/ISD0v3vIUwKtqcxP1KwEtwWuQOvZX4FDx8yCR6I4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PxELjMJ43FqbOUt0/hIDC5+ajhkCiMvqWW8HsELKN4A7SgZvT
	E8k6gEEq8cuzMhTlK1vmzecdwgD4ucmWr1AwvF4TLXUylei6ptG1Dkkq4kvhtSiY49JE2fThw+F
	lBY2uKfINwlH2QT/HPxhmd07MDdi0C2KIXV/dP41L75gVAGZBup9anKvCxh0=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:14c8:b0:4fb:90ae:2afe with SMTP id
 5614622812f47-57a0a40542bmr44523573b6e.18.1796189602122; Tue, 01 Dec 2026
 21:33:22 -0800 (PST)
Date: Tue, 01 Dec 2026 21:33:22 -0800
In-Reply-To: <CAPrLsA6S7o7iBreYvXjqVEpkR2MdsOoKE_8+LWyO1+k_oQ7Ttw@mail.gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0fada2.8e3793c5.1bab8b.1368.GAE@google.com>
Subject: Re: [syzbot] [kernel?] INFO: task hung in vhost_task_stop (3)
From: syzbot <syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com>
To: k.prabhakarr84@gmail.com
Cc: k.prabhakarr84@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

