Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645513;
	b=AcBZmRsqd7lxY3ZohI3mtz9rj1FfPvxpiONdgM8/ByxD6PrLXoBzVckyLUTUDWDmfoGn
	 j4ulGocat//yk2ErCxnXxTfPh0XCcEZoctiOykiuCdOuj9xmmwbRwUU6Ef2EX2E9VGrgy
	 oqd6Bjy9hUEV/DHsQ8/0Se2Tqhdz43LoIhipxqHZodeOK4493knS3rPEpNzmkfiAWTkGJ
	 NuWlUFOXL00TBHk3/QDFPErn6NJ+ENkiKYzClpcppMZuFT6VOwu4+snoFsC2ixyhasSmM
	 oTuZ4Yp5b04xWVZ9g0+QoniHEzXXpDON22j7YH5SRHQcBO3WWMA+gEJx/7tAIeeFy1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zv0t/rEUSfRPBSjVKrEvKhV8gbsnd9TKee+/qYfNMWU=;
	b=hZMEYB1p2WoyJGKNXQJPdotdyItxJOlWSNjrXNKFHO6J2n414hCtjQd06CVkTrayrcfr
	 dGbyMBaBM+SCxuDageRVQiYf6ikSXRYjP2GQ/lygejD3MJVB7j1Ci5S5K2tCNp2GG+VPo
	 oWFkKymm0VChrzwqRH3n39Jey+UYpuyb0ZBly0YHDU0fiORfFQYOMB/GJUJWJkWcy3y6j
	 ksT59GhOUYZB9lnxxuP1VW+ZywpaJX5gg45RPY+NMUBcDt9Gml5mRbSUHl5ov+GkQdoWC
	 j8eQDaDPIXvitd7DIVHLqzUu7hPnlhZ11MvWYvkmIo8Cjo3UujzMRgHktRmquoq3nfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=QDO6FXj9;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5113606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5113606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=QDO6FXj9
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so6302013eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797645511; x=1798250311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zv0t/rEUSfRPBSjVKrEvKhV8gbsnd9TKee+/qYfNMWU=;
        b=QDO6FXj977Y00QdO9P+8yv30FNd1KDgd4h9qbSf95DzxNVhg/ajhaNFrQi4JEbk66I
         jS0Ff+fllBrkDI8GbBLOeB2I2M+HuXdquqvpOMZjUcOc7SvWelW1QpxQtEN4+5QRLkiT
         +dhO0KFUUK3brclkZBRuDkzeEW9iPs7j/4wjmc5wc2NURWDqfHbhKJq7au4p+37kW18J
         ydmXMQmcpPC9I/fGY06IFS0YV0pZyBj+Y+0FtR77XK85cFzqxJM2VRFogpyvL62TL5Cd
         ecnXDCGu7lbnJ2JWooZD/ZUIxrAbzR/HBst319HJ0z9/vflx9jpO5B3ZdUnS7mj3+YmC
         Scxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645511; x=1798250311;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zv0t/rEUSfRPBSjVKrEvKhV8gbsnd9TKee+/qYfNMWU=;
        b=hjRQoU5EMWEqiUJb4OGh5HIQVqrwaoZv9VK/LznWsusfV1IXJPRkSaXJ6wQWHnTlvj
         q0r86D7Zll1YKI/UZ6D7MDbA3SIngRtSrJb1YrNxBXjknYc5L69h0D3plp8D9mn0WNQ5
         P4tTWsBXplnQ2tL8Er9vICcQaECYQuJGYUnoxV/dE3hnYF3X5eaJhgb6rvjjzOyCxJ/0
         C9tE6VnJypBpgcdm2VHwhxrwJesWy5S1jDYc0bV+fcKex2W+ColX69ZxZLqK5FCQIafL
         yRpi+7bNRmo1vU5EXQ7/TFGfoRv0qMUE2QJnpMWUy2YOX2hir/tnxBZTA12tgXQtVvSP
         cZ1A==
X-Forwarded-Encrypted: i=1; AL+hErESViRptTm2PMQXiXrBamVZlRp39BXLQtxpvn1eMhqizF7XQL1sMd93PPhQJbshHYPZ+JuCtvs90820DYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpEUSGUlyv4kyz95Y9+zGlhrfRecdrEICsAwuD2/vh3xXH2mmr
	FCExQDfA6G+m+YScYeafOkp67IUtC4i8g05QTfjgstP0DgpKb/897DVeGY6JW8MJSXuZyYzDeLf
	kK9d+huonGA==
