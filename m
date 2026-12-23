Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028492;
	b=TiETWPLw7eiehP84C+oTM0tu0u7LVURobVdzwz2BFegmzYrCKN5jTeQRvwuI9DhslUNg
	 KZzJk8sT/e4KAcTeJgpRqWh03Bn2H8BpwwdGXPcrC3dlP5rhn1dK/7XrYnmny/Je9zNAc
	 3fie2gdVKTuwgFdS5RDOFo8OifmxaTZTwiZRDLhQN3WBQ1ZdgmfP64kZHb4boQ7YtDbAc
	 IBbirNzAIblqWhWzriMUKvSpjpCbmyJxhA6sZqj/8BlQFsnkShuZeNlqGExWZl8FTicHw
	 bRHdpUKloZbMvLDh0mnuTVuYMk6qLPUYzHwnz1kh/upjfjtTXjUnN4gnzcvxRgpmHtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=b8UdROO18+5GJ8vq/PHvW8ZcG56Lr2JFEmnDWiZPcB4=;
	b=Hfu6qzYEePccfZwP6jZkhvMeCm8sOnAZmO2TUEQiqVExlD1H0FtsU/FImgQGsHiXBHjh
	 o0Hq7QxRf+7+TwaDyX1YFOxVUhVK4/vPijhbrH+yekAuyBHah1NnYXE8Hx68U+/R4V5D5
	 fApbbWqa3d70UMSeTvcyIJdZERWgqFU+m1ZKhS/JrWHyCGXpqp/RpvK+1PmC4Fap0twgn
	 CIVo9wLPwPlJysIMA+xfruwSAxU6Pdze4AJ+jGvlMRYqjwqYq29x84g57Eprg2u1Gk+f2
	 H/kY16zg0uYwX4svUBrNBHcSHpOyHxBJAYeUIXbyJa5PtwjDutmbgeKIaMXYjK8U8lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJHRMLYr;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E6960A3801
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E6960A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJHRMLYr
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so15562eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028491; x=1798633291; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b8UdROO18+5GJ8vq/PHvW8ZcG56Lr2JFEmnDWiZPcB4=;
        b=OJHRMLYrspldYHilAdhIzp1AjMeTA6CRA6DDfuC/zQ8z18Xmofr0lFHkO1wa95qOYj
         gjDyOPIbpyUA3SXMmiW9NThJ9BNR0vWFH9Y/e4u0gEKkUTLgnxuJcbP4KVo91kMHN/WQ
         c6M8hE9obJvZGrBpR5E6u+tMWIhkCmIrlLiXUhywRvLbB7tp+4NteY8NGwQPu5mrjhUe
         9Q0UMdG3oTy3EJ4KQBP78qU8kxcmhKNnkvPLL2P9d6WFMEWtudsj6+EJkKNuqeAqsOLJ
         n/x6s5Ea6P8/fMLjYsjpqDD3Lic3M5KEPTQAAAPzsDnT3Re+b+5TP3Zhpjyjvy25GAXC
         xg0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028491; x=1798633291;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b8UdROO18+5GJ8vq/PHvW8ZcG56Lr2JFEmnDWiZPcB4=;
        b=pb9yNllvjbQpBnQtNwUQIuBXthjWrhLQC0hhWUY7ehzz4b1klwj2E8ZqYbWOiTxlmO
         Hl3g/ApLOtGa2VavMl3CZAZDV32hXUlrtpGjUUQAaFYYrrRwewXmo6at52ZG32a/pPBw
         LOAZc5tkC8oakG6NiNHOJkatSQEs5LKkQevHcHeth9/M1GLep9rv0n2nJ5Jj9L4vtDiB
         aGgb8dbWg7IqjpY8vXxralqRwP8pU5tiBWhlmInmVrnzGjUsfLoCAR/I0Cd2LA7PJqp6
         IgbP9eEAIN8XVow9UeTHWTBcpC+Q5CXyoBKnECG6k6KltjgRFVNE5SHOgO1wLfMy1y4k
         p3rA==
