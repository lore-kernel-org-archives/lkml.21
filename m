Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967056;
	b=CXkFH2XGMAa8T4KFKJTL3007OOc84moQv+yIN/I6lzWVYzLM2GaCle6pJkBxexrK+TIG
	 ma9T1r6np2Ccw00ER8ozD0BvpYnwELiX/ffoP5WFawloI5yY795hVp1xDngdo8pAgI7aj
	 ekR2pCAPyRRARTO0LgZR3quJGdFCJ5aLKx3u6R2gnbGvPHJYZYc+Qn6857hBZ2lNHzoAD
	 x1MGkPdwmkzc17QGCBY+D8fj5UeLppJUx59jNTRhG7rcmNVfqwLHelayIc+8qnpwvO320
	 tDQevYVtJ1Cw1cqnfhZQvNfdeinEno9AGx2CVNPDLN4+dJY4/bWKqcU1pbNwl/NR++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NyFlyJrbC6ExIactRDnxD/4ZPJ/J0zh/Me6msGMUzws=;
	b=0NyPmZF43JPhQKK+4YB7KBQe9B4UNMtT+7RyCppsEivU4I8lxveQ73BKqx1c4J1Gkz38
	 8Lf7xjp4wAWozq50UZP5adSkCIP9TAdQd+Q2Rso4zNwxRE8/ImHC0tvW3gpq9k0xI2S5h
	 T/deiuhAucF/uQNNOBsUOG2U+7OYmI4xR+yj1/DuuVMkuntq0mPJWer5IugIgAfr9Vrsk
	 YCudh/EsU/SYaomq1GvYzXB0VIrwEYpFZUnNX8g0fOGabNAEAfOS0Gdjdtu5bBkZcnGGK
	 sh+KyNXuXTpQW1q6Z4+wtvXWapzWA4U7BrXv1QNfi3+UfDCZpE2FQdPcNIsqtppEnGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=KuqJR+WT;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BAA606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BAA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=KuqJR+WT
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so3207205e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796967055; x=1797571855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NyFlyJrbC6ExIactRDnxD/4ZPJ/J0zh/Me6msGMUzws=;
        b=KuqJR+WTIzwoSUHeKW8dW4Fq2TAaXcEncZHunwb0b33tL45ZUdwrUWlfhqqyGhe+Ec
         qsBYY/TTVgKaORSVCvvpejMYWHkvMc9TReRqtpCftrnz0Ucq/7nHIfu0OmWRSSPOf7LD
         aEEaPlOj4Pa+2qNY3+idm84D/0YEYUwHx/AwFd8PEWpMCCyQjSwaHIkCPWsdkFsYDjhp
         yIwCLaRpW6/GN46UTJzJCK+VlZBFASLNbPe34WFaVGjzx4IYcOUds96Iw+kAyL09AZY+
         BuH8LDqKybv5M9QpZelAm40BSSeAmV8HQOVHEfiOEhruNCY5yeSK4g5tEXPpPB0WdiTJ
         w+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967055; x=1797571855;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyFlyJrbC6ExIactRDnxD/4ZPJ/J0zh/Me6msGMUzws=;
        b=1EcVaxHgpD6daUpULop3Ikge4t7Pp57Ci1+hlULn8Sw4OjIUoy+l8Zy3F/KzDPC4/N
         3/D3wLmyA4T7GbNsrsvIa9bgyNPdpx0k3IEaPgkRSmyunRufqiJux6hNjd0iKh6/czHb
         PR/4pk7C4yQqRQ5Q7WrQCd29FnU3gKF0MWIcCP/70Sb5Y3/QBIBKHdwxonqABDtuRZ8e
         BNEo4iN3RQWG9iuEO2pnXZlvLu4B4vpLSpgPTGQHeA4UCGGFiHiMqrLvQvL/zHZVIW5v
         vUeHg4O1f3RZa77muZxY2MLD5R7UUbZDsop2G2A5bSkDmPVaODF57E/lB7LFsxC9d9yI
         mbmg==
