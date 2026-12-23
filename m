Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028839;
	b=ii+KIt5ISAvs/KN7/KaLjcpinVvmM4e3qmkZ98r1+aJ2GzUAacmOTN2O4qZfgryOu9Mx
	 Q13kpgm6DiWTBBu7qVnVHpqMWjM5P6eTkvmMKamL6Av9GHxdNwkTxeUGKjydGlXMjHd+t
	 UIQ0Okicg1BpxNyo7bSHZrOJf4yHBBmka10xLi72TCr+zcK0PqiLjHxF+ZXQsjaAZJiGm
	 hytviUraE+OACDFpS2d2o8VC6zLgHSDo2VR7B79CekSKZSZnB1oZ48oSOXSb7bejmDVOh
	 +rqI8r6N56IssbqA281/Qn+YpP0C/kHMuS9JM+5iwF2rCSNrJsQtY481Meb3kJjgX+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
	b=c83YDWsu9AcESRNXvEvuE17K2njkEyKqYUPuN+z16own9x0YSKqYufbHLOcpzJIoXXs8
	 +VU9P60cXnqG3Mc/6PDts3iEzeY+BdoyIzXezhbTszmI9j6+MBJp/kQlXd87OaQtcsuE1
	 T1SvBKEA0kFvaNVsTUUw0yQyGvGVyVHoKeMuDcQStoa19rBs+tUHwNVmw3zCICtWUtf4i
	 afeDMvgBn1UyR5Jf2UcMLWIk4Hqk1p+isgI/Hd9RIkS3iUu6Y/nTR231jfrYHMJZMPy5B
	 Op6/epPIErXt3n+YFhYGdSi5L6+cV5uP49ydwE6bg3cJc8wfFEaEeAyqs5oTbeRv+8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EddGvOD8;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD23606A6B1
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD23606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EddGvOD8
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55995a9ca3so211090566b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028837; x=1798633637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=EddGvOD8svMAMRYW0nLoicXkBhgT7rdSGlDacxwvCfkaDqtre/i6Mq7RtsV5v7oIeT
         GIpK4FQMczxeOAaB90E7TqkYLKtUH82MGVrMlpz+5IzGLj9UhovMDFbfoqTX7cBc0XUy
         Psv+IqOj7/pITzkO5Uu9masb8DUfTfZXz6XNxt4bYYgOv01hdINyuc/OCJMFBL16FltQ
         sH8Z9wu38L4UfbTCyZ0rKZnQZxkuHD1Imys3w3Bd4pHa8nycij/PVfO3wIidQwN0+pEl
         UKWrMJ+PjeIbexftqHTD32aqRjzbv2btNQtmZ65EQz/Tlt8jVQEgmmsxPIGsdXBBYhmB
         zLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028837; x=1798633637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=dew+axuY6PR11pOPAYnxbdF/Bmoc8+aPTmaj9a5ceqYg63pGLiHvH2KoAV2kynoGmi
         L7PL1RyFmeS2DaKBA2YNIZDJhndZ0vM2fuUrZpw0Sv/jFzZ/IsHUC6W7KXDs5DX16fEc
         Du/FcKdLGHBG6HUBbR5jaOzoRcGXYlnVKECsIniX4QJJ3H3639K3ZTIenNKwum3tKK8f
         y4iAqrTbaz1G4Q5/ytKGY+dL/Dad1bAoM+XAZ78HFe+pe6ntzUnRSCC+++QLFYJxfx+M
         thq3Y85dTBd0lOHSYE8Ycs3q18SWIc4IuKDsZpjgtd5NfuygJ1VbZyQG+EYGTJMaAE/G
         LW9g==
X-Forwarded-Encrypted: i=1; AL+hErFWVaLV1qaCl0wpqn9oYJrDzYbj6O45JYbSNWU+kuP+CcjTLHhBqlBTT6hTBu86mX63QE144eF6Dfvf1jg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaV7pYDQ8U2A/BuLRhfIwii9gg5NPdmCF8OAdCNj0SOBaL43dz
	gGKxtOH7tI8iqtwwB3KogZhIBq+c4iW/jKYnhlfY9rPGpN/tGs9VUI9TQUPWVRVfsw==
X-Gm-Gg: AZFdTZfu+wMGJWd75wmLe/ZH0JfGpTzzmux9oNIezRC8FkabPbUWU6WQMI2bE/TF2fc
	WM/s1NDuqCjuKx2CmuhI9xahNpmY83hmeSOFuNmtCcKjE4oDBL8HW83PhX5tcoxNkcE/kH/xu3u
	hfXoMuj02yOdjlgqawjsuqLV8hqrixP6wS2HqFpj8cjGKSXcAQTriUVQa/nTHDwd8loyhFRP95P
	ULV+GdJoxklTnxzqsgR/oC9vKM4X3tu33P+oFjzZ6u6FmnDzFGZUA5b65CxbR38b2mXrxiBWdjT
	XZWSxq1U2vD7tKh1rMctA7ypqZf4JX7qJiEwKosunB/9b9GDhJYf2D/w76dbCulbiGzWZNJAhM9
	MW4/fVRThgSvMpCJ2Doh86Z4rnoI1fBgPDDcP5VlGXkJRwE0WWeJxmUalNwvIHrV87WSz5dWVXd
	Am7KgSKIuZa7NzVLDGrmLcEn/KJ5BcsYhSoAFjnTnkfagrqxeDQVThJkZ+aH4LC+0ji5TSlq+wR
	kemXMMRe5ozQFSIgrKM6+1m9E6EpV8xXqes340QW23QpEpJM8mYfyNQCC6LPDd+cAxq9UveqVqy
	vG8fffjNbZ+iYu5tnMlpSDV0P1ChaAQQGxB3R5k+Yz/ZTPUNF5ArVH4c9bjVhqsa55toifBHKAf
	TKGQqr1pDrY7z6XGfVs5jh2BTW3StXhsJgqw708XuvI42Hwtq3YUnJwW7jU30gAqMG2+rqhwE38
	/KzgcTX2pXNvfIbnb7GSPGOYOOfgMcOQUaYuu5Bc2mFK87jmQQ8zXdTFKxghir3gzcD+X8mdve+
	UkTgCQvggF/iEvZLoDXkhbhJnKNKijXiEnZJAxlQRXaKzP1UqH5zXulw9Kut375Vx6BuGyFwMcN
	KcCOi5XFPH1pb9ozmwoIUfl+Q9KDX/ecwmo=
X-Received: by 2002:a17:907:d9f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c59ea82ef8dmr342852866b.42.1798028837245;
        Wed, 23 Dec 2026 04:27:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next RESEND 11/12] wifi: ath11k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:27:01 +0100
Message-ID: <a57a2abcde38f7c39aedaf03ea598813a98e12a5.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

The debug message of ath11k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e89b915a06d7f 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8584,7 +8584,7 @@ ath11k_set_vdev_param_to_all_vifs(struct ath11k *ar, int param, u32 value)
 	mutex_lock(&ar->conf_mutex);
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0

