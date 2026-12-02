Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203388;
	b=vM5gcLpi85sfGtSAUdNCqB9jdAq+8zhDdbSbiH71AsZT6QmW8kxiUbXHezzHnvcNvf1p
	 wnR3DFsBAvp9B/6jRjCirVlP8tM9BBotGeB+r+TdyWZkPEqHAxvK186bIcHRN/K30AGdQ
	 m2+WrK+MgDtJmuFGvAQ1gbrLyHbPu2Q36q6JV7XhKQK9+r/ta3DzVV0YCIaDtfDgWkWB5
	 T1sNqVq9GpFrCduHMFRi369Y2K8NZiB7LBTj8HQjLCbYV/KjOIEiFl3rL8z7Naa/55jfJ
	 Wl/dRRa4VVG4D3+9el9hRAHoPGwQBI+JGhaYBoui/cUyGNF7Yb6aoRqeJXfVU2TeQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=kspCIt1fVObhUyAgO1n4EgSH4JGZ8HZaM7cXnC2YaPc=;
	b=oYRnsxDK+wOhE1jGR7C2nEIvvGjKlV16H7ZQS+pEvx8P/IJ1Pugg6kpsHWzFXdps9MxT
	 cAky93OR4iRaXGZLgfV4tSnctZMBiIbARCWS9D2/xfM9LEvcFuNn2kjvSSVaHQS1bKK6a
	 xlmbMKFbnwviKSt2ZrsCk8tni+XXYnFRs8+6SSjBOWTnjDQhj3fXfI+ZRh6qIZTb6ldos
	 tKef9+Y++VJI/qXfk425kLYRSNY1NSYLEN3/Ciea2um04rvKigTb+2Snv6uH+oMH6HPv6
	 BIScB/6LQ2yIO5v3LyZRGkxwQwuhLkyLLfVxXnBOQj2tReIfPnv7vJxW6NyLYJ3WkNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=knpr2WbI;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EE0606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EE0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=knpr2WbI
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d36ac055so1187020eec.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796203387; x=1796808187; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kspCIt1fVObhUyAgO1n4EgSH4JGZ8HZaM7cXnC2YaPc=;
        b=knpr2WbIJywSSOsW3I/JauwTJtRwBS9jmZ2aEGNnCI9K3R438HizGtm+8GjKepNBpE
         l3mKRIgTqe9CNZipqTYvn16p3DVp0Ag6yl7CCJEWOOdPtqcalrdsrnMqF3ajNZuP7tUk
         8Ed7xJNV6RxIh/T7MBX3udgLBJFYNwqFmX04LnWvx/+CfyoILpXtych4NR3OZ3AEgNog
         x0KU+7MkMeVixEpX3tbzxuQ9GQzchc2rMuRMtI2aUfaHOnEvTTw0PLiyt6QXiUM3ueZW
         VichmevNyXbOFlIDjkyymgia+ozgT99fWMUmSsEGwOLtH0NEBFQ3Yfbz6jEedplELPaH
         7aZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203387; x=1796808187;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kspCIt1fVObhUyAgO1n4EgSH4JGZ8HZaM7cXnC2YaPc=;
        b=MZUJ68nhmpiCM1qxGXHyBBk7ylR5mNjitcpH7dxNcIRjluIrvwvizv0CpRXTzdpiFO
         gSbVlMsjSnVF5GLjBNU++t3bxyCuKcFk0Ybj6jkwmtVpi71wDMBuWXD/N+NCUaHj1ZHD
         jMpgCokcBEdaQYsaDA2SEffhFeUnOfOGOMG+dt/qMxWPwg52S2nFwDDPEkiUbRXEalnN
         E7SK7FtHvqCY3e3b1CzQxGJd/jcYqgVR7rlCX9WZ7so7o15fPkC+C/CK1D8ufeUOdQM4
         juiRtxpBUoq4BwoCDA/xSP85V/dkvYlWjQRqIhLiBNxmV+sdU3BmOucjgYV1KMLl38d4
         Np8Q==
