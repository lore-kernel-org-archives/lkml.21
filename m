Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028487;
	b=YeGLef2Lj6iafSkveZrB/QqdgEAeeeftf2wUkHjQ9SkqcUmKWIen0e6TNZT/Ju0y1bgL
	 8ha8iVsneJsjVN4KW9MqTUcet5DREn7kWEl908h4SUJTN5vXyqeGBCC+TtA8pBkrd3im2
	 MjBwA65ixLRvsYBt00hSnc1oZ7QcyrKBveQvUtRD629T9vVcT8AfsbeXtzPx79KLOqTgH
	 at8yM9g4JzS7vEW6JAH+0TPX1OSzYkMrJR0jxC3J3+EO3298FNf7S+1orI+j6a0KVHV7s
	 edcMCRmJI1xD8P7pXA3TCh3HKh/L+QCFRht1FlFLusUey77dfUCY4ojQqmQz7JG3TEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
	b=RCF/htZChMt5yD+76iB4Y5LKPodP50sndUBLGo4CQ4Vby+JpGf8J5WX8d5EYwXNph+qj
	 xR1Kz9l/iN+AywyJcnOri4tO7w3k+4JcDH6a7VeBaDJqJPRbTl2KI5Op1iGi1yNRFlXXO
	 5FupyAiI3aejPBGjoINoVXbO3J47rmqxxj8XRz24g4OcLbBOgSqzhcSVXh/RYxzgoOeKi
	 aJ3r4epD7O0a5mv945YAcvMrNYX5ccZBYWvZe957Fm4in2lDW3lq5Qf3dXE+JCsTL5muT
	 7Ra5sQWYDctJfXMmGnrUe5ETrBj4iWeJMgvjrfF0SwP8/ezdq3IOH/OK7r18awJTCkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DaH4y9gW;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B24460A2608
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B24460A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DaH4y9gW
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so276535066b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028485; x=1798633285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=DaH4y9gWw4HcByDWgnbbrPeTjh+d1/mFO8WUfau5IT32cudVdknZVcqYXrtcTAtHoo
         ZuVS8aEyZcY1ep85CMXBenWZv7iwF+wZqt4vV7g3B1W/p/GmCXmvwmrzxDtCV+X2n5Qy
         Unv+HWNQsZtJB2BSj5pmesYjbVJy+9YD7YADB9QnkKl1rbbhRigMOIkbFWNLMM24vkLd
         /tQbSGyN4wS4mpURE7GNON2xvffnkgNj3kBb6Wfsi9LtiPoUpy/NOVp4rxJ/JHrAFfKl
         csrSiNTNQK+0noYR9F7kTnmlGfX46PLnoNYBnsOazupxKAVaNjJkH0BC7t2iL35b5XFH
         xO2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028485; x=1798633285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=sKlLm2a3g1KuOjfL8Wo9bI/Pl9OCRpGoYObYddLSm3AgiTj+JawdnG4uYMb5WQvaro
         qY8IWP8WWVzAYXVFGSs5eM50waW2hLD9W+2mhnRJluTEkdrLjmbZZ8oMqWjryAV3HT8s
         uzjTmLezIsE7sbaTez9UN7MboFPgLUTBNC6L7N1m6gN/oaCPgm6xaknpzQJXLXawZSVl
         JnIiLQioAOKzwaJ93BJLjYsNKYAVIJiznDjob+t92ItZAHyBUUSopUzbuOXaF9Q0jKDN
         xyQEEYoKipZEi879WfuOK3j6ZV+uG5mg9k+v5BSkuftGg/n9SiJLiJBpyXcux0Ir/gyA
         TNbQ==
X-Forwarded-Encrypted: i=1; AL+hErFfJg1UDP6372KmbgJpv8KhH3x/the001xdxlgkGz3VCirPcFGuCfkjXR5vLoPVFkfuRRLh1IuOO9H2P3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7ECJdvFERC1Odj/XdfACGnHUssbU9Mor7L4EjwKtDnZ0tDhLY
	PJZFRDwLcXNOulj1+XwNUnVu5ige/nYpAVY7lh0ty8OiAa3eCgeEUDvqps+aJre/0g==
