Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028520;
	b=BJGgn2H+lDVGYjHrCL2iKKSCdd+74eqIbMMzM1/NbmAT22XHuFDO/9G8Y/qMhrhZwaCf
	 qI+9y/RzgnHxBB8goiI0QWgIMgYDreOWtS/QJPUCgGP3X3OZFeDncw4zh3IMj2OBQ32hJ
	 3RLTeqOQbnsInLkFhfF2Ec632WV7rzTzYWGsB582rOZhUQMoOn8eatgJfz64z9nYLenmK
	 EmS9VjeqFSeWjcIExhMUMKJvyai9L9fKfx22yBohjUpR6Geq5YQLzHabiQj1U26btG7Oi
	 xHyIdsgxaqhwwkU22e2w41UxCqTjgI/z71sVMcZLX3qmvLPENJoi/hCfyU0xKl9TOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
	b=mZvMQBe6K9zlKWcStjO47M90WvyaXDLUK4v6mUSU3mwJ79Y/k/cyIQmeNrPklIVgcJpS
	 VLJn1Hrqse3MTmpPMPa31tXdOWUPEV0cUoZtzikoKkvHvtJJ/gi6GuS4Ly0B5gd3lxc5U
	 zF+a6zFJ7yoKZ10koH8JGAGd8bDvzOY/3Kr/YGO/ABdy4akzQ9PC74sdYuYJEpzljhoS/
	 VhbeFg+fJ7Ub0qRfPU8LpjkdMQOHlMMuoPs4u6NW5sJvevMG07FQAcHJGWFuX0Gta1Fdg
	 SGdWxmsonOMlF6yOl+IbmRx6DvN8+WaITckRVO7brrlanFeVLoPCaABJiGiGIXnVjQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XRcPuC7p;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E942C60A5BD2
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E942C60A5BD2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XRcPuC7p
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55abbe80d3so279350866b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028518; x=1798633318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=XRcPuC7peDM3rhsU6hPAvYZCdVbGsOprbdmeRCn8zncv/M9q0sFwatlkxqZR8IhReN
         Yi2A6LhbiAuQDDRk5mVs2+j9mFyyOlf/mdqT7hap78Dy/hYSo9wibHuyifF6V53GXJRT
         6jQ5jr5TeMMIxpMfAAZYsaP12ZEtacKUh8GFJpathqLKWN/QASmNqUkJnVoXPSGynGqc
         o0aP9uX0atA3BZYXjjRJ2BDeGnMkGsuBe6rfo9Sn5mHTbqtNlBlQwMbG09f/sZesysvh
         36xzvvofuxhptyx9Hwxgf4RswQEaeBDZgpXhhIjxrbt0jcqKu4XOfUnXA3KK83K+MJa4
         L6ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028518; x=1798633318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=s0K1+6W1aAs0lwsQZd6y6n+Pfqt067RGZ5ySa+xEVDWFMVzkAZeQmRlUNuwCmb/Uqx
         crutisksmT+CrAj8r02EY7u6Ugo/Iq922JnJXNV6Vz9+Yynd0wpdcGn8tzecBDCz8ovx
         qR3NBKQXQK1SQVZ90Me1jcJiUZ96rsOxzzHpPKZaJ4q8jcDqqMvusRoDiyeCFR3NfZC1
         vLAH5RpIO+143Gbnt5VxZQyjgzqTPC+rQaq4e/XsmY6wsmfW3Dcg8gZbRqBdsKucnxyZ
         leC9gKfr1KVFowWFoRw7l2YsDQP2qIYysJwVhLx1OURgtdEZ9g+OWdbluONLth93zQgA
         5WEA==
X-Forwarded-Encrypted: i=1; AL+hErFH9Xf/0ZXrOGn82TOrRZ4u46eHiqBPiKorhX7AyP7anFfOfdvSKfK400u5p/EI+4MFDPhq2KBZA7v+G/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtbbMoE8lYR0kfvwh9ycqm3piZQzLeB8bPYhqDjSDep74uIKim
	2ka8GCp4i3foxBemTY5PJzG56KQ2Qgji7NI25DE9Xbbuf+lm27uauXdroBP+K+6SOOjWPtUGo5f
	Eo7kbnhd5
X-Gm-Gg: AZFdTZcqAdjFoqdNfU2OjwiKaSBJoSq6zRf/Tpz4mVjTDMhb9cqosqF8Jazav8fRe70
	Vtzv+bhITNYa/3E3T0Q2Mb4uf40pfU8Gz1tJNb9LJftU4P8A8/JqxX6IJndB86C8aTqJN7z2laz
	ZnXqEt1WQ83VtEJoCDdU4Q3j6tin6+gAsjBfOkBaAw8VSnGRXwqYg4LhoLKMUNJv3bw032Zdns0
	l8oqLcfYnfkfqD9Zq7gKuWawGjFV08b6wrBo/ouL/7Fx5z9YZXQ9rhnFyLFivIGRRoy3Vg8D6Zo
	Fl1/Syrw71ZhL1XFLQ2J1tsBvHzsIx1zhLO5jmlyFmeIB7tNQUGXWS+5CTi3JPcmyZ6ADlyN+5V
	dRHmHr/OeM30fgscuRtUaQyQSUAjExoufhDHy+jwl/164pweOsqsHU/bLTA4ejmDHRf5Dj2pBEB
	3a2WRDcty8cOwGFejISLMaAbglTDohrZHxnVWzgjEVfNODv34TmOramKgzZFLf+4WC0iI0D692Q
	cgkaT56cpzbVyi/GiHcTDlLee7H6aqojOL1iGMeUrZ+CxKXb91cKLXKGXIysm+V8+JUl+fMvkQj
	P4vRqXEOUj7utp5UTbvi+YKr3PIvM7GoJENzuB+owht+cWm9hPyWUUEpt3iyaqF8vPsXBc/L+Cf
	UIQ+7Hz8AalNH209Cmz54i4irDL6jX5g9HiJEeHMxKoBZu6GJG/zaZoS0gfoyvY8hfsT5IdbX/U
	Roc5DyTGdTWXTWqDOkcc2bkBQnIwyj61F8jluc6pK/vnnaiiPVrTC1nR+T5YPulS6wh/VyFS4Fc
	x7+poxmksX+vStXEqU4Rn2Ew8DUws9kZyuaMQI7nw1Agt5JDGToaGYfIaRUZeC29Js0CwqPurm5
	Bblz0EOP+DzUYDQ7jZuK4RV+fb5NpsMWoQ==
X-Received: by 2002:a17:907:9624:b0:c55:731f:c5ff with SMTP id a640c23a62f3a-c59ea5ff396mr371278666b.1.1798028518055;
        Wed, 23 Dec 2026 04:21:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:57 -0800 (PST)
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
Subject: [PATCH ath-next 02/12] wifi: ath12k: count the header in the length check of the HTT stats
Date: Wed, 23 Dec 2026 13:21:42 +0100
Message-ID: <7facf4843871bc3e66a658f98b8ded8887ab55d6.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

ath12k_debugfs_htt_ext_stats_handler() compares the length of the TLVs
with the length of the whole message. The TLVs start behind the header,
so a length between the two is accepted and the parser reads up to
sizeof(struct ath12k_htt_extd_stats_msg) bytes past the end of the skb.

Fixes: ad201b35d3ec ("wifi: ath12k: Add htt_stats_dump file ops support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index f84f1828275af..727f43f7614bf 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6145,7 +6145,7 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	spin_unlock_bh(&ar->data_lock);
 
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
-	if (len > skb->len) {
+	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
-- 
2.53.0

