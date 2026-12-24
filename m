Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106927;
	b=JIE2Z3zxq9Hlii5TcXZAFGjANMP5+DJV2C5s9NXSMau0gAUX72S+1V6YaKTkFGLgJ8St
	 0O8gi5ijgvN6yLnoc9XlSvKEooz291O5OVuX+c/h2Ji6rnMkfcVEhgR3liK/PxrlTqobH
	 05r9FXMdHSzn7sBB3aQvYbZeuBM9EcN2NvWEEW5+CDBXOcbuGarZqfVGJnhoETTrFQzrg
	 Q4uS/4HnxzRTUg6U2p3t60bo9EDVVgIx1ZTztySdxwOwxuJ0LTUXuLaddxsY9oLSsFn7T
	 S/SOOkpxsmOrSGksg4ZxP2XbMpizgVs4n5Ga1uWZEd44AjjM+7xRBsaplg0l65+yFvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106927;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=TbeGX6a/I8uP1S4C8lM98fuR3FREgjoH7kj26HCP2qc=;
	b=2oQ1gbvC3WJKY8Pf/EMg476MLH/0S4RkEmCfmxNhdqnThgFY8aoa4eUxNnFFhfAm5VIJ
	 +JzWoqj2u4kvOXaTWfgwlzorQB+fgVRIjgg0AxABBUE0oR/ehhtFc1AqCTQDIGxxCN0Mm
	 keXik0vVA0je5oMGs9tErEKw6lC6NvOCkmkXtTIj0IxAP9s1kHWcxkBIai1rxSyW2Zi/5
	 aAchAuHPwqLVkLupnZHowt+QXHq+uEyz3USaW0ppoPlLX74BxO0KnzBFJsYtzZfFP0BmW
	 9l8PsCEWiYZs3BKnaKNxXR+LWDe1YlwNGniY/n4rsyEwwNTHvFC8AtpegA5YAhkFK7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FB0606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FB0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4eb0b989f0eso2812754b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:08:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106926; x=1798711726;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :in-reply-to:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TbeGX6a/I8uP1S4C8lM98fuR3FREgjoH7kj26HCP2qc=;
        b=W0AKPxh0l0qTrD+ZFcdkIZ6GzmzX8z0J+BNzQX8taETPdCTYOlCaBcRgqWaqMNGBX/
         BFU4DNXs6hTpylg3b01PIX9Ey9uawTnpZuRGk0e8/Nf/DMGDQb5G6qMbeRDAFlFX2Kq2
         yUqUv1+cDiW6NCEb8Qo/nJRaTWpPyn/nxuo21qFEYUcqGSpjXCcNpT7nabQMC9IkKP49
         BAHC9+KtJISFcayHy1ANac+DdBBbTCoFsj5CxMfXG8dtW7XLbAIFhG45xsSFAYy7w52+
         uC5snIMEbLF50Y3c+lHhWgPuG8zGMsRtIOX33JHzZsxc60Qjo9DPaQ0W39CnNNT8Gd/Z
         awpg==
X-Forwarded-Encrypted: i=1; AL+hErHsG28Qvu+bP1Q4Mglmgkq9/W7oS3QckCgM63SeNmE2pWNHzuwZIahqeMyi80HoQtdTTitL+81w10TmdxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIb9wNROL+6eQBv+DNoksi+Rv1KaYc14Do+DH7r+P4jLLNgaXZ
	MJ/xfxAXyLDZBQR2tDmX9KWBE6WDYFmk90k38kQzKy3Xpoul2cZi9qsoPt/GzMhoTffMuYS72WL
	ir8bd2C87QwWOW8pF8JrN6xyd/uL4TIs2K7YTNoXk+7LXDXJNUO+wgTe8b9A=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c232:b0:4dd:f8bb:e1bd with SMTP id
 5614622812f47-5892cc7a799mr5931260b6e.13.1798106926208; Thu, 24 Dec 2026
 02:08:46 -0800 (PST)
Date: Thu, 24 Dec 2026 02:08:46 -0800
In-Reply-To: <6b2cad19.eb87b31e.378437.0018.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cef2e.ae0c2b3a.1ce7c2.0016.GAE@google.com>
Subject: Re: [syzbot] [cifs?] KMSAN: uninit-value in SMB2_negotiate
From: syzbot <syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com>
To: bharathsm@microsoft.com, linkinjeon@kernel.org, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pc@manguebit.org, pshilov@microsoft.com, 
	ronniesahlberg@gmail.com, samba-technical@lists.samba.org, 
	sprasad@microsoft.com, syzkaller-bugs@googlegroups.com, tom@talpey.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot has found a reproducer for the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:.=
