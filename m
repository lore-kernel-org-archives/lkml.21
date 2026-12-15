Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353988;
	b=xe9f6Lgk3i8Pj2ETyWWP1rchy7Iu9cxcMFX8Hm3dhhwL/BEN4LqQFSwNKTwXb/DJ68TK
	 u13brld1VXjGAceB+qKw917XZoXKtJXWWc8tcMLIN9F4YERGl6As3P98PLiRlLqMczrkl
	 8LxPGG41ltivOd6L5mCfuUNwJCDiftYNPEe7wQDdcP8S/MDysxQ4fxKQZEmynU1ov4yRy
	 go7zpH7iWTYvOzBa9bmLfdw4sHS3mdrq7jy49CNJHqswz+vUipnzEOd3CA1YXgCtbPMO7
	 cbTQIwJHH6br+7qdXLMHAgAJ8BV2RpKunOOJyHn53zf4S/i6cjT7z01+t0sXMgk1wKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
	b=15+HQKXe8kvD8NT7DSY73zrHj3KKWiOK3LOKiFDgJcQLV6hazreiOZ+pS93x04u+SCfm
	 nMiROt79XE1bu92Uz/wcFZIKXtWudk8vOwxmA3pZDi3KHelg5SmDETb0e/5ybZn5jLa30
	 lSThG61CUVe8RFEdcWNx0qYQA4ooSPDuIrHvFvx4Dh4I98OmZvLYjmYGoNTIUqJhQnmKy
	 DY7evfbi2piojo5h7//Oq4LAgSsVoyeUvBBwb/mOY7PoabXjxVCOpK091ZR5TwF/oTuJC
	 5qjughDXPJa8uTHOvCXtiHnqlSIfYnwpqqgh3scj+jJnWKCcExybGnAdSFCAVxx/K/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJ4YMbt+;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301F1606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJ4YMbt+
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so1275192eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353987; x=1797958787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
        b=eJ4YMbt+yZD7aI7HjFXHHK/QZUo+Nfay/cor1iU+Bwr/mZoH2XXfjOQtSpRe78Ovr/
         gVGp+8UfOtqkJHXRmEFdwWLQmqXllssuam1sqHBzwhRWlJNSvqAh3V0RxEbHBCymdskd
         7j05r5yC5mezSh5t6wiEXNUZeKHiwtJZay7UreZaIy1aFEORHr90t54/j+iX3QVYZAgI
         DcM2vXuqVXxOUP2v1a1WV+LOXKF6TovLuKIZhAsc7wMWvc0BbJIm6GHYZvZLs0aBs7c3
         EoYpChFDPf62OGl6hOQGL0ZhyapCWBc1WroY2htMrdwDW2p5bCB8PHtAd7tUhoMf0ere
         gNXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353987; x=1797958787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
        b=mqdp0yUUtveCatwpwehgLgip48ljbFhfzHAvEeoXIBMY+jMyqKcM5pRXcy3XEwHM3Q
         XNYQk+FFphcNOJnQgNLv+rOELQ+pCk4a72xN8v5aL9FVSLckaJS8DrtrAbT7Ew5N9XMp
         5Uxo93602TxZYha5k6dxzyku4aTMWAFEUcEFwQS2kThm8bSL0je4KGR9tF/zeZmbzKnu
         52Ydwe9Gx21KPb3x4DdwVL0Oc09SWDZ/QpH0Ufb9kQqQtH4A6H+5JPrGzW8oM11R/Nww
         RAT/mbs7NjDZ3BxuS0Y014qwQi67GtaBxevHqWGKd8BDLAdzzbSuoU1hTO3aYnOZHO5U
         8Qeg==
X-Forwarded-Encrypted: i=1; AL+hErEJXlKB6gYg+RD3MRRFabBk/gE6EnnNlyI2NhA/Q67RrLNkF3TGg59CJQvvy1sSeSNREG2IAHIh+x1kq+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKgQF9tiX+FpRm0IIiAcRWYbv7UWXsaT6LSzsPWuSVyVpib3He
	38/+wNzvfxqQpK9ikl7Q/XnL5arRvPHPwF5dotHA3LxemF8BLKFpRY0l
