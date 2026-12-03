Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301146;
	b=foiuOaE5Hq+hJgy+vyGVgCVpAdPmu8oWEancb2kFXQFPrPQbESs+IGWQ6vGsQS4LqFoN
	 gTHhGZ5WbXe493EY9JoGfu65Dif6fooYTUcXRm4wfzqsxkVqIQqt6IzMI0910q4ExdP92
	 PxWoreUY/Ts78OUJpdbHz53P7kf4F1ERxfi3gplrcV7TYMds+KTv5/yYQt+jkNj5GOW8G
	 V/smUrxKWiE9xRtttNUkv6//tMSLopu+52NFDM0bPXCLahHchodLp0OL8aBcAwcDClQ6D
	 zWcSvN/vL7Gno6YP9WjJIQUqa2D5vyuZENhtVxQWwDvDqEIyW6hz0QA+Uph0IYlw0HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c5L+4xgQm4mclTQl36i0jf9wk150hFElKaSsTsQLcSk=;
	b=j+MGQeV0SW/HO1NX8mrk2rUCve/VHgx22hizInqES6dJgLgWfEVAANfpfL7p4z3xnn+A
	 2sSUep0rK7x9vsaio3q5bunuQqwyA+t850ko0CSM2iqyGWRZ4rrao/Bz8qxMD0A8aNvie
	 FX2MvbNqrqFSVlJ6P2CNOTSPBMAS4ACptYvUf0/jhHQnN3ViTo+a9tV1SKEdXRPNTFTxx
	 ANf3wvTvB+mXVi1rtuiIq8Mf3u34ggjRvQIhbJVDdGuwtCCjUOKmL8nUyRET8MUa/pHF/
	 qW9rlq1HyyB2KpLZT22UWn2OGBZVhdUgNITiS3mvdAzV6+ndf63sHHAyabJT0Ji+o/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GX5GkFEa;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D11606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D11606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GX5GkFEa
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04b676219so78074515ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301145; x=1796905945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c5L+4xgQm4mclTQl36i0jf9wk150hFElKaSsTsQLcSk=;
        b=GX5GkFEaMfVvAwQI8r1CkOQVICkZiHD+7P0jXXVivuudNBE1Gz+TSQhAnMXiU9pLep
         MQqEq1FRo84nOzMMxV4L7CSiRZitm8jJrdP7Vo1UhS9hdqI0pE97J5p6caol9V41snpZ
         v3BDp/bBKrstqXCw0f/0OaAGqMoGj9gqXcbDp8kVkBdrPLj0GH2DkjdQxa2fc8m+UWZo
         Xc4cNHkSDMmWRdRODezYALzdFLDA/zia8wQPy1uDgO8G14ZA577VxclwvxIKXkthtrTQ
         z8+mkEdPyRxLLpmQ2f7sSs2qHYAWjZvcPxyqo0tVCzpdnzfrj0cIUHET5WJndtOj4sMW
         Dw8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301145; x=1796905945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c5L+4xgQm4mclTQl36i0jf9wk150hFElKaSsTsQLcSk=;
        b=wxbUBzOqiunKBgYK5JKs/TPrDWrdYeQjHjQmqqZDhkrKXhezUwUSXkqYc+uLZlTHxr
         X5cyOeB9Fkv+52390s+dP2UfjGR58VCDorFtlUw/mZGGuBbw/tLpYI4xwlC6KsYeZXG7
         nZs0+ug1qf4J3ZC24vqvIioy97hWneXVxL+uLgkT6DpzukT8jZv07p9FsjGsQPbxGhgc
         6MpgxyktR1L0GhqVsIj7jGeQCf3VItVOnozv22B0505nIt115pnGj+iGO15m3HGRJovZ
         IMOnP+YlXDzKYTr9Qj7m2kcJuVcEXCbHx1cc7/MUsiNXo24D1U/gVwY/C3oWw/HSvrMr
         RPpg==
X-Forwarded-Encrypted: i=1; AL+hErE8Wt1kFvfygSsRr85m6iKr3CP7FEiMfV4yZvFrg6cgEb+r0NWudVN57phNRGyFUSYf9KNu0MwZaeasK6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QlxgPSzZdBySZWPj8USZy/e/6D5aXHwSTVfKwAmZCjkdqVNpe
	vm7K8T5+IvjO8huVPIRQtgtIAPtK8qXsXGcLRAYVt6M7ZAQ/fdBX4YO0j9p95yG0Sdk=
X-Gm-Gg: AZFdTZf9LRt2SGIfq27eCEfDCbwBp4GoNL78le4OlW+w2UQvMfYxIMw5nopw5PvmPb3
	gNU8p+ZCqxEYMNsgLLL7UnLj6V7l6SmTLZWZKrh1sPWrE5z61qW2qvM0dt4x/VwP93JQPknbSWA
	d0EqOQw7kUifXhCkQtGNIkbMuCq5xp4Sn+3xxvCO9FF1peImpCvSvNhz2S4eNSNXA5v1M0xdS6r
	PaM7Lu3wNPyJ6n5CGCgKk9qEaqzsjkHRGlM+9WViMjrgn1Q8kFpZJDfsU7W+lkXyiaElP3+T5LL
	YphDH3tRwBO4MdbGnTWZkBqq5eCBQURaL1cT+eYwCceEEv/Cnt6PTdVts+OSxfQss3ZfH8jKY+o
	xKl9BqnlTkbjD9n4jpO/5jz4jHHQcPyDQl2/uI8mOXzqIepPprnm51q9jFaNemIZgFi8043YnZd
	ncLy1JfjG019x3P3VGIXPPjb7CbJpWykaBuQpk771ixkJlSwhRcNfnbXFDvKBGZjFK5AwNt2HhQ
	k1/Hsv1zexS+lACsw7BVkwRZt9uVIzXBFzjcjMzlxlAzLJCknKOROvq2VcfTFw9+elCPGnTCWbI
	1l1KmqgOPbqJhtidXyHQS4DcuxJnlEjSVmDZmVYgRhQqMANzee6K3LheGksJEF00NkHjgMVdlQg
	Nun2xJg==