.
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/li=
nux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=3D141ffe4b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=3Dee68e8ce9c27df02a=
299
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D165241ff980000

The issue was bisected by AI to:

commit da502f7df03d2d0b416775f92ae022f3f82bedd5
Author: Pavel Shilovsky <pshilov@microsoft.com>
Date:   Tue Oct 25 18:38:47 2016 +0000

    CIFS: Make SendReceive2() takes resp iov

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D8fad310e-7de8-40f=
a-8702-871bb754f741

AI-generated root cause summary:
In SMB2_negotiate() (fs/smb/client/smb2pdu.c), the local variable `rsp_iov`
(line 1154) is declared without initialization. On error paths where
`cifs_send_recv()` / `compound_send_recv()` returns non-zero with `num_proc=
essed
=3D=3D 0` (leaving `resp_iov[0]` untouched while setting `resp_buf_type[0] =
=3D
CIFS_NO_BUFFER`), SMB2_negotiate() still unconditionally reads
`rsp_iov.iov_base` into `rsp` (line 1235) before checking `rc`, jumps to
`neg_exit` (lines 1242/1244), and passes the uninitialized `rsp` argument t=
o the
non-inlined `free_rsp_buf(resp_buftype, rsp)` (line 1394). With
`CONFIG_KMSAN_CHECK_PARAM_RETVAL=3Dy`, passing this uninitialized value tri=
ggers
the KMSAN uninit-value report.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3Dee68e8ce9=
c27df02a299

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: da502f7df03d ("CIFS: Make SendReceive2() takes resp iov")

CIFS: No dialect specified on mount. Default has changed to a more secure d=
ialect, SMB2.1 or later (e.g. SMB3.1.1), from CIFS (SMB1). To use the less =
secure SMB1 dialect to access old servers which do not support SMB3.1.1 (or=
 even SMB3 or SMB2.1) specify vers=3D1.0 o
CIFS: No dialect specified on mount. Default has changed to a more secure d=
ialect, SMB2.1 or later (e.g. SMB3.1.1), from CIFS (SMB1). To use the less =
secure SMB1 dialect to access old servers which do not support SMB3.1.1 (or=
 even SMB3 or SMB2.1) specify vers=3D1.0 on mount.
CIFS: Attempting to mount //127.0.0.1/share
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
BUG: KMSAN: uninit-value in SMB2_negotiate+0x3811/0x3d00 fs/smb/client/smb2=
pdu.c:1394
 SMB2_negotiate+0x3811/0x3d00 fs/smb/client/smb2pdu.c:1394
 smb2_negotiate+0x76/0x90 fs/smb/client/smb2ops.c:483
 cifs_negotiate_protocol+0x33e/0x840 fs/smb/client/connect.c:4143
 cifs_get_smb_ses+0x1771/0x3800 fs/smb/client/connect.c:2543
 cifs_mount_get_session+0x187/0x7f0 fs/smb/client/connect.c:3670
 get_session fs/smb/client/dfs.c:71 [inline]
 dfs_mount_share+0x339/0xfc0 fs/smb/client/dfs.c:352
 cifs_mount+0xa0/0x1420 fs/smb/client/connect.c:3952
 cifs_smb3_do_mount+0x542/0xd90 fs/smb/client/cifsfs.c:1133
 smb3_get_tree_common fs/smb/client/fs_context.c:897 [inline]
 smb3_get_tree+0x6dd/0x890 fs/smb/client/fs_context.c:917
 vfs_get_tree+0xae/0x5d0 fs/super.c:2171
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount+0x88a/0x1a60 fs/namespace.c:4170
 path_mount+0x7a2/0x2150 fs/namespace.c:4521
 do_mount fs/namespace.c:4534 [inline]
 __do_sys_mount fs/namespace.c:4761 [inline]
 __se_sys_mount+0x704/0x7f0 fs/namespace.c:4738
 __x64_sys_mount+0xed/0x180 fs/namespace.c:4738
 x64_sys_call+0xe65/0x3350 arch/x86/include/generated/asm/syscalls_64.h:166
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Local variable rsp_iov created at:
 SMB2_negotiate+0x96/0x3d00 fs/smb/client/smb2pdu.c:1154
 smb2_negotiate+0x76/0x90 fs/smb/client/smb2ops.c:483

CPU: 1 UID: 0 PID: 6137 Comm: syz-executor286 Not tainted syzkaller #0 PREE=
MPT(lazy)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
