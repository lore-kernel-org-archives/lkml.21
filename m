Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379884;
	b=Bf+c/JpCP0OxDPNgCieHUIGbtX6PvDl29F/VjThm/XQ796D8I6q7niIxpwzfyG7TKyHT
	 3EPn4d65Nlpbi8QGJEc0lnj8q67fV5ow+pjB9qbAW58o90YlfhGbMiKIfg0IPq8KKBXQj
	 acHLD2oWujWwaHJl5PpbZxlAzLp1vQVtuKvnEjQhY/vzZE7oz3U/LHoUJMuaHCByNL11l
	 KQp+RBmD/YfczyoCwPM5FyTiie1N85IjF5mRdEYaZdRzDVs7cLwkwMO4ykAq4c2iyCLH1
	 wgRN+jvmqk6IyRyzj6EJ6JhMlVLEqG+U25zkcC6wMbOUzzH4RcbpocrUIQ4NSRmC1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AZ5CQZGPrmrcgpNSw5VNAfYPN/8oUVFyY8L0g5TN1XQ=;
	b=nuFa3SqObdvf96sHFtJLJIRG1VIAUkUBsgVmDeZz5hDZyehwAYqF2pXI+C29AaKj98Q6
	 xYwn6/ULkwaRhV1L2KIxljycZ/ydQP/c16FWoUf7iPKhFLAR1WaKWgGLCo67mU4VX6B6M
	 102vOY9xPj8C1wmnZISoPzs9lhI3evdfQ46TFSGQVQzgl1IaD9O2HN9N7yoNNliAmPkmM
	 f6jOaLmmaoaI04rGLu81FQTMObSoM0PkR4B5xxMlW5y37woKEcccNXaUkIzUuVpW3ADOG
	 NNWrAg9VoC8GJCV4PLol6NB/rhhXxJADSiZKo8otqmsP7z69sq+xoe6+V+Hj0QRETTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwMIJT59;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCE0606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FCE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MwMIJT59
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so3618262c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379883; x=1798984683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AZ5CQZGPrmrcgpNSw5VNAfYPN/8oUVFyY8L0g5TN1XQ=;
        b=MwMIJT59oofge0AIQq89xPcBET5uPWq5Gh9KLYHfSZOZaLMT8WJyqyy5RoZjI9wCyx
         i+BmeGOdAlykpJWDtqd8HWnYvnmd91R0+ca9OB5Obm+iQ8UGjF437yiMb11eWbi8zkql
         3cozgVuLFYEWYBOhCgXfb+XvYwB8NkWWxa/cCqTgAOEpFfuYnHrUvg7mUcFzNgCHEsHP
         9Ey2CxMIKAiVjq+GY9En7wxnOHtS7NOY8fJ4Ao5lTD4ld2N/cy/Hb/7MH+WJQlyVVIgA
         EfY/GA9hk7H9Pn3K7ssHRci15YZDwvTCa2bSQVdt1sM/VRP2qQr4GeQ00wQF+NrAdJt5
         3QIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379883; x=1798984683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZ5CQZGPrmrcgpNSw5VNAfYPN/8oUVFyY8L0g5TN1XQ=;
        b=joJj/jnKY5hptJ0KsLq0sKLOAsHpZtcMISeG3pGx8ihucGIXCyLEZri4JnL3cgVtxl
         zzBM0OyIjrnz/toKy5Sn2ZZVG376JGphYIp8o2vyhcnnIPyofr0tthWErJnGgwb3PX3h
         Vs1KA2YEtmVi9NC8Wf+0AQOSmYTMcqEXmZSibMhtmw33scv83NgMWdF1+gFep9YkPziZ
         gxqQFwRdEVxNmO9pVJg7N8m58o509MMVT72+llfY05EC0jzyhZeC3Ug4X4FdWwjPzVNu
         SS90s+FMpp6L7M2doMdmzSMZMTJEM7upVYkHiqe3b2JTfLjS8MqljH1Wff2sCf9/nCtG
         B4hw==
