Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276095;
	b=Wstiyulz8m4HJ7xIZwMRRJ6oJAqjlmzLztRJRASjXRGRgDIu36tbZdC8jyGkYweG4YaD
	 i+uUreMzmkcUY8yjKLfTbz0grCJfabYRxtsDEqM6lTBvGzZylSKqWOEHpVcgNgJCo2Zhc
	 YhQwci3B853z+tHKb+xQ0cc0kF9H3IcuwwpizcWaU5ejHd3pbYJEWQ6ZeV/D5Uv9quBg9
	 wQ5YEH6NUyR+VdIRWb17nVA5ZOSmw5haLpo2zJ0HJLoZbclCfzjc8ZZwVgP1UaGwBWN8I
	 PRSKtfKgNZenVDycES1ot6m98/LpYN7XPzr5wNyBmtJc6AKJB48QL37UjNg31aJHmOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pFfhPWLi6Aehxhlri8PBMmzJKihXVh/AL9eTMLH9NHU=;
	b=bpOo+gRNFsRnEWJVJWYt1ekl4IyWEjGO6dtDDw2hxOVo1ofryEdrYyYXcBwzVj65SZoU
	 vbZxnM5jBQZCBh7js1rP7IOh7GYDMNQ/O52NWo5FiDgBx7R6md1GWF9qSUitkukEWdeY8
	 YotkawtCPlQaG9lp8pqxJlDEbCHme3hnihyfDEmlSlBdMdeD6Kd69vyPollBcFGbZ0Uoy
	 mzYzbiIETk++wvBjeRCGVC3xj9IRI9OVlmPsFQ+W73qsuSg6UZiYtY/PIdfymTnTfXr5N
	 ZB14iuwyCVPDsEb8mss3bWNqiEMcqajKMWiDEDqFLhleHYbrnPmEjtiZsLZjD1pbZOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsqFZLAZ;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B30606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B30606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsqFZLAZ
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso11226764c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276093; x=1796880893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFfhPWLi6Aehxhlri8PBMmzJKihXVh/AL9eTMLH9NHU=;
        b=AsqFZLAZqpsJGn1LKyGeNCIco1Mwn/j0Oa5xi7CWv7alTu0QDMSgE+eZ7bUYBqLllF
         3v0KOyTzeZLpLVO0tvXHfpUJ65/MDG1Dv8GWRxLkV99blIWmiu9UOXuWOLW72usEXuN/
         71tzF3aGzNYSFTqqPtDHKDpRy/Cl8G66/vcbyoUgYgqOxwpptGJJz0wVMxqMrim1pIhJ
         GHbDirPw6LNhJT4/huJAdc9XxxBucKM+XjZEFcTe/PaEWVPx/FpD6G0C12SAeNR8qPBo
         qFjVdYPLSuGpfYgrirJuIXEEXzYZEwPivCG514ETUW/Uj2obV+XNN+8wIQxRstUaKihl
         TUsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276093; x=1796880893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFfhPWLi6Aehxhlri8PBMmzJKihXVh/AL9eTMLH9NHU=;
        b=iYUjxr7EUt8151CKHzZdzGSh1IaUtaC/jlFxyadKIN2SZfxc0ZDUN4oRurxEFIz7UI
         caU/IU59A7yru80XFJ2iJLTpTF2DPqtUw35+HYoIiGIvcHUHan9a6lTafaQcb4bTZe5B
         3BeZ+AASmwn8HNcX4nh6iX3BOqIQH5VQ+sRFfpPCGHttmEIuAs48PwA12TY9J27rts+X
         z0jmNhyJH8xrWMU5UJS4bAWOjEXFBnqE9ic9L5JNOPlJRW5y0fIq0PE+DTqm0ivweRPJ
         DOPaBLypaW5OAt5LZZhAPujF1w4N+jValBWHqrVQ0Dlb5PUnIoQqONtUZEqImetFUb7A
         0O0Q==
X-Forwarded-Encrypted: i=1; AL+hErFKNb0CDOY9rPgo2aLxRJmeGkZwctj7K89A/p3XoZ6WPaO+lXXZz1nQLn6/dgcyLZpw5tOa7FdalRZy9s8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FjLtSD6i3EN0HuWEyQ1JIvwyEwhfSV0ShlriC9rMvoyt0LfDc
	ubK9qAXkjKEpAbYTXVMq9UV7xcMjyhO78ymwUHMvywvmOTksPpuP1Eu/
