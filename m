Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109158;
	b=NVXIfDersj6zegWmDcpGlduapAAfqBJscH/0o/v0KF1yYl0YOmq9hhB9OivlwbhDBIbO
	 Y+sg3u8IvJcd1SMa/nzTzpfWw/AWY/AVB5UlZpbwdzy+g1nIWuddD4/bUbJnU9RnHHiWr
	 KyYdB5Llt5EujfYRSAAwUfBdpG7VhYDSf46JjL0hxEEelX815Si51B2VyCggiry9p1qfs
	 Kdfdk7jrKYELGbKFD6OzCmBQ1e4pWYgqJN9qV80V5ookIWalCyg/dShtBq6aSUv4BUc/m
	 nyXm8GC5QQa2Ek+0jIJvph40yQQDjPYm4L9SJhs++fQsk69vIyVU6KhqYny62we3hVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aA0qrCy8RXLeBk7jymJmuKdnXavjrrKD6BRC7G/veV8=;
	b=K6n/yyqZXP28FI1ltbAHtKqd1wY8c9ki+c6Fqc7bNMKBM7iGy6fYmLMXzEtQQAA9lee9
	 ZmvQDRCc5UzaGvNA72/mK2zWp/VUUCqZCgQcmzC5lCd1FXRxiVjRBv7iAEkeq5slOZBFg
	 FLQnIIvjQemv9gSP9oEiMBSF2MNDvB4DQUuGqfeOv4rENUD5zvq+PrMvPCSfXQ3JoD0dS
	 s9kLO7uWQfL+RytytIlC53wRWwTfKs3dVIMeBtoGLJNclFUjkMxueHxmLJD8fsBZw3z+i
	 gWKpepHN++qAskGUAhSOqUOqcZrFpNoksjkG9gYOHLmUR7rZKEWxv1S0QjJdz5U6DYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rezCQ6vH;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03761606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03761606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rezCQ6vH
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1826620c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109157; x=1798713957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aA0qrCy8RXLeBk7jymJmuKdnXavjrrKD6BRC7G/veV8=;
        b=rezCQ6vH3oAWoEaR4+wRPqvhwo0vRLCz+MQqblq/t5ARmcoXm8PHgD9JT682vicc1m
         6bawQ9/HkqJs7v6MazlL+sQFMRIpQztvP12WTN3bcBwwsJOqP3rsJSt4YDPRP+COvabA
         BLHjjZCQOlYIAsjqREYdC4uKwZjTJdmJ0zFccDALTr6x5bYeHOgGxsYhBZNOR4GCZI8o
         7Se0VodON8XNgQCwJbBd6J91pKiHYbfhPyfVixl9A6MywO3l2M/7oqaYTOVCVVe4oLz8
         D588Be1ObiMj1j3od4WrY+CzhubWP7w5mnWpBMtfmjCJFiDgoYBJLTKhHMmjPQq5INo8
         RT/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109157; x=1798713957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aA0qrCy8RXLeBk7jymJmuKdnXavjrrKD6BRC7G/veV8=;
        b=BtISWCcbb/wQZKdL1Y4IVK+f8aj7dvnfrZoWW1VhFNmCdCM4iTxvmtSbIrMj5Z5eVK
         3GmYc5O2HbMm8hB+9/H/LyjRgN8gMIKoGseFRPabtJrObT3LpCSn1ptb0D+Kw8s/RVpL
         VTN3ShBYq/vK4hI+/+/Yi//xRuVOBfkr6mt6r4Xj5WD1PhEEh2U7QR2HQcJQ8fDWtV5L
         wV7YndGgPEpcWWub5/g0FJ2WM88OYLcJUwThxw8/qvhH2Kpt/TQW3a7rf4nN1JJyB1/b
         WhAR1ra8XuleQ+q8Qp1f+Z046YyToFQVO3KeYKIK3pWmb+dIPGHX6AAvmyBXGuw6hYaw
         LDcg==
X-Forwarded-Encrypted: i=1; AL+hErGQIxRzvkOArNY4XMy3RZA0sbKqzxN8z5Toa0vu8qHluCj36C1zX0cv7MCziPMKNvMTQgbaX5ZFXQwti0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMzr7PGp85qCxmmUtRzP49KhHURRL6KTtfgB3/KkbWNY7DhH7+
	w9PGdCNtn7leYTAGBtlZinPHkVXi79rrZHNyT+EYWr1XkDfW4QyTZGzrTVdfaem5
X-Gm-Gg: AZFdTZczT/SOcfqX+MtbeO5759gAVqaae7UJ88GPAaiv/CaQ96BWID/8cUAGGk/b+5y
	Uw0J/CfAhBx5REBVw7Octfkb0WMTmiz/5fRVbcZUxuZH5Zn8+L2QxH1BNw7BP3SzpDTnBNEXFXo
	jWinZe1g7C0V1kk2+JmFGrzz1Etj/ZWcMT4xY3xiihWRRUtLXLu+/dSSXvPBb2r+e/VolX9ieEE
	q8/hCRXaVO2Ss/9Hj1tOq83pckNaGaJrjkqf+RC+UZhzVkNg1rboQGntsJAoDa8S5XqG9HPn5Cn
	3T2rKJHN2mLePNEMu3Pxd6Pn9TWj9ZjYBsviotiqnPJt7tqNH8v39uaxKs3zBIM2Bo48yBNWGrk
	y+F2GsbxUFsahRcgiW7md3NlhCCBz6Wx4ZqJGbsrijVjAlHKUMRzoHgd7If2FOGw0NSwM+fiT/0
	6WLrWCOfuwCcjkQpsRUf7401uHZKK8QPrk2ynuV0MBhPAGjeX85A9VUs10JW7AtojAMIeUwrrjm
	sKAO7TinBrCVPhyEp2ztcaHakdXaiMxD7BbsR36SgFT31eWHjmtdiWPBp4Hsnyeie0IPLJ6K/Su
	XJG7OrQgQoBVzUO3NloaLl9B/1AcXiksnnCjetaAKewIjvD1HJHaJPsCnxD5fHiyU9XNsfoyokP
	qfZQc5nkiJwNYsYw97xW3Crosv3M8yMELvqO/Tjj6
