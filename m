Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028162;
	b=B3wI/VPB/mOfm9Pb/VkDRYVAXSQtQAiVhh4ciygRx70+gq1DODamzD5tx+jB5F4wEqJG
	 3sX8o9xVVrfIzWdOTPyhqDZ7SgYNp9Q4aOpk+fOD30sF4HUAHqFQ4FZj7JKF5ztwAy7GR
	 Be+d6k/27BgOaIvWMMXS+auhsZ9hwJF0dXWDvQztLT6WunkzLfgecsXfeRi5Rr7dX3Pm+
	 xM5ltWrD1BOW8j6KD2yGqZhsLWqQI17LXeDPFHcr1QElTFnV9vtrqC6kado9bSXj2xE/r
	 Tj91JV/66PojEVvBJSA/n6I46RL2xkbgC+B0OgymbdKaedr39oYHpzATcDo799YnHfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=foF/9h5ck0qs4vRNvqDS02OU413UqfdaBxBkPV9vhfo=;
	b=aKXiI9Plx67zjJZeS/luV9VTNvezlNIgLDr8UVh/t1rJz9ImFMG1u6fWC3SdXbwb/oUD
	 ajZf86NRLNeIZ/QCeNqt8dn+UkzkzVOWhwVrIqd9zlltYkUSCE1+mT520e8JB7lkpM9i5
	 YmGbUHraFubZyO0C7WduJC8Az8VYSnuIcL0jmp1jh8j6fAvJP31pdkIPtOAle8CfbYo94
	 v9r3PByiTglxkPgAIZTKkzo+boPman3iXUtUH3cHh0hAZXrHsIAD4b7ThQ0dKz2UMYJsb
	 VZQu7tVlJ45dzJLAKl7pODiBiOwMBm5Plia5xaC4yLUe5E2I5NAg/HsV+keYJCix78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMImkcaB;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFFA606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFFA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMImkcaB
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso710891a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028162; x=1798632962; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=foF/9h5ck0qs4vRNvqDS02OU413UqfdaBxBkPV9vhfo=;
        b=BMImkcaB+TrJ5ifRRBgKjLNgyf0dYEHUwWT5bBpD2O/deKnKoQro/0g1VY/KQL/hHD
         64q0F1FJXAvrcGhV6M1IEKtpqQfswiUuh4xHK8QvuFpNJ66+GmMimzFMl3Otlopuoyei
         Nq0a9Ecx9grNrIKgT40aToW8nwjYroxJ7queHfmffdHTRi9OfsEUHZbs//s7QU8PFA+u
         cvNCaB9UL6kDN0RRWwNh5z68/p5YuBM/kn13rwMGpyARKGV/ElwGBH/fTJ2iLP1qEk0k
         50WubyCe3qWXW3NGtX6aE2cBXAW8hy/kYm8s0hEuqmiSQKObkwCezZl9tDUBJLZ6tETK
         yFlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028162; x=1798632962;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=foF/9h5ck0qs4vRNvqDS02OU413UqfdaBxBkPV9vhfo=;
        b=qTsDNytVVNsxwXVlhSElXYk+XV02Im8M5iygjcCHu+aDrMKmlfBp1bZ6tPN6oLvTBe
         h/jlnVgrE2bhURa0y7vIaqg8Epm8XgIxzMaGboiYaAVQD2QMEV76P2A9AGnN80tidi/v
         6MDw7iWsh4lT/uKEqfqT8BrulyUb22cOkStnpRHBVMOoPtcolrGEa0ARep21Otxuh1Zb
         VYsKQu3H2RVQuShi5AykBZYIG+8wH70davjdIXhh8dVePXFPggX5VlJJhQ8E0rmWxqPy
         wCkhF1SBuRtW26I+WjyuQG9lYninoBGKKtmGgN189TZWeP5Dm6C3KqdywfWsz8fOHX5g
         mX0g==
X-Forwarded-Encrypted: i=1; AL+hErHs2cjSfiWosMJA3eyohDYz0N/gOiScpa7Y2XDPj8y4W88hdSxRzlk7kuRxhjMD2DzlwXw34eVWM/dj0/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZUMC/r844QCYGG4UZ1wPJcxxM/MtdTtlx274mYQvdOiPC0QFA
	yRtwgRv4S8zlwkgOsW8M/sep95bglc3VEAeSL04JYWRZJDHfxVbZ+k/7
