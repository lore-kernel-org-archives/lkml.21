Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480185;
	b=zI+X76xv93RG0rCmIHWoBYz5LX3YvfJhSJnrf2Y8xU2/OyXcWR1r4m+OTsZTUmhM9dN0
	 IzGTToSmkgyEy3+zfuT/owAGp/7aa7YU6CbctTCqfoq2rpbGTmZYjH1fXjy3XVBJ6/bBR
	 BmmdPqSl+D8rH7ePRGUkSU7LpZnkBx72RHD2CN3tr52Lop306xSOW9u6qM7oEw9X17+CB
	 7pWUotPui3PdjVM7SL1HNMdcd/JzqKP2aVl9967IS1rrcjBk3AQoC4vdqrsuEkz2lqO5a
	 yHH6NMQ1fRJ+thVbRef46C54SlN0XVa+UKMYTP0arIcg965CfvpPwMdo/VH5epSTV3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
	b=B7UMV+eFh/hnVxCpzjOb8lFLV3+n2Oua6n0mYzFAWPWc6NiKU0KLicaNeQEXRQhvm/s9
	 UbY1uocjtn7v/Htv6OQmLLcW5iyXJUFNH/Jtb7cR1zwftPeTyu65ICsDakyWY7YcJIm2j
	 ymH8fbZiquX1+X8nDivLkyHKeQPAUuHCk//lonT/zGoGAm5nLRo06ssZaHQuRDaFrCrCc
	 9pxDBB8jwfcsGd8vgqkHz0Iv04ftkmiPGlbq9/E+nUETApsfxEUeNRMDhHWoEXY8fsRHb
	 TtQSaUC4jiaYDz6mPiGI7XC8iiNZ76Mfob2K2bYCy5oJYbOsZkvqPQWcWBijsw7JpzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOtWzwuR;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9610606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9610606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOtWzwuR
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3163061c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480184; x=1799084984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
        b=aOtWzwuRHg4uTjJzt9+4z58dCMiKaLSx1WU7oD2UisGXag6/m0huIGzpbsqgj1+oEp
         QojGWyjyRTYSvT+k5Hp0Ii9OWtDREuwQEW8T07rNAh1biYh6E9QEWOSJ3/zJjznQ3euT
         j74a0l8G2TLexN686Q4OyRoqikG0KK1elh4Qvj2YcSCmdFBNZC4aSvfboCcMifOg0/aH
         aHkP9ST5gjEo/Ts+4UhsJdeaFnRCNvOQx4uTY54tjkWhICfdzWuLNdo55nc7iMHESXHM
         37Uckwwn2HkT5mefOOb6vDNUU0+fPF/vGOtXqMXRiUKza9w+uBGxg+A1GIn356PfWndz
         AzBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480184; x=1799084984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
        b=Q8ldEMVpbqcnSToLYPPFUxSzc5RJF2YHEA6/x0hKGSyD+Bv0ObILPiCKNIc35q+TtL
         HMVZIDmd8u+apSq0Pah9u8OykvVMqOte900M4fe1iBYD9wig9kgXUuWQ+yM8m11DMJ72
         i5RnJUypjtpRVT6ipQWp44Lpra/SAU83HB0BRWT+FYKut2ZFaquKia+DIwDX7vDKTda/
         2jWJMuKfgy1Ch6ODIyEnysC22FwqExcWOiMW0txE9UZtxEF7x7DSRNJJibcx6NRPelZx
         tAVNnqIyygEoRpMeoiVtwCHPyzndRaxCiNNJNo/sGp1X/p95oRuwo/FtubQgTTsS7+TQ
         CiDQ==
X-Forwarded-Encrypted: i=1; AL+hErGZQ/wX7uIh3Hhw7j3JxNe3S3oM5IRKXR8xfBD1ipbAjno5NDANRr2oXkxS7MZVWgOBZOEzoyRAyNDCi10=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfiiEpJ4F5hph4bx0KIzgBnWaJ3xQz+Beiz05T5NfDhAs30/ZQ
	jljTBN8AKZM9x3+kaSbiCRRAWm2A16jQwXVApXX/bwCABm1I28m2oqEL