X-Forwarded-Encrypted: i=1; AL+hErEB12DZ03yF1Cf7++YLhS4qPUTIUQki2WrW8ug52Y+NO9qaPh+mtHz55joO95joz6pbYKRF7kSzrRBO3J0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aMpohPFPea3dvnJTVj21zoyIvy6j9EWHkL8x/B948Nuyi16fc
	pRK8l8HKxgDUaLa1zqc2GhsHHcEypVpYAbPfvWZ7PjNYQksSNhNgvQcc7mTxAUoApQ==
X-Gm-Gg: AZFdTZcrR11g5np8+8cr7TAzOKiz+IAvn/KHQJP7+UgjIEjz3SKDvHWHJT+R1ewbVUo
	GZCKYDym+8Z1ytsKBHw4PijTjgEW947Ey+wNH2M/pqRJNJ2ahygw34HesyiEmuAt79GPLtD6IEY
	riDd329vyxaY/kz1UwmxKlL07EFs8OjfgzBZrUpxaPfGSgiNgWED6M6tzDUL2dWZcAQ6OEMlVdV
	jS9otXX6IGbd4epfan9J7WHUKUkm5LBOkDT3A89mSKnQvYkmA2CoVFyv2yGMsFp/HQ1RJQ9kIHE
	3g7vpq3zPqx0YMGXdmzMTe55/an95SZQ+b+BcQ12Coth3Q9RNEue0FkvVa7UpkSysavlgM+8f/s
	cGUC7fo6fjRqcjEgqZNRlUaqxNWtibew1wDgF5SZjvGUmnTZ7mxQlWRj2rh9jsNUze1FfwCJUFF
	lh5ImwEnmNaEuiWlAhOzG375Lntp1gevBkKsbwAKovRhN9OSb7ktwP7UBs3n+EC/KlfVV/lFD10
	/8Wp/atcWX66Gzabypx5r7wy3TXwl4wX7nnNlo9TrzdwFW6YVLoJO3/Pd/7UYiYW3wQ2EytyMNe
	oe0muar8KiJiNCSuIBY=
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id a92af1059eb24-1b556850c86mr51246964c88.1.1796203386514;
        Wed, 02 Dec 2026 01:23:06 -0800 (PST)
Received: from 06-sysrq-toggle-double-register.eml ([2607:fb91:4185:7cd1:cb94:a89d:255b:5c40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm88879971c88.2.2026.12.02.01.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:23:06 -0800 (PST)
Message-ID: <6b0fe37a.fa539071.2f0826.409f@mx.google.com>
Date: Wed, 02 Dec 2026 01:23:06 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Subject: [PATCH] tty: sysrq: serialize sysrq_toggle_support()
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <2026120242-corridor-chase-3d79@gregkh>
References: <2026120242-corridor-chase-3d79@gregkh>

Hi,

Thanks for the response. Here's the patch.

-- >8 --

Concurrent enable-mask updates in sysrq_toggle_support() can both
register the static SysRq input handler, corrupting input_handler_list.

Serialize the mask update and the corresponding handler registration or
unregistration with a mutex. Both callers run in process context.

Fixes: 97f5f0cd8cd0 ("Input: implement SysRq as a separate input handler")
Cc: stable@vger.kernel.org
Signed-off-by: Rahul Priolkar <rahul.priolkar@asu.edu>
---
 drivers/tty/sysrq.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index f4571d05b..882d7ae43 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -1100,11 +1100,17 @@ static inline void sysrq_unregister_handler(void)
 
 #endif /* CONFIG_INPUT */
 
+/* Serializes enable-mask updates with the handler (un)registration they imply. */
+static DEFINE_MUTEX(sysrq_toggle_mutex);
+
 int sysrq_toggle_support(int enable_mask)
 {
-	bool was_enabled = sysrq_on();
+	bool was_enabled;
 
-	sysrq_enabled = enable_mask;
+	guard(mutex)(&sysrq_toggle_mutex);
+
+	was_enabled = sysrq_on();
+	WRITE_ONCE(sysrq_enabled, enable_mask);
 
 	if (was_enabled != sysrq_on()) {
 		if (sysrq_on())
-- 
2.56.0