X-Gm-Gg: AZFdTZdFG9XEuzcdgxy/Bazxnm81tmTa3Sl47ogEuzJVIG9xfzIhfs7Ynl2rOMKw0jW
	P1nZP8N2ErmqQQv//HLwprH/AFXJytQELwm0willH4EmBjfbYnvVkatZdKQ5av9XXZh2zYOpGyk
	jdxueRlfisscVBdeg/TdgXJQFdx+gtMMR5bQpGs4WmxtMspV6uxRlGrZJZRGlWftQkC8nDTo23b
	r57pMqv0XjktwcEYIMDRRNRMyC4uq3gbXF0RNUS98xjUyh58FqzmAgLqzre2rD4QHin+URuKDpa
	OHHlOPOYuO5GHAMSt9/n9S44qU+5NjrX1AengwDxCJEO2kKNNHRMRVPSFbWOZV0Xh9ZoOM3pG6W
	qk9nzMgHyooVezDpa25FnV1T8Q4FLxQvQl4JljCy2bDAw+8WCt5yDHn3S4cI3oyNUCQFnsuo9vU
	x6q1wz3epkpqWzE5/8xBB7XiEIRp23WrFX/3klFssRCSeIDhCMKxiEhDKlS4DuVb9lEGco6u40A
	6kpbe7Mfh0MsziSiFFwYaFTJFpdjg5UANNL6F8r5gR08Ls6X6ZYVzeGkrIY8SKPHCuTMJPgZs+8
	NroykjQFcwGyK76l8n63InZjtVCqkTiMrr5ejpqnIOhoM/j66wRvppUo/fMP2BtcnOH1JcltX4q
	bM+S/we8=
X-Received: by 2002:a05:7022:ea45:b0:1b5:31db:cc3e with SMTP id a92af1059eb24-1b5568b2b4bmr37076883c88.11.1796276093336;
        Wed, 02 Dec 2026 21:34:53 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm122877169c88.5.2026.12.02.21.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:34:52 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] KVM: nVMX: Add missing guest-state checks on nested VM-Enter
Date: Thu,  3 Dec 2026 05:34:45 +0000
Message-ID: <20261203053449.25917-1-youzih27@gmail.com>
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

Three guest-state checks from SDM Vol. 3C (rev. 093) 29.3.1 are missing
from nested_vmx_check_guest_state().

Patch 1 adds the canonical check of the guest's IA32_S_CET. The CET
consistency checks were meant to cover it but treat S_CET like SSP. The
hardware still checks the value on VM-Enter of vmcs02, since KVM loads
it unchanged, so this only moves the failure to the consistency checks.

Patches 2 and 3 add the HLT checks: SS.DPL must be 0, and only some
events may be injected. Here the hardware cannot help, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 currently gets a successful VM-Enter where the
architecture requires a VM-Entry failure. The injected-event check is
the TODO suggested in [1]. The v3 series [2] adds other activity-state
checks to the same function, so these patches may need a trivial rebase
on top of it. A 2019 patch [3] had similar HLT checks and was not
merged.

All three are compile-tested only (x86_64 defconfig with KVM_INTEL, W=1,
no warnings). No machine with VMX was available, so none of them was
run, and there are no kvm-unit-tests for these cases yet.

Assisted-by: Claude:claude-opus-5-5

[1] https://lore.kernel.org/all/atqDVkHjdJ2iF9Uv@google.com/
[2] https://lore.kernel.org/all/20261022215146.233479-1-amirmohammad.eftekhar@cispa.de/
[3] https://lore.kernel.org/all/20190819214650.41991-3-nikita.leshchenko@oracle.com/

Zihui Guo (3):
  KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter
  KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
  KVM: nVMX: Check the event injected into the HLT state on nested
    VM-Enter

 arch/x86/kvm/vmx/nested.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)


base-commit: cbe54fc3462b3949ab27b9ae81fb9ddb509040c7
-- 
2.43.0

