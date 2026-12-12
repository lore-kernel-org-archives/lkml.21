Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118714;
	b=il6Ik1Twga/zSzNkfvJKZtj8l5C2NC/n4iabDYPto+c3wTOjMpc7PghN0eHWgoVOexr0
	 GXEyVrzXGKi51pwfMxao8sfvZ5vZAJPW0S9iPIPIcXzjoBonnlrM+2+FLH8XhukYYtrHd
	 N5kOjTu//lXvWo+hyXwqDGkjE1HtDLwz1EXEmIWMi9j40bsw52MitW/F7RMZF7kXml5Ro
	 +I3Hpib+ESer/eujs6wHMB7hBGqEIfdf+XaoDiCRbKzeDEcMDZVPZNtvXoVda6+sLi/fP
	 M6Vm4wrMhEeUtXoZnHjG3wJRY7JVk1x20QS66zYPs+wDGwz5U/q0n3VRZNomt9Ja/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/TSiU9J44Q/UG8Uiv8s2La1Up0HRfZnS1xRJfCGkeY=;
	b=oNpm6s1whYmUc5elVW3vINirF0NQDoWUO7BQ0PQJjwbVMbuk3goESfb1/FxQ+0h8naik
	 CGTayM4oHgyYni8qZGX7vFnRhTwNMpHCiykxdFd0TztNTPX8WZLT0VLS65g2KjB6Sf+mM
	 rClar/dMT8JFp9jVRYiaEOxz0OfcTmf0llgw4F3aT8JFkiZ5MpdlCsnDJugm+y92ro5CV
	 zbV7SrlfotKqN2ygY9GisqKZZtbaLQXUyYEOEZlsWzyUpsn02q+H/1Iup2CI57RkTPWey
	 MQnvHD4dzuTBVGZb8IyBAZc7YRH1B6f9EXi4H+WZA1+U73eow7B5lvmqHI/hveMd4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J43Uz0mM;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C35C606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C35C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J43Uz0mM
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2338723a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118714; x=1797723514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/TSiU9J44Q/UG8Uiv8s2La1Up0HRfZnS1xRJfCGkeY=;
        b=J43Uz0mMjFWaHv+fCwsR4g9BMmGBjAombaph0JNvtGibVcYmE6SkC0YQIWbOROnwu5
         ffRLDvIP4wLUXlZTAc3VscXDunjoO2BAUlowK25RgCllNzKTaUPAFgC3gD5hszWXZAh7
         JGoPG32j0guWp/S1N1jBQrCsQkPVmxNdwCU0xnl0PSeFVngwEQgClPDcBzDHofSIkWW6
         DqPAt0zCMu0Y+OpizN34TcrW8I3yuHWKXJoSMXkuYcSwutdy0Zdm9WZFkAKp5/xiuOVm
         QyJ/+aWcqgJkPZKxjDJiYYTKWS15MjJru49f4yeEyO0mjpoH1vLHK0f9d/+CwWW0kbUn
         /s8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118714; x=1797723514;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/TSiU9J44Q/UG8Uiv8s2La1Up0HRfZnS1xRJfCGkeY=;
        b=fltnosUIidZGO+8JrLvebdHRkrOqbqvRurstPcEeh5/b0lTiYv4bq9bgN9yfrrDiiD
         E+62v9x8VjFUhOGW211o6Ku/EPwU1WJJUZafzAl+ilN/xxZOyMXYq8fZPNpt0BxkmMXv
         PoX9Q1t7o2FTm+SI/0ubGdd2ii3+KaQb0hBQqR6oRxjBsLlOCabG3ZQjFNtyeWy1aUnr
         GV3j8aJjK8avom+KjNRE+/SwLnVLAKMRtgKdkUxTmLeR5LHyI4xW79wjm0S6Xg6oWC9C
         Udoz7U8nLTAPBNy5Iz/1ckeFqEJncIvHtbJMFEHf+qH6GOUxwO9pAn02r7E1rM1sG9ta
         pwNw==
X-Forwarded-Encrypted: i=1; AL+hErFuUIM9FlwkB8r6ujgR6TBa4o6snx50ElpIX7VDyr9VNGXVBaCxS7SEVGdXSlm9T4tS+/Th7MvbENPW5eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYFWimwSU5U9jPRxGh9w2rutQJDHUq2AnTn0fbps1/TlGphRMD
	kNw7z2ME3bfwd1SX85SzYNF41QxpWtMZ8hl2KT/A9jW3dQtQk8AeOvGJ
