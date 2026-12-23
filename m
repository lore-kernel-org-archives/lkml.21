Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032405;
	b=2WQf4R2zlXNCLvVMBMRetiUsawIGxrD8q4YCtQtbDWXGBwijUUWKVLH846dw1WwPTNC5
	 YX+1qg3mR/c0aCUWWjRGPBxt4rkmZuwWmMo39WcNTYDqCAstBDzXT8uPGjD+DSxVtazRd
	 POUdMB/qbm3UpD/s0Nftxiw4EE6SFdbJ1ilPuFR6AVYA2jzyczqTbh+3Cdc9J1vl6yRot
	 XHzzVgejrJSMW8KGuEEmdZMcZOMOFAss927ojYG/10d3dZNnppPUSJPYD1xCSnG1SM9zS
	 9tNraWOZVp5rM+iLGQ98ZQXhCpU83UXaV49gfS9MZXlVD5JK4B7iuSB2/+MnenE7tLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
	b=jnv2CrEKLf9JWIgec5bWsO8My/m5hESV3WE/WygrmIcsuqLKs07aPoNY4aq7Ez/skAMN
	 ybaBRCJLLDdJI1JziYlsaj1UvwBGF8sgIf92BNPCFskAgylk5tX0B3EF7b1NJ49pIDX1W
	 xnBmLbOCTThxs3skTzKzbk4H6aAC6rbF8EzT+Pup/lJ8m79TN0vCGElw8T9f6JRdZiop8
	 GPuRx9f7IpozJnGcpLxySzNH9qgWdns7ePlju9Zj0DGGB0yM8YM+Sx8fL3SNsDjo6iK24
	 sLVHKIHjuyzPmjj9TkuYQ+tx7AMK54ewGSMkj0Zsk3J8sqYXXGZBby3E1jcmw5bTi5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Tjt+NpiV;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997F960A2616
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997F960A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Tjt+NpiV
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c525b413cceso318788366b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032403; x=1798637203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
        b=Tjt+NpiVLgLLIZWGQiLfKuWOiDfPpx35mSPDUrGUensa1g/EzfSck+x9Ei44lOYmOn
         N4c4SH0RVpWsUzvqaX9NiMc9M3stYSkEEIm1Lvp8xvJJmY64M0I1jWEuL/NQMf+hBv6Y
         rB9Bz/ROrlcusnlegBx1o6kArDYaYBvsPTnj74Ks6lw/gcbeydOGQW3fRXlrnwSn6aEc
         vua4d1dozVwbJbSBAz3eK+urIdnuw/8aSh+lBYL8cgRPqzn9ObIZEcc+ytO/Ss0fKpSJ
         BbkyTEddkanCyJ/MsDtk3qbVNxFOysiVM76EVTx6mjBoGgSqT37Fwy7olvI1E4fnZ+t/
         gFfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032403; x=1798637203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
        b=PeAW7EdI2M3q1YpKNExhQsbiJMytgth0T1byeKFzanpBQsre9kDSKp78vydyZsIgLX
         XvpD+2LV8h0ppRVhhxEuulapLq5LZYFj5C5XaDN+h8rBNImFMjCJ0U4h5Z99uVcRx109
         aMkR0CigN3fntPAqJ+U7isAVsaGSgBb/NCedamD2K8g0Fzl2D5ZXqB1lbx5C2k8/islB
         zwqCZ4XpKF7eLOVr1SXWTzjvy9+I/0US+MmQldhg1S0IuEMcbLo8W/3snmJ7unXiN2TM
         p5s619ueA7GAOJMajGFDdpJdqixnKKxztqVLJ3sHaPTWCloGnQtoTJ4Pt0ztop3O1UZY
         rl9w==
X-Forwarded-Encrypted: i=1; AL+hErEplpEzXggn94HFcO1eqbbJ4zFcusnYu2DgNZbigZ5Vo2JTtULPfGvPRlTITJ61I9XJXmEfPkEG4Sx1om8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA1PvXWgiSVQxIMe3SQCyJfKykkKPOQiHhcG5N8Drtf+GsWpgp
	/G32OqudfWWN9sVuL6got33RnBM2rhqL3xCvo8TPVnm4WDXiWRumgSf8nKSTXgpEwQ==