X-Received: by 2002:a05:7300:1150:20b0:38d:1c2:d950 with SMTP id 5a478bee46e88-38d01c2dacamr6956714eec.31.1798109157072;
        Thu, 24 Dec 2026 02:45:57 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm5366578eec.20.2026.12.24.02.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:45:56 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: vkuznets@redhat.com,
	seanjc@google.com,
	pbonzini@redhat.com
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	dwmw2@infradead.org,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86: Don't write SynIC messages into SMRAM
Date: Thu, 24 Dec 2026 19:45:41 +0900
Message-ID: <20261224104541.2811846-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Access the SynIC message page through the default address space instead of
the vCPU's current address space when delivering a message.

KVM processes synthetic timers before entering the guest, regardless of
whether the vCPU is in SMM.  If a timer expires while the vCPU is in SMM,
the message goes through the SMM address space.  The message page belongs
to the OS and KVM doesn't check its address against SMRAM, so the message
can end up in SMRAM, which the OS can't access.

Everything else that KVM updates asynchronously on behalf of the OS, e.g.
steal time, kvmclock and async #PF, already uses the default address space.

An AI assistant was used to find the bug and to write the fix.

Fixes: 1f4b34f825e8 ("kvm/x86: Hyper-V SynIC timers")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested in VMs with kvm_intel, and with kvm_amd under QEMU TCG: a timer that
expires in SMM no longer changes SMRAM, and the OS gets its message.  KVM
selftests and the Hyper-V kvm-unit-tests show no new failures.

This touches the same lines as "KVM: x86: hyperv: Deliver higher-plane SynIC
messages through overlays" [1], which keeps the vCPU accessors for plane 0.

I'll send a reproducer to the maintainers privately.

[1] https://lore.kernel.org/kvm/20261113183448.84094-18-dwmw2@infradead.org

 arch/x86/kvm/hyperv.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
index eaa44b68dcc5..b4e7d497db32 100644
--- a/arch/x86/kvm/hyperv.c
+++ b/arch/x86/kvm/hyperv.c
@@ -774,7 +774,7 @@ static int stimer_get_count(struct kvm_vcpu_hv_stimer *stimer, u64 *pcount)
 static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 			     struct hv_message *src_msg, bool no_retry)
 {
-	struct kvm_vcpu *vcpu = hv_synic_to_vcpu(synic);
+	struct kvm *kvm = hv_synic_to_vcpu(synic)->kvm;
 	int msg_off = offsetof(struct hv_message_page, sint_message[sint]);
 	gfn_t msg_page_gfn;
 	struct hv_message_header hv_hdr;
@@ -790,11 +790,15 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 	 * .msg_pending before checking .message_type.  However, this function
 	 * is only called in vcpu context so the entire update is atomic from
 	 * guest POV and thus the exact order here doesn't matter.
+	 *
+	 * The message page belongs to the OS.  Don't use the vCPU's current
+	 * address space, the timer may expire while the vCPU is in SMM and
+	 * the message must not end up in SMRAM.
 	 */
-	r = kvm_vcpu_read_guest_page(vcpu, msg_page_gfn, &hv_hdr.message_type,
-				     msg_off + offsetof(struct hv_message,
-							header.message_type),
-				     sizeof(hv_hdr.message_type));
+	r = kvm_read_guest_page(kvm, msg_page_gfn, &hv_hdr.message_type,
+				msg_off + offsetof(struct hv_message,
+						   header.message_type),
+				sizeof(hv_hdr.message_type));
 	if (r < 0)
 		return r;
 
@@ -805,20 +809,20 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 		hv_hdr.message_flags.asu8 = 0;
 		hv_hdr.message_flags.msg_pending = 1;
 
-		r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn,
-					      &hv_hdr.message_flags,
-					      msg_off +
-					      offsetof(struct hv_message,
-						       header.message_flags),
-					      sizeof(hv_hdr.message_flags));
+		r = kvm_write_guest_page(kvm, msg_page_gfn,
+					 &hv_hdr.message_flags,
+					 msg_off +
+					 offsetof(struct hv_message,
+						  header.message_flags),
+					 sizeof(hv_hdr.message_flags));
 		if (r < 0)
 			return r;
 		return -EAGAIN;
 	}
 
-	r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn, src_msg, msg_off,
-				      sizeof(src_msg->header) +
-				      src_msg->header.payload_size);
+	r = kvm_write_guest_page(kvm, msg_page_gfn, src_msg, msg_off,
+				 sizeof(src_msg->header) +
+				 src_msg->header.payload_size);
 	if (r < 0)
 		return r;
 

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.43.0

