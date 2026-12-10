Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904840;
	b=4/n1vv24iiUQr/yZ6Sh4sWangaDT8NDiUvcNcDTSShXDgS+EXpJ+GbS0gZ2Pl8Ihb7IG
	 RRYCoElxO4R4QFxlDPQqDj3vINlFGyaG5oEV1hCG1iuQDBzQJV5tK1nM/2xpJQDJDWFXt
	 97bwRm0EuLnxwwCY0K9AY9Gc/aDaGhvPNp1fORfCt/uMbT3wMTaZW9G3jZt5iFHRgrwh3
	 qarNxeBe5QGMSbGLpQWSeIBMwLoqUa3UyPM9QOuzcE3K/UVLyXMjj0p0uZXuK7ygxiPbm
	 mWEi3nG5vl6ZJsbGWDZ+yLPRw7j//hEjH5X/T6obsU8nUjejYA9Ky5es6nndEXnMGJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904840;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=trqq+OOFdru/BoUAU8C+yAALrG0YCyslrsJ9MmDJzk0=;
	b=mE53ZRJgofgi49qClR6d5+52c7jB4pxB+MI18UKI0bpML/fPKZbxlH9B5NuwB3M/mPQY
	 2TSHo8VVvoEspso5WmJqnw2p+C65oO/twUggMuLL5BPj1PFfRKTz/LT4jEcrwv8E3JAgx
	 4p/7hkbVXoGEha6oNd3JpuKYsDSru69npsZSXdzMO7gS6NGEPBCIxdEJ94GTs1baZ092X
	 RQPLe1EJIYqoQlcscSJdQU3beOPHy0oncj7KlJJXbma5vG7tMHOZPD9QD2RRiLbo4QVWj
	 RD/dHpCwuKQyt2eDzTq1YPcdfsK+vHEkGpyBazkf0mVoEZHbq4bxMm1ZW3OclwF/7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGnua5zk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0DA606A31A;
	Thu, 10 Dec 2026 12:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGnua5zk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A13F1F0092B;
	Thu, 10 Dec 2026 12:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904839;
	bh=trqq+OOFdru/BoUAU8C+yAALrG0YCyslrsJ9MmDJzk0=;
	h=From:Date:Subject:To:Cc;
	b=OGnua5zkNYRXkqHaNly+CRconvkZuyHoRK/Wr5ntRjFGqxECdkydjMsGf6uAmrg6b
	 wgupjy4aojOaNuSOKo6rk7c10pBiDd2yBziK6cyrKANS2RZLjlgw3CJU1BIQj/b1LB
	 PqtCFLbLfNugrfJHl+5xwMFxa23XAiE7xEA3eKDR8pg1GRosT5Axew3ToVdm3CoCMj
	 J2kDKa7sMmoc8cGMsq7oIMjmt6l0JWBPKhcKmjorENsWr1A/LOCISWon81PSvNYoVz
	 CysolGwqc83QklRYNxNmDYcCjuZ6+0mWXDzR91TpZcswNzXMNOsfr4AWe1LYpNQmP5
	 8FajvciMWC0OA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Thu, 10 Dec 2026 14:13:52 +0200
Subject: [PATCH] kho: clarify that KHO is an expert feature
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2oEkUKX+irjIY2pGISmZKIHSf
 zfR5bncc3YQKkwC12mHQh8WzqmDPk3go00PQg6dwShz1kYrfMWM1DYqFUP2guvsFkt6voRFQbe
 2Qiu3X/F2/7O83ZN8HZnxcFYIXbHJxzElahWO4wsDJxvuigAAAA==
X-Change-ID: 20261210-kho-expert-docs-f5b9ae157d90
To: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
Cc: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
X-Mailer: b4 0.16.1-dev

KHO can affect workloads even when no KHO kexec is performed, but the
documentation and Kconfig help do not warn against enabling it by default
on general-purpose systems.