X-Gm-Gg: AZFdTZc7sv/vqwybiKCLv0b0gKnFluJYWXVW1bs9g/gq8TbIkjzZUzr3O7MMzt8Yp4X
	Vuu91bXQrgcAmpHskMi5QeQlJl/IYCWDN4MQzhOShCXHDEGVvL5s5jtcpBPtRJG+1ntYGjiFeFO
	Zaxq15SvFHmAGzh1PxQO9QsvWUNXHNzqEX0k8EojJXj8g+XnFUQGZvKRGUkBaxKyS8kxCmxLOSY
	rAONeIeOgtNpx3/3cSKvKoTk9/xlcfC+ynYei2uJZh+Z2v+HOiklw61jLpxxlraMykXEOWdl7ge
	dzsrgFTmqLUAsULLEHceJBnkj9JK4IdYQneX8RIk5fN4vuDnAHznP0smWYFTHST5EHkFkGVJMur
	uM43OaLYcd+ac2Kk4U/oLq5uRyqkIGkOsHwlwkOFCEauy6ikZSoC2/LkqDnyA+pdO+P+GNiSnHd
	qIdGfKRS7OKYrxiafAA2+/TFbUdD/29Z+0jsWLqYRF6Q24dCfzIXkWk9QNOhTm0u+oWXE180xMD
	XE9Pzv0dJvfYMrIpLjwpkYriLJf84zDzdpnnuKMYmCj1RskBuuZjzV8D4asuYplT/fjcugfSuEQ
	KTT5+41QDuen9ealAGA2UwANVPPVmLc0PEoNhEouXwWL6RqPD9aakY/pdttFXxdKooewE1+Jl6U
	KhjdraVgrWOP1+PaxJGm31TJ6SdCK1MkVZlGCJ+h38CT/sc9GRgRXgZtbYZQc4y0QlUBZan9mCw
	3S5yC+xoIuNAAze0sUMb1hEJ6oVCqFyVamp5ha6aRE1cjS7hLmnWSYjlxdfgYcgJBLonsQZOUUv
	MdVnLeUG6ViRvYfAlA/MCts46wd7lJ32CWCmUx9lkD+AY6yDDZr/2D2qg9WXJVyIArutvcKrrIz
	SbW8u+DKkZ3quGt6DTWlPyUmTHEqcGCq5Q==
X-Received: by 2002:a17:906:99c2:b0:c59:c1ed:e4e5 with SMTP id a640c23a62f3a-c59ea82506amr366363766b.38.1798032402990;
        Wed, 23 Dec 2026 05:26:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 06/14] wifi: ath11k: do not read a peer after dropping its lock
Date: Wed, 23 Dec 2026 14:26:25 +0100
Message-ID: <598f53df9d2acdd9b6a2d52fdb0ea06fb57cce4f.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_peer_unmap_event() frees a peer under base_lock, without a grace
period. The events for a peer kickout and for a change of its power save
state drop that lock before they print the vdev id of the peer in the
warning about a vdev without a radio. They read freed memory when an
unmap on another CPU comes in between.

Print the copy of the vdev id taken under the lock in the first, and
warn before the unlock in the second.

Fixes: 4c375743c5fe ("ath11k: avoid unnecessary BH disable lock in STA kickout event")
Fixes: 710a95f95586 ("wifi: ath11k: Add support to get power save duration for each client")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..2ef1714c45973 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7546,9 +7546,9 @@ static void ath11k_wmi_event_peer_sta_ps_state_chg(struct ath11k_base *ab,
 	ar = ath11k_mac_get_ar_by_vdev_id(ab, peer->vdev_id);
 
 	if (!ar) {
-		spin_unlock_bh(&ab->base_lock);
 		ath11k_warn(ab, "invalid vdev id in peer sta ps state change ev %d",
 			    peer->vdev_id);
+		spin_unlock_bh(&ab->base_lock);
 
 		goto exit;
 	}
@@ -7906,7 +7906,7 @@ static void ath11k_peer_sta_kickout_event(struct ath11k_base *ab, struct sk_buff
 	ar = ath11k_mac_get_ar_by_vdev_id(ab, vdev_id);
 	if (!ar) {
 		ath11k_warn(ab, "invalid vdev id in peer sta kickout ev %d",
-			    peer->vdev_id);
+			    vdev_id);
 		goto exit;
 	}
 
-- 
2.53.0

