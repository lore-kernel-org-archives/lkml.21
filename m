Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376591;
	b=1ngl/7h9z4qZESS6eLNZkXAjh9GAjZzIARyPWTtqKUQDikDNwzlUiWCGbOQZ1YRjb0Q1
	 Z746VkNVOb8aobm02QL96UWALqqcVG2+o9T1c93Af0kK/opd6wqDBK6filtjF3TK+dHbF
	 gJJRn2/518UkmuA0jYFVMYlJamodT4a28qdZ04Arh25AatbEN9XGds7E6eO/JRpT++dpY
	 WVRuDIuYOmVKN6Evg3g5jPlGww5VA2XszdUevpb0cl01yONQ2W75tTmZmAwXGNT4TI5Nh
	 6UreIF1Ql1vkj4GoBO6wYI/v0T6ZKYvhpIQ0vLWWunLGqdN8q7xMYIxtXMlii0cjA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oAKnyQeiBUbPTo4V5yTANSd8NeoGycoLq08tKeyJ59s=;
	b=hd57oGSPt64st9KbuVNi7IwMC6VttsYp/RP1kOPr54u1dNsX0UHJNq8f3zkgkcxGwwWz
	 Ma4I+ZrkDqRuEVnwT4aKKI18BIivlNICVEy3EOYNCSRlkqwOmcighpGLlHSENxkxrybxe
	 PXPj3cVx6d7RcHBb1pE8jXpazFF0CER732YL0z+AAB8pS+MZkXVkeb8sTvRBmUvAeIZAV
	 Siiwf8nitERuoCLOpYoyDT15AEsrlewgChnoLL2XUfI8QbkR7ZTMRZ9Wi12zXbxoUvJmG
	 mwfwmPHtWEWQZkxfutfgWg17ygYQ8ZYr8QiWVaoxPM0Iw0HEKocB+Ac2Buu/e1qwWzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GuUT7zSN;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400AB606A682
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400AB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GuUT7zSN
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8660622459cso1200505a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376589; x=1797981389; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAKnyQeiBUbPTo4V5yTANSd8NeoGycoLq08tKeyJ59s=;
        b=GuUT7zSNhrGr3dW04foYtTRm2ybGGiQYr8TtF+/Isgs1IbChzWy79b91ilexOBNGlW
         L8FYctTJBgWbEChKAF1hku04fy+KF53SwJ3p38d35pncqfBXY4skE0agSOij1d7m+N8f
         sI56YFiG5aEgTaWUk+30xn4osmaPZ7RxB4e2+Ve7YA36MEXjYHnXKc0gEqmcTPSDcPjS
         OF7NjqKKdG6qzMEQOmQ6w3ScWGrIf1y6TsCFLi6IZg7usmA1bnO+KV1uy7wrmRkzCByp
         EB85IduskkhzxVYfgXceWFld8ObVBYfx1qvN/BC1zlmn1uSh4I4oqlEBOqC8GxcLdDr4
         XiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376589; x=1797981389;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oAKnyQeiBUbPTo4V5yTANSd8NeoGycoLq08tKeyJ59s=;
        b=mq0D7BgYISJwvbRsJmN5Nm1/XeokyisIVaQ1qka917B7xMOqNmxj0+Je1R+PRzDZ/2
         HyBO2Qsik1KBI93GNi22xXyxMl1etSWYv0zgpOOQSZ7flVp9oyg8R0zqCnPDhx7T+61c
         gGNoQvhv/kbbG568vN2ZAhwf2IJBS/izD3xq2SW5MlcF7ZD+ywm2f6c+L/6EeyJagcmk
         GEDL24EbNcYRQy5Ezwneh2kqWNnPSKCewtOKqJdJ6/Vx4iSmevSLB/qn/XwsymZTzJWE
         QtZrAhRS0dE5YBGgdKY9vggfP07tJD5ivtgoVHMh0hrZC316lR9NEqbEXDX3gZr7Pdh2
         lufg==