Make it explicit that KHO is an expert feature for controlled environments
where its impact on the system and workloads is understood and tested.

Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
To: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
---
 Documentation/admin-guide/kernel-parameters.txt |  5 +++++
 Documentation/admin-guide/mm/kho.rst            | 15 ++++++++++++++-
 kernel/liveupdate/Kconfig                       | 15 +++++++++++++++
 3 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index cfa5f18a6fb52..dc6ff8068c350 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3021,6 +3021,11 @@ Kernel parameters
 			"0" | "off" | "n" - kexec handover is disabled
 			"1" | "on" | "y" - kexec handover is enabled
 
+			KHO is an expert feature and should not be enabled on
+			general-purpose systems by default. Enabling it restricts
+			memory use even if no KHO kexec is performed.
+			See Documentation/admin-guide/mm/kho.rst.
+
 	kho_bootmem=	[KEXEC,EARLY]
 			Format: ll[KMG],mm[KMG],nn[KMG] | nn%
 
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 902d171a780af..72806d7e24ed2 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -7,6 +7,15 @@ Kexec Handover Usage
 Kexec HandOver (KHO) is a mechanism that allows Linux to preserve memory
 regions, which could contain serialized system states, across kexec.
 
+.. warning::
+
+   KHO is an expert feature for controlled environments where its impact on
+   the system and workloads is understood and tested. It should not be
+   enabled by default on general-purpose systems.
+
+   Enabling KHO changes how the kernel manages memory and can affect
+   workloads even if no KHO kexec is performed.
+
 This document expects that you are familiar with the base KHO
 :ref:`concepts <kho-concepts>`. If you have not read
 them yet, please do so now.
@@ -20,7 +29,11 @@ need to enable if you would like to preserve their respective state across
 kexec.
 
 To use KHO, please boot the kernel with the ``kho=on`` command line
-parameter. You may use ``kho_bootmem`` parameter to define size of the
+parameter. KHO is disabled by default unless the kernel is built with
+``CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=y``. Use ``kho=off`` to disable it
+at boot regardless of this configuration option.
+
+You may use ``kho_bootmem`` parameter to define size of the
 boot memory regions. For example ``kho_bootmem=16M,512M,256M`` will reserve a
 16 MiB low memory bootmem area, a 512 MiB global bootmem region, and 256 MiB
 per NUMA node bootmem regions on boot.
diff --git a/kernel/liveupdate/Kconfig b/kernel/liveupdate/Kconfig
index f50daee8eff07..12cd1792e5dba 100644
--- a/kernel/liveupdate/Kconfig
+++ b/kernel/liveupdate/Kconfig
@@ -14,6 +14,15 @@ config KEXEC_HANDOVER
 	  to keep data or state alive across the kexec. For this to work,
 	  both source and target kernels need to have this option enabled.
 
+	  KHO is an expert feature for controlled environments where its
+	  impact on the system and workloads is understood and tested.
+	  When activated, it changes how the kernel manages memory and can
+	  affect workloads even if no KHO kexec is performed.
+
+	  See Documentation/admin-guide/mm/kho.rst.
+
+	  If unsure, say N.
+
 config KEXEC_HANDOVER_DEBUG
 	bool "Enable Kexec Handover debug checks"
 	depends on KEXEC_HANDOVER
@@ -45,9 +54,15 @@ config KEXEC_HANDOVER_ENABLE_DEFAULT
 	  features, such as Live Update, ensuring the mechanism is always
 	  active.
 
+	  This option is intended for expert use in controlled environments.
+	  Do not enable it for general-purpose kernels: KHO restricts memory
+	  use even if no KHO kexec is performed.
+
 	  The default behavior can still be overridden at boot time by
 	  passing 'kho=off'.
 
+	  If unsure, say N.
+
 config LIVEUPDATE
 	bool "Live Update Orchestrator"
 	depends on KEXEC_HANDOVER

---
base-commit: a478b8f3ad4a31ae8b4e1d97f13768cf82e3e56e
change-id: 20261210-kho-expert-docs-f5b9ae157d90

--
Sincerely yours,
Mike.

