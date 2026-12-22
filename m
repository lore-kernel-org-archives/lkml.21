Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969561;
	b=KKh++7b06pjKRyhwNWStU9xmvtd8ntnANSZrMyViIleNgMyEzUNUXTmHVfusQRVUP2PP
	 omzKa1DVODi9ccNseO+SD/9kMzXzdfBCzD3uuYpYyoNj89bJ1ra4MoC/uyANiSDeoMFKl
	 eoQQdmkuU8ulOvMwi/Y2fyX/q+RK0NOkYvb6MF7VoxPgL0b2b+GrHq5iEMS3aQLjdvVEv
	 pa3RTkYN248CxeM50105rvnSu4gRfv3HMpTHzbD2+ksj/Lk9c5skadFC4sq5w6EyjcdIC
	 UqwiCYLlkfA98LsnEGadC99D5cs9ymIhc/9Jlqhxf+ClXMqYXd6XGnETuNCpUcAbKZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
	b=fn3/4KDeemsyicWQILjKawk4Hd+IIayLBB3wakERVlp5OO/v/Sf4IUYHesfin2IxvkE+
	 9cxX8l1oZRcBJzyt1QkC3gWiNuSh7H1rQsFHovZcyccw626J1+IhE93UOvXJ5Z9lBnBfd
	 y696tdUWZbny5uyMZGF5fFXOsNrKGjhXI8Xy26iRvp91XV26zdicYYiz6hsB0iDI8R+Em
	 B9lkBZohGyRvr7NcplXrFzDUublZKn1M+vKkJUXVHi434v8Tbq+QNsrcTvII6oNKwnEL6
	 YmA0g0EzcMnNxTu91XyZMonqGL/oeR1tjZhE1UMnn4zpS0Op1LjXDalrCaA9K957rnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyuYLb51;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A79606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A79606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyuYLb51
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so724292a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969560; x=1798574360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
        b=hyuYLb51YIH0CLMiRlZLDIyS0WPY3gFaaOp9xzWocWriUCOxQ1UL9+0e1DoBoVAn7z
         Q2HMa+VeRwrx+q6HIq+8k01mrZHGKy331IMM5xVY9V9JQWw4TSyQvAJO++iu0B4V5uSr
         b4847eNzPdkM2SdbNhIL7RbVX7Aq+BFMU7XAj/T7g2Mk3FYD2aqfFSrJc/lJgLqFWRrI
         0JB/gEXlvDA35v5Yq15Qeq10MW2+GxT6g/gy3IgYDZlZVGLykULsw27A7IIhB1gLJPZh
         dJ0t2ibvFaUolZQUazVvBxg2vywy2m+MfSDUhEaaFJVy8q9LNNRofb5OUugGXvtbDrt7
         QO1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969560; x=1798574360;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
        b=pA7PSgR5botA6hGAhNTwrhlWsJ9JGEQqVarCEjV4shn7vaLPQ8uTNi7kcH13P8Z+AO
         w/9RQD82vrggLB2WezwJx78NKk2QIWRwizu/zP9T0CrOOy6Y7pQ82E1pwWZSARv1m/r2
         jhvrCl/BS77EL44kHTFcbPpzQ/7bI6H0M+nh1+68FujVX6IMtBi9PHtWM5NeZcaFdQq3
         IZBvJTh9I4s0odFZzg0gNE75GAgBdvrK9A/6wZ1oo4MKPO4P99kudhsMF8jxuegHf+eU
         5/oaEdnn4mpt0er8yFtJTi8G9Jfbmmt+SALdHaurkKMRMPqvTuKxWkX0l5bIxc3t5SlU
         5gGg==
X-Forwarded-Encrypted: i=1; AL+hErFdJNWhqW/PSPMC0f0IuuGs8iucYAh2S/gG8k/3FsDv+K58eR//WlBlmmGN0fhOkDYQRYiEyuOL+ZoDsjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs1ARa4whjMivkxyytbqdewKxnjd+VhBvw/so4HTH7lpPVDQrV
	HyRPFmsx8xAmCF6H6/n/oeNlsLBipspoHDL336lvKdouFroEZp7rA136