X-Gm-Gg: AZFdTZd755ybNvKaRwm3xInhbY9hc0MQo8k32SCBSUSLgoGi8Zun31L4VNQhHB96BbV
	QbA0bTLdhmsTq/t1EyH2+vNMP98FzL+FCuhtlT9Kdgyy2cJdRgG05lLXkR2iQ9lkmFDURuR+DKk
	3x2lYIZQMODpjj4JIsuRObPnGx4kGzcDyRuaM7c9gcqoN8bBw+8RV5iL1UKcqlNrQxr3I6W3HIw
	DfGtF4BebKBLBXITH5TvXWb76B89dOknLbKc2mwZZG1ljayTm/n7wJdSFb4DDWGTtS3tHqJ0c+N
	LnLGegniUNdIjGltvx76sh28WQiUe2U1q//+9RjgzVoF6nFeyNFydxRWUOfFp/3x2zPuOMd63/m
	vFDU697ATu59l3etKuTaaiTULcfLtkoNLnyuxAs0t7oESzgH6tf2VxQ1mLteK/Y7s5Bne8kl34l
	QEg9qWu2oN24urBy2TLMWIcMhHHAPduM0RPcaZdbJAn144hIzofh+ROmwiGe85m1DJBy72JEjfA
	ZMTmvuBBwxi75NttA1ctZpX8R6Cbd9rmai3UCkmsrhsiA0f5yxtnq67uvuPajf7UQCROTWl9+NN
	JU9XqumNkvtLluSB/ZyfWRrwprZR62gQeuqIrdu6cSQ7NFuHpQlzVPnTKEhcKQ==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr992052a91.8.1798028161708;
        Wed, 23 Dec 2026 04:16:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm20276320a91.10.2026.12.23.04.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:16:01 -0800 (PST)
Subject: [PATCH v2] scsi: smartpqi: Free OFA host memory when the controller
 is removed
From: Alex Guo <alexguo1023@gmail.com>
To: Don Brace <don.brace@microchip.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: storagedev@microchip.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:15:57 +0000
Message-ID: <179802815707.3367695.6445661894987334915@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

When the firmware requests memory for an Online Firmware Activation
(OFA), pqi_ofa_memory_alloc_worker() allocates it with
pqi_host_setup_buffer() into ctrl_info->ofa_memory: a coherent DMA
descriptor block, a chunk pointer array and the coherent chunks
themselves. The buffer is released only when the OFA completes, aborts
or is cancelled.

Neither pqi_remove_ctrl() nor pqi_free_ctrl_resources() frees it. If the
controller is removed, or the module unloaded, after the allocation and
before the OFA finishes, ctrl_info is freed while the buffers are still
allocated, and they are leaked.

Free ofa_memory in pqi_free_ctrl_resources(). At that point
pqi_revert_to_sis_mode() has already reset the controller, so the
firmware no longer uses the memory. pqi_host_free_buffer() does nothing
when no OFA buffer is allocated.

Fixes: 4fd22c13ad44 ("scsi: smartpqi: add ofa support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Free the buffer in pqi_free_ctrl_resources(), after the controller has
      been reset, instead of in pqi_remove_ctrl() while the firmware could
      still access it (Sashiko review).
    - v1: https://lore.kernel.org/r/179801378753.3163454.197872259873600351@gmail.com
    
    Not fixed here: the Sashiko review also noted that the event and OFA work
    items are not cancelled on removal. This is an existing problem, as
    ctrl_info itself is freed under them. Waiting for them in
    pqi_remove_ctrl() is not a simple addition: requests are blocked there,
    and pqi_event_worker() and pqi_ofa_quiesce_worker() can wait for blocked
    or outstanding requests, so it could hang the removal. I left that out
    because I cannot test it.
    
    Similar fixes:
    - 058311b72f54 scsi: smartpqi: Add fw log to kdump (frees the same kind of host buffer, ctrl_log_memory, on removal)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/smartpqi/smartpqi_init.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/smartpqi/smartpqi_init.c b/drivers/scsi/smartpqi/smartpqi_init.c
index 9401d9347404..4ebeca62ef43 100644
--- a/drivers/scsi/smartpqi/smartpqi_init.c
+++ b/drivers/scsi/smartpqi/smartpqi_init.c
@@ -9098,6 +9098,7 @@ static void pqi_free_interrupts(struct pqi_ctrl_info *ctrl_info)
 static void pqi_free_ctrl_resources(struct pqi_ctrl_info *ctrl_info)
 {
 	pqi_free_interrupts(ctrl_info);
+	pqi_host_free_buffer(ctrl_info, &ctrl_info->ofa_memory);
 	if (ctrl_info->queue_memory_base)
 		dma_free_coherent(&ctrl_info->pci_dev->dev,
 			ctrl_info->queue_memory_length,
-- 
2.43.0