X-Gm-Gg: AZFdTZfxuOH6Lrlmx5bFiPDbjg7stpjDZmXXhsTMmUeN/vOYSMyWaZ7/301nRLPhPyN
	HMYLl+SVbQBjVzLPnXMnSJ32Oq31ghSLgC3RBN10GwafIlSvKvu6w5g6mXNJR89Ni6XpG/fcRXd
	kzLmsJYKP46h9oZZfFmB2VUlaqQnWgu+gbvGo95jiDXWvBlgjA1hPi6hVtUMiKxh4HO2bdLxeM8
	23Ihat14W0L4pDct7cqGjM6lG0uCU6DmiTqU0oyU14rqUi5E14rp0CYaCHcKVFxx1b1NmmJJ297
	5SPmiRTKvCixe/63n8W/z9XndkgO1DMykZ/ny7nkXWI0qoCStq1IB1xxGGLJQYbcYuQeRNOT/RL
	N3/PnuRbLqVojKJ+XoQMoGh+Ksy7Vc9Ewf2fLZBYa+sKcbOrXvOUisziA8TclrR+9GR2OUCt0i9
	Ajz78H4RHXPnp1ofEu+AlLiSa6sxpnmgAASLdDfDnJQkaFLlcuZHDNLk6/nUQqfGkZTc+cu2wYu
	17mfEzYjldksHTclTEROzm+9ky78fzfrgWeNGdPY1/PyRyGi00weQzgr7h1clLaD8CkblSIhOcS
	yf7YCQmx6qXNHXv1pbLof+UhrnIfD/6Jqb1gChjt6k7l8RBr4eXvYcMr39V4a14+Mt11epIzKe5
	I7BkYJfV788eLYOguflxZ4Wg=
X-Received: by 2002:a05:701b:2714:b0:1c8:2165:2c97 with SMTP id a92af1059eb24-1c9b7f9cd1bmr23728202c88.13.1798480183980;
        Mon, 28 Dec 2026 09:49:43 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm82100706c88.3.2026.12.28.09.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:49:43 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linux-integrity@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	co+f1852cd9e7afa305@bugs.sh,
	stable@vger.kernel.org,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
Date: Mon, 28 Dec 2026 09:49:13 -0800
Message-ID: <20261228174911.1571684-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), and
calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
completion after ibmvtpm_reset_crq() re-registers the queue across
kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:

  BUG: Kernel NULL pointer dereference on read at 0x00000000
  Oops: Kernel access of bad area, sig: 11 [#1]
  NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kernel/sched/wait.c:153)
  Call Trace:
   ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/tpm/tpm_ibmvtpm.c:579)

Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
registering the CRQ, which also avoids resetting crq_q->index after an
early interrupt advances it.

This change was developed with assistance from an LLM.

Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
Cc: stable@vger.kernel.org
Reported-by: <co+f1852cd9e7afa305@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
Changes in v2:
- Trim the backtrace in the commit message down to ibmvtpm_interrupt()
  as suggested by Jarkko.

v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.com

 drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 51c7e2add3d2..08efc48a5a5c 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	}
 
 	crq_q->num_entry = CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
+	crq_q->index = 0;
 	init_waitqueue_head(&crq_q->wq);
+	init_waitqueue_head(&ibmvtpm->wq);
 	ibmvtpm->crq_dma_handle = dma_map_single(dev, crq_q->crq_addr,
 						 CRQ_RES_BUF_SIZE,
 						 DMA_BIDIRECTIONAL);
@@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 		goto init_irq_cleanup;
 	}
 
-	init_waitqueue_head(&ibmvtpm->wq);
-
-	crq_q->index = 0;
-
 	dev_set_drvdata(&chip->dev, ibmvtpm);
 
 	spin_lock_init(&ibmvtpm->rtce_lock);

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

