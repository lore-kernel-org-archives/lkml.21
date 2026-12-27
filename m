Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384936;
	b=cppmLx5D4cS+Z/MqK/uYCbG5dZmmlskxfK4sWReqQzufkAxKW/3p6mzLF6af5CTH5ipM
	 0IrI16M0Wr7SORH9Mlh9Y5Lp9HhDUcK6quNxampFOW5hp/oEivbvAVW34IOB3hLwoIy7S
	 LOwNeZDax+Ci333Wxy//dYNUDkXI5C48dsZHpp3Qut2Hrt/QsiuCHYrbBId4xdxreXbBD
	 CvAc106JFHAGpNdbEvS4QL5QoDZvC0ZEg/v2LNxMlLLcoVaV6uv7Oh22S2aA2nLgV7mhq
	 q7S/7gGU9H8g1dwPkLJ8tEnhTAgUampqNCP4ZJ64Zth+q5s47vDlM+u3LI7Q0bYjhkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/qfSFvlX+/6354ZUcxjiMMD8/lyGWItF+yvcyIpxGHE=;
	b=B4c6vSBNuwIqhMKf7q9fc+HBxYTdh/KcDuuAtyN4yONcZNvJYI83RXBusyJ8qLB2Nut0
	 8nHMNByCzJDDnFEyKyLR5vGLciM+jd2G4TQolOnyPABIG2Wd3OAeD7MJGRJpfDt5Yu5aE
	 k6LmVspxs5VtIM/Es2FrW/w39qrIfRd4s3Nn1jGWMjuVGUm/fOJAynDRrRNKdPNkncbWd
	 5W1LlDbhsWlgZhXoimsscEGGi1j4W+opwCdW7Qp8hXVoTN6HR83hQ7tB99w9R2quI9Vy7
	 R23Z2KXy/Up1LeG4cGVssOix6cktFzSYpLguup+dmKZ+xmB3RJ5s1atr4tGDDscV1KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9E5+G6Z;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC76C606A321
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC76C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9E5+G6Z
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so42670155e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384934; x=1798989734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qfSFvlX+/6354ZUcxjiMMD8/lyGWItF+yvcyIpxGHE=;
        b=x9E5+G6Z7pXGu7UakS23WXvCLFRCvV0UBjcvFDbshKllPyOUdMghQKzm9GP8VCI3u4
         nWA1ZEkctyHXbfSgEbF05yGy3mti/ogQRU7AvuwO9brRLzOiZ04VUwOzd6Ruu/Yf3s5N
         rWRh9l/mYPhjHgaI+L2EJYECo8+Y9bDftIeNWZbiI/AzSLbVdrBxPqEpPn3C9NZzk/KR
         2EEJ+sltMiDgq6swGEvB55a7jp/bujCxMzQtmOORzPu0UszxGV3e98Ye53m6kObaVdY7
         rD4XETLwmDD8e1ftpm6aH8EWVFAtU1dNfIX+tr4lxbUHNLP6PF/C35AzfgnugJILQ6/w
         0z4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384934; x=1798989734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qfSFvlX+/6354ZUcxjiMMD8/lyGWItF+yvcyIpxGHE=;
        b=e/+sKLxVg+weUwRLcNAMahnJG4yJ8gL0c4fLr7zZg+VPz3CNaaD8H4kD6mlipYc667
         yHYQJpTLnP4q+dk20IP0KclQOo+JtCqX08fpyOy3tyBHA7EFQ8i66n11ou9wM4sSQWBC
         vYk2j7BUiRysKapkXzcjf5SO8uBFmsSJIuP70o4Vx6Xr3RR8/x89QYy8FNnlzcYXQa+h
         ezIv7mjBALAa3codkr3vFeJcTPvJAmIO5iz+Tz+qwHnSlKMV2SmRX+v6WlecIJJ5qHU6
         XhIFOzOAp+hTyXDCtYG5AP6glp3dBblxPwkPCEntjJarbZGK+Kdqloq6xAM9IG5EaVO7
         qeEg==
X-Forwarded-Encrypted: i=1; AL+hErGOSxO6zpp81QBYKfpDr+jCM7ldOkFjzYQTySA7sahkXHdmAH4j8bjkov8IwX1NIgFWm9alax3KJrODxWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG++G9ZzrND5XWJ88rzdk1k/gzhDxHM4G7Scg+sA2q/Cfu1+qBA
	7xWPlFSQI58bvkqn/BMWRDMWxynUmQ1uvlmr4xzxCHk/n+uQSjmWBcZ8
