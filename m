Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972365;
	b=LEqQIUkuyaUEkrpjLW9qWDrK6wjuXyKVOOxM7wzyEQA/UUXL+kHIWXFDyojXTx6u6LVZ
	 GCwM4O0t3CvwEGwkuoH+4GAJaLYjxw8dO0XJUgg/XsZhvMDd5ex2L2uVFq41yUrCzoGdZ
	 Xfe/A6pyl/m1FYCN6IZ0hckxMhVbju/rxrTDj5B1NLWNMYOep/fcaSkskyZinMMqwT9WY
	 7YOQumRyCdCCiTTbM3J6fyUM6ExG61Vxp8zJ/CUtzsEPopZU/GGSSnw50ZOALVuP6huj8
	 ZCC0TRgRkqrxwnstrG9GiVI3EW6Eohjy92ZY95UmZyV+lN/WXeoGLNxvzV3UH8wc3KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7wdX1UScd6/UlfSB3bcXz5Ub1v+LTB0ZPGVLujB74Y0=;
	b=ojQ7XiiPzGLF2iKMFUjubPzQexqVVFbsjjvrG1LJ/v0qqNBumqRGWrbsCcAyshP6sjaI
	 +Zrfs6KebEi+vsJE2ZLjMkzc0/tpfElGMjmhktSF3gxm9VFB0XUwLA1VT+gHUVMBT1p8k
	 MDblxS+EqSRDXGfuJk2GsLSEcRoqL4CE4dlnq5OBxRybPQ9QpsFIRt0mF3IHWXNnHkJRJ
	 0C6jPdNkYfG1ixnpV47Qtqa95EHTTPts/emtzGRCQsah+AKlh0N44vVdjOCZ1CewOUuvr
	 xEpxtRa8iDpX8RR4AvhQcIbjfGbY773JIlECyOqwmn3eVeRZPbY6+m6+WYDTGiw5i1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHY3zadA;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33187606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33187606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHY3zadA
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f59f770a06so7461145ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972364; x=1798577164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7wdX1UScd6/UlfSB3bcXz5Ub1v+LTB0ZPGVLujB74Y0=;
        b=EHY3zadAbElIBW+ZWveiEsy7USdoZBmDWi8FO/b7ue/i+tm9BEujRjgakvBaMQnQL+
         Wr8tKKzXneCGWv1oWo337gEilKOI7NGm9U9mMHk5xGOKcp/fvxMgqPg3szN/fHBTc+bJ
         9HFt5zrGALBHm7i4uN5W0AH0pDiTpKwSgRIXtdFfEwLn4xQ393wMhrjdJ/Ibxt8esVFx
         iDXIqE/zXiNIvc+proMLQBnzEVNtn0wzYGLlCYXwowSTR5yebCxXI+MjR8nhdqenPmK7
         pNcT8pu7FxvPEsKub2EwmqTp25v0TeHBfMkMaVMUsx+tmMHxKOY9WmThkoMdsIi64twy
         rQuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972364; x=1798577164;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7wdX1UScd6/UlfSB3bcXz5Ub1v+LTB0ZPGVLujB74Y0=;
        b=MkzdVsiYLJHYZOkalXsmZBdisGkZTxcFYgfhYD27ZdYPsdmb6pTnAjqdgOMoy9Pq+d
         7yrTip8hSt0d64uvjgdnxlTCnyD9mhl2akNHBUJ68tduylIL9nMKcv/qzN3aPaiokGhK
         Tep6K01TOJHjZzYMe6L4+JhPJeZyAPLVd4VtZrGld38dwIyHVa4vVqd2VNpYQg8M56pl
         PtObfmMnrWLMI54VVGTgm0rWfkflpE8pb5TtN9D5Zikr0itqOGKJM7B66U9Pcjeu+Zxp
         92fca4hqNebtjEe96qSdgOxn9jxGweE1rUbnKuZuYs6cRsq7j6go+Idc4YfyEOdb0GCZ
         6Xug==
