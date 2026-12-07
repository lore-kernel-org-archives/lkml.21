Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612550;
	b=WE+5eLwI1tYRw/AlDPTqhO9F6at2CbDsA8u3wzACqH99/qDOy6TeC36mg2mEl1h/n8GR
	 U9P+guWMMXxWG8DtOvOMg6WKorg6gPLj70129carW0cDxWbspVZsERufqLuPOvAh2YJ5t
	 6SADNvzmvDdxSUbRh0+ZNJ7GOqp69k5HkB2VNgj0si6PFkbcc/w1BhFPUYe+weHfA0c5T
	 /cLqBG4Jrnbop8c2Zwl2Kb7hUKsUfYJhz5krkk3PxrsOmfGwAhp34Hod4hsCGhwnB9/ia
	 hP7hhHtHrz3BgDC7zZDEkQ+yuhk6m6uAxQ4U7i4sPTpOp0babhbeO9X5NxK8Bd2dXrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a3Qi0Qyk6+LJ12doM4snBnb/QA5ChPiaWX5/KO7h5BM=;
	b=V3NXPm0U2/P/YFa1eJfmYzp908xJHuv364Gzuz55VVa94d1JiNC2wCoxZKAoaKjz2W+f
	 q+Nj+X1wLMRPFvuexrzQzhdtDdeEjCMI3P0xCmWW4n/6v2nXphKX242YHA1P5j1A8z/Ds
	 muQ/Fy7BNDQ1bPxX8b9oUEogyktGIzItR1l/voP1ABgygXrYIQDrSlmRjxeuqdJ8qwfw2
	 83mVun3SIjVtr9wSWA4IRJoh0PvOnn3XYSutfgmFSnyg2nr3kONRP419ONJ/sNQ0XoLfb
	 vR+yI1mwvA9NAstRtgMSxUw7XIWdM/L7ZDXsW36VyyrAUYUb0IhybkEim8JLEvx9uQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E9pgbEQu;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E7C606A6A0
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E7C606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E9pgbEQu
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so397144666b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612548; x=1797217348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3Qi0Qyk6+LJ12doM4snBnb/QA5ChPiaWX5/KO7h5BM=;
        b=E9pgbEQuFJSq1ZsZYRyGSqD+FcYgbCsfEvTuiiO+t10cyMXZ6LtZAnBYrXeMYYrduB
         O+oR58Z2g3ficCxJj2lp8bWy2kBnIfHmhu0sHCB0W2m02hUwyev7DeciZBG7gi3Ocz+q
         qymps5MmD3HkmOkZKjiwPZTRIUf1qkATYPammP1YBgAy4boiroWAQXbNiQsUDJq4repU
         prciJhSpF1UWBKNQLYzWffRPvqwlhfQgRkY22NwDI/sodY97RzQ+0ZwyKDwOZwSKvExD
         vCMr1zQOt2kYjRXXEETm8P7ZvPFRTOE1hpgPLDSdIWXOjigHmR91OXf2p/mCbm/BvQuM
         9MUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612548; x=1797217348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3Qi0Qyk6+LJ12doM4snBnb/QA5ChPiaWX5/KO7h5BM=;
        b=fS7++HHQCoDVdpQWx1wLxscoi1YEdurgnqFL+mag8bE1dlz0Q2rPpV6z5uvMLcw61v
         bd0sJ5s8oslK6poxcSzK4b+Jwmn4a/MiXd5ZKNIaTv74FwLb86GLYfUB+JV35bx4E8yx
         JKR6qBfTzNHAeJNkLmuIgH+33WwiHcDO52r0iehw1u7rxHt5mRlXOzisyAW+GlNfiW6V
         3qAOGWcRt0I8zji6Bw0i7lCMdXOj0wv+tq7OfCOrjO8LsLI5mYfkq9CdiGEkC1+V+yvW
         2H8M4N07JFFsxeamzC839PRsgMIHWFPD8I7iR4HywcqQXYaLR82MAqvRq5LKD3+zyLlB
         DMsQ==
X-Forwarded-Encrypted: i=1; AL+hErE6qurpC89QqYX+ZVNUEbcfzk9SQyOamYZ5kYaxwGieyCoNHir+V3zauKbCaw7uWLgoV6Lxzpi5iefJT2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z90P2rTrArm+ReKJTEplpbTuXM3NcvbdvrOa2K1e83FY1qujm9Q
	wyJxd3+3LhzJjeRitszm+gJ1RBNA9ZQZk1VqZExJUGwGrp917uC38HTwTmOUzq9oAQ==
