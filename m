Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786014;
	b=vxiccKbbnz0xe7lg658KrSMnEQCZVgYMggQK6yTbWL8bjgOcZitxYugYJJgrPI8gmiOz
	 Cte8t+8Uh5UwGZEI/KM/HJncmTrPQyVkzXW6BWS0ihtz/ZMstkKxvIpLtoIUIPIFD4PBM
	 kl/KipFgcjhW0FTFG43pdFsSegwPRk8LEL6at8OhELHhaY2Bm9zkSByTSQu+o1jA6dY3N
	 c4vbmGZqrMVaXzzSUA6Z3XMmoNjUEWuovbwj+F9iuLULRKS4NbWom4g2Xh7uESgtgyItU
	 VLjeghQGb5p8uz6qhvsQ1M52AGSrmhzWvV5SWwZo74g0yoK35AkIVCxdbjlCHSh4oLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V0uo9qsvw4d3sGI/3lC8q/KhSnMD1jD7MppCsfRrG0k=;
	b=NWr2TiI/wSD48QuQ4JE7JcQM6DOnldJYsSn/QGmxStA/9lbpmboIIGBpSIuNRfK/wwIv
	 XunO9Fn0WOGZnHrVddQv5TlPPfRK0B88HGRiqu7Yrs+os6FBj//Y2EbkLy0XNRHdaO8RM
	 yp8ARSrZln5d9jquynN/N++egSud81Aj+YT9QLra6OcjiD3iAb9AgQ4eQkI+zsWhVH+Ta
	 v+OW/fUk+Ylt6HgzDQ3lMZxtlz5xxTUSsJ3/G8H8+JBftS3IWe5lgEJUInxvp/zvfNwqP
	 Go54gHBi/FN8k+5jfvuzU+yMHantxTZitbzRdOzCimQBtvxwrRFz9AFquE9yVebT2NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/6cN92c";
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EE3606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82EE3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/6cN92c
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-50b4d20c635so2478123fac.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786013; x=1798390813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0uo9qsvw4d3sGI/3lC8q/KhSnMD1jD7MppCsfRrG0k=;
        b=x/6cN92cXnQiEI1DEc8yATIqk0be/ctcxMAcneY66Q14U+2aP2W4sVs4z2BqqGS4Sb
         ZQYaRY+ztEfHoVxpdpkcj4eKJpFHb6zLzGkdLDyJqWTHlHUfDWNwex5BwwJo2q195zSa
         cFNLbQiIb3ZIqMjkRWl9O1oFWTcNTC6rZn63qOm3yM92eBemQv+dQYOEAK904+WvJS/O
         CxTF66wuyEk1j4H3fmYZLXi1LrGRcbyi5FTj2Wgf4fwxw89iS/LEPTpM9nW9Z9D1qwDt
         bk4LO8viFRpys9QLqq/A8SwU3sa6B2M0yr71RLeUeNsAgqNN4iswQiteBalMs2qFRKqr
         /P6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786013; x=1798390813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0uo9qsvw4d3sGI/3lC8q/KhSnMD1jD7MppCsfRrG0k=;
        b=ZI/byAbPRNdr9gXGRPvso/JWNXsSzqIRc2SmK2LJCaanswU2WrowxHEgqdr3V6RNT2
         CmuY356g58VfOJpfGFRi6gs34xmdTYxAqBhkx9VLqYG/Bd/JUrbre0TbYGErTrf7iZas
         ZrnvRlZkll+ZdMi1osnH3S0cO+4Kd6SCb/0ryqDivAb0BCplnmJoxeK3gl8fbD3q+20h
         JXvg4eQ0UCEpt4JMZtNPIBgun8IeOZ1MSUwM2TvTQNB2ijn8zFo/dOwsqZQOaSbtPPwB
         pxktoCvMGZXAOHWssmUbnNPO5oBnT4llfIK0xNa+GD6yyMaHa4OVU1rNohTzqLQ7oGc+
         OycA==
X-Forwarded-Encrypted: i=1; AL+hErFVco3IAp+7ciwyHYk5ur/4UN2Pd9kJEiCTzm4aEDtsC+ACFynp+yzFQqV6EuM5zszk6kWsbyPcJN0CYes=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNfKxJqD5Z+c/MBsXJKKqt7oclH3Cx7GrrhZHN4Hh+I513ECgN
	bgtQUPKsusemgjlcWGMHH2+6XkMWucK7ZlnNSFjvRVwUKTz9XeizS9h9
