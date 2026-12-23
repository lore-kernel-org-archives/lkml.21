Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007867;
	b=j9QuJe7k8gd9x2HMenDX/5dvUVyd6923YQvJcMgkQOmWVwcaF7ZJhN/pwJwQU/D2aJUy
	 An7cC/zeqKwnBrZlsV0bUYKA/0psl+Yq70nRAXnHnWQvH4zFTETu3KX9dASo3lvMCH/ep
	 TrFnGP0rOCkhMg/ZBbH02CX++THhexDPH2tm4Xj7S23FCUwlNuq3pQOEbVUHUkQIo/vGV
	 Iue+SJBrRhZW0qmG3u3x3TP/BBBKE7ViPFhMTmECiRGghRj9lgShMPziejWAnMlD4pziF
	 ZSASoKfdvgHonOhRt6S2F8q8KAhKrl4aII1yb5QVWyH2bmsopFktkCafV5333+vAQfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
	b=NH3Rlj1QAPtTPUGnDIdPkjq02tL7Jvb+3JaPOKGnvyIgUq/uR4wiUBSlrldBzRwBVR0f
	 7DllxrPnaUlmFAPGrUY9GfeF8CRVXoxl8CFnL98YgV/FenLkLuFK33havOiEqlkMXoosK
	 rgZmytKPDxF15uyQdiJrRbI7x3RcSBP+uh93goI+XlV9Sj4WCOfrleP4GHHXRV/bIyLKb
	 t6wKgu3vT8QwjNlm2JPe4PTumYCkydck0YbM7uz/Tl5bX+VdNnUkR7SyOxYswtQC5EGkf
	 Qky7mNXJolsfcnwHWdu0pdPLVjTi05pSQW0I2QjrFoSBIZFTDoeyb0RtehMAeQiBnRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DnJ5Tj8l;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0314606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0314606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DnJ5Tj8l
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so1100342a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007865; x=1798612665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
        b=DnJ5Tj8lsNY95sIZEGYZc/sDp1H9N764JlbidUFMQwikLk7JVY9QuAeHxTwCo+ns5i
         LE4l7FeW6smucH0JUOpRxMD5vVWhbGPtE5M70uCgpUngmuuyHBnWtMhirJ40hE3VnFNO
         pEf3tr99dj/1ttYdoQKmAEqcmPhr7knQNiNHfGhqnt7ehANZtBQateWy37KnjyZlkguA
         7DoC7aBLovu5KyG+pyYhkrtWwIjCuZt4+RhznnzP907+DZGsMHr+aty+8rBlqrtU1LIO
         DwyDBj9/9MpYT8Xiq5scKIVB55N5saiu8532C9H8n2mK/Z7tYYVdeUFeCPY80IcsY0Ly
         RYAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007865; x=1798612665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
        b=Juwrc2e7lJ+QkkhSCuUrPDvXkUtwCuinkORjO5s/V/j+OvVhZby6Lfle5+TH37Kx5n
         xTVGlWgLE0CoggMgaonOPQGsYNlmxbe+hbFX4vMUJhu0msHrfU6GtF9xMDHkZGbvNpAr
         08Xb7JzpYmSeTGsHIGR0thrLID09fo24sQuQvmP8BdcA1R2ruS3IuZn1UkJHHzhpNOhL
         FpSFciOBH54LL98fyKZWvjttD0uN1oG+al7q/dVP50StWDblQIu3xCyB1K+HYFwcOL0u
         bu8F3cTytkQFtKFVlOVD6+a9g0p5kI5SyqcvhlO/2wqKZXVd/16NCO5SnafLoin/DASP
         IHlw==
X-Forwarded-Encrypted: i=1; AL+hErHOSXCzpmcnvVeNpSaJpSAufOqvC4zSnPvRHVvx82WQybt2D64XgIw5KUq7V9ixO05hPrJkg6WSeQW3KMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIHS+vOHKgODzM2qkny4VErueUpukDPP1XQ/QQpEl9Z6bbiGFd
	IvzTvM18CyqK4kkXXqRwsGl7UCMqM6cYzfgrkkV1WyyCtkUC/OC4a0biVPLydft77w==
