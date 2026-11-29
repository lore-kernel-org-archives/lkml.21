Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929520;
	b=JUzdzxywGh5wlhO9Zu4Rej/NP210cVtVy34mW4dDqb3ibHCbojxwOhG7Tb8RAQY4h9c/
	 wwAtSvnnMPjHPZDI2oIFerlM41TzWOdnt4X6qh2N3JWBVpP9zd6+Ypc7ZbjV4GbPXjW58
	 h0WHwralNacVgPnX5/EmdoMuucBmJ2J3zUF4E1gAyeAvubl1bGy0qALD4iPEn07ZeWexk
	 1ZBMflmu17oaa+J5ANg4Ms3zMR4Sl0qjX2O/5DuZdebKJKv8pjD+J2peBctc4n1NdKoBe
	 qgrVocCrQoZroyM219eK05pEc8FJ6PV7nPkK/tpRbsunGk1IpbgZ0236e9ZFIF168+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KN2MjU1LMg74XyaU1M5w7o/8xkfxlZSxU+iWydJWEEU=;
	b=BUtaxuEWI4q0A0H/VgyJkeKQqyK5EyPJX5CyOdOSPRci3v+xk6hYDXAu0/et/LMxWhQt
	 TowhTcQ9B99gryc+3mlI2EIvlqy5ySh3SqGhiSLwAo4C8m7CyWjUZkxdLnrzP204zFX0I
	 VJMeZUx+mwoEEMlr4+wzamObHZNnaQtfIdRk6KGoDYZ+NZHcYvphPrHn9/s1jynOqgTHI
	 5WhEI7zW1WJq4yJjlYM10unwiOJurhxMHFxAeGfnabYoQwdK18RUhf60Y3JZDvSQi003G
	 CIrLsS3/oC4VdLy78RU+Yn+u6iRoeZ4lhAY4FrEyDdPU6DH7KYTs3/vE1Feet30Sm9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFh3Jind;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F23606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F23606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFh3Jind
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b47eede22so5520934eaf.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795929518; x=1796534318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KN2MjU1LMg74XyaU1M5w7o/8xkfxlZSxU+iWydJWEEU=;
        b=aFh3JindhFg4o5oQWsAxOulZgDZCVTkKFO6LITQDs7J+C+ynT28hO4OhcqgjYziOx+
         tfOjI6xnODbtY01tZ4JYdH/lC7unf8nLP7Lb0lXbuoH815u+YM+mba8D8JHjgea0vRx6
         p0an4fmb9S9V3UiP0LlVNZ/BQGB9ozD3cX4UMXbDx7YAnl1UWc1Rsw0DAWud1H162bNB
         f2eEDmAm2FGCc1C4paQ6ciPHCKy1jivQ5YT9xnAZjwyxhWGmSVk74WNCFQzSSA4eC8AX
         1d69dZziOH5AIEEsyqV6Wylmi0vqBMiskv4aiERuvx3Y8whKSNYJP9mfdwYUiK0QyNaJ
         FGAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929518; x=1796534318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KN2MjU1LMg74XyaU1M5w7o/8xkfxlZSxU+iWydJWEEU=;
        b=KCni+Z5ZBrZfJ3SCECL/vEtpqlMohM3lccVJsFtsvTbNd/QvZ8MpK2CVsszDEuyIoa
         dqqcfDETvi+UGmnRmpI3uzqCIqkZwrkzNKWdhPrcHga3Y5vJDSzpI6UE9hivvqWuT++1
         QuiFDsjznsATJ7JrJOEU389i4uS/zoIPgzKdEDBvDRfW7d/fXI3lfJG2d9L40LhoWsjK
         zGKf0zjZcW/dH3C9l+R5OyszDUduqZ+9YzkJ4XawDnWGSDDkLNcdr6+XZBdoZppEqwxD
         fGzZNAb1tUFmT9mk9TtVAQZzR0htck9G6rQtngXV2dxGuHjblt1xW1LbxWLmkyhulwAh
         x3cQ==
X-Forwarded-Encrypted: i=1; AL+hErFT7+oMAnL9QF78AyT3+njmXUmA/faTP/iLnuSHW3cKPecspfwCa7d0NEKH4OJcQB+2zNLIM5azdyCYgkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/K3aSb3L3EpGFICDGMeuCtGvmEp6E6p1/wyFM3n3QNIeECFtLO
	fdIiAmlkFogpqvRdq2O5wV+XBCg9uoMLURnzjsmz8sP4tH+rvZQq8iE9