X-Gm-Gg: AZFdTZciolMov1ulVRqeRXTdzpWdePWWt5FeUWLeViDdxCJRQA3Jx13IRoXQjL3f1fL
	uqhQAmzio7lgXEe+5JEYwmhfEDJd5xCzTYkZVYh+pYpenaY86yPAB6YfstOiv6Hj0tVtEjTHnBB
	TXlZUhtLwXSsUIa1AeM3kqaFy+KNULDfF1Mo11wJT3ec4q7hgpXs2KPb+pCaOzDF6WKp8EFait0
	fQWwFCjOIuncgR4SyZroGZBvBnKe7ScscH8VjU1xe0PRQugURN5T+PDC80QOS9Ifs41BDpSOF9j
	ChvS5506yQTgFk7tO5peHM8VR9cKr8VE8rnp+N8ZnlB9KtAdq02j+jbtQM/9/HGDM5nO8IwP9Aj
	kUR+3Hz/SV7aF3vSI4s+CfC9TbUnqryhSP0V+2a+5lU9t15FqmvIO2lUnFN6x+tkNgZVgkRItH+
	OVhBvmwyTIeEj+4TPrgfGZX+b1dnXeNwKkTcJDhSMDxzRCldaC0Rc7A7TvP4vwYMDXrhGeNRcdo
	okFxnHMpnqakteNc8m74fBekUx5NRwemAjbDRSi7n6AMcQ6EMRwfFYNsdgOMyKs7KAKULI/U1Zb
	yETyPT/xdF7MOv6bZHaklBqtAIHjAV4r2CCTMjlSpqGcceo9Z7Cpufkql2CPa1MhkXrYG5onXt5
	Mh7qQnMOS6hq+Rm/UyIJUKAyEIcEP4WskCVumh1wPWELpO3DOiHnGtyCXU+QQ+XArErCzi7Ajit
	YRQbzZcfOxChPDIuhSqmFt7s92LDLxmwQ=
X-Received: by 2002:a17:90b:1e41:b0:3b3:b8dc:5e0b with SMTP id 98e67ed59e1d1-3b8dce876a7mr1835576a91.14.1797118713784;
        Sat, 12 Dec 2026 15:38:33 -0800 (PST)
Received: from cs-arch-srv04.cmpt.sfu.ca (cs-arch-srv04.cmpt.sfu.ca. [142.58.10.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm759420b3a.6.2026.12.12.15.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:38:33 -0800 (PST)
From: Mahmoud Abumandour <ma.mandourr@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Jim Mattson <jmattson@google.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mahmoud Abumandour <ma.mandourr@gmail.com>
Subject: [PATCH v4 0/2] KVM: nVMX: Don't clobber VM-Entry instruction length on soft INTn exits
Date: Sat, 12 Dec 2026 15:38:04 -0800
Message-ID: <20261212233806.1736469-1-ma.mandourr@gmail.com>
X-Mailer: git-send-email 2.50.1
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

KVM writes the length of a soft INTn that L2 was vectoring at the time of a
nested VM-Exit into vmcs12's VM-Entry instruction length instead of the VM-Exit
instruction length.

v4:
 - Drop patch 1 and delete both instruction length stores in
   vmcs12_save_pending_event() instead (Jim).
 - Also test VM-Exits that KVM synthesizes, including Sashiko's v1
   scenario (Jim).

v3:
 - Rebased onto kvm-x86/next.

v2:
 - New Patch 1
 - Same Patch 2 from v1 (with commit message changes)
 - Patch 3 now extends nested_exceptions_test instead of adding a new test
   (suggested by Sashiko).

Mahmoud Abumandour (2):
  KVM: nVMX: Don't clobber VM-Entry instruction length when saving soft
    INTn
  KVM: selftests: Verify nested VM-Exits while vectoring INT3 and INTn

 arch/x86/kvm/vmx/nested.c                     | 12 +--
 .../kvm/x86/nested_exceptions_test.c          | 81 ++++++++++++++++++-
 2 files changed, 84 insertions(+), 9 deletions(-)


base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.50.1