X-Gm-Gg: AZFdTZfnc6cB2DJiu/E6PXA5/PnAvtoCw+80uugnDHTl4jgtAME5A1kIiqwjYNsFZrJ
	UtPWnQux4r+gU8FIAeNAoEeayC9UZfccH8oBWi1mro6UY5foBH+rUOPDyN8Cve8FecrJHKF1Nz5
	oG6j2vn8sRHJfRrdG+OKWK3WTOy3frBMb8RlJ0Bt68nVykU4EYCmBdqxw5jyZjSnTWb9JAMtgn6
	nmRVeC23CEOe1ijrL1aAY4c79gHLOX0l5T3KVtVLRuZ2VHxOjRH1ov/ug2X83upnaxJhZj5oz/P
	84fL32rHiRHHVYgVaP/+aQ2sZ9FOsr/x2Qpa2Vx0g2Bq8fCqzi5WP6EctQSfDDlU4ZNbLD8jukr
	HkYxo0N8a+qWzTn+ZdINAbxgKmUJx/VsWeDR9RBOv+LsSRgTTQKFHo0DiMsYyQOHSTA9zNG4CkX
	MzBtrc1doTEDQ1Ym61pmcFiJG9C5i+iDIDNEjiU4Es6Xn+EN/F6k2yUhVJ+KV0rAfXQoiJYKu7K
	qYMfhfxSVDqGpFjTSBeAsgX6MF8lXZps+oVcsXpNAi1KD4mCb8Na0kgUZpMIVpGLQ0Xa1VP90yS
	vymoUMEQGR8lmDz614mnDWCc7kAYpd355+ChgEwkOrrQFAP/DfOfGv7FD+NFhoqrkAOvyD8EZp8
	6ECXnvYEEt3ddPzLXx2oHwhw=
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr3312736eec.6.1797353986181;
        Tue, 15 Dec 2026 08:59:46 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm6028412eec.1.2026.12.15.08.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:59:45 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Alexander Graf <agraf@suse.de>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	co+4b8e7267f77ad4b4@bugs.sh,
	stable@vger.kernel.org
Subject: [PATCH] KVM: PPC: Book3S PR: Fix off-by-one SLB index bounds checks
Date: Tue, 15 Dec 2026 08:57:32 -0800
Message-ID: <20261215165729.2509040-4-bestswngs@gmail.com>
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

kvmppc_core_vcpu_create_pr() sets vcpu->arch.slb_nr to 64 while
vcpu->arch.slb[] has 64 entries, but kvmppc_mmu_book3s_64_slbmte(),
kvmppc_mmu_book3s_64_slbmfee(), and kvmppc_mmu_book3s_64_slbmfev() check
slb_nr with '>' instead of '>='.

With slb_nr == 64, vcpu->arch.slb[64] indexes one element past slb[],
overlapping slb_max, slb_nr, and the start of vcpu->arch.mmu in struct
kvm_vcpu_arch. A supervisor-mode guest executing slbmfee or slbmfev with
RB = 64 reads the host mmu.slbmfee or mmu.slbmfev function pointer into
a guest GPR, while guest slbmte or KVM_SET_SREGS with index 64
overwrites those fields.

Reject slb_nr >= vcpu->arch.slb_nr in all three helpers.

This change was developed with assistance from an LLM.

Fixes: e71b2a39afff ("Add book3s_64 guest MMU")
Reported-by: <co+4b8e7267f77ad4b4@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Cc: stable@vger.kernel.org
---
 arch/powerpc/kvm/book3s_64_mmu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kvm/book3s_64_mmu.c b/arch/powerpc/kvm/book3s_64_mmu.c
index 61290282fd9e..b897064a0cb4 100644
--- a/arch/powerpc/kvm/book3s_64_mmu.c
+++ b/arch/powerpc/kvm/book3s_64_mmu.c
@@ -372,7 +372,7 @@ static void kvmppc_mmu_book3s_64_slbmte(struct kvm_vcpu *vcpu, u64 rs, u64 rb)
 	esid_1t = GET_ESID_1T(rb);
 	slb_nr = rb & 0xfff;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return;
 
 	slbe = &vcpu->arch.slb[slb_nr];
@@ -426,7 +426,7 @@ static u64 kvmppc_mmu_book3s_64_slbmfee(struct kvm_vcpu *vcpu, u64 slb_nr)
 {
 	struct kvmppc_slb *slbe;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return 0;
 
 	slbe = &vcpu->arch.slb[slb_nr];
@@ -438,7 +438,7 @@ static u64 kvmppc_mmu_book3s_64_slbmfev(struct kvm_vcpu *vcpu, u64 slb_nr)
 {
 	struct kvmppc_slb *slbe;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return 0;
 
 	slbe = &vcpu->arch.slb[slb_nr];

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