X-Gm-Gg: AZFdTZeRKw9ES26FWYSpeKim1xVnYGdFVA8CCGQMpbGQa3bQrHxhjiu+969EvC85VmX
	Q+xH6VjEetsGWcrBN/YdRV5TDoAasQ4yC1B5k46NSHQlcX25jVk+RQC99oTQCySLdoTb9CCJCQ4
	ija/7btcZftBCoKhwRSGTmT8xy3tEDzUWVn6NKcZ32ox2D6q/jIqUaouysHsnNtdoZ+W3S7nJHh
	xnLlht/uyfHMBbdZuB/ldjOyYanNxDNkNn1j6LXhb4Fsw5m1IXixRrTyiUnvT+cG/AlVnrHE+oA
	818R/21ar4O1tAOJuQpYABtwcoH32pWtBVof/3wyNZiGuzhRMkdvGj47CqoNJxDAN3BXXwuFgMn
	cnfurZDyploHNlKl2w1LTXn4FeikfH9q/HCeAEyh/FCZeoy437qZBK9Ddz8tdhCoZ0oJDERxBgj
	JO4oNNXjYeqjWOKCxq9G+9TICy/GjeqLb7398eXevLW3sWFFngEEhEMIap5vOWv/YGXkzQPqd90
	W5xHg/zOZ7WnOXFiia/62NVLG9CUdZfHgnFRfFi73rtc/URAmdOtXL7bbFtoJYBzH3X0WmXsGZP
	B212hlOTkdcUIlXEmDyB0VSeVnILpA9rVuRmcRO93HegB2IQqmHV85se4yURnp2EOYRAw74yjpj
	nA3DCEeFXnDAnwdWnVV2kSHHNe8btr0M0DiXpVX1VIrnmZ7SV7T2gPCUvcL1tI+UJUunZCeRmlB
	+ZiNOdlP602trObTqIKgQuZeDJvipcjZJNkDLessaplq4Z1twguaUUrJ4ziZuPtQVLNjCYPFg8P
	g==
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr174777855e9.29.1798384933995;
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm621942025e9.9.2026.12.27.07.22.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] powerpc/64e: Check for KUAP faults on e6500
Date: Sun, 27 Dec 2026 16:22:11 +0100
Message-ID: <20261227152212.24084-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
References: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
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

With KUAP, the kernel runs with PID 0 on 64-bit Book3E and the TLB miss
handlers refuse user addresses when MAS1[TID] is 0. The handler for the
e6500 has no such check. It writes an indirect entry with TID 0 instead,
and that entry is valid for every process.

Add the check there as well. Also correct the comment for cr2.eq, which
is set for user addresses.

Fixes: 57bc963837f5 ("powerpc/kuap: Wire-up KUAP on book3e/64")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/mm/nohash/tlb_low_64e.S | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/mm/nohash/tlb_low_64e.S b/arch/powerpc/mm/nohash/tlb_low_64e.S
index de568297d..a981a8220 100644
--- a/arch/powerpc/mm/nohash/tlb_low_64e.S
+++ b/arch/powerpc/mm/nohash/tlb_low_64e.S
@@ -289,7 +289,7 @@ itlb_miss_fault_bolted:
  * r7  = esel_next
  */
 tlb_miss_common_e6500:
-	crmove	cr2*4+2,cr0*4+2		/* cr2.eq != 0 if kernel address */
+	crmove	cr2*4+2,cr0*4+2		/* cr2.eq != 0 if user address */
 
 BEGIN_FTR_SECTION		/* CPU_FTR_SMT */
 	/*
@@ -374,7 +374,16 @@ ALT_FTR_SECTION_END_IFSET(CPU_FTR_SMT)
 	oris	r10,r10,MAS1_VALID@h
 	beq	cr2,4f
 	rlwinm	r10,r10,0,16,1		/* Clear TID */
-4:	mtspr	SPRN_MAS1,r10
+#ifdef CONFIG_PPC_KUAP
+	b	6f
+4:
+	rlwinm.	r15,r10,0,0x3fff0000
+	beq-	tlb_miss_fault_e6500	/* KUAP fault */
+6:
+#else
+4:
+#endif
+	mtspr	SPRN_MAS1,r10
 
 	/* Now, we need to walk the page tables. First check if we are in
 	 * range.
-- 
2.54.0 (Apple Git-157)

