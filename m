Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646816;
	b=Gmaide2KpEGub+J+lRROF56ABrpv6JRblcTmrT4hOLbgexh7jy2zuFnrG5FGjrLU6bCP
	 c4SOTMJWnY59SFVT4l4yiq0QsN0fo4yaNSRh6tWrCCp845nSsi9g2RgbA5v/P5u7p3BUM
	 d2j6yZeR9ie/XVC0pyRhndamXIEgVJbiKKD94Ywq9LuTqy9aqqeN2y4WiPjO/8Qhgvjbm
	 UkZgHHoeXYek5grLItWePePp4XxedRIDXgE1kfKFo5LYqwysHCcU88ILAGRgzFahv6E5e
	 ++E6y7NBrimlRXHhXT9cYk73nfAd2SP25qiEVMKL1Taulg4D7Gy0jj9JN0iO5p1dCXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646816;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=b/HhJ/mK0N3+dlB5Am1eF+85IUhl92Bs82eSTCH7jtU=;
	b=kxf+O/1e4jWuNH5nt7s9aMPLuPu2SOuZAWYaKnf9F2R73MmP/5KafF+4ZMlGhSlAJRJ2
	 ZQyURpg+4opkPcnhmVmZecDmIQhXwrEBFQIwGrq8Cjr7Xg8OR2vTTDiN19UK1iBN+N6My
	 3GvcCZdKpYRlC8jR7zQZwyZ//opr1c28wj+OFrdcpQLp5eiq5V/MloHiEkqIVhbQLtjPV
	 0hhyeK/A6m/Tw+dU7NFQCzWeqjYnwoNk/0NQciI59ZaEWruKzIWgsOvGd6+K794StX0lv
	 sDuKhhU8w35prl0pjvplXnNcxOG/XCF/zJWGtMe+2UgR4/J7D7tMaY86H5JYaYdgTbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932E2606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932E2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4b6c84feb67so2977887fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646815; x=1797251615;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/HhJ/mK0N3+dlB5Am1eF+85IUhl92Bs82eSTCH7jtU=;
        b=pVnQfQYYe1OmDh7o9UrVAYdCfk3B57lc+VCnGoOk1Lxv+Xen7wDgtiqB1LRNXPU/a1
         IhjGZOGxktKhZwykrQpdtbwGAQc/TiTgzUo//0oND04vWvBJRS1YRWKCCj5PjcbA1ywV
         vADXlVLqOZoK280Q8UnZn0c9BDHL21sjV+1KHAGdLEbyFVSqhCkrxmF0Cxed4OPny95y
         wb6CTJNVXaejWMO6BXtUoM2IRl4rxRjlRHDRS/Oly2/PKeQHxfZsxGy0WPwxUdmCuyyV
         aYgu3qK1ES0I5OQlusNQMPaZLW01kkM49LgtPPeXl32OkDPoLggkJGeKzGN3GLI8tvzI
         nMeg==
X-Forwarded-Encrypted: i=1; AL+hErG3NvZbEn6yr851F/JWwMdNTbSUId92SPBKXexfoT6/LegTDaDAx4IkmGAVQdLQaAa68ra9lb6M6s7Sxe8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pvDaRBs99Fud74Y8dGP9WvS8WRE4POOMhk1ZObdSuuJqG3GJu
	xPHjPXySs62nbHyAyWKZ0q2i1aK+zfnkspXtbQoptcU3RJXAxyFgdvjK7MgB9vYrSX5oltDIlqm
	JGFK1s8tzTuNkiS3Cyit+FlxFW7D92IifptshVCMSWNAGtUrfyHzD3C2qfVQ=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6f8d:b0:57e:9c9d:d3d9 with SMTP id
 5614622812f47-57f205a3956mr9151922b6e.12.1796646815660; Mon, 07 Dec 2026
 04:33:35 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a79f.fe9f304b.d2479.019b.GAE@google.com>
Subject: [syzbot] Monthly bluetooth report (Dec 2026)
From: syzbot <syzbot+list286517d074c486ab0bee@syzkaller.appspotmail.com>
To: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	luiz.dentz@gmail.com, marcel@holtmann.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello bluetooth maintainers/developers,

This is a 31-day syzbot report for the bluetooth subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/bluetooth

During the period, 1 new issues were detected and 3 were fixed.
In total, 14 issues are still open and 120 have already been fixed.
There are also 4 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 10126   Yes   WARNING in call_timer_fn
                  https://syzkaller.appspot.com/bug?extid=6fb78d577e89e69602f9
<2> 5167    Yes   INFO: task hung in synchronize_rcu (4)
                  https://syzkaller.appspot.com/bug?extid=222aa26d0a5dbc2e84fe
<3> 193     Yes   kernel panic: kernel: panic_on_warn set ... (3)
                  https://syzkaller.appspot.com/bug?extid=fe5ea83cdd7fc263f452
<4> 57      No    possible deadlock in rfcomm_run
                  https://syzkaller.appspot.com/bug?extid=0adf2aef8ca78b84c4df

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