X-Forwarded-Encrypted: i=1; AL+hErFlmWEP1ajD3Ns+7TPvncI2TUACf67VKtwup/90tL1ugTL7WVStF38G4KfEUpDK/EEb2k1Hpf2z0aQTJ3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fz5alG+Vx+mo814VTU4ytCEdRwGFGLTiM5yk59Fe50BZN1paz
	q9opzFGGZCHZFQbKhpIxT0/xllSNKwinz0YOK724z4CKlaaymzgLVTw=
X-Gm-Gg: AZFdTZdGgVz7dGaAMUFpA3tc9oL2eLOuTQClcBILOcu/01+qRonZlB/6f6eiGvXGcwF
	zm14Dv8UBC4Fy7OF9LUF4dUpCeTit10gmb8DjghYij/lrh8CyHYRIKf8itZsyQ3abYjlbokWxe9
	sYXtpr1xUU6tsU31H3DrtNyReHQiG1DCYPH/b2mGu2aLHz+V0lMNR7VjhjXaFCHPvIKlVFvivLq
	9AB0Hdh/jU57Es9abY9XJvx9E0nNNAVrsNIxUrvaxqdxSmjIyzsw39EfDmG3Gqq2Z0ZupoSoz0p
	268BOEcUtNqimBC/e8lB4UFyUH9C6uKKe9eH4gH/cx4F/igyQA4eyc4QYlZ28wgsyKJnLjc2ujL
	jTltUaWh+bWTUn+QpgueRifACyGVjE2vnZd8fBpqBUwB/8vbIqb95NN4WSHneuFA7APKrpdk9po
	0HWuL0rFHdpOMXO1rJ5hl+96OkbicX9CHDiIXXHnfou4yPisHGwQaIUYQEc2IBk6X7QiDWJi1SA
	LJtVAZ3BdXfny6mdLHqpOc2VyTNcr6n6xA1JBieaZBVMviIC23REzXziKC2crJv6ymSV+PvKWJI
	v3Qk2O3aNbLw+/48TamVkddMa/M5HcMPwax8E7hnEjX+J0H7wa2ggfUFATyTnuHNIZ2eV1qCXiB
	FEpOF
X-Received: by 2002:a05:600d:d:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc279c5cffmr23068425e9.3.1796967054731;
        Thu, 10 Dec 2026 21:30:54 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm22484425e9.10.2026.12.10.21.30.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:30:54 -0800 (PST)
Message-ID: <bd5a6874-c472-43fa-9b15-b45e211fcf12@googlemail.com>
Date: Fri, 11 Dec 2026 06:30:53 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134031.977578958@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:31 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and seems to work on my 2-socket Ivy Bridge Xeon E5-2697v2 server, BUT see below...

Tested-by: Peter Schneider <pschneider1968@googlemail.com>

The same as in 6.6.165-rc1 and 6.12.122-rc1 applies for 6.18.68-rc1, too: 
I don't see the build error in `fs/nfs/nfs4proc.c` that Brett and Miguel reported, but in my .config I have:

CONFIG_NFS_FS=m
CONFIG_NFS_V2=m
CONFIG_NFS_V3=m
CONFIG_NFS_V3_ACL=y
CONFIG_NFS_V4=m
CONFIG_NFS_SWAP=y
CONFIG_NFS_V4_1=y
CONFIG_NFS_V4_2=y

which might explain why I'm not seeing this.


Additionally, I'm seeing a new warning message:

[    7.691437] ------------[ cut here ]------------
[    7.691442] WARNING: CPU: 22 PID: 479 at fs/libfs.c:495 offset_readdir+0x1ae/0x1d0
[    7.691453] Modules linked in: i2c_smbus lpc_ich dca wmi
[    7.691465] CPU: 22 UID: 0 PID: 479 Comm: (udev-worker) Not tainted 6.18.68-rc1+ #1 PREEMPT(voluntary)
[    7.691470] Hardware name: ASUSTeK COMPUTER INC. Z9PE-D16 Series/Z9PE-D16 Series, BIOS 5601 06/11/2015
[    7.691474] RIP: 0010:offset_readdir+0x1ae/0x1d0
[    7.691479] Code: c1 2e e8 f5 75 ce 00 84 c0 0f 84 ae fe ff ff be 03 00 00 00 4c 89 ef e8 b0 78 ca 00 48 89 c3 48 85 
c0 74 0a f6 40 03 08 75 9b <0f> 0b eb 97 49 c7 44 24 08 ff ff ff 7f e9 81 fe ff ff e8 6b 41 cd
[    7.691483] RSP: 0018:ffffce9dce677b68 EFLAGS: 00010246
[    7.691488] RAX: ffff8b1b8c5738c0 RBX: ffff8b1b8c5738c0 RCX: 0000000000000000
[    7.691491] RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
[    7.691493] RBP: ffffce9dce677be8 R08: 0000000000000000 R09: 0000000000000000
[    7.691496] R10: 0000000000000000 R11: 0000000000000000 R12: ffffce9dce677c30
[    7.691498] R13: ffffce9dce677b68 R14: ffff8b1b8a3af030 R15: ffff8b1b8a3aef98
[    7.691500] FS:  00007cd7e4551980(0000) GS:ffff8b3b5b460000(0000) knlGS:0000000000000000
[    7.691502] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[    7.691504] CR2: 00005d7240357178 CR3: 000000208b902002 CR4: 00000000001706f0
[    7.691506] Call Trace:
[    7.691509]  <TASK>
[    7.691513]  iterate_dir+0xbe/0x240
[    7.691517]  __x64_sys_getdents64+0x76/0x110
[    7.691520]  ? __pfx_filldir64+0x10/0x10
[    7.691523]  x64_sys_call+0x1cf7/0x2350
[    7.691527]  do_syscall_64+0x82/0x7c0
[    7.691530]  ? __lruvec_stat_mod_folio+0x8c/0xf0
[    7.691534]  ? set_ptes.isra.0+0x3b/0x90
[    7.691538]  ? do_anonymous_page+0x106/0x990
[    7.691541]  ? ___pte_offset_map+0x1c/0x180
[    7.691545]  ? __handle_mm_fault+0xb55/0x1040
[    7.691550]  ? count_memcg_events+0xd7/0x1a0
[    7.691553]  ? handle_mm_fault+0x26c/0x380
[    7.691557]  ? do_user_addr_fault+0x2f8/0x860
[    7.691563]  ? irqentry_exit_to_user_mode+0x2e/0x320
[    7.691567]  ? irqentry_exit+0x43/0x50
[    7.691570]  ? exc_page_fault+0x90/0x1b0
[    7.691572]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[    7.691575] RIP: 0033:0x7cd7e50864a3
[    7.691578] Code: 8b 05 71 89 10 00 64 c7 00 16 00 00 00 31 c0 eb 9e e8 51 04 04 00 90 b8 ff ff ff 7f 48 39 c2 48 0f 
47 d0 b8 d9 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 05 c3 0f 1f 40 00 48 8b 15 39 89 10 00 f7 d8
[    7.691580] RSP: 002b:00007fffa6273178 EFLAGS: 00000293 ORIG_RAX: 00000000000000d9
[    7.691583] RAX: ffffffffffffffda RBX: 00005d724034f140 RCX: 00007cd7e50864a3
[    7.691584] RDX: 0000000000008000 RSI: 00005d724034f170 RDI: 0000000000000030
[    7.691586] RBP: 00005d724034f170 R08: 00007cd7e518fac0 R09: 0000000000000001
[    7.691587] R10: 0000000000000000 R11: 0000000000000293 R12: 00005d724034f144
[    7.691589] R13: fffffffffffffe90 R14: 0000000000000000 R15: 0000000000000000
[    7.691591]  </TASK>
[    7.691593] ---[ end trace 0000000000000000 ]---



Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