X-Forwarded-Encrypted: i=1; AL+hErHFfStJ0YdbaZj0wXbosUSlnBw0JacOv0qdXNRP/QOeu+VYhYPJj7BDK37LpGyrnBP3eNaVCrXEJZ4a3Rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqiV9IcBUNB3iyBwpm4cV+nBncDwZ+44mM6bCuk7eVkfhlwyh/
	Ozz6Ssl2f3XkUTYE/0bjrcJn/ZSE7J4l72S6x4aqvTSSbqpMO2kgo+DwIWQ8d3qf
X-Gm-Gg: AZFdTZe4JGAOwtCiYGqAI6mvIrfidIl87MrLwS0NgVdKjWNoUTKz01oTlScVCuAsjvd
	09OmcOPWcTHeG66RP+IcLjNJzprqdxUZkogvgdPYOV0vxOfv0pIMvSmGoY08a3PXaW1ApRXnIsy
	3/y1ciJZpuKtrNiqXj/m5URKgRM74FgCWOv4e9D2jw+R2uvblLQ+e2ACWKuWcxLk4suBlOIDvaA
	8t7NqldVRGOw3CFhyjxl32fEsg+kJfMTlY4LPWfBxbIfh+UFHDMxIkNOrxWR8YdgUbz6TbiiRzf
	1wRBvCPCNPIOq5zR8IS5ZM3YLpQGe+U7sh8q74KD5z+tL0K6I/bwnkRb5ku23tI3dpcee8tZXnh
	IE7+NN8pLayP6rnSx6pIHRwamV0xmw3w6yDba3QtLnff0J9hIk2ku+CJtybWrYzt8759niV7rbc
	uI5kOrEBOY7ooFans7SEQzVftt7dQjmGX1vkRQHDViHV/xR/ygv2Ha1gL3BB5RudRNWjZp7qOFO
	VDgdYBTGDS9NXH3xE+jPUCmSUVKafyNhb/q84ckfQ+dcan4tLeUYiQS6K12zoVIsV1hQ4p4L0wG
	3EF2TZpQ4dsPx3YPFP4yG6JUCtLgQIuRI+Oa7TPyhiU0oFbvGFteVUS5tTygog==
X-Received: by 2002:a05:7300:50a:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-38b27b0042amr7440982eec.30.1798028490477;
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm6483630eec.16.2026.12.23.04.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
Subject: [PATCH v2] scsi: be2iscsi: Fix memory leak on beiscsi_enable_port()
 IRQ failure
From: Alex Guo <alexguo1023@gmail.com>
To: Ketan Mukadam <ketan.mukadam@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:21:26 +0000
Message-ID: <179802848667.3383344.13299021238037915154@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

beiscsi_enable_port() calls beiscsi_init_port(), which allocates the
io/eh SGL handle arrays, ep_array, conn_table and the CID tables. These
are only released by beiscsi_cleanup_port(). If beiscsi_init_irqs() then
fails, the cleanup_port error path calls only hwi_cleanup_port() and
leaves them allocated.

BEISCSI_HBA_ONLINE is not set on this path, so a later
beiscsi_disable_port() returns early without calling
beiscsi_cleanup_port() either, and a retry of beiscsi_enable_port()
overwrites the pointers. The allocations are leaked.

Call beiscsi_cleanup_port() after hwi_cleanup_port() on the error path,
the same way beiscsi_disable_port() tears the port down.

Fixes: dd940972f367 ("scsi: be2iscsi: Reinit SGL handle, CID tables after TPE")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Correct the Fixes tag, no code change (Sashiko review). dd940972f367
      made beiscsi_enable_port() call beiscsi_init_port() without undoing it
      on this error path.
    - v1: https://lore.kernel.org/r/179801266651.3142210.6155767892438769334@gmail.com
    
    Similar fixes:
    - 4e2bdf7a2b84 be2iscsi : Fix memory leak in the unload path (same driver)
    - 0c88740dd207 be2iscsi: Fix memory leak in beiscsi_alloc_mem() (same driver)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/be2iscsi/be_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa8a5..c7c724df53db 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -5359,6 +5359,7 @@ static int beiscsi_enable_port(struct beiscsi_hba *phba)
 		irq_poll_disable(&pbe_eq->iopoll);
 	}
 	hwi_cleanup_port(phba);
+	beiscsi_cleanup_port(phba);
 
 disable_msix:
 	pci_free_irq_vectors(phba->pcidev);
-- 
2.43.0

