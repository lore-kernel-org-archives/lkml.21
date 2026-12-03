Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301130;
	b=Z8+1ERlh1MhCJ/1Ksf0IXCzZUtlNL231xCzg12PNYADj3kxKf3xvntjgriDgJs7mv5i2
	 FOxNlMeb5nUSnwRDV798uXEJ9Oz3cdYd15w/JOdJWz9/pkjZQQkAJJnkPHjOMdKSj060V
	 htxBzdVlLlCL3tyLAGfaYuShtBxfGLJeBdi0RAqgAPeNnDZkVO5XP74n57S+VkW3MZNnI
	 gcb2UrFyKDz3UpzlHhz1cJF6SRmL5o8AAeXOV3Wqx9ac1bFqbUxDu5daTHfJaMVrneZNr
	 wOxe05QdYsoyvpb8U3k6Te5obciTy+S2HJV91//61roAiVWALhwc99OfKsx0KaiVErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7LyAzMUYoXsM6aL198pvSxLK5eik/b+NtPei7NEGBZk=;
	b=xqES0Pil2zS7N2ymryOK0LOyn5cqdh+28zo9X+GKYkrdmZ3YJz0Kcv10vCvQTaITZEGZ
	 tHx4TYxlCZfNUOUzyRMnOKvYIGKQGv4xDv22DTGNUlV0oFdNo3XrYUOaZpnJ7GWklBQlW
	 e4QE8j4s7TPKH467zMpeQkVQUqtjy4qu6Bx+aBXk1W8UmDdMbnIWZEaDZquaXzQiqTIwo
	 MFOnDJ68rg/SeH8mjuC73g84kmtgiLPbYCnsHsQuXnTj76UaaCz8gDaQIXNKuOkv14bwA
	 TEkRmjnyKJWMGhZBSrdoVL1xyXewy6iY38LSwTzqXLnMH7mCa5suetevc+VOocthuAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="OfFLu5O/";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF29606A339
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF29606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=OfFLu5O/
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f11330e550so37697805ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301129; x=1796905929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LyAzMUYoXsM6aL198pvSxLK5eik/b+NtPei7NEGBZk=;
        b=OfFLu5O/0BuZVYK8xJwPFs68GK6SzZmipYFPrxp7UTpiKTg9Eq6E8fpMagQYluenDA
         Cr/tGt7JCQAUHpWLZ2SaM710UGXfWO46qLJ7uj0YNkr1J1EJgeDdmR0EmWJbfq+7yeuO
         rZY5Vhwlm2KTakguwyVFoueLvPXmQlgK+PN9slDw7m4WitXaDe/byJ172Y146qtnTR+F
         E0+yiiCJHs72Wi+A9UiKs8GKbm2mxtHmWTzSqRg/lBTI0yL5xpmGL9vMeos8ZBVtekI7
         Q2sh0ZiJ/B/rJsYTXkttJVB10NOSec/OHGwgEyCLbMMcZLuP4j9bZJvYPVcNY0c4CmRw
         KytA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301129; x=1796905929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7LyAzMUYoXsM6aL198pvSxLK5eik/b+NtPei7NEGBZk=;
        b=iey5GNcAB+uBfIhjG5MKxpg/G/9kRK61rEYOM2IGRoancXbHy0nC1kRalV5XpCko10
         PlKpxFstlBMjsMQJ8s+LoiiSU+pSRTSDgSFLqPf1+NWp5sVpAaprSNu3yo9gtJBhFpVJ
         1kOcp5e10KwgwxKHNZYBdoE5Gp/qT1TG4vhsiIwdpeXUL9uQTe9qWLlNphKvDNrbeFIT
         VMDD6oePUEK7fBML0hYNt4o7u0M8Kxcdoju3LfFRW2Cux7cDo7dCC1hTHzzzS/7m3FBa
         WIVON2/I+zUBCmNyADun8gXsIU1VmFGR+jeCDswAcWyFSNWDN7B0lS0sV5++2Yi0eV2P
         RIpA==
