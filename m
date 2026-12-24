Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107663;
	b=YtxDI6M8yRFWPnyqW8RLrF0sL6yfzXWnxYdnKTuhpa2dwos4Ly3dTwHLIYjkvwbg1o7q
	 OldniZkuvHiXLgZvTHUldf5W7mN/gRiBioDAXbdy1bLkS39OEzRnmoTrzrVYLCz2XGFU/
	 jcUvhYZDJzCPPWbrtxdc5jI+0l1qSzvKAM7i46/z/UjVVX59lNkf4Dj0iUg+PZ9IYwClE
	 6KBt6vrkbBGJyEyF9/QYP7lbRYloJm/KtHD/6KJuZnBKVNNWxFK7OiL5HRlqoBvHLb0GB
	 QJWSmZ+Un7KL2h0heo6dssozdtmjXRj21eZ/Rj1toU5zfIynbLxNAJuciM5Zc00pRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
	b=CTpNfiifSiurWZCKR2vFxxo+m4F0OjQN+QajFj9SibcHnUgA94nKhbcT21skQZrd0VD0
	 B2RssDUA9eLM9nR/fe0hWI3i74fAmjV1YzidtFpUvnC3/N4LQZP8C5gv+lHSMgvVGxFx+
	 IxcX8avoc6iEoKLXb7G6tGjHMlMFLTnFyit4iFDWBAL4HG3zzmsELeZ2Q36LaGWcBwvU9
	 RjubV/BRG/fhrgKGX/MXzKcbAyN+KaUGcn8paCUGs4yfG55ACy730utACetLG9xK5bhj6
	 eA6rzFid74l8v79HSyKheBnZ4P0SPCTSpQ3IHUA2IaK6yTcx2RlOEbeJalYdwYOwZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJrVryI0;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C71606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJrVryI0
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so2570675c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107662; x=1798712462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
        b=HJrVryI0XDvQRPasQLY/R1T0eZ4LzfY+2CRGrAHtO57xeofXzZxcIWR/BJiWBKSNGU
         VvtC5jEjtOuA0aHIyZFrj8mxyRXUsnlJrbYFHcxOGEym1R/LCkPCIfSy6mAyCbQZfBCK
         mI311+z/Mu+vPNPLMyVKjWndzptnzSDTUdZLKaKTJqgD1TZSogapzH1rA+dyBcfsYvea
         T7WwjbqAeEzN1bmEVZoaEdT+u4ndY5qcLv5eqBTAyvbyXrYqPD9y9uU6YdX41f5A3BuF
         rdAOimkukyDf/rOoek2YZ20a5PXclN29q/VB1ltZL7SEupV/uHT57HgCwbBitoBJbDj+
         YcqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107662; x=1798712462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
        b=luhI7c1tDlZIKE8modpcLRpAOVVFuZx4tN4hrvWOUvArsngB7kuTiZDttjhNU6YGSL
         WFxoW5diaKg9esVvR6sHtWngN0FgGau3jTa+kiFteuDtmbwTHhRCjX06FIQPHZmZixoM
         UMDuYGI77Dts5DsumezKPsg8E3JhtVgRwEc9I1cRlJiNvpOgv+vdu3oXAYT+nEdO4NPY
         qSwH6rGJ2GLH8SltP7BeleoIo5sjBubL+T423z//4BjjPWOBjrUyH8j144JIpuabkOeJ
         eLKN397C6yyZFOGoigASc1G4bk37ZYWO0IZFAC3VdaxFnRpYIaN6hUYzh0K5RGCdjIxc
         SR9g==
X-Forwarded-Encrypted: i=1; AL+hErFXOgxtKq7/vNwnnjX4xmVisj+22nrolnLLEecAm6W53/6uukATOynQV4lElgsoNcWWUoYJw7ttP62iSo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbXNelRJ7kDHytIgnYxZMZpG8Ve4bxJtFjTT1bmq2/biWGVC1O
	BX/P/xbU+76FF+h6J0w2Z41h6YdUwZK0NHU5XGhbJRhmoSxp2A+4HDM2