X-Forwarded-Encrypted: i=1; AL+hErGBuKferwXIILWSFFb1ZapL9j0dOdB6c/RSqxPjX6fTBGu7tMESFj4hxqht+2U9akzVwP7vPGEv5VOvRQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwbROkFsYA4upkv2/LZ01PM4EtKJAPtaGKQycLjt8b5sfKRR/n
	24owL22NGdY+p+naH0SmxpfEIoqbMe3Fim0G9l47BEcUQ0R3TylRLXlB
X-Gm-Gg: AZFdTZf9IVm0beUw0vcVzCF6rykHR2/1tM055Lg0sYbXzh/sAW1uDK1vzKm0o62wSsX
	TNGQeKEaLV+PTWrcHbAs+MBsu2U0p2/OwflX9FM58I5Sh9V3ZJZUxo8FWh8QAAIq1HJfs7Kh2HD
	EmDtzIag5TAMpeVL9dfunbKEPWrrJjiBxwIckR142Ld0Vn1TbVs8/qOVGKE1lzSLE1dmQdI20On
	HnGzJKFs1g2Z+GKobwWqu3B/YAIC8QQJJNz3DkHN7/MIdy/lOHOLvgGiZHX93/rYb7FRl7JAJy3
	GMvh/N+n/hPOniv4HGlCaE9qa5PY3fA8U3Cd1RiaEYYLhzbw0zWbhOBs5S+wdyyb+N1jiSe3z6p
	B77B+O98MINH330gf6jVIjPVVGAOru87j0mqkGzwApmc3r4RvLx1/zG1m7Qijduo06vjyueCZR9
	Hvt3Zf75hKKq0OJEZ+XTiLXRDZWLbzAmYtOEUYzjRzeu01Wc454ROwp5wylN1bnwdLphliEF8+j
	4FXbARkdNBK/8w4/1RwNm9H8N+B+e+WoREnstPN9Yh8aIeaCz1MRP8HIU6JDp7K6KZjIVfne5BP
	Vm4WXZ44qaBddlcZ3XsC8z+X2DIvKsxpUxWTmhjTfHKv1A==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr15275183c88.1.1798379883268;
        Sun, 27 Dec 2026 05:58:03 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm73142776c88.9.2026.12.27.05.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:58:02 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: virtio_bt: validate response length in virtbt_setup_realtek()
Date: Sun, 27 Dec 2026 20:57:57 +0700
Message-Id: <20261227135757.644886-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

virtbt_setup_realtek() sends the Realtek vendor command 0xfc6d (Read ROM
Version) and dereferences skb->data + 1 without checking skb->len. For
unknown/vendor opcodes, hci_cmd_complete_evt() only guarantees
skb->len >= 1, so a 1-byte Command Complete payload from the virtio
backend causes a 1-byte out-of-bounds read.

Check that skb->len is at least 2 before reading skb->data + 1, freeing
the skb and returning -EIO otherwise.

Fixes: afd2daa26c7a ("Bluetooth: Add support for virtio transport driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/bluetooth/virtio_bt.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/bluetooth/virtio_bt.c b/drivers/bluetooth/virtio_bt.c
index e29d14a1aafc..bbfe80efa9ac 100644
--- a/drivers/bluetooth/virtio_bt.c
+++ b/drivers/bluetooth/virtio_bt.c
@@ -181,6 +181,11 @@ static int virtbt_setup_realtek(struct hci_dev *hdev)
 	if (IS_ERR(skb))
 		return PTR_ERR(skb);
 
+	if (skb->len < 2) {
+		kfree_skb(skb);
+		return -EIO;
+	}
+
 	bt_dev_info(hdev, "ROM version %u", *((__u8 *) (skb->data + 1)));
 
 	kfree_skb(skb);
-- 
2.25.1

