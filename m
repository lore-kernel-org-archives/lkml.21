Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906001;
	b=yFb1R1r5vgU/D8iFxpMmw1fc0o3y8jdqLUSxaK779zzVCeXZ6zxPGWffLjUEXGHONeaZ
	 mZpI3oQYVjaX1aeMQyDGGQUmlpfyGKW6m2JE96gDhu93EAZfK/iw1fMDUd9Wy9MlOhZQd
	 +CJvZ5STIrmYTrPqbv+Kr7Zh77ueqyWMBEVUtipXgcwC5TSwAjNTCmXR1zSjNQwmUfzmj
	 aWLl3oYs5b8JOhr8XOQPRE+7Jx9ncE9P4JO9ODsDrFABrTD6ib6jdzJloRLsrhrgood11
	 ehTSobFaK+ahDwnx7nhBZNdW9ysD4qO9pIyJ9/Kdi+G0s6Dc54T0+3A9luw/pibBzpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aXC4omqZALV+A+PbKzb9HzPzTN+fYgYf7maqDTnbkT8=;
	b=2I9ppCMayFGez+H9zSqOVdORYN3Bl1QoQ1bJuCQso2Nu2uX9lfcNd12/p/+MlDxBougx
	 JXfW209+KedgsYu9FLlFAG+JVN598CSShWCdKV/Y062giVfLHYMLONRlirJmPxyEJKzSq
	 1otyoJwp+hfmyGv1L6XVBCd7YhYotycqKVyFfmtpg+hbc/GBk4J6sUyvAv2rqRDxiSo00
	 bwsns7/NTVSmd8Rv4HMy3nLEnQ1wJeRKuQqfPW0gYnsIWP71h5XDyIAo+RW/v/Z1JDGjq
	 jtZTK8SGC50xco3HjLWEbKfi9/P8U8tLigEIzYIbauZGrPO1kF1hxPFUwRP1Udf2RvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfkRMM0k;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9023606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9023606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfkRMM0k
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-51ac98da823so62041fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905999; x=1798510799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aXC4omqZALV+A+PbKzb9HzPzTN+fYgYf7maqDTnbkT8=;
        b=rfkRMM0kwz9O9a4I5odLp1E9OMWZkn4JnAI49hEfKUIbF32Sc641B3wSN3aXoRVSn2
         dsNTgFfu/WYEAD41ymJGESWz1RndNTe+Ntgkqw+x/VK+4tuHJIrzHy/XzxKjd+kU4EjS
         wOeGIJ1oY12i4membiYzVbXP1khSD6hvEUrocjpPWCnJHuvNKCun0fSCj//s+1HF32Ig
         HwXCACBowM3EreXcUuI5wvoOMo48JgTyey/Zcm0/WasU+IG4nkkbzQgd97Msv3oPZhHS
         o0dpEjOWq3LM8833csh0eUjK43gcJVGN7cjHsv/KFOWqxE7kvkNoIv5c3KYeBIv6LOdD
         eNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905999; x=1798510799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aXC4omqZALV+A+PbKzb9HzPzTN+fYgYf7maqDTnbkT8=;
        b=gFGW2RhqV6H7WQZKKTIegFngIzIa6o4l6jn9/IlvrkZDaLqq4MKrGi6FxB3MHrE/5n
         hDKcgIbQpHaH6uS7Wm2ArLlb2wkppAaO5kQ2ON8Tc8JdvpkpYEtjIr8Aqx1/yiIOXb9v
         VnGXdcLqcCo2yiUt+Y3rApOymj05Uafu0ePDSBN8WXQQhmevYrVpUAdlhmTYkqlZ1W9P
         ks6fuH9KYd+ie6oc9GOtFu1iLn7mDu4ApGKbSVqqQfwxk0TlTzcAG8RoMROUshiS7506
         di6i1FZAYfdvfYjq7ZLqQ07VrXyufNgcrMmPCPpKfci4shov3gIPmhZMR5SqBjmyrmOl
         b9mw==