X-Gm-Gg: AZFdTZdGqCT5eD0HZq8xzTYvxW4rLSDbFa2PjeeysAz9raD36tWjxnk+sfi/bTnze4A
	X2AA096/qPW31rxAKE9hEa9du0dFWL0zWZLzSveaNpZE5TBrARWoTBNrMdGQiv6gBpMAZlM3dwH
	YypSeOtSb6yD5GQEaLw3w1CyUMJ/H/+m+HxuE/uZmldjWfcLrqdCG0LENw796GbzTa4LBZcvT47
	H8A4qDMnuQas/dw9wzqB4B65Zjaqmsu0j86BLFMbavS9x3p89zAorlNswmxW3P53yVcMDpDGMt3
	YQwrIi1ctYGKvUCzf7mlKeMPDVUI0OX6yx/9pgZfyArcvCtDDKvzP9I94J/wFVsW0Iv6gqvvPoR
	J8FDARgLf1eVtHL0XbTKRbg+OKqZlqtmFUpUgoQz+FaS0wrd9Hf8SNgrN7s+bdtobuMgW57C9aG
	3Y35Ud6r/GnFVTUns6t64cHpjrc8eW9s/M5dJySySoZ+2Xgqk2UF7yVCBqZhBpUq3gQ/Ft4IrMi
	241H7xnDh8WDrbkc/v+sNISYCtIic1X0tIBTPLad71Sp/Z3yVpadT74DiesAb7FGIofi8m70vP/
	/qxKskPtA7o5/Zkcs6+GxXzYlQr0Ziar9xeckOyHedlkytD6R8agITUJpqdHCezK8K5D9RVfkXy
	e1sLI3U9Xo0eXFii03NhUX5Z8CCSp7JFRCd32kZ89rw2GkkVwgfnbg7S5tM0W7u0rOjs9I7T26O
	B0s3G+ORYCi9ndwmk=
X-Received: by 2002:a05:7301:1e8f:b0:387:4867:8052 with SMTP id 5a478bee46e88-38a99ce1df1mr637543eec.0.1797645511460;
        Fri, 18 Dec 2026 17:58:31 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-6d56-c0c9-4f18-45ac.sta.dodo.net.au. [2403:4800:34cf:9200:6d56:c0c9:4f18:45ac])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm1356566eec.15.2026.12.18.17.58.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 17:58:31 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH] powerpc/pseries: Unregister the DTL before the VPA on CPU offline
Date: Sat, 19 Dec 2026 12:58:21 +1100
Message-ID: <20261219015821.56939-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pseries_cpu_offline_self() unregisters the SLB shadow buffer and the
VPA of the CPU, but not its dispatch trace log. A hypervisor refuses
H_VPA_DEREG_VPA while a DTL is registered: KVM and QEMU return
H_RESOURCE, and commit b1301797f303 ("powerpc/pseries: Fix kexec on
recent firmware versions") met the same on PowerVM. The return value
is not looked at, so on a CPU that has a DTL both stay registered, and
commit f6aa37c51ec0 ("powerpc/pseries: unregister VPA when hot
unplugging a CPU") has no effect there.

Printing the return value in a QEMU guest built with
VIRT_CPU_ACCOUNTING_NATIVE=y, which registers a DTL for every CPU at
boot, under KVM HV on a POWER9, as its three secondary CPUs are taken
offline (here by hibernation, before it takes the snapshot):

  cpu 1 dtl_enable_mask 2, H_VPA_DEREG_VPA returned -16
  cpu 2 dtl_enable_mask 2, H_VPA_DEREG_VPA returned -16
  cpu 3 dtl_enable_mask 2, H_VPA_DEREG_VPA returned -16

Unregister the DTL first, as pseries_kexec_cpu_down() does. With that
all three return 0, and the CPUs come back online as before:
vpa_init() registers the VPA and the DTL again.

A DTL that was registered through debugfs (dtl.c) on a kernel without
VIRT_CPU_ACCOUNTING_NATIVE used to survive the CPU going offline and
coming back, for the same reason the VPA did. It is now unregistered
with the rest, and has to be opened again.

Fixes: f6aa37c51ec0 ("powerpc/pseries: unregister VPA when hot unplugging a CPU")
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index c4f7348aa035..e5d534b027a2 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -70,6 +70,9 @@ static void pseries_cpu_offline_self(void)
 	else
 		xics_teardown_cpu();
 
+	/* The VPA cannot be unregistered while a DTL is registered */
+	if (get_lppaca()->dtl_enable_mask)
+		unregister_dtl(hwcpu);
 	unregister_slb_shadow(hwcpu);
 	unregister_vpa(hwcpu);
 	rtas_stop_self();

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.56.1