X-Gm-Gg: AZFdTZc/x+IsSATyGXyCJAlR4ZC+RQM/XyxbVjh+fN0msaBHwvB2+woLgUyIVux3iwo
	gfcZ2M8T3IgAdYwtQFOisjDyaRVQrzWE+SIE9plozlvETRk4MJhS+3CWonpKOG9dNYcWY/cdD+G
	TbxiHvuYPxazc+JGphoc3fdkWLawYuZrcGkfMSBWiToaeQZueoB0AdKVDimfVdCbDdUG0S7h16Q
	8JQVRhX++DElK5pC3DhUsnbOleytCt+72NuNDY6Q2kqqH+RNn/NZWiKGBc3HY0On1Q9ooFrCKqs
	6xRhAEGjV7FusuEqPjbs5L3KGfwFnjjdFg8cp95ggy2TBh0I4Gk+u1g9Lw2+BU6TYDqTKEskY+w
	wTs7KvaLE+1+2wlTA1P/h36wLbbZwC2hG+Isf2StVM1HxW29N0wWFDDZ3SYNejcEqc5A4vMQjsU
	7nm+vYxzIcbEMRYaUzWtbJhaHoFHFXvteLsPEGQ2T8NbH/MRtoCfuJbXlZDq/E7kTOf6ROXUoXL
	MIQ0Rcl6H/3VWmmgok6QoumDKRO+2CsDIfid2F0KGSFUyciEH+d9cIZDNjc5BlnrmolG/GKfTxZ
	mm42h0Wd0tHXQDwMgx/OVEhMvFM=
X-Received: by 2002:a05:6820:808:b0:71b:1653:93cf with SMTP id 006d021491bc7-71b394d5f46mr26504875eaf.51.1795929518508;
        Sat, 28 Nov 2026 21:18:38 -0800 (PST)
Received: from localhost.localdomain ([107.192.152.67])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380e5472sm21007101eaf.14.2026.11.28.21.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:18:37 -0800 (PST)
From: John Ho <jckmail23@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com,
	kvm@vger.kernel.org
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	John Ho <jckmail23@gmail.com>
Subject: [PATCH] KVM: SVM: Replace stale references to svm_ir_list_add in comments
Date: Sun, 29 Nov 2026 05:13:39 +0000
Message-ID: <20261129051339.93508-1-jckmail23@gmail.com>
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

Replace stale references to svm_ir_list_add() with avic_pi_update_irte().

Commit c3d591c91f9c99a35f8cf80d28ea689214a1acf3 ("KVM: SVM: Take and
hold ir_list_lock across IRTE updates in IOMMU") removed and folded
svm_ir_list_add() into avic_pi_update_irte(). As such,
svm_ir_list_add(), referenced by the changed comments, no longer exists
as a function. Its functionality, including usage of ir_list_lock to
ensure up-to-date entry information, is mirrored in avic_pi_update_irte().

Based on kvm-x86/next branch.

Signed-off-by: John Ho <jckmail23@gmail.com>
---
 arch/x86/kvm/svm/avic.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb5..acce9ba11d6e 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -1063,9 +1063,9 @@ static void __avic_vcpu_load(struct kvm_vcpu *vcpu, int cpu,
 	/*
 	 * Grab the per-vCPU interrupt remapping lock even if the VM doesn't
 	 * _currently_ have assigned devices, as that can change.  Holding
-	 * ir_list_lock ensures that either svm_ir_list_add() will consume
+	 * ir_list_lock ensures that either avic_pi_update_irte() will consume
 	 * up-to-date entry information, or that this task will wait until
-	 * svm_ir_list_add() completes to set the new target pCPU.
+	 * avic_pi_update_irte() completes to set the new target pCPU.
 	 */
 	raw_spin_lock_irqsave(&svm->ir_list_lock, flags);
 
@@ -1126,8 +1126,8 @@ static void __avic_vcpu_put(struct kvm_vcpu *vcpu, enum avic_vcpu_action action)
 	 * Take and hold the per-vCPU interrupt remapping lock while updating
 	 * the Physical ID entry even though the lock doesn't protect against
 	 * multiple writers (see above).  Holding ir_list_lock ensures that
-	 * either svm_ir_list_add() will consume up-to-date entry information,
-	 * or that this task will wait until svm_ir_list_add() completes to
+	 * either avic_pi_update_irte() will consume up-to-date entry information,
+	 * or that this task will wait until avic_pi_update_irte() completes to
 	 * mark the vCPU as not running.
 	 */
 	raw_spin_lock_irqsave(&svm->ir_list_lock, flags);
-- 
2.56.1

