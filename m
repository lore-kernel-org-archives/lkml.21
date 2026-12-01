Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116009;
	b=v4zcaSDCXpZcQOvlY+/44PEi/JsyZvp8SECnDb99dOTFaacP/yL9wJiK5OHmheypFjdx
	 zyUEe5Y0/tjaCZEcgsKau+yYhOE+HT0lAYeQgEH76u5j4BT58VrBLgD5hXRMof94GMeqI
	 hq0b9iFb1oWGTvF85i8l/I8EVic8M+sG8ssYvz34+yqDs3teXiDMytWjqKr5BnRYWGHfZ
	 e6VnUR5/JdDfMh2G0uxnkedMK3D+8aOPm6r2WI9DttvYj2Xpg6pIq/ZjcBfAEpx8v+zr6
	 ytvSab+iGz2E8tUhLjwzOevqSCJSXM9266tZA+j46pPVTF706C4BWvTGd4gzjmP42CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uM892ULXkUQKbUkajascDqEdr6zJEyweK8pVyRNqRSc=;
	b=AqkBgzr693pa2RQ6i3QuLpsbHDNyoOU9cbAEpOK3+rVn0YwKUk+LLv52bTRiRa2BzGxd
	 NMQKCdMgDwhqQYPv1wotppPjzz9RiwrzCjyd6oiZ6X9nIYars1rz+BWoDBaGifq4bhUNa
	 F7Mvl8p0PV9KrP52muMgClgN/+vMGtZlAzZUrG/7lEv/C2rWQ43qHI5yAflvsDLrXfaeG
	 bV7YRfmgAl4rIgMwlgb4pDgnGW1jTPkDZSaKw2xUKiX3RoPPKQyopvhSO5FVBQz/PvT22
	 787eWxYcqLEmHUyvwka8LrgHBD1eqtMR0txqOiqu/cxdAP3vie/NiBFj4fDndHuwMeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFm4jGFe;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CBE5606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CBE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFm4jGFe
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5b910c838so1607103c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116008; x=1796720808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uM892ULXkUQKbUkajascDqEdr6zJEyweK8pVyRNqRSc=;
        b=yFm4jGFeKna8DjGfEFJB//jGyjpHN5gSpL4jy2UJ61cKhRSxSeIbPobQSxDQv2b5bK
         yQGzCntROw5b4r5wurNr4oTq9KOJCcNbyYTUT/kRVBcM1kg+mV0hkS3TxoGsNzsbXFCz
         Yc1I8A5MG1+0i4iyAScvkB0oFXcvRxhFRJW4ac+K3PWFipp/2Psuo5VDa3FyM5iwB6+o
         PETBrbeNvFu47QT7BZkyC5sWK0QKelm4Q8+He9qSBcRQOGhmxU/A8Z/ZsowU8EmdDRtp
         uozNgrn7ULmEncsVRoO0B+EOK8H5euH1zCZIXjpqo3jzuCCj36qOZltmWSIy/X+PQ82W
         Faqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116008; x=1796720808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uM892ULXkUQKbUkajascDqEdr6zJEyweK8pVyRNqRSc=;
        b=lQrHNNaYxur+UYD1LuyiFst667M50sIrh4TAdp6zb9HtnWq/JWyyDv7Y1yerMS9ui2
         xeY62lddowMC2clTuzuCLp7UZvhYUbgzjTN203RqXJzfij/rZoggqOiPk9kNp9PwePrY
         tnVvWE8GUw5kCuxg5/prlFjzrGjNlATpnW+2ImZlWWhCi1UFPYoZgF5h7l+F1lLCf7Gn
         7F/Q+rPgFCVRxEcs0qvy/2dfAxNTnB0uX3kzhBMQNb4LefH71lxC/r+qLHGG6Md+7rpZ
         nEgIHQoEzVyvKUl+55OreHUG9lgUJeFqqkWwdSFxC8AzomWlQP8cfeVNuEx+Mr6qJ6ej
         rFwg==
X-Forwarded-Encrypted: i=1; AL+hErHgpEfzD+p/QCZ37qAHVCNFkghkD0wLImTxONbWi5Wg3V1Rs5rVRCyzIJPyr1yoUX6GhJIcQnwTUZ6aMvI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kdk222Jy1Cbr1Cdt3KTmTc2Dq1cK5GNGTygJ96AchgKYyjvnt
	1bd3RQ3cBpFMlGqVOYTN7mcuKbMOLuyaexODX0i6tqRxd505MD3OUsst
