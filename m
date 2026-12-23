Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012490;
	b=aILNB8SJJnZnMWSI83cQX4lvV6GzO4YlmEJO+Nz3Gq/FWE9UxPdV3jJFS/tjixGZ1Xma
	 E6fFZmijvWE+0JtrzLCsjI/FuMmtqnu9rqaoknSx7Ip1E6ryksiwm8LRbVbCD4lIw1lKl
	 02dISdlqxf6gDte9u3DHgpPxSmowJB0Mbek8FB4LCsV76pOan+Sukxn1AoQANQZi5Hylz
	 845nduFBaYMIP34ereiu9WyiVYV5egRvoWkp5CCAqpunbpUpMdR3L6sUphNou709InyNP
	 RJqrYiEili0KCL/kun8gs5RO6tBqYMvm0gbeLIvR5kXtiTqdo9N4H18boNsPf1E13PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
	b=Qh3GpNELBFq65p5GxuociYXempAyymVCBriK5fvyujbN3XxgvzTcAfSW7nsFC6tY133D
	 gXKy9LgjoefbHdFse52gtzovEaEyVW679OgQjacZHjhvHkKk4LFc43Y9djou20DqXlayE
	 mL61mVBAuh8b39Zic6Mj1WS+yECzDj3p1QIWnJvUz9FZjQmVBX5jILEiZYVNb1sErSQwX
	 pI0POS8sjNJJm778WCxfY7EKwi3ao6h/7kWah4GVxQ8IvcdZzAMXTDdd9kBkiuVTUOm6D
	 vwwnRvsnzvtGNq6HPcoaBpe4ymOE4IxctrLpDHxpzWntF9TVoDnwrZE5eHpJSBEcF6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8E2Hpi6;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9C3606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D9C3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8E2Hpi6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab327ff1bso997523eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012489; x=1798617289; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
        b=u8E2Hpi61UMuFQmZThqQ1sDxlhOX4uRdYhUrh9zE7igQx0V+D3ZYuXYhCS/KeqXlGY
         EeXUnLCakij6/gDevfV+7jPgOVF7VarrSf9xCI+cYKOr5Ug1yUN4E/j0jAm5wAYixAD5
         dat3SR+uwWijG3mf/UbGnVlOaLXjax2q7oxWzNiRO3EitJFp5VqpTRwQ34wsyj8FTk5q
         Q0aVErbeDB7RsfPwpUq9dU+uykKon2R/R8Twdj3vkoZGVFcPvGMQVnTNn+dBlZs2gKvl
         RvDSbwwmp+oS5leV42GYjOLVAAeGAQg9D8XN4l6LRHAh8ZE97AIl2vQtrBWd+K1DGsyZ
         8fmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012489; x=1798617289;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
        b=YGDo+HZvL+I9QVrUy5GnSjqDt+7B0JozOiBJPUnA/u3z0gcTlYXR6rd5G1KHnn8vR6
         OvOJeONra3y7gxSpzcubkL4MbZpM7MC5shLxQF7sefG/P5kdI+IIUMT3ma9CdNf5U4gf
         xMnqr+GuVmgkevrXdb8pXqni7f5w1Sp7qYmJZUIOdS47vj6rHxoXMNuzAI9344n+W4pI
         gxAOz8XYJDLEsFPmXYoY4ZD7F+qeApjUjt7rkNX5AmEP0KLGUFvqxtK2c1GE61mI/7UJ
         lBoqnpnoaXQAqD6/Nv/L2ouKfoDeGYhoeKY5ykZeqH4psfhkTFtN0344pVHhnmsxLqr3
         70ZQ==
X-Forwarded-Encrypted: i=1; AL+hErG1oiGbJmMJze4Q7J9dwb6Nf77jeNT+QNhwguA/LoKlIXIwGCV5T/raWgSyBPA0wp/Pokz2TT0AATPHKaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSvu8sjVEBtHuHGSN17nbZrC//dsI3FaxfMsOOoTIPB2BDZp0K
	6IMJAEild/bHFBSj6xuEiXAXs2t9EhLqRdZXJauHk/zVSy2Ldzr+rxAM