X-Gm-Gg: AZFdTZeSgvAl1jUSQoXLGCb0Fp0sMVVQcqJYgyB+oK40EBPR1IGEGT6Y3oJc0CUMDKa
	X3IhxLAwneHx98uMuBl1bG/oUkAW39ZEA/V3pH+IDKwTS+7+dCjmD9IPb/JWRymo4kAgCx4pAIv
	fzdbBhSVjynQfrCHddccr7zkzhdrh2gPXq4Y5+mXr05Tlm6rwUESYGmoX9GTGFi/jCqrRObwAPB
	bxS4MXxuq5gHAnY7l+3vUy7S4DUd3bie4iN9JeUSQpFa480Hc/2MS9B63MhFYFa9SCQoozYb563
	OOvJLIRwLTFCcc4hRq6KjW5saP4Q9c4bTfEet87sGClGOyROH+hBMc00bHyrUC6xwolSPc81A7m
	4XZPuhndpbVTof5UlXMPgu6m13/MCyF1ar+zXju1/wwtgmo8nkzrkWNRsv3q58XPp/SYT1Yi1OV
	HanQ6mVhYgCRsn8lWN1yzXEPm39SrDTEMr0D9GfXwl5W7jzxEc3OyYxt9e4BwWdz6dY2floXhld
	KdrHju0oMuHdrrNA3NMtKPL20Hs1Qdt0kibJFGYGYGccgji06CaZnBytRiK3JkVNGe6L34CQjZG
	/xyJ3l+curfLD8F0lDOYxKxrT1mXj/ySLCUL9BTvDLCo+G16Grr/SyQ+tHniD50DgpkjFb9fOLz
	bIS1Ekta14nMUxhJDNUvMTa4yP4Y2o3GjhAIX8QXrOv4PLZtg+vjLteUuNZ9V4r+nB/oiyL+wy3
	MMIH7lhRz1pyGtJ2LAJwhf4VDBU/wFEfMuDhqQqXPoPQ6ozVKAQiJx1K+tz+bjrHCLzEXWFMC6O
	TIt7AXJzMVJroqZtIHwvzXGWc1tyLgu4c8WEAfPMrZ6mDaVc60N/ccN8urQH9nYEOW77rCT7weT
	ZvgF7sTldGcal/om6EADLz3pl596n822Eg==
X-Received: by 2002:a05:6402:1f0b:b0:6d0:af82:896e with SMTP id 4fb4d7f45d1cf-6d268370da5mr3460462a12.21.1798007865292;
        Tue, 22 Dec 2026 22:37:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 1/5] wifi: ath11k: find the RX descriptor again after growing the MSDU
Date: Wed, 23 Dec 2026 07:37:35 +0100
Message-ID: <58f58cb2392e0c792bfebe622ac0e085afa5f0e5.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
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

When an MSDU spans several RX buffers and does not fit the tailroom of
the first one, ath11k_dp_rx_msdu_coalesce() calls pskb_expand_head(),
which moves the data and frees the old head. The RX descriptor sits in
the headroom of that buffer, but ath11k_dp_rx_process_msdu() and
rxcb->rx_desc keep pointing into the old head, and the rest of the RX
path reads the decap type, the rate, the encryption and the attention
bits from freed memory.

Point both at the copy in the new head.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9bb86a1a368b4..6008629ffe6a7 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1824,6 +1824,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 		ath11k_dp_rx_free_msdu_bufs(msdu_list);
 		return -ENOMEM;
 	}
+	rxcb->rx_desc = (struct hal_rx_desc *)(first->data - buf_first_hdr_len);
 
 	rem_len = msdu_len - buf_first_len;
 	while (rem_len > 0 && (skb = __skb_dequeue(msdu_list)) != NULL) {
@@ -2742,6 +2743,7 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 				    "failed to coalesce msdu rx buffer%d\n", ret);
 			goto free_out;
 		}
+		rx_desc = rxcb->rx_desc;
 	}
 
 	if (unlikely(!ath11k_dp_rx_check_nwifi_hdr_len_valid(ab, rx_desc, msdu))) {
-- 
2.53.0