X-Gm-Gg: AZFdTZfmcRn7RtdM7mGFczpe/QifaDhjrPX3Lxe3jD8O8WWTB22UUTuqFkY6VdRVmQd
	75fRza9xFAwN4/LaNfWgsPy3H0qyzBh+m24ooAP8IMchmjBEp0zdNw6ntJu3h0wDMEf6i6Cjs4e
	lT3yYDe/6ItzRjRMEipYJnvZKMF8yIfUNdI2LNxx0ZZeJlwMNrYJN4xjpz+V/gm04Kom1ASfd2r
	hdOAK3ABR0pY28cZuP4ETyzcCsVhxabg79iSY+31xkSKwkgRwCqTb38poleFTSH4DCsMBZaflkI
	N2SExphSpw1HvK0flEwd507Z1+cNOXHP2u2oKR+meTQHcMrmzJqydy4dzCUFuqC3xQ/A6nOuFst
	BfKuxn5ZXGpjEwUGUk45D789GBIs8+EU3ii/buOgKwvC9LNG3+dKN3PxSBXckOixgWFaLbHmrcK
	h3v6jhDt367LCUqVXc3Fa94Ridh4qMloejRXhlEYB/WiyVKoB+7879B9ygv/acUjeSB1YFRSf31
	uwYQqKlnYMj2561QeYDBo00kE9rXvgPFod8W6uWZbkkIFmgPg2hYpUOHE1i99sJ1iZmDuvP4szI
	fK8sW9p2Zzme08iaAKUmSf3uTIBkpsCY3cll1yh1xiY2quKP2i2668qVDx4tWSCK8tz8lf4XDdn
	B62wzwhK+/OoUrZc3+BXWcixO0TzcJ7sSe5O92JE8
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr7613546c88.13.1798107661640;
        Thu, 24 Dec 2026 02:21:01 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm56681980c88.11.2026.12.24.02.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:21:01 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: anup@brainfault.org,
	atish.patra@linux.dev
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Don't count hardware events on firmware counters
Date: Thu, 24 Dec 2026 19:20:49 +0900
Message-ID: <20261224102049.2663606-1-holyting07@gmail.com>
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

With SBI_PMU_CFG_FLAG_SKIP_MATCH, the guest names a counter that is already
in use and KVM skips the search for a suitable one.  KVM doesn't check that
the counter can count the new event, so the guest can configure a hardware
event on a firmware counter.

The rest of the code relies on the type of the counter:

 - A stop with SBI_PMU_STOP_FLAG_RESET marks the counter as unused without
   releasing the perf event.  kvm_riscv_vcpu_pmu_deinit() then skips the
   counter, and the event outlives the vCPU.  Since commit 16b0bde9a37c
   ("RISC-V: KVM: Add perf sampling support for guests") the event has an
   overflow handler, which uses the freed vCPU.

 - A read uses the event code as index into fw_event[].  Only the codes of
   firmware events are checked when the counter is configured.  Since
   commit 99594f75b49e ("RISC-V: KVM: Fix array out-of-bounds in
   pmu_ctr_read() and pmu_fw_ctr_read_hi()") the read fails with a WARN
   instead.

Return SBI_ERR_NOT_SUPPORTED if the types of the counter and the event
don't match.  Without SKIP_MATCH they always match.

An AI assistant was used to find the bug and to write the fix.

Fixes: badc386869e2 ("RISC-V: KVM: Support firmware events")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested under QEMU: KVM now refuses the configuration, and the sbi_pmu_test and
get-reg-list selftests pass.  6.6.y and 6.12.y need a small backport.

I'll send the reproducers to the maintainers privately.

 arch/riscv/kvm/vcpu_pmu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea78861909..7c81d2b0aa 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -806,6 +806,13 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 
 	ctr_idx = array_index_nospec(ctr_idx, RISCV_KVM_MAX_COUNTERS);
 	pmc = &kvpmu->pmc[ctr_idx];
+
+	/* Firmware counters can only count firmware events */
+	if (is_fevent != (pmc->cinfo.type == SBI_PMU_CTR_TYPE_FW)) {
+		sbiret = SBI_ERR_NOT_SUPPORTED;
+		goto out;
+	}
+
 	pmc->idx = ctr_idx;
 
 	if (is_fevent) {

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.43.0