X-Gm-Gg: AZFdTZekGA8xzIC1qX7kpxBOunY4TlEj3hDuR840XVGgZypAyVa7zTHmgBa/JLc2Wid
	zlX8gLRhXptF3Y16GPatS00cjCZY14fMKphGRJXw/5qPeFOORHydIbR5ks0ZMhSNtoPfKjTO9Lx
	Tcb64glcxMmPEhO5j81WyZQ3KPzM2nbXVc86CBoi/S97019NhNYBy5H5Sb8nW/HJFqPKUcIgWhV
	P9vl/tNS53fN6WLV8DUboLewPzemi4VnUffYldgbWqKm6vhYB38ux/fD84ooYbo7oMLeehhTsNf
	bSDHW/ulK6CHPVI1r/t6rhpql9kaOSeHmuHRRla1I0wsnk0yzQ4WuYiZdhXUKLQ9HtVq+Okn6Vj
	brxmByXIFwmnvIHucHxz9cjXrfeJRnFJRX90sJbbOPDD/K7PCE0jpXb+rw6+i53Y//PxXWizKBh
	+wO3iu7Ip9U/8FNRXlg0a1ZQHRL9+h89X8/jMoZTOty+Dso4VnBFSIdPVE6nZ5ymTpDC6v2Frdt
	+gPP68vOsAqV3KP2TO5F1piTn0UG3+ulDbFy/2l97doGTMo1bC3arJrk2FrVbIsmUhAtBrGD26L
	k3yuN9ZchNYiINXWaas3x6HOk+IscL8cneGUXZL/8UG42yF3coOgBjBNQ9K9sCU7DS+f2ze1VbD
	+mo1PGvPfgEye8ziQW/zzGoYOhKI/UBxt7mL15mvBMdnJ9oE3GbSFsNrS521yqU/laRGxxFHxCv
	7/mSG0TP71rq4h83wuXNoNG7jXTFVSHJSfUmZNwj4+bX3Hir/Td9qaCCzgQNvUWlisTNnJ8WWZP
	NcHTruhVOB0uztLha5iBbfGjbq112Y3BO3ZWc1biVJnHuPbfuK7KSj6pMKFRM5tZV+n5aa+grii
	4zamFiYkoG2dNnL+VgURwBIJ2TtkoFL0
X-Received: by 2002:a17:907:9618:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c52621da5admr515899366b.9.1796612548298;
        Sun, 06 Dec 2026 19:02:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v3 7/9] wifi: ath11k: take TCP batches as long as GRO builds them
Date: Mon,  7 Dec 2026 04:02:11 +0100
Message-ID: <20261207030213.849855-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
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

The netdevs offer ATH11K_DP_TX_TSO_MAX_SEGS (16) as their gso_max_segs,
but a bridge or router hands them what GRO built on the ingress port: up
to 64 KB (the default gro_max_size), and for a frame list up to 64
segments, where tcp_gro_receive() ends it. At an MSS of 1448 that is 45
segments. gso_features_check() clears the GSO features of every frame
with more segments than gso_max_segs, so validate_xmit_skb() cut each
such batch into one frame per segment before mac80211, and forwarded TCP
downlink reached the TCL one segment at a time under load, when GRO
batches are longest.

The 16 is no limit of the TCL: each segment of a batch is a ring entry and
an MSDU extension descriptor of its own, and a ring has 2048 descriptors.
Raise the bound to 64. The transmit loop then takes a frame while 64 of
the 512 TCL ring entries are free, and a batch keeps 256 bytes of ids and
descriptor slots on the stack. A batch whose airtime does not fit the
estimate is still cut by mac80211 before it is queued.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change.

v2: no change.

 drivers/net/wireless/ath/ath11k/dp.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index a923ba792e4b3..1bdf2f564dac8 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -81,10 +81,13 @@ struct dp_rxdma_ring {
 #define ATH11K_TX_COMPL_NEXT(x)	(((x) + 1) % DP_TX_COMP_RING_SIZE)
 
 /*
- * The most segments of a TCP batch the TCL takes whole, and the payload
- * pieces of one segment past the headers
+ * The most segments of a TCP batch the TCL takes whole: each segment is a
+ * ring entry and an extension descriptor of its own, so the bound is what the
+ * stack builds, the 64 segments at which TCP GRO ends a frame list aggregate
+ * and more than the 64 KB of any other GRO aggregate hold at an MSS of 1024
+ * or more.
  */
-#define ATH11K_DP_TX_TSO_MAX_SEGS	16
+#define ATH11K_DP_TX_TSO_MAX_SEGS	64
 #define ATH11K_DP_TX_NO_EXT		0xffff
 
 struct ath11k_dp_tx_ext_map {
-- 
2.53.0