X-Forwarded-Encrypted: i=1; AL+hErHIPguwE5Hdp1AXUFH+okfa7O1E2U3b+HSomD08Wz8HictvGiwcMwp9CuAutcRYQurY0Qa1+xVOHuLhjVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF48F+OQPs5HerIAeanqpS4JuL7RK97LTS4l53BzyHCByjsUecs
	UG1TO/pst/PRfSV1BzMkXHg2nCzQPrDNTEMhdU89Id9MJm0fqG4gKCleaNmnKFOCCC5LtuowrQh
	WXQTDKYFil05q8CdXwZSBLUcy/0+0J/K9OA==
X-Received: from ioo22-n1.prod.google.com ([2002:a05:6602:8656:10b0:9ca:dc6e:2262])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:160b:b0:719:1627:6c11 with SMTP id 006d021491bc7-71fe4ebb401mr345626eaf.11.1797376589003;
 Tue, 15 Dec 2026 15:16:29 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:27 +0000
In-Reply-To: <20261204181556.1418843-6-yazen.ghannam@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-6-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231627.142946-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 5/6] PCI/FLIT: Signal Flit Error Counter events with ERR_COR
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

I spotted a few spec and lifecycle edge cases here:

1. RsvdP check in flit_err_cor_usable():
   PCI_ERR_ROOT_COMMAND bits 3 and 5 (ECS_LEGACY_SFW / ECS_SIG_OS_SFW) are
   RsvdP unless RC ECS Handling Capable (PCI_ERR_CAP bit 24) is set on the
   Root Port (PCIe r7.0 Table 7-155). The root_cmd check should be gated on
   that capability bit, with PCI_POSSIBLE_ERROR() checks on ctrl/root_cmd.

2. SIG_SFW_EN / RC ECS fallback on Ports:
   When flit_err_cor_usable() returns false because firmware claimed events
   via SIG_SFW_EN or RC ECS Handling, patch 6 bails out cleanly for
   Endpoints, but Ports fall through to IRQ mode (pci_flit_uses_irq() ==
   true). flit_probe() then toggles EN, programs INTR_EN, drains the FIFO,
   and leaves SIG_SFW_EN set -- hijacking firmware's counter and
   dual-signaling both OS IRQ and SFW.

   Separating "hardware lacks CAP_ERR_COR -> fall back to IRQ" from
   "firmware owns the counter -> leave it alone on both Ports and
   Endpoints" would avoid that.

3. Devices without dev->aer_cap in aer_process_err_devices():
   For !dev->aer_cap, aer_get_device_error_info() unconditionally returns 1
   with status=0. So a Flit-only ERR_COR from an AER-incapable device will
   also print a bogus "Correctable (no details available)" AER log,
   increment dev_total_cor_errs, emit trace_aer_event(status=0), and invoke
   cor_error_detected().

4. Missing teardown & rearm gaps for ERR_COR mode:
   - Because flitdriver never binds in ERR_COR mode, pci_flit_exit() frees
     flit_info without clearing EN / ERR_COR_EN. Safe hotplug / sysfs
     remove, aer_remove(), and kexec leave the hardware armed and emitting
     ERR_COR with no handler.
   - pci_flit_handle_err_cor() checks pci_flit_err_cor_pending() outside
     service_lock, so it can race with pci_flit_rearm() and pause/wipe a
     freshly rearmed counter.
   - Besides aer_root_reset() (which Sashiko noted), DPC/EDR resets and
     aer_fifo overflow also clear PCI_ERR_ROOT_STATUS without rearming.
   - Skipping config reads in pci_flit_err_cor_pending() / pci_flit_rearm()
     when a device is in D3 avoids unnecessary config accesses to low-power
     devices.

5. On Sashiko's is_error_source() / PCI_EXP_AER_FLAGS point: in PCIe r7.0
   sec 6.2.11.2/6.2.11.5, non-error ERR_COR is gated by DEVCTL.CERE unless
   SIG_SFW_EN=1, though once patch 6 includes Endpoints a VFIO guest can
   clear DEVCTL directly. Worth confirming against r7.1 sec 6.2.12.

Thanks,
Priyank
