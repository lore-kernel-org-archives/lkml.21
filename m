Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415990;
	b=Oa+3Zbv5bs2ksxYRcX8lqFIqhOgBItiHHyzTwMnMeISo1BlWfIsVSgnm4TJdk9ea0SUl
	 fS2K3oJvvTOLhh5njAdKBfM5X6OoctLsVE81+sXkjq+P9mLc5bQVw3XnqgpCJ3LhAmPdE
	 nR47cvQsHB4TqWf4TGUE048uCuPs2C4v0jysKSjVRigGaoohfiI4eR7IcNyQiDU8Gz4H1
	 DMvLrn4BmLGApjdfQV8QUUz9k0K63C7q6G4n9CsE85EfJQClXezn8eGXFlbGrNWYM1pNJ
	 bqBuOSE3RDpObxEX/VKg6WFKCNxL8CQnCai5LM9XeuT49jw2YdmUzTM+6JNFYt0NAxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415990;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=J/8ZIXkU/X5tClYpsqssPFGUa846+sfCIddQ8lxj2Rk=;
	b=M3N12+/zyE2ODv7/yDX8S4RlK9iOWl9oJzQAvykJVvIU1p2SrAEMa8rQHEWNnFF2AbkV
	 1jiidwdjYzMc4eUcfACLQU5bO/gCjpJllKk9LDx4i7QRW+Z4jAZV/xmE/hlIlBKoKvoV1
	 eH5vMNv6bj0bci4/ZZHE3Dej/RtVaRi1zjU991zLbfnLG/r0ok8eHr1UmDYRevGwZHY/i
	 v8HANLsfkoLetspSJYFdi9bnQOULuScoVagq+806wnd/vLdBdpyy4VrZPnLYjjcKCa9wr
	 QywrGsRJGgtoXLlXlmgfaueq3S08cTf2R2/zR0FoDCFSWWbrwV2YCbmjBCxmfYmzJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=p4QN07iJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hAVWqYGq;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E45160A260E;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E45160A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=p4QN07iJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hAVWqYGq
Date: Wed, 16 Dec 2026 10:13:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J/8ZIXkU/X5tClYpsqssPFGUa846+sfCIddQ8lxj2Rk=;
	b=p4QN07iJI94G67dndWecdaG/Qiz638e/fCSWHkBbMpZk95rI6VIOXyC4xPGXAFGAZMYKqT
	9vf3t4wMYBGbERBpP8dvOOF91tJKLpo1JXjAxzNE/AqopUfnQb5hHCHQbh+Y5bWaxSHQYD
	Qw7sCmeXdc1j+KO6pXrKMA4IUu6Ft7ysR4HHTgS0IOd+DvCXP56zS4N4oiNViyYVS4Mdbi
	HnqdF1rMTv26cEyoyu+VvXfNqA7NU68+K25YRbrif4QwdHj9HSDLLfeSc8xhmWIuVXkbX+
	YQXfsWs8wdIdN43p2L2IpAIs1BB8JbN7mzJJeCU9j3MvFdbneXXCJBvsRilLBg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J/8ZIXkU/X5tClYpsqssPFGUa846+sfCIddQ8lxj2Rk=;
	b=hAVWqYGqBHeOTViv7i7cNywr2Oknrs6V/YWrfxwYasjpzH1728qRXdOTtCAKPjQvPPbCmP
	2rPlGgPkHMVvRNAA==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Fix SKX/SNR/ICX PCI extended
 umask truncation
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-12-zide.chen@intel.com>
References: <20261215193523.985078-12-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598566.3929465.17649495000978559345.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     d107d2db2ae2c853c2751736c3f2710964d80fe5
Gitweb:        https://git.kernel.org/tip/d107d2db2ae2c853c2751736c3f2710964d=
80fe5
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:20 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:37 +01:00

perf/x86/intel/uncore: Fix SKX/SNR/ICX PCI extended umask truncation

{icx,skx}_uncore_upi and {icx,snr}_uncore_m2m set event_mask_ext, but
the callbacks snbep_uncore_pci_{enable,disable}_event() only write the
lower config dword. As a result, extended umask bits are silently
dropped on enable and left uncleared on disable.

For example, on Ice Lake Server, the UNC_M2M_IMC_READS.TO_PMM event
(event=3D0x37, umask=3D0x0720) loses its filter, and the hardware counts
all reads instead of only PMM reads:

  # perf stat -a -e uncore_m2m_0/event=3D0x37,umask=3D0x0720/ -- sleep 1

Use uncore_pci_{write,clear}_event_ctl() to program and clear the upper
dword at config_base + 4.

Writing 0 to the lower dword on disable stops the counter by clearing
the enable bit (bit 22), matching generic discovery and other uncore
disable callbacks.

Fixes: cd34cd97b7b4 ("perf/x86/intel/uncore: Add Skylake server uncore suppor=
t")
Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridg=
e server")
Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore suppo=
rt")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-12-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_snbep.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index b5f8d62..9dda34d 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -604,18 +604,16 @@ static void snbep_uncore_pci_enable_box(struct intel_un=
core_box *box)
=20
 static void snbep_uncore_pci_enable_event(struct intel_uncore_box *box, stru=
ct perf_event *event)
 {
-	struct pci_dev *pdev =3D box->pci_dev;
 	struct hw_perf_event *hwc =3D &event->hw;
=20
-	pci_write_config_dword(pdev, hwc->config_base, hwc->config | SNBEP_PMON_CTL=
_EN);
+	uncore_pci_write_event_ctl(box, hwc, hwc->config | SNBEP_PMON_CTL_EN);
 }
=20
 static void snbep_uncore_pci_disable_event(struct intel_uncore_box *box, str=
uct perf_event *event)
 {
-	struct pci_dev *pdev =3D box->pci_dev;
 	struct hw_perf_event *hwc =3D &event->hw;
=20
-	pci_write_config_dword(pdev, hwc->config_base, hwc->config);
+	uncore_pci_clear_event_ctl(box, hwc);
 }
=20
 static u64 snbep_uncore_pci_read_counter(struct intel_uncore_box *box, struc=
t perf_event *event)