X-Received: by 2002:a17:902:f642:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f03ef84acbmr452977005ad.4.1796301144925;
        Thu, 03 Dec 2026 04:32:24 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.32.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:23 -0800 (PST)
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
Subject: [PATCH v2 5/5] irqchip/riscv-imsic: Use the recorded temporary MSI ID at completion
Date: Thu,  3 Dec 2026 20:31:47 +0800
Message-ID: <20261203123147.32183-6-zhangzhanpeng.jasper@bytedance.com>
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

The IRQ core can replace the IRQ chip before entering the domain
free callback. If the old CPU finishes a move in that interval, the
chip flags no longer describe how the device's MSI was programmed.
The old CPU can consequently leave the temporary ID's pending bit
set and a later owner of an otherwise free ID can receive it.

Use the temporary ID recorded before programming the device instead
of looking up the IRQ descriptor. If another IRQ or another move is
using that ID, sample its pending bit without clearing it. Otherwise
consume the pending bit before releasing the old vector.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-state.c | 49 +++++++++++++++----------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index 840e83fde..d4db4a481 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -65,7 +65,7 @@ const struct imsic_global_config *imsic_get_global_config(void)
 }
 EXPORT_SYMBOL_GPL(imsic_get_global_config);
 
-static bool __imsic_eix_read_clear(unsigned long id, bool pend)
+static bool __imsic_eix_read(unsigned long id, bool pend, bool clear)
 {
 	unsigned long isel, imask;
 
@@ -74,17 +74,20 @@ static bool __imsic_eix_read_clear(unsigned long id, bool pend)
 	isel += pend ? IMSIC_EIP0 : IMSIC_EIE0;
 	imask = BIT(id & (__riscv_xlen - 1));
 
-	return !!(imsic_csr_read_clear(isel, imask) & imask);
+	if (clear)
+		return !!(imsic_csr_read_clear(isel, imask) & imask);
+
+	return !!(imsic_csr_read(isel) & imask);
 }
 
 static inline bool __imsic_id_read_clear_enabled(unsigned long id)
 {
-	return __imsic_eix_read_clear(id, false);
+	return __imsic_eix_read(id, false, true);
 }
 
 static inline bool __imsic_id_read_clear_pending(unsigned long id)
 {
-	return __imsic_eix_read_clear(id, true);
+	return __imsic_eix_read(id, true, true);
 }
 
 void __imsic_eix_update(unsigned long base_id, unsigned long num_id, bool pend, bool val)
@@ -147,10 +150,29 @@ static bool imsic_tmp_id_shared(struct imsic_local_priv *lpriv,
 	return false;
 }
 
+static void imsic_forward_pending_tmp_msi(struct imsic_local_priv *lpriv,
+					  struct imsic_vector *src,
+					  struct imsic_vector *dst)
+{
+	struct imsic_local_config *local;
+	u16 tmp_id = READ_ONCE(src->move_tmp_id);
+
+	if (!tmp_id || !__imsic_eix_read(tmp_id, true, false))
+		return;
+
+	/* Leave a shared pending bit set for its other users. */
+	if (!imsic_tmp_id_shared(lpriv, src, tmp_id) &&
+	    !__imsic_id_read_clear_pending(tmp_id))
+		return;
+
+	local = per_cpu_ptr(imsic->global.local, dst->cpu);
+	writel_relaxed(dst->local_id, local->msi_va);
+}
+
 static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 {
-	struct imsic_local_config *tlocal, *mlocal;
-	struct imsic_vector *vec, *tvec, *mvec;
+	struct imsic_local_config *mlocal;
+	struct imsic_vector *vec, *mvec;
 	bool ret = true;
 	int i;
 
@@ -218,20 +240,7 @@ static bool __imsic_local_sync(struct imsic_local_priv *lpriv)
 			 *
 			 * For details, see imsic_irq_set_affinity().
 			 */
-			tvec = vec->local_id == mvec->local_id ?
-				NULL : &lpriv->vectors[mvec->local_id];
-
-			if (tvec && !irq_can_move_in_process_context(irq_get_irq_data(vec->irq)) &&
-			    __imsic_id_read_clear_pending(tvec->local_id)) {
-				/* Retrigger temporary vector if it was already in-use */
-				if (READ_ONCE(tvec->enable)) {
-					tlocal = per_cpu_ptr(imsic->global.local, tvec->cpu);
-					writel_relaxed(tvec->local_id, tlocal->msi_va);
-				}
-
-				mlocal = per_cpu_ptr(imsic->global.local, mvec->cpu);
-				writel_relaxed(mvec->local_id, mlocal->msi_va);
-			}
+			imsic_forward_pending_tmp_msi(lpriv, vec, mvec);
 
 			if (__imsic_id_read_clear_pending(vec->local_id)) {
 				mlocal = per_cpu_ptr(imsic->global.local, mvec->cpu);