X-Forwarded-Encrypted: i=1; AL+hErEHXYTTuSoiOfcbXca5fhIJ19oaeSb4gfnL8aCnjJ5kgSgky5+vu2P0fPRWSwf+boLrugRnsfODY9uRxdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFivUxvGK+vfDkhhBs7J3xDtITpiqo7Tgep+3o/yNh2cleiUch
	hhL5Xhvd0vTZHg8XrMd0SS/D8KcxMYJNSYrxDsBRwla479E4DzIaQavh
X-Gm-Gg: AZFdTZePJbnyN5HioxW98f7cS4V3+vb3JfiQzWvtJgHO4vnc612VHBsKRbifeGgkbXY
	b3E2+Ach8lmDz967bWWacGCAd8+29Qs/FUTrMfj2fqtoD1EmVrDQafCk3r8KK3r/bQOkWvNwbI5
	feJnSlIF9IKejJ5a1cZ0ihxBBCMlpFM6Ir8/9UycKJoWHsIf6392AteP6Hf4tq9AHXfvWH2f98Z
	rGb803hs63/H+WLgnTnTwfWleLQKmvDxnSegdP/uNMOxNLwyX1LbSWet7gru8GdiY/NVLKtVkmS
	r/37J3wRbTikt3sbXGz35/2OrO+CAB1avsldD48yW0CR3oC/Sa3BaVFjqcpmx4tPM/QQ2RA34FT
	Txi+jcLbZAG7HobJTEbHsPRSH2t4RjICW88ZhGPzXLOJogqMJIq/mIXkwrEKXV19acvneFlS9tb
	1N6Re7zu8i4dTv1Q2Cdp7Ue9gaVG4hj4OqYcOQN47dD2Hchn9blb4v6iP/K/ufVRa+1eXU9PAl6
	RFT1rjxNLEIoujmZr7hoTSOFb3T++oCMuUOPQUguDKL1F2RTjQ4kyClpcrqDIIuBnee2BvUAUq+
	eBBBVojeG3MNF0g8IuHFuMsmCRa39bl5scNsul3VbyxoKzj1qoqjGJIZVKMIZrEQ07yUZ7pju8A
	zjAdzdfRBpLABaU9vpA==
X-Received: by 2002:a17:903:32cc:b0:2f7:4b45:29a3 with SMTP id d9443c01a7336-2f771d44002mr26193545ad.6.1797972364289;
        Tue, 22 Dec 2026 12:46:04 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm74898965ad.30.2026.12.22.12.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:03 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] scsi: target: core: Three persistent reservation registration fixes
Date: Tue, 22 Dec 2026 17:45:05 -0300
Message-ID: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three independent fixes for problems found while testing persistent
reservations against LIO with two iSCSI initiators (6.12.113 target,
fileio backstore). Each applies to mainline on its own.

1/3 makes an allocation failure during registration report INSUFFICIENT
REGISTRATION RESOURCES (55h/04h) instead of INVALID COMMAND OPERATION
CODE. The failure was forced in a debug build.

2/3 releases the LUN ACL configfs dependency that a SPEC_I_PT REGISTER
takes for the local and every destination registration. Without it the
mapped LUN cannot be removed afterwards (EBUSY), and after a bad
TransportID following a valid one, removing it hung in
core_disable_device_list_for_node().

3/3 stops three lookups from taking a pr_kref on a se_dev_entry whose
reference count already dropped to zero. It was found by reading the
code; an injected delay in the lookup reproduced "refcount_t: addition
on 0; use-after-free", a 120 s stress run without the delay did not.

These are separate from the REGISTER AND MOVE pr_kref fix sent earlier
today:
https://lore.kernel.org/all/88d5e94c-4704-4d32-ad5e-08f354102e03@gmail.com/

Not tested: SPEC_I_PT with ALL_TG_PT across several target ports (the
test setup has one TPG).

Ciro Iriarte (3):
  scsi: target: core: Report INSUFFICIENT REGISTRATION RESOURCES sense
  scsi: target: core: Fix LUN ACL dependency leak in SPEC_I_PT REGISTER
  scsi: target: core: Do not take a pr_kref on a dying se_dev_entry

 drivers/target/target_core_device.c    |  8 +++++--
 drivers/target/target_core_pr.c        | 29 ++++++++++++++++++--------
 drivers/target/target_core_transport.c |  1 +
 3 files changed, 27 insertions(+), 11 deletions(-)

-- 
2.55.0