X-Gm-Gg: AZFdTZfn6l3fUJlTzpz9/Msy3/vShdwOeMydBsP2m10+xkg0SKyBKUa5k0SB8gtXeRo
	O4FmArrYh1UR6RFvh1ajWr0J392K5Zt0gU+5BayIrpH2IEQJNvaNx4AQti3DX9gI/wE3J31+E+H
	+3548eyvcoy8+Vmbv5Jzn69pVko/McQ3+LfT9MIllISP5LN2erRU/hGwIY7fkmPB+Wfm642aVx3
	shvDme0VW0CpQuOBmScea+0wnO0v1hwNXSLC6+EolaZpQAGGxuSEhmN5tIEzkHekoEiS2jQnyL1
	LWt+wrCTKbvcaC/ckKXat9S9wMvFWci3h8MBsxrrbHvnsgwWgmtp+LSbE7rNNifWzRz6uAny3kY
	rO8Sq6sUnYb27rozBrs6wMibSewdKYYcKQ0xVhkihGGKpiRYXWWV469dUQ/GNy5O+VTm38eaIq4
	/Kc3FVOLxbBNLIS/1EtT+71L8jrw8UWgMC/JUrn1ehGDKJ8AQ1AyEoTEyZ8fOkBPc14ymJhAViD
	UiSNgoQt84jy7irBrtkrTepFIYEvm1KWHeRz98kHQWwk2mKVomZmY1ICf2ck+/Um6rLEY2UlmAo
	AgjZMIInDYlroBkq2mckAX8HmHiB6UwC1PIfAkx9WH6SjCNJw7L0VQ+g220tCJlIOkr5SrNLUi9
	Q6EjkZ2F30Zv3aOzvuXGoEyQEp1IULDYjtABLqUk=
X-Received: by 2002:a05:6870:c26b:b0:4bc:b65:20c1 with SMTP id 586e51a60fabf-5121c447ccbmr4062127fac.40.1797786013104;
        Sun, 20 Dec 2026 09:00:13 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5159a1fa9aasm1136041fac.12.2026.12.20.09.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:12 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Naveen Mamindlapalli <naveenm@marvell.com>,
	Hariprasad Kelam <hkelam@marvell.com>,
	Tomasz Duszynski <tduszynski@marvell.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] octeontx2-pf: Fix unlock of unheld mbox lock in VF VLAN setting
Date: Sun, 20 Dec 2026 17:00:06 +0000
Message-ID: <20261220170006.3834318-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When both the requested VLAN and the VF's current VLAN are 0,
otx2_do_set_vf_vlan() jumps to the out label before it takes
pf->mbox.lock. The out label then calls mutex_unlock() on the mailbox
lock, which this task does not hold.

This path is reached from a plain "ip link set <pf> vf <n> vlan 0" on a
VF that has no VLAN configured, which is also the default state. With
mutex debugging this triggers a warning. Without it, the unlock can
release the lock while another task holds it and break the
serialization of mailbox messages to the AF.

There is nothing to do in this case (config->vlan is already 0), so
return 0 directly.

This was found with an experimental script that looks for error gotos
whose cleanup chain releases something the function has not acquired
yet. We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I have no OcteonTX2 hardware, so the path was exercised in a QEMU
guest on v7.4-rc7-58-gdb76e4b3b62c with lockdep, by a test module that
calls otx2_set_vf_vlan() with VLAN 0 on a hand-built PF with one VF
that has no VLAN:

  WARNING: bad unlock balance detected!
  insmod/76 is trying to release lock (&pf->mbox.lock) at:
  otx2_set_vf_vlan+0x2e9/0x4b0 [rvu_nicpf]
  but there are no more locks to release!

When another task holds pf->mbox.lock during the call, the mutex is
unlocked afterwards although that task is still in its critical
section. With this patch neither happens. Not tested on real hardware,
and no selftests run.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: f0c2982aaf98 ("octeontx2-pf: Add support for SR-IOV management functions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
index cb602a4adcfb..0ae9749a8d8b 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
@@ -2691,7 +2691,7 @@ static int otx2_do_set_vf_vlan(struct otx2_nic *pf, int vf, u16 vlan, u8 qos,
 	config = &pf->vf_configs[vf];
 
 	if (!vlan && !config->vlan)
-		goto out;
+		return 0;
 
 	mutex_lock(&pf->mbox.lock);
 

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

