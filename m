Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063263;
	b=rlyObC2CIlT4kSL7SotGZVTp97Ymsj6WRyHMOPnB85wj7tyrc6HN0fqS94Cb7RVn0oZl
	 0ALAyuLHHZFlN3etOmBRyx96i/4e/Gi8s55Ep/4ngPE7i/RsdbSufJcEtDdMEJT0sIms+
	 RJhIU8ViXEQ2q9wojUA2QfojZfxncH6qAryaKaNTfk56i8iNKZCAiIoA+E6shSuvsF6Ml
	 vgfBcI9MnAeXiiCM3xxTZNlVxpc+GH41gYkiUlWiakdiYo9WlYi4yO4t94dpaX+KYrrbe
	 SRm348DZgDLN05xLrRU/e2a95WUifR10+PgPza+xv5jUIcDD5Ur7Fj6XveN8AxVEmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
	b=tRpwODKFT43Z7OSU039Yns5N3TLj5fQoe2FhbmLoGliiOqMb/b59myRATYnrauutUzPs
	 IA/uGHlUQDWCqiCPmobiUAujjPDwKxBqugysKHBl5zE/whLC9SYCcV2A+UN444KVFVSFT
	 ZY+PGOICeNk6tl2UR06lSJCJA46TCZFeQox/p2t7TwycyVaa3UQn2EhawP0ToH/NwbJ2q
	 sH+tcn7PhsqGePey4A68mvXfXo7yFJ7hLvynoMQ3KHT56l1GrWLRPYcSVLUWZfktvnyvo
	 HBBLUC6qTWo6ueLpz//RV12a1dgZ6PFi1W2oStFHPtQVLSniLS4sJBvG1IToXkRu38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMawFHPe;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5DE606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5DE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMawFHPe
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-560203069c7so21125371cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063262; x=1798668062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
        b=tMawFHPeoe277Fmfa8rgNfYgWENGvtbEbbJuflWDq78qaGb/7zxn65EVAkU9+xA8bp
         2WP69S8vMA7vw/y3WTRgKf+rrBvn4oZzZHD7iRjZ5ybvFUga6SLLNREf+7OytR9bedpU
         ydGQ5hIhTSMFbKb4M93mySiOsG31E9VGLZH8fwGD5blWLnKs9JES2ExAsOfJLmBbOywW
         Jnct1pnKaLyrwBJuc1ryCkkPDPSemxT9njjUN1DQHQemxb/Klt0JIwDoFyZeTLSiUZR4
         Z94CAV0HPaHzWSEiH7SdEi45dVgVrMju1Bi5hSsLFeS0RnwpFPi1IvYGDAFc0TXo1rqs
         f9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063262; x=1798668062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
        b=xRkT9TEHCY3+4cbJMbr6RnPDeIaQaKF1MGvg/moNl0PHTExUQ+oXAoZCqmawEuDJCG
         YFITxrAeu/Yac5SxJIfL1jekDnD0Nnmq01vY1IgcN3/GSi3z8j6yf+L4OOri2C28G1hx
         T3FN26GrBRvrtj8pgqULtBKvZdViNW7hmY5eKMQqR5lmDTOTDTlxS4A2vcvf2Rf3KOD9
         BHBStac0j5LVoqQjMmKE9RecPR7YceGRbkNJyqTW3cqOdzGliOn9eTH3SZM3JsjvAh1U
         qobgFdfe10zcs5xUYuo/agcIfA3Zft6jSqogXfxJXHYaJ2iIgzlPSaAS/t2hilvyO7gH
         F53Q==
X-Gm-Message-State: AB4q+uGxz0SV10irtw3mruVHlGu3AJbgsqA3ZjnmUP6EGocw/5p9+5Vk
	EGPxiU+ewJTOUJtxUvpI1MAStYYdwLk5Ahzl9wwoBt1dAJDn3SB20i7g
X-Gm-Gg: AZFdTZdWlFOxd/I36h6/sESQtYU+IGpWGlIBubobHd/U6USzEKm4rTxSPZGkUwZA2rL
	0jUhF7WhRVq4ZP5IzboYMthOKESQ/nIR+lmjhDMGXivLGQrPyrj8HwNoJMD1qprknoaBTHZsSgQ
	v6T3cwgOEvVja7GBaYmUVtdKc4QKhsaJZNq4KZR5+WIqn60Q78CguVULGU8u7gJ83UEzqm5H6j9
	nP0s01n3UrJYhCMEiwaN2e9Fd36ZwqUWCQx6Nf34BEu8KJaQ+GjOBg0JdmP4XSzNe8SnRGq/nhd
	HF5TIF6x/ocQ47NGkptDgpWOALsVhtb9Zo8QGAi1dQLB+EYX0UxQHLUuo0WelhtJsW5Inqr+TvN
	t7vB9Iek/52X3y6w6S4RM7tXovm/WeYo58nTBBKpBtxUIyimzB+phd1k4E9mP60CY05WPsAEWQn
	jEIca1uPjUmzICwVN4BpoyFe0HQEIxLXiECU47uNhrNrUsfvhi2M2BG4lCxDaA5Fsw01FWskchD
	opkl9ZFi6YLpJzHondNy2T6IIy5tclszRPEzW3je5YvEJkiyaux0CHDqs2d5iPUtgI6s1TbhS/b
	4YdlUa/VNBRWEjZ/QOd+wDGFHv1NeTzMuzrmjoXVZYBfCVKndnT8xZlDpPo4a0ki+xxiCvJfK5t
	h7/03IpWVzTxSobX9yW70oWpRhA==
X-Received: by 2002:a05:622a:1ba7:b0:55e:8a0f:8fbe with SMTP id d75a77b69052e-5608f472fcbmr127256431cf.41.1798063262505;
        Wed, 23 Dec 2026 14:01:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63ccb4sm128665921cf.6.2026.12.23.14.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:01 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Thu, 24 Dec 2026 01:00:53 +0300
Message-ID: <20261223220056.58-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223220056.58-1-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
check_emulate_instruction()"), which made vmx_check_emulate_instruction()
return X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while
the CPU is delivering an event and the emulation type includes
EMULTYPE_PF, and removed the EPT misconfig special case from
__vmx_handle_exit().  If an EPT misconfig occurs on an IDT access while
vectoring an exception, KVM re-enters the guest with the event still
pending, immediately takes the same EPT misconfig exit, and loops in
KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in handle_ept_misconfig(): report
the event vectoring error with kvm_prepare_event_vectoring_exit() using
the fault GPA and return 0.  Keep returning 1 for other non-zero results.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..edf3239d2dc7 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6008,16 +6008,21 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
-	gpa_t gpa;
+	gpa_t gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
+	int r;
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	} else if (r) {
 		return 1;
+	}
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
 	 * nGPA here instead of the required GPA.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 	if (!is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
-- 
2.43.0