X-Forwarded-Encrypted: i=1; AL+hErFlRAXB3qLM7ZbkcWwskGeUYCvkWltAsDMtYD8mxS7MzFeG6FyxFyNY0P3W1bt/r+9KVfkKeL5ulEOLg50=@vger.kernel.org
X-Gm-Message-State: AB4q+uGULSj24jOU3KzBG3KzCOd+9467qp14LSEE2zvLy3ZrMcXOlPTV
	oyTjAO5Zlvg9G9QiyorWxzIertdz98koSh8AIpOd2zehIlvHe7zX9xcq
X-Gm-Gg: AZFdTZfHB3tud5OEVA0FKYqqty/j1OufmEbpMfQcmQjg0LVzBA9NwAe23mGi9Fvl40z
	LZpr5HE8nXvOLnqPTtqcyHIzswQ0+q35Fd6vi9KOvQ7tXFGUMDrvirK1GiReQUsJYyoF6BL75VC
	qktRL3wJ6DNKyqOD84JA5sE+e3AKWrq4U794Tp6gerpqBfM4EC6/t3YVZJvVGggAd5MuSlG+uu4
	xjbbuxmuM9092Mxj7F0ZxzPwp3eHXi4ZGr4S6iiVRyE7NEORIc3u0xR7zq2lbo2CPks5JTGUGiI
	eSlXsT20TK3TglcC5+6ydXMH8RpQo192JdgTSeikpyfVwuaNVT+R4VRSMO1bhPY/+yj+LVyg2zm
	DBHSacfi455XmRoFNiagucqX1bXidnUbEHRXajoOMM5uqFcNNLRzR504dlvKN8A+EnkF9qSi6zy
	/RdL522gYPTvl4d1Fr4H98oOHvH9xWXhXO/M7q/hTlxPdep3YL6BlP6F6v2NtREhkjG5DuL3GJ3
	CJjuZDTB02Kx+KsBrO52CfqTJu6846VNMAE86bRlbt9rDYvpkLV0dNx2PjYsNdt3/ZJ5fubXgUL
	CYFudpcZYRkfXxaeb8KY9prCoB3yHEUIOIUuF10wZRyi1DGJxya5h78B3N+XhdyjAKx6zdT5Wwh
	pvnUUUx+MXZ5mGhf3K3qCvEWlk1NreXgfW7iFfbwQ1O3gPZG9UTP85t6WyFIXM1GiE01/3SdwY3
	+fgr3htKSmixoS
X-Received: by 2002:a05:6870:e126:b0:50d:1b3f:daf0 with SMTP id 586e51a60fabf-51a76d41363mr446343fac.15.1797905999650;
        Mon, 21 Dec 2026 18:19:59 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512097ae65asm8448602fac.6.2026.12.21.18.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:19:58 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: Michael Kelley <mhklinux@outlook.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] hv_balloon: Disable the channel callback while removing the device
Date: Tue, 22 Dec 2026 02:15:04 +0000
Message-ID: <20261222021952.1156521-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

balloon_remove() cancels the balloon and hot-add work before it closes
the channel, so a host message that arrives in between queues the work
again. The work then runs while remove frees the hot-add regions, and
it sends its reply on the closed channel.

Disable the channel tasklet around the cancel and the close, as
balloon_suspend() already does.

Fixes: c51af826cf06 ("Drivers: hv: balloon: Execute hot-add code in a separate context")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Compile-tested only: make W=1 drivers/hv/hv_balloon.o on hyperv-fixes
93204efc930b (x86_64), no new warnings.

 drivers/hv/hv_balloon.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a893..1f4ba43767f9 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -2017,6 +2017,8 @@ static void balloon_remove(struct hv_device *dev)
 
 	hv_balloon_debugfs_exit(dm);
 
+	tasklet_disable(&dev->channel->callback_event);
+
 	cancel_work_sync(&dm->balloon_wrk.wrk);
 	cancel_work_sync(&dm->ha_wrk.wrk);
 
@@ -2036,6 +2038,8 @@ static void balloon_remove(struct hv_device *dev)
 #endif
 	}
 
+	tasklet_enable(&dev->channel->callback_event);
+
 	guard(spinlock_irqsave)(&dm_device.ha_lock);
 	list_for_each_entry_safe(has, tmp, &dm->ha_region_list, list) {
 		list_for_each_entry_safe(gap, tmp_gap, &has->gap_list, list) {

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.56.1