X-Gm-Gg: AZFdTZdCYCFoqDZy2FKHveoOgzHRUt+latRu/tzpl5Kb1hVDYFPIqdEgdgbWPaxNQ1V
	Zp6BAfUu4c0oDwgzB1cEql4vG1XZYriBYo1K71b9/qk/j02gBkiLxrfviFMORkQ5x6NvRGHMTUe
	UIC6VIbwdnzPmm+CBDBNgPiGJmjdOuA27oneMMlKBW5sowAOS/yWIK00/RnxY4o83z6ZsljqbPL
	KjULhOieACwi5Gc8WMrHRgfGS4uMpkWy3QVXierMA8I7Cci09RHimyOF8ahbQzxCTsVpGsoTRFm
	DXJlqDy+ZYspJEz4rADN8xI814L+nevigajLgcHgDKSg3X31aBkZl+pJc2EzJcXhcENzDuhAsJM
	lbSJjRWkOeeZz0Ddu4uF7mPsmXoEO81c+OpR8igyrf95Cdq4YePt3IIGf8t1/8EeZuzNm6JW0aw
	IoOIRbwXvKQhXo5Z2CtG+AvKPkXcSF1oWoDP6UvEbNVfmziVoeKQDqcBQ6culUjQq417OHpvzp7
	seFd3sub1iDLJ3rxHb42wKPUjfFQniDyHFM169PyNNDmYYbIAumgzn/w9T0znq1qiZG3Tbdivfy
	UYtnXwa0pKodLEOT3eKX894hqDOQWRca9oSWMZWEDuSbhT3DkhLIVb0CbGpg2Ql4dWtcqh/IcBQ
	bUhyM73La0PcD2B/mfg==
X-Received: by 2002:a17:90b:5748:b0:3b9:9380:7b81 with SMTP id 98e67ed59e1d1-3bbbb48d65bmr2986968a91.10.1797969560187;
        Tue, 22 Dec 2026 11:59:20 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76b81967dsm26589315ad.3.2026.12.22.11.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:59:19 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: target: core: Fix pr_kref double put in REGISTER AND MOVE
Date: Tue, 22 Dec 2026 16:58:37 -0300
Message-ID: <88d5e94c-4704-4d32-ad5e-08f354102e03@gmail.com>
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

core_scsi3_emulate_pro_register_and_move() looks up the destination
se_dev_entry with core_get_se_deve_from_rtpi(), which takes a pr_kref
reference, and releases it at the end with
core_scsi3_lunacl_undepend_item(), which drops the configfs dependency
and that reference.

If the destination I_T nexus is not registered yet, dest_se_deve is
passed to core_scsi3_alloc_registration().
__core_scsi3_do_alloc_registration() takes no reference of its own for
a caller-supplied se_dev_entry, but __core_scsi3_add_registration()
drops one once the registration is added. The reference from
core_get_se_deve_from_rtpi() is then dropped a second time by the final
core_scsi3_lunacl_undepend_item(). This puts the se_dev_entry's initial
reference, so pr_kref reaches zero and pr_comp is completed while the
LUN is still mapped.
core_disable_device_list_for_node() then no longer waits for PR users of
the se_dev_entry before freeing it, and the next PR command that takes
a reference on it triggers refcount_t warnings:

  refcount_t: addition on 0; use-after-free.
  refcount_t: underflow; use-after-free.
  refcount_t: saturated; leaking memory.

Take a reference for __core_scsi3_add_registration() before allocating
the registration, and drop it if the allocation fails. The reference
from core_get_se_deve_from_rtpi() is then released only by the final
core_scsi3_lunacl_undepend_item(), as when the destination is already
registered.

Reproduced on an iSCSI ramdisk LUN: initiator A registers and takes a
Write Exclusive reservation, then moves it with REGISTER AND MOVE to an
unregistered I_T nexus of initiator B. The next REGISTER through B's
mapping logs the warnings above. With this patch pr_kref of B's
se_dev_entry is back to its initial value after the move, no warnings
are logged, and the mapping can be deleted and the modules unloaded.
Moving to an already registered I_T nexus and a failed registration
allocation leave pr_kref balanced before and after.

Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..f7cd5dee57 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -3498,9 +3498,17 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 		struct se_lun *dest_lun = dest_se_deve->se_lun;
 
 		spin_unlock(&dev->dev_reservation_lock);
+		/*
+		 * __core_scsi3_add_registration() drops a dest_se_deve->pr_kref
+		 * reference once the registration is added. Take one for it, so
+		 * the reference from core_get_se_deve_from_rtpi() is still held
+		 * for core_scsi3_lunacl_undepend_item() below.
+		 */
+		kref_get(&dest_se_deve->pr_kref);
 		if (core_scsi3_alloc_registration(cmd->se_dev, dest_node_acl,
 					dest_lun, dest_se_deve, dest_se_deve->mapped_lun,
 					iport_ptr, sa_res_key, 0, aptpl, 2, 1)) {
+			kref_put(&dest_se_deve->pr_kref, target_pr_kref_release);
 			ret = TCM_INSUFFICIENT_REGISTRATION_RESOURCES;
 			goto out;
 		}
-- 
2.55.0

