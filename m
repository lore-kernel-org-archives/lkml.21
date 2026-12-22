Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942172;
	b=etH62RHFjZAdVGZROoJC5XA+23pE3NeFZqlvxVCKpDNDPMdJSRkiQb+WisVtQA4isjwK
	 OiymmmaEzmeqioYBwfyD/cGQAJwfIgvIHvzf182qNpPOyRnDJo1a5juo6e50nJitbF1bh
	 VFjbxCIpvOgOMvxmqmseDrnIcDmwpD0CF7Q3jQmEoYstaU3qups7Pxik/y63U8v/SVrZJ
	 9e1GgRJGcgJcHNmxZ3LnY7EJ1Jih3ZOEmvog3D6yLkoNOnkigySmd0HDe4QusLPGb62tq
	 +tWfMK6DNtDv6YejonNdEOVGM31A3YZJYU7OVl6X0n1G2UmOu1JCiKHtn90qF4UDdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=99gkzcLv9hat6EWgMwMSevyzAEHPGibL4JtcqkJqvlc=;
	b=uXHM3evSk5NW+YXGHFoiXttGGw+YklH/1q8yie5wGpuTQz5svtRK88EwFtFdp1ZJS4Cf
	 3O0Dhe5wVhJ+Fh2DON7kVBjF/Sk1AgVmdv3pGU+caHM0ulFu16rxsQrJkMamniU5NoNXn
	 LgUnvOHUytvv+bRl43NON72eKBPMG7ZhUqBWW/3TJ932YN996PS+PhOatEmA7i3giYNCQ
	 ziYIAINxq7P4rLJgslBNbkoF9lSg8lnpPWBZ7Xxumu4yA9uywlkeRzUGsGOY6CRGVqkT/
	 OJFzwlM/JYXTqu62A76JI8VoW5Ny1Kco8MTr5t1xt1FViXvsUIr2NRgjxb/W9nLAzUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OyGLXCYn;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC85606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OyGLXCYn
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso661347b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942171; x=1798546971; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99gkzcLv9hat6EWgMwMSevyzAEHPGibL4JtcqkJqvlc=;
        b=OyGLXCYnTWUJHbFPWarFvpItwM8E+QwfGyB4wb8oh9htR6NzLkl8Rw5nXttQAkBmZk
         WtZBgAJOwWF8IbAGNNRWPbWkyA1tFpmdEvzmbBWVE2F0FY/ECVz5VoOuJwm5sqtsp4+P
         wBuS4uZ5jJdi4Y34GUNTuOsR8o9hQqjhkfFK5HPZDRParCdOxezopWBG5pUfRkcFl5tu
         LNRstaswM+W5YiX6+HD3Zw+/69hvM4VZN7DEjiMB4Ygtgz7sTTkFLy/gSrr0MUFLNeke
         cVStx3MuRJd487c547l31tbaHw34qgp3iKINNtEwC+er+3dw3Fn08wZiU1aBtABK4UF2
         4J1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942171; x=1798546971;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99gkzcLv9hat6EWgMwMSevyzAEHPGibL4JtcqkJqvlc=;
        b=T6bGAGcVcCbs1Sw1eGGsJai6Kjuv6BpgmisNgFccN/Vrp/+snYSHCCHW1FLX4BMP6A
         0wOFUQc56FKvCyhHfVjAm1Kvk1Lb9DzH3l6a7F/lfehr3Duzj74R/qTlgimPZJJ5AEvk
         C1hfvVFqmj4toyvOos6znVMGpzYNSROBOUXG8VVvRTHINdqdUVkneNWtp/ubruQLsFLO
         XZljMneY3LWZx0pxJMzf9J8CNfGDypTIN10H0N6hNzJxTYtS6IhSYmBop3HWqqO0dV2h
         UWRaJUHeqJVsGhq3rxZXAAd6EQXYrKYBD1C5juGAAvKhbz0zO/t+MXtMe99zK7aD9dd4
         dUsA==
X-Forwarded-Encrypted: i=1; AL+hErFzht2Ea0FophN2VrDiRcoq9kY6l6TIyqzEM5dhTw17jvI6mX+Od6pbWHm4Pi5f7AedBJttTuFsaDRDPuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxhDVyjcPFP63GypaWPKghzTRvtdlW2ygrnYCszgvNTIJ4hmLu
	fQzDlte0lGmSGv4HWRHAidpN/VuzlOHEGykgvyTxDQl1OHOV3v4gvE6/lZmQMaPJ6HfTfw8Iqua
	+1cPJq4hAwaaz5Q==
X-Received: from pfbmc41.prod.google.com ([2002:a05:6a00:76a9:b0:8e0:661b:2e5a])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:999:b0:8e1:2adb:635e with SMTP id d2e1a72fcca58-8f274e281dbmr1858397b3a.47.1797942171383;
 Tue, 22 Dec 2026 04:22:51 -0800 (PST)
Date: Tue, 22 Dec 2026 20:20:01 +0800
In-Reply-To: <20261222122110.689729-1-powenkao@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222122110.689729-10-powenkao@google.com>
Subject: [PATCH v2 9/9] scsi: ufs: core: Schedule EH and fail retries on
 resume error
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Since commit eef1d74bf88f ("PM: runtime: Only set runtime_error on
suspend callback failures"), a failed W-LUN runtime resume leaves
ufs_device_wlun in RPM_SUSPENDED with runtime_error == 0. Because
__ufshcd_wl_resume() never schedules error handling, later retries can
mask the failure while consumer LUNs stay stalled in blk_queue_enter().

Schedule fatal error handling via ufshcd_force_error_recovery() on
failure in __ufshcd_wl_resume() after clearing pm_op_in_progress, and
fast-fail retries with -EIO when hba->ufshcd_state is
UFSHCD_STATE_EH_SCHEDULED_FATAL or UFSHCD_STATE_ERROR. In
UFSHCD_STATE_ERROR this prevents link-off or hibern8 resume retries from
masking a dead host, matching pre-eef1d74bf88f runtime_error behavior.

This depends at runtime on the preceding teardown, W-LUN runtime PM
disable, and PM recovery activation patches, plus
commit 657d7c48b84f ("block: Keep RPM_ACTIVE in
blk_pre_runtime_resume() when already active").

Fixes: eef1d74bf88f ("PM: runtime: Only set runtime_error on suspend callback failures")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: Commit 657d7c48b84f ("block: Keep RPM_ACTIVE in
blk_pre_runtime_resume() when already active") merged in v7.4-rc4 is a
hard runtime prerequisite and is not yet an ancestor of base-commit
e9eeb9739955 (7.5/scsi-staging). All QEMU and hardware testing was run
with 657d7c48b84f applied.

 drivers/ufs/core/ufshcd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 4df28d819ed1..78db909be710 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -10646,6 +10646,12 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
 	int ret;
 	enum uic_link_state old_link_state = hba->uic_link_state;
+	enum ufshcd_state state = READ_ONCE(hba->ufshcd_state);
+
+	/* Fail retries fast while runtime_error is 0; fatal EH recovers PM. */
+	if (state == UFSHCD_STATE_EH_SCHEDULED_FATAL ||
+	    state == UFSHCD_STATE_ERROR)
+		return -EIO;
 
 	WRITE_ONCE(hba->pm_op_in_progress, true);
 
@@ -10744,6 +10750,8 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	if (!ret)
 		ufshcd_clk_gating_resume(hba);
 	WRITE_ONCE(hba->pm_op_in_progress, false);
+	if (ret)
+		ufshcd_force_error_recovery(hba);
 
 	return ret;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

