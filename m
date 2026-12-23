Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028526;
	b=rk/AK/OsUcFpOH6zJnpJKkqgO6ICuVStzKuqKWkcHX9CCgpkEpWSS+jVOWtjokPELZ2I
	 C0sZ0vS3vRkhl867zUqS3ijwyXyHW1eNz3v2DOHhAVf42IUcBi738fw6/4oQR16J9doDh
	 wy6qt9D7QT79o+siamBE0a62+jJqEPYSGgZ0fb4/Y7hnODkAIezEnlsmkXYgGMYYj5rNI
	 jeMYoqnLdFQcsnCmkYpLewj/N6W5TkaDtTohAkw13hpMPda6LyGHzzoDqJk30kYh69mwZ
	 olFE1d+jSUgXWyEiwvFt12HuXewZok3ugrhOBQV9PGRKa8fgrzqiqKT6jcvbuUHkU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
	b=yIT7pKK0/HAkkHH/J5s/0O5RQIcEgqqjOGKmDz28ldC0UBlwNXbvNPD6WrVBeVOEbGzR
	 JCgtWKu6zqdPcK7Ri2imeN+PSrZKUTPvNjpDEXBD8WvUaPYY1dXM4syaBPcTbofX7kpT7
	 uiAu1457ti384l+RqmZBiJ+hBXoG7KQ1vQRrIvO+nmoDpfemgRLT8EwoZyjqf9KcNphtB
	 rzHWJu8BTU3DR9luV9c+ct/ba/edzcS4FYvoKpqtNYxujChoZ5Dm9q/LZqIib31qR1RnQ
	 MSy1ZCVXj83ma40OC8FULKYNLJbax/cI2gzAgNS1n9kxkcQgGebQZKFczILyH1td44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=noEN1dhD;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64642606B42F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64642606B42F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=noEN1dhD
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aa3so251606466b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028524; x=1798633324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=noEN1dhDD6GfFL0fZiYSIwvCqO+ANqy3A8p6uWgeE/H1mB+YHEu0LUg1n9oh/P2kVB
         R0cSON9nX5ce+lC6s6yKvRGy+oTBeRhuj34ZUnJramk+k54W9vyAzwt6LKMCUeCaym/M
         7fRroqVgnXIJEZBwImoWfm3VrEPplmwjxJ3wTW3sN/LoRU0pp2c6RQAhr6RGNswUTOJM
         Of9IPeDsXOyulw+EWWw9l3i2EfZ8biNWd8wdjgvNZbKk5Ki3J3IsZi+qnYaMPTTcbBPf
         rIqol2DdYThLJucINvwOZwsaUVTT+Dt2Fk47r+cKqoAp63msA9N/U4DoAOAenBMzz0TU
         iVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028524; x=1798633324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=JLWMGMt97VFv9AQLHgSyBxppi0abKzeIbVU5tw6RDg22dAoPgR7OrK1ym2+JlguJ4z
         UuOxgB87EN5iYScYQJzrcl1Rz4xr6PAOtFPsa3i2m6B6/6qizMBlBgIP6VkkeaoGm0Gc
         9B0oVSHh2Nl6NupTiCnEIgvRb5TfmskY0oTrz7j2C8B7Hd/Jaxcberog1xtQHp5d1Kr9
         Bwwn7zcsZPEod2RVWYKhCVAOxDNqmoIjBnItvstS8cKo8zJQmwq0F9Wy1VmtOieI/xz0
         UNhxjApxMT9Gb9Bk/IvxSer3ckerDxLr/EAzxBwbr01o780I4HIWv210D/+OTmKNzsHj
         Hxsw==
X-Forwarded-Encrypted: i=1; AL+hErHjF0OeI5nzZDFgvcyg8xPu9aaPdZbpIBFk9CxWwvtomoNRz6CpxbetquvLmU0MjiYKaT+ANRkSG9oF9QE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMJKg2cyCG8b9EYCD4dOLI/LXhypawDD1OrATaqJIXMRadiqZk
	2Ip9CExCUx/aUCprD1D4j46V6Ttt6ezUBIUGFv8MWZkGBiUXKiOjOPAHL4jDXzUb+Q==
