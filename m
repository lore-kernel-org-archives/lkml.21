Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028834;
	b=UWWAYUFyt0YJM2HrNGkTLCMYfniunltPm+wB0yi0EIQi7OkI54oby1fN5qLXY/0oIglV
	 BKVfzhZZ7rBMfrOHalcY65iaGTROYcTUFDkw0VF6bUf0HwAPszNlGjJL1gfqlgATGqwuf
	 7EuucL1ZDYKajVRUS7TQT1bGLPxHS+pRXkZSYF2eZi0x7RKxwYkCMlcLLxlmi5qgqoQzw
	 qUgW3+WW3qorWLGN2HOFEiH0xaoyGudQU04ZKHvIsvVjU8HoQlY5Tw6kd26ju+4sKdIyN
	 gysmJ8BhHmx6Tt5P9S1XCw/dF2WfAIdhCgtZKCaQfqZ4tlKE9ffWPcFFdwEQ5KkLz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
	b=b7c2hZ0NxjXEKAzwUaN3qfZwXzw1CMkrtq5kEnHAzaVhFuceGhosFu1uwd8hyD7ORj2r
	 W7t7DWhAgNW5EGzpUYruH4cmLKMdjXV1Q28Bt49Gx64RaIrNCTu812pb3ieXzV4tP2+ej
	 52cwMJ5w5dE3OlP3o2GXXvD2Oru2bC4/2ZHqgyzPfpKiIDg0sKPkruDqSJ+VyaGRMJmGm
	 SiRkBwQX7NSjytPZAz5NTL9VpdiHFlLJPCf2MdpooPkTSEFB9DHcVhVeGfMmEopgtz4cB
	 fAUGHeikv6BAvQqeaGkeIRVCp+UuR4NX2KMBR/PdBXtKwFmtUGdYKdzkCLLa+RsSiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sVZYXM3r;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36E260A261E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E36E260A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sVZYXM3r
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566cf8359cso297782966b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028832; x=1798633632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=sVZYXM3rznf6QdwnrSRxCm/N9ZaX0EZtb+Ur9IoGLlYmN65CSbSBp4x/4bNke4iB6V
         omHKcM0OaZf+iGBeNFSZOLhlCwJ2lCTF49iwV8h4+lk9mCpQQagSwCeFcrxumYZClE9R
         MJLdBzqNBonaadLWsj0PD5lE09BIqAmMxy/RtDjAyjHUtjBeTduOPqCHocjxqOmB5yaA
         0fp/WnhWW39T/thS+cIb5FxGVkCkKKKt+njFI7hr4K+u7ESvFSes7NT4i1x8HQ7KN1s3
         A/yHpXYlv2KYberGttKa9PB4tbc9njrKtf89/EsmorrOvPyB3UFSmumjCeqMCACGtNLN
         qiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028832; x=1798633632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=rIIWjOnCI4xNRfIQfc8IrS2yg0yL2EJcDREt2tH5flBA8C/n389iIeEWguKWyGxZg9
         /frDiw02wywEDTmfrufWAP0dWZgmq8+OgkzDzp5xLz61LxJ5VBjiumquIrNe0RH/j+zo
         g5PlbzVm3LATvA5c/dPeHl0HiKRmTLuwr/EkkoVAC0hWcDDSDdijcbMPOiot4Fu1lsyF
         3ng5LKqX3/18dXDS/FdqiHHTXHbJkC2KRuDjCwi4b0lewxZxCmM/ThQDbv/LnxzzjJ8m
         MdU6NYwP6oW13KiZ+QEgHqVDXiE2pG1HGEyRbUFai1W/KSVLmHHx2UHzr1LXjEL/3Kj3
         +BTw==
X-Forwarded-Encrypted: i=1; AL+hErG5QTJ3DToUmiglJpe9cXQl45kfJw7acxAatXfNpBqP3fHtur2oin7ptU8QHmetKHkaxd/h+eiwx2GNv6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzjTzCFyER4yoEkb4W1Z2rJTwUzL7bgac3pLJKDG1nHFvHuLFx
	y7IC+qI49U4olCvpaeRbvl1oExu0B8twK/m76dXnKLMPIo/6CgMA1G21aXRixZToFg==
X-Gm-Gg: AZFdTZePEz6bdjvs7ko5KVbYST4AQ1FIMhT9lFKinIGY1QmjBNaRt3VIT9hb7MVR6eU
	SHeBmYkO5wkEsthRfg5DvLaVuw+JMyTtJBrS2ezMABkU6V8N25CxQ3+pdmZnXOg4oTgI7KlpIRS
	N+mvIFRXok/10trmwfM4xnspgCXvU4McofvIq3utYQx+Uhwj2wDt49ZjSdF1aEx3ZLdTXoyf5x2
	sWAiZfFKP82kciU4AUF0ModjJ1j2ypgCpkZf/yNtSBfK3DN31JhKlzNp4fS6YheiR89d9DiDh//
	ZnX+2lx42yjg12EcOaBtoTFcWe3GPYgDTUxPcb8PoD4NgZPZFowKjHVVc0KwvfUrkRiA/LWIEAC
	1IFihki0r5pazKvMYdlrXtO74uNDdLU3ci408ATX8QbkbAliz7vbc/HQFCQZfuRZwVOs9MLW+2w
	q6Pc/ziQbYePjfO7w0iEAkxYzcBf8cuDpa4Po2ONFdGpXkMsYfLCMJ96wXlO2k9R8+oGmMiRlCv
	v+AlSI5cJ0knpURtp7waruxcIuxhijy5GihDVR022RMvI2jm8QBFpHqh8ena0q6lJXVFxfPcndt
	MK/mdtu2UAC9ukqXBJUeEDHPgU7Xt6EW+eNWt9EMna5E2TASafUzPVh6aw2taHT7lbjdJcH7rOw
	/sZ138AgQxjLXYDrdjhC4HR8qk81fcXYgpZF3jInmAiqV06Frkm4kPTQyeI5nhdjq2LbJ1Hk9Ee
	1wdTOJsQxWDHbUySBHUJnHV2KnpCWgeH7vzjwY5JCH/zIkr8rAG1yYK4lpxo0O4daJhHhtHi5fV
	tMBwZsgCW6guSkEBgK2jLiQdwNmxKqGUq1ttXcVLfKTaId4O+VO7WmZkQR6liim83jrrVSVPwXD
	ntY/MokPlmLsztzZpYBA/M7d1M6THHDUmA==
X-Received: by 2002:a17:907:3e9d:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c59ea5d4b49mr384668466b.1.1798028832317;
        Wed, 23 Dec 2026 04:27:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:11 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 07/12] wifi: ath11k: print the sent management frames in the peer stats
Date: Wed, 23 Dec 2026 13:26:57 +0100
Message-ID: <cef102494738e0748cc8fc06f1ee72870cc7ee62.1798028779.git.julius@bairaktaris.de>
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

