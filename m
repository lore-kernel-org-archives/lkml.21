Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050022;
	b=pWTugR1CU2irxHUWyNc0N1foodO+r8Lw2lTt8aI1hp4sRih2EuXRfTMm3ibk7X1gtbHi
	 QFpWFiFWnm90RX//ulxPuVNaAFZxRF6rUqy7sQDAOv4GgQ0DQkZiGmpAT0OJaDrbHtvNd
	 Zkeug/3OIXWRzlRwfPgwGesWzfRK54uhIOLzNrtz9rooCVuMo7f3pO2oEBDGEqfKardWz
	 U6Qk+752pvaFBGwQ/evYcZ8bx8c/NpX9Y+U+0sYOpFk2Tl36Tyk4B08bZOJsljzHwR272
	 mVHtwhk5R5X8FgcxEtkQI1M4Udsz8lAhr2GJycfsEcn/xcPe+Iza4QPpq2urOZ42wQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050022;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=oDulGf9UpkKhwvh0ZvgX8bF+h04DUnhBjbdcvbjE554=;
	b=TacdsjR5IIiDvAVlxHAE78xS6k4XoNx1QeUuI91LuxqNIDoEb+HWnRkvDThO73J7KGa+
	 EAAbssGM8mPWBbqEQJ23JEL5Df1jQzNEw024jVKXQz6N0FUy+4OKN3MrE/tsjzYhm279Z
	 /4ce++cEQwBarpzet5tTjADnZWpZIolrJD3bSuP9CIly4oq1Sx6pomLBN7GNKG65eZC9o
	 zu0jB/gyze1e9Y+uDJLOf15vC7s548QCVeD/02p/46KuGOjBJSKws6ED1NW+tMzyAknQH
	 sMgmd2ea0yeb5hzOeIBoLq1aW5Wn9totNrBlSv1pwLu34i+e3cyfOHl1i7vpvK2/OUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A605606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A605606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71c60b5448bso26587eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:33:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050021; x=1797654821;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oDulGf9UpkKhwvh0ZvgX8bF+h04DUnhBjbdcvbjE554=;
        b=wXwnQvxNO7aWXj0yIYGG36am1Y2t3Y7W0unTKvSF/qVn+VG/bo0eSTKaJkVYxLDVdQ
         bYBDh+SV1cV82k8JCiFWrrI6aVkV0yVn+0bkHfATIshUJ4tNWoCvaZfhWXf9YKtdM1ZN
         r/pdnLrnZsU1EhfFmMKzj+Hr3dxkJqDukqgKLkWxTsZMMZkmAC8xg2qBHPPGST2NH4Pl
         dqnJd5k4kRVH3I7tb267HqLzIvBezBSdRhUOXXckj/AIF6Po75ePJQfiCDdszFyg8jUz
         ao0OtySJs1WeUWHO21O4jQJmTynLgq8VGLaA9OT6hOQX5/xcW6ITFcczoUCXXJEJSZXy
         LKgA==
X-Forwarded-Encrypted: i=1; AL+hErFi0RImxc1ORm83DUEsIf+kFd3o+yxPpajQsKutJLV3yPxuNZ5bfHYlEIck5x2zD15nA7Ap3bxCnYWD/b4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TKcd3u/zEuz7JZPvq7by5085lSbuW4g+THb/CmFA8STFgZttL
	qn7kSv6qCmdlh8771/oc26FhsGWt2DGGa/8xAVXoEoVGrRFEhR/M5U+w8jXo8VLFG3IT5GW6mNC
	gZeDqw1b0QFkbxL8t78VeA9/yjzmaNAg2XxZKKKXtRU0xxoI55pqa1M9AXKQ=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:2910:b0:71a:e96b:d510 with SMTP id
 006d021491bc7-71c4ceffe71mr4026490eaf.23.1797050021424; Fri, 11 Dec 2026
 20:33:41 -0800 (PST)
Date: Fri, 11 Dec 2026 20:33:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1ccea5.c93f39fe.28201d.0042.GAE@google.com>
Subject: [syzbot] Monthly afs report (Dec 2026)
From: syzbot <syzbot+list862f0290b738fb8819bf@syzkaller.appspotmail.com>
To: linux-afs@lists.infradead.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello afs maintainers/developers,

This is a 31-day syzbot report for the afs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/afs

During the period, 1 new issues were detected and 0 were fixed.
In total, 5 issues are still open and 52 have already been fixed.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 141     No    INFO: task hung in rxrpc_destroy_all_calls (4)
                  https://syzkaller.appspot.com/bug?extid=1c21ab751f6531a595d6
<2> 1       No    KCSAN: data-race in idr_destroy / radix_tree_delete_item
                  https://syzkaller.appspot.com/bug?extid=6ec884d5767e64c7dfea
<3> 32      Yes   kernel BUG in rxrpc_destroy_all_connections (2)
                  https://syzkaller.appspot.com/bug?extid=89001660f14fb7684c83

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