X-Gm-Gg: AZFdTZfWmDkRuqoPIggOSg8J9EOx/tLaMP/VGfuG9rI23QmiE1jjr3npfsumeBUSgQN
	/RSexARnHdgHxdws5PiTg/omPTvysP9J6kTx1US9lcT2Ps0q2T8PI2VC6uZE8AtPgsK9qIFkg4a
	whuYtSJ1nrgPEs3N5a+r4FTyGRXHALGBwo3WJJeOtAUpBxtLydvTTBsw+2LjFgfrtIp4SS8ExlO
	ullwg392cAtHYQ/boVuZH/gYQCV8u8GvQquBiHDIGppiqREtTLG/modeAXsj7/Wn8QmpsSkGSJS
	ersySYEddtHLNhfROFaFELu8p3yb/gW22uF2hfgbO9seyx0pxcR44XB/zcBc47Dq2NZLAq1/Loy
	/fhQrfYwj2vjf3I6bVQKkbEIPtqaULJEV2/+UtyHVxpswBIronZVmObm3z/1T8V/sXH+O8AoZi8
	bnedjsrwath7kuV2U8VxZ+Uakj8SxW9ClKu2hT1ozJ7PzRnKZg3xhIUgKwPtnzKj67T8nLyRVjs
	ZzQLgEGPkFhAlLfW5nvC8k82RTrp1jW6CvY/Gtkd/HVIQtEIFk2SQ2kYKZo6m/r4C1gDTUQtJ1J
	eX32JkPbmbFhAW8eMewghz+tYI7bs/4ESSlyVAWhnZGoNTb6RoVGLOblKHJnvg==
X-Received: by 2002:a05:693c:88d1:10b0:38a:33af:4895 with SMTP id 5a478bee46e88-38ad4b0099dmr5690079eec.13.1798012489110;
        Tue, 22 Dec 2026 23:54:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm13485934eec.3.2026.12.22.23.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:54:48 -0800 (PST)
Subject: [PATCH iwl-net] fm10k: Remove the debugfs directory when probe fails
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Duyck <alexander.h.duyck@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:54:42 +0000
Message-ID: <179801248220.3137227.1308781710084095384@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

fm10k_probe() creates the per-interface debugfs directory with
fm10k_dbg_intfc_init() before fm10k_init_queueing_scheme(). If a later
step fails (fm10k_init_queueing_scheme(), fm10k_mbx_request_irq(),
fm10k_hw_ready() or register_netdev()), the error labels never call
fm10k_dbg_intfc_exit(). Only fm10k_remove() does, and it does not run after
a failed probe.

The directory named after the PCI device stays in debugfs, and the pointer
to it is lost when free_netdev() frees the private area. A later probe of
the same device can then fail to create its directory.

Call fm10k_dbg_intfc_exit() in err_sw_init, which every failing step after
the debugfs creation reaches. When fm10k_sw_init() fails, dbg_intfc is
still NULL and the call does nothing. The order matches fm10k_remove().

Fixes: 7461fd913afe ("fm10k: Add support for debugfs")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    fm10k_probe() drivers/net/ethernet/intel/fm10k/fm10k_pci.c:2156
      fm10k_dbg_intfc_init(); :2173 fm10k_hw_ready() or :2177 register_netdev()
      fails -> err_register -> . -> free_netdev(), no fm10k_dbg_intfc_exit().
      Trigger: any of those failures at probe, which is rare. The effect is a
      stale debugfs directory only.
    
    Similar fixes:
      500d0df5b4b2 ice: Fix debugfs with devlink reload  (debugfs entries of a device were not removed on a teardown path)
      fm10k_remove() in the same file calls fm10k_dbg_intfc_exit() after fm10k_clear_queueing_scheme().
    
    Not done: no reproducer was written; the fix was not run on hardware.
    
    Threat model: regular bug. A leak on an error path of probe/init; it needs a
    failed probe or a broken firmware/device tree, with no memory corruption.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/intel/fm10k/fm10k_pci.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/fm10k/fm10k_pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
index afe939f8f4ef..79975b65b4f6 100644
--- a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
+++ b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
@@ -2216,6 +2216,7 @@ static int fm10k_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 err_mbx_interrupt:
 	fm10k_clear_queueing_scheme(interface);
 err_sw_init:
+	fm10k_dbg_intfc_exit(interface);
 	if (interface->sw_addr)
 		iounmap(interface->sw_addr);
 	iounmap(interface->uc_addr);
-- 
2.43.0