X-Forwarded-Encrypted: i=1; AL+hErH6knHCiD7T/ATLpTS+Oq/2wXSyRE0ZRD2OkDd28/54qfYqH7soblIeP2cJVQhkK4XKQORdwXHQixwmnP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9L12UWIPuepjXwpLF/OLJpSL9TOTQocPtMN6cRT0XEz4Qvj6Xm
	XebV0cd1dBPqeWwxfhqKyyuxyxbnhmGHrdGUCGHbiAI27YpxMrSFLFTAh/hEgmTefkc=
X-Gm-Gg: AZFdTZeccG6LFCtgSxUjCzFxXguYTWZRYzo+liBCltvBjrH8jY6xrOo4BoJ52obmDHv
	LsLWzMcUKgt0G9r5VOHLsNURB2UblqzveQQRL1mVRABuam++OHLRe0s9uu94/A6BXKq+msQsqb1
	WWxf0WNWxI3j0f3tRnR2BdOUin7qlPiju9XiqiU06YxH2H+ntsjlu71vfxGHpVbEbrjeMntIID+
	YDZ0P3rFj7Wx20kmXnyHJlOSg2Q7wyFeoWzbRiMJGBNuTNchIgSrcbAQQHPKzABOQTexGsCDe/P
	a58QNuKC89piqdk365mOV8TUOh/1LOdinHCXHQ9Jd6R1D3eJ4mpCe3vMbCuDO/8R/cjOeWv13Ys
	PFWSM9hFa3xunH5c+CnOz+IXqAicOpwF0ShCpLyd62Ql8W0aeoErvSzSVxucz8uSZu7EudwRGvD
	kYp2l0ZlaYKZIF+xv7JwE3yT3528fMrvIpck0/sNEO6hrC5k8hf5FWO3/hYX5vxasL91iT30tVK
	Pz00AGomcRob5E1Ic/YNbYegZwmijR7P7RoMRZpuLhVWVBsIbZilGIhRLlv3Y/Cxxl/J+PKpTNH
	yTKLKa1RjL4Z68ef0bIW8WwqkdyyqvSB7OTppCoI4EdqttDHkINS94MXwGT98esOyy8fLefLMmh
	+Mh1elw==
X-Received: by 2002:a17:903:3250:b0:2ef:e59b:f562 with SMTP id d9443c01a7336-2f03f203247mr511835465ad.58.1796301128955;
        Thu, 03 Dec 2026 04:32:08 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.32.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:07 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org,
	tglx@kernel.org
Cc: radu@rendec.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Subject: [PATCH v2 2/5] irqchip/riscv-imsic: Complete pending vector moves on the outgoing CPU
Date: Thu,  3 Dec 2026 20:31:44 +0800
Message-ID: <20261203123147.32183-3-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
References: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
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

When a CPU is going offline, forced move completion can return the
source vector to the matrix before running its pending local sync.
This clears the vector's IRQ number while leaving its move_next link
and dirty bit set. The outgoing CPU then runs local sync and can look
up irq_data for IRQ 0 when checking the temporary MSI target.

Run local sync on the outgoing CPU if the source still points to the
same destination. This forwards any pending MSIs and clears the link
before returning the ID to the matrix. Drop the destination's reverse
link after releasing the source CPU's lock.

Fixes: 51611130d57d ("irqchip/riscv-imsic: Implement irq_force_complete_move() for IMSIC")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-state.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index 453591443..07e703989 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -377,18 +377,23 @@ void imsic_vector_unmask(struct imsic_vector *vec)
 
 void imsic_vector_force_move_cleanup(struct imsic_vector *vec)
 {
+	struct imsic_vector *prev = READ_ONCE(vec->move_prev);
 	struct imsic_local_priv *lpriv;
-	struct imsic_vector *mvec;
 	unsigned long flags;
 
-	lpriv = per_cpu_ptr(imsic->lpriv, vec->cpu);
+	if (!prev)
+		return;
+
+	/* The caller runs on the old CPU and serializes affinity changes. */
+	lpriv = this_cpu_ptr(imsic->lpriv);
 	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	if (prev->move_next == vec)
+		__imsic_local_sync(lpriv);
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 
-	mvec = READ_ONCE(vec->move_prev);
+	lpriv = per_cpu_ptr(imsic->lpriv, vec->cpu);
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
 	WRITE_ONCE(vec->move_prev, NULL);
-	if (mvec)
-		imsic_vector_free(mvec);
-
 	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 }
 