X-Gm-Gg: AZFdTZeDE5KVSvyR9u64cfIWvWM3EgDma6FGPIhJLprw/IGd45T3YqQ4jA2a3ZJ3TWD
	ooZW/RDpK28Hkx+jUHPMpZfAbyh8aZYye+qPlvNbU69aXqEEtbj1YbbRVOWpy98owzd730rJdLL
	OwhNNBhNyCiJmHvEnsitc7rKJbfhvpCKBWQFZVRzzLprEgK3ks+CIfUKA6tllD/KvTAsC1NMip1
	zU3w4pJn09RYcVuDVII2PQ0b7CzNNA6du5+WXMe6jTyWJQTJ3WvRRsowcIgR6dF+2SKq8dtEFve
	yusp3RlN0OEnShuX+mngHMIZCaukTFbR6+Awau5hdVEkX0UYYtymaG11kMutEJvkNwg4Xj1xWDr
	sz8B9SmBAQJsPJBdtsuL3SpUOF5PRNViixF2EkBr8fWi7DvMYrCvPNeubzCHGNTDGXUDXnBPG6C
	+Dj1vku30/QKCL/Vk9iFunwlRrr+EcgRwrMWuHZ7f4Kd8oh+LjHyHRz5L4LBwYwGeL1uVasGktk
	IcWYNpmR/qVFyTV6Z0YiUwfRaxFV7g+oNpcz0/cCbbrQTe5+v8sFE0Xo7jnnHVzvOBsIhMZxUle
	7IDwYz80wCEXU2/LbD1zMLRcUo38Nu1ZXdMabffsPZpjUQOKfaSf8MIy2BQn3tfgD2ZDaQ1Ng5b
	NA2t8Ydiljrw7o3PVxCECP9mGYRXC4r2XWz6/jk3y+NMa+U3Y/f7PMGv9dGPuKOdvdrtFbJ8bph
	X3EQY7qTml5YBrbpdm6nDhGvD6mhKV8OdUWF/84V1tqwqSGG1mTmPr6W1/9rOlmwia/dGg8Mp2w
	lacNUPa8wS5LfqOqb6Xcw7Q8eny2iEAebxHsZwLxLTHB3R9+pS+QcxPsG1WHOd68RKt4UPXOmqj
	VQn4+zLaO92qdj6oodd8NO1ubSpXz7AkcQ==
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr366519966b.13.1798028484953;
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 6/7] wifi: ath12k: bring up the non-transmitting vdevs after a CSA
Date: Wed, 23 Dec 2026 13:21:14 +0100
Message-ID: <03ce8e600a5102503522e1f80502c4720efa730f.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

After a channel switch the vdevs of an MBSSID group wait for the beacon of
the transmitting BSS. When it is set, ath12k_mac_bss_info_changed() walks
the waiting vdevs to bring them up, but passes the transmitting vdev to
ath12k_wmi_vdev_params_up() each time and then clears is_csa_in_progress of
the waiting one. The transmitting vdev gets one vdev up for each BSS. The
others get none, also not with their own beacon update, because the flag is
clear by then. They stay down after the switch.

The walk covers all vdevs of the radio. A vdev that is not part of the
group loses its flag as well and stays down, too.

Pass the waiting vdev with its own BSS configuration, and take only the
vdevs of the group.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index b5604fa08355c..8fb5f740271b6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4995,14 +4995,21 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 		arvif->is_csa_in_progress = false;
 
 		if (tx_arvif && arvif == tx_arvif) {
+			struct ieee80211_bss_conf *link_conf;
 			struct ath12k_link_vif *arvif_itr;
 
 			list_for_each_entry(arvif_itr, &ar->arvifs, list) {
 				if (!arvif_itr->is_csa_in_progress)
 					continue;
 
-				ath12k_wmi_vdev_params_up(ar, arvif, tx_arvif,
-							  info, ahvif->aid);
+				link_conf = ath12k_mac_get_link_bss_conf(arvif_itr);
+				if (!link_conf ||
+				    ath12k_mac_get_tx_arvif(arvif_itr, link_conf) != arvif)
+					continue;
+
+				ath12k_wmi_vdev_params_up(ar, arvif_itr, tx_arvif,
+							  link_conf,
+							  arvif_itr->ahvif->aid);
 				arvif_itr->is_csa_in_progress = false;
 			}
 		}
-- 
2.53.0