X-Gm-Gg: AZFdTZctWV+56dFy5L49iqRKiVtcISIrVmxiPMszvFBYlL0tjDP0m+asVfDwDJ2jJis
	fHVxaK1YCNdXpubY/ggfUwWZMwT+pzFSYPVggXBp13oL2X/SRGNCME5SrAh9/gDQZ9ZXnLmSXcl
	ymbaoEH3cGboODZ5O1USg6aADBLGD1YCEgumgTb2HGl0D6bJ4gvngig6K3EupMhRgs0PpqGfmd+
	2S16ZmlJKb3p244Mul2q/zdhfkZWM21JeSQgEX7TlXZG7WOBKAJb6qGCBO0mh60gXpIpau+ZMc9
	/qM33IYFHDyyj+xdnAuceCDUpAtkZkJasezK1SYRObyz/KpfSn8AnqHsgyH7yNulsm5DjD+Bf63
	4eZLmbDJl4OWksbovvmtElbWTeSNwZWeOaNJzEPbCgFejox3qrXo6abh41WC1oDKKVnvAwv+1rB
	z+QQHKOtanQZ7JL4teTEZF9ahSEVBNoCEbIW7yL4uiyM+qh/XtOFS1mIPx3njykcll9eQAmSrlc
	ZU5RpCwpB2T14vN0CYKbufO1CVNsXcNnmZiHHbMSeKOawnDM+Om8J0gd+1cMFcgVwZtgtIFMlbp
	vYQ5fX/lrvPMUEFuHBVCSaHtpeAjfDpYLSAHNzbNnQ==
X-Received: by 2002:a05:701b:2319:b0:14a:5284:1bf5 with SMTP id a92af1059eb24-1b55686d5a5mr30828220c88.13.1796116008016;
        Tue, 01 Dec 2026 01:06:48 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm81273733c88.3.2026.12.01.01.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:06:47 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] KVM: selftests: Close /dev/sev when an SEV VM is released
Date: Tue,  1 Dec 2026 14:36:30 +0530
Message-ID: <20261201090632.2482795-2-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201090632.2482795-1-gokul02k@gmail.com>
References: <20261201090632.2482795-1-gokul02k@gmail.com>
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

Every SEV VM opens /dev/sev and stores the descriptor in
vm->arch.sev_fd: kvm_init_vm_address_properties() does it for the SEV VM
types, and sev_vm_init() and sev_es_vm_init() for SEV VMs of the default
type. Nothing ever closes it. kvm_vm_release() does call
kvm_arch_vm_release(), however x86 never provided one: the __weak stub in
lib/kvm_util.c is empty, and arm64 is currently the only architecture
that overrides it, to close its GIC fd.

The descriptor therefore stays open for the lifetime of the process, so a
test that creates and frees SEV VMs in a loop accumulates one per VM.

Add an x86 kvm_arch_vm_release() that closes it, mirroring arm64.
vm->arch.sev_fd is -1 unless one was opened, so guard on that.

Fixes: ae20eef5323c ("KVM: selftests: Add library for creating and interacting with SEV guests")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/lib/x86/processor.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/kvm/lib/x86/processor.c b/tools/testing/selftests/kvm/lib/x86/processor.c
index ee8a1715d844..b716c53b6721 100644
--- a/tools/testing/selftests/kvm/lib/x86/processor.c
+++ b/tools/testing/selftests/kvm/lib/x86/processor.c
@@ -1347,6 +1347,12 @@ void kvm_get_cpu_address_width(unsigned int *pa_bits, unsigned int *va_bits)
 	}
 }
 
+void kvm_arch_vm_release(struct kvm_vm *vm)
+{
+	if (vm->arch.sev_fd >= 0)
+		kvm_free_fd(vm->arch.sev_fd);
+}
+
 void kvm_init_vm_address_properties(struct kvm_vm *vm)
 {
 	u32 gpa_bits = kvm_cpu_property(X86_PROPERTY_GUEST_MAX_PHY_ADDR);
-- 
2.54.0