X-Gm-Gg: AZFdTZdgc8hQvn0kRquBgrc65lAKmp1tEgz1Ngzn4xBv7elBtIgfEZx9tfMtAHtie9Y
	a/vPeN2jz7reiPwbHumlSSNSx3sSM9fveZRyPkcMt/6RUNgWDfAe0jStQvcQmrwLXIEr+3kalPV
	5Q0BuVbDoQmyp1H9lmT2GOUHU3TOsIVWYy94JQLj4vKE57G8sG0Nw8aa6pWLJsPaUGQC632j7ug
	+gB360K7MsnT5xXE2lwVvTrS2eDhvr65EwT1BzHkOvLxOjIqsZXBNixObh3Mu3RUubwILgWVSEK
	t+yZ9qWlO3n2De7cexCouvwVU+mJaMqdb1sEMb44oJmxYZNnHu4VZV5giG14+jpzEf5kJyusJO9
	hXS3RGc/qT4/r8veIjmJZmIbqlOOIci6z7txUGsmGoRC0IhpyKOhNjeUretYjXMiP392cbCkS0z
	K7HBjcvW5NqCqgUwRyxDPeTSTcRKpnVZi2wvHpsAUtkpvJKMsttyqQ0n5GPPWsUV14eG8tSAOua
	KFTmBqMsB+12gF8Cdt4qL98uDTzdYYpwoUdOIDwKMzt9aAKzyib9Oj6zqeb1QrzNq2nN/PMc5x8
	eir2FZJo4+IPjqfd7gBSOorg7oL+v1uLh4OfA2/V6O9hwsKOPjzY3F3O/KQfRWrrmdAWdmY9gdy
	bOj2AB4QbeBm4t3w75kgKxXWQWLBV77HWYbng/2O77FJEYkpG7Jtfd7viseayOrVRsRLNQd5dUn
	gG6Qux/tCNa3me7dPt+TOScJc3OOkjcyLknftasivTuk/+PKnkXCQ8HPpSdZ9431CkgiuESv7zm
	MncOTxI5f6I99xGmeVSPWGIer6TpFLNHluoYtJQVaGiAz2E8ufwuvcOc5NTHxpP/woOQbEBfLHH
	q5lStiCvv1qjhldLQ7nsNTkqPGk/VjRZ6A==
X-Received: by 2002:a17:907:2d86:b0:c56:81ad:3103 with SMTP id a640c23a62f3a-c59ea82a1aemr370378666b.34.1798028523665;
        Wed, 23 Dec 2026 04:22:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:03 -0800 (PST)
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
Subject: [PATCH ath-next 07/12] wifi: ath11k: print the sent management frames in the peer stats
Date: Wed, 23 Dec 2026 13:21:47 +0100
Message-ID: <cef102494738e0748cc8fc06f1ee72870cc7ee62.1798009677.git.julius@bairaktaris.de>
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

The peer_tx_mgmt_subtype list of the peer control path statistics is
filled from peer_rx_mgmt_subtype, so both lists show the received
frames. Print the counters of the sent ones there.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 1c1a98763537a..6c2e392dae66e 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4148,7 +4148,7 @@ void htt_print_peer_ctrl_path_txrx_stats_tlv(const void *tag_buf,
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
 		len += scnprintf(buf + len, buf_len - len, "%s:%u\n",
 				 mgmt_frm_type[i],
-				 htt_stat_buf->peer_rx_mgmt_subtype[i]);
+				 htt_stat_buf->peer_tx_mgmt_subtype[i]);
 
 	len += scnprintf(buf + len, buf_len - len, "peer_rx_mgmt_subtype:\n");
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
-- 
2.53.0

