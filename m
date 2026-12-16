Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453225;
	b=qC2HwNSW+BE2nmUUOoAyHMO1MEWpiy0/FnQDItiAFQZpKUp8epWITHu/++7VpNvkJ2zV
	 OZRgHGUOfIqwcas+sHUXH6k5bcUZvYE2TNV6zE4Jnnwp9Ola4R7uS+F8F7GJBsvFRj7kD
	 4/LxRgLSLRS+IH0GPdbGMU643z7y2ZcjFz4YE7ivthPyB8liV8Dy5fkxj3eDz2sqgDaDO
	 1uRyXm0BUbgSm79jGtG9jtguMMIgyANV67SslVLXrrlA5KgE+vFdxlG61yrIz/cWa1Cwh
	 wki5rbo+yaUUyE5/H2JLYGVMJrDAUjj/36Py36onPD2hJJA05iwnjBOw6k//x/IPbvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453225;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=3D02b0HdzviR2B1AfI+qBNhi/uV9agaLxk1O604NX28=;
	b=PA/JRChSeq94pejD4qFPfGdtrIQ2linA+VjfLU93eMX69f+ucNoieibkYyli2YivHWoU
	 3uCUdBYuTtbK1WRM+LATiBTKcD9My5AZur6DEK5ZNcJzvq89l+7ZKEewmZec4FJxD4boR
	 LtbRAty21rI1BVYgU80z0t/ACbX+w7ReTiBOI6KA0wZbmC1kouFc5qLs0pamHsuiNDTT7
	 VHhLLNYKCs4wPssF8IJS1Jc/QrY2afOJiJxVANFTWbctzB+sv1Oe2xIAqTn3B0Y+/MAwG
	 hSUF8nIRq9M2vpWT5U1H/g+lszaAPPwEC9z6SEXdVYcrHRNubDIan1EWh+8xJaXBQQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869AF606A6AB
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 869AF606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862b2e1885cso2757410a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:33:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453224; x=1798058024;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3D02b0HdzviR2B1AfI+qBNhi/uV9agaLxk1O604NX28=;
        b=ZsvDkcV5Z/Q1JSV/HKqFBGaWiUlQzUad+Ofy8g/TX0xfGRdmQsOaZKehmzfnfJbWkI
         AFQpKYpsmqwcOA5pu4/H0kDCBxE8TCdHKCjTA4XZ4LQ2j738G5JWaJV2gEOySLeCgU3w
         ASwuQGlkuHVnVXwGokXdR5xcs5WdGoy6uhhTYpymh2799tAj5BYBNaNbKEqRO7+GPlqK
         lNaj2LMWJsi5rB65UPzidYRCQOy4O8ABy8mHluw6TLVwOehmzWIPdXOWEXsUZwOBU5cE
         DG5kYZ5Qnu8xiP61lmWpPChq6fX+9utYLVl9cd0D1V9lFMstCbP2UA5j4n2OPsslbk/P
         LUhA==
X-Forwarded-Encrypted: i=1; AL+hErEgRZbzGmpnorT03mnUW03JWdIzxy5uTWLzl6xMYkEy+l/bwwfuH/Y7YbDCK/NA9x7joHYmC6GnXjOpmHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC6U+iDKPojxCz6BURGOZgqsfokBVMgsAn50fg+B0vAk00LcSs
	O7JSjEbcXuIbI+SXxYU3fK1YYLy2mk/DOj8vBBe8KIYekHilmVGrl0m4jvpIrTC3D1aIZbp1Sc6
	36J6B6XW+PzTlL16NwKZf/xnyLMvoQKvlZcnIDVp6NfvUxIhv71mIpcGdXW4=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:a003:b0:717:da:ba31 with SMTP id
 006d021491bc7-71ff83942b7mr2318106eaf.78.1797453224463; Wed, 16 Dec 2026
 12:33:44 -0800 (PST)
Date: Wed, 16 Dec 2026 12:33:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b22f5a8.4d0c2b3a.33b95a.000a.GAE@google.com>
Subject: [syzbot] Monthly wireguard report (Dec 2026)
From: syzbot <syzbot+list0603dae75075aefb6e08@syzkaller.appspotmail.com>
To: Jason@zx2c4.com, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, wireguard@lists.zx2c4.com
Content-Type: text/plain; charset="UTF-8"

Hello wireguard maintainers/developers,

This is a 31-day syzbot report for the wireguard subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/wireguard

During the period, 1 new issues were detected and 1 were fixed.
In total, 5 issues are still open and 23 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 170     Yes   BUG: workqueue lockup in wg_packet_encrypt_worker
                  https://syzkaller.appspot.com/bug?extid=ce2a09d03fdc079a46e9
<2> 84      No    KCSAN: data-race in wg_index_hashtable_lookup / wg_packet_decrypt_worker
                  https://syzkaller.appspot.com/bug?extid=434045ea68296f3f0219
<3> 8       No    BUG: workqueue lockup in wg_ratelimiter_gc_entries
                  https://syzkaller.appspot.com/bug?extid=4610f17b25e845477657

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
