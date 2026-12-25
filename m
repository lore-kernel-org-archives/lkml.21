Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173442;
	b=KQwuK5rwNsNmYWBP8J0UojEd0454fiBembSp9ChCS/uUPWWDJCNvpjPLoMN5CZTtpXgP
	 iunZFaQujEkAxhpFMAxezxfH1gpY3149BvjkmRHvnXixx13JHJbWZfzWlcASaJR+VlQZL
	 R9sW0+DfUR/d8EBDUIXjOinYWAmFyE8YwTpXibWWDoE4rNquv3pG9Q7H5Du1Tlk55+d/y
	 CLXvAgO558eNEt0Ipe8eCoFXA0YCRAdrKT0dyrErG0YlG1DZYq438zPvVEE4V9j4hYPrR
	 mojVZ4/gZ8Sn/aF5GZfYcVlJL85vvZPVox+3iRSktbj1/ALOa9mFrAPbiMEVWMA99ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rOn5RcDoPjzmdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=;
	b=m0Om9nMOI7rQHIEnnP+oet9AEEHb/fZzpyzqNk0rTkMBpvVT1HWvpKsq7+lpBbpod9Oq
	 5HG6Phl7tiuyeaTg7b55xMVh6YAgOlVy1vboZplGhxPslf+QO/6X4fLVoHAf5TDMgjrRx
	 Apa465oI5cr4V0UWLs89/7XUDjTZ2DoT7pkj1skFkkB+Te8aiYp/Bxdoc6RrQjOCDUxGC
	 rrG24d3/NFYkc6amV2nDyLhzrqCQZfAQTyhwpXLYNy/LPHXc9bpiui7GcHblEwQAaS7jw
	 8na+v6WOmluLhl9SeupWJDIkce1bfIwnlyBxrqn44A2ZE5vR4XOhKBZB/Iidooz4fBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHLQTqNS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d/rde+Q0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56888606A333
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56888606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHLQTqNS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d/rde+Q0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41PpW996765
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rOn5RcDoPjz
	mdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=; b=aHLQTqNS+Jids82qSe8cYnZ3Q5F
	y5Yt6oSCxlgP0H0B6CaE4IsO/4Q7ZJB3wdHUgm1hCCzwmlp0PwBYcaHzM9QhdVxh
	qP0pPOwjJu/4RyxffmDjMFgC4q3IqH0VfhYGZ+Mw0IQEWBM75r4OJXnEg6Yo3dD7
	kXiYhdLnF/XmdKJpmoogVd0csKuzie/wAgtUTSNv/C9GHJFQg4+7n/6IQgLnRsQz
	muZFuJ3vPBkUnZ0NZw3p512C96GwyyTIAnVVdMIDDTZZ+f7tzkAR50SupD5mzjPe
	FPFVTLOpRFKbh1ktWhIoWwljwP0JJHP9A8l8MrtR4EvD9WmQWk+LgzynNXw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw74fk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:21 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce4300c33eeso1693230a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173440; x=1798778240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOn5RcDoPjzmdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=;
        b=d/rde+Q07bLvqgHJb8vU0aqt8poPK3ESGGKaaoXXwXj6NdfbPprIN5EUWpeo0Vy5ZP
         W945pVIu8cL4oNMJeZB4Z+gDa5vw+syN4ry8tXYL+0pxKcRuqbyWK3aDBoF3TMYLtBgo
         SSKX1lKx6zJoVntQ7iG84X/VrP0P7XjVP8RZkai0EWy9YGvccrJzlgEkerCAJNlzyKCO
         1T4SKlTCnYsNbMkaJbjn3ex7TJ5xDd8aNJAyWA6oKgTNqgQnEp+g4JSQy5bL7ib1BU/F
         8ZDd2YNgKY+8oNT9sM8h+QYw1d+HycseWBGjCute6kk2sFymOZtrUfYyzSQUWTYHJqDy
         wXyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173440; x=1798778240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rOn5RcDoPjzmdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=;
        b=exSKq20EARZrQ/YNhdTL0gQYVtsaFX14UiJpCDs+GhC6qu6uQYRQ7oVdCbgL5eVqje
         aAW2b20pyIWWHR8A/RAY+98hhRRv3Gwh0mC5Q5AJIRKj+KQH/JjhWDR/fw4GFr4dwmy4
         FE7ApY5adrF/0ENTWAUOehrKghnSdlW+YS1t8g6iBCcGSVZnh5xqvgwXZOSmp3npTWOZ
         u6uiq4iyFjKE9eYRFfiZEJz8bQSoMwM0aABTeb5b4z8UJHAhipN32lFbQp9YHh/RJaBs
         h995TQ/nrRdOpLRd3GMa0xsm82difJvsd98a+YzMui7HF4fe8XkwpAyxkwnAXq0Q4mL8
         0/XA==
X-Forwarded-Encrypted: i=1; AL+hErEIAPBP37s7zZlOPDyxr5kRBSkBn++kOhijhoM3KjUAxKONmQ+SOJQF7fixK2mk2zZZMkCbKgcAGNX0Qo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/xGk80+bpDvUL3pQQD8+6RpNDWgBI1gev9jFAphvf9enfVX9q
	pN865gCDzCrcHG33qNDuPWJFx//+0ESkVSN1gJAKhbpmccGNwM6e/aY5lcYGW6rtauM8girZG7y
	MUHXe2IaG9IuptzNCiz07Gtbny2v0YAuHpkvlAJYshyPq+UTlDVTOlxRm3FQF6WMkKDw=
X-Gm-Gg: AZFdTZdkoO20kZ0URdgpVyH5fnzkmSsDetBQbEMleC8WHBxGjnCEkWLK9MjUp3Z6Yu6
	zacq2xd+uhL9PeW67gV4/rXNGRcU0ZrsvtQwQCpu8QYOneGq+JCy+egiBrMtqYbibDTcdD0u92W
	7lDSqV7/o4MU96iDUVHLfV0KOLBKqRwScPhvkktMUtoxDDxGbbjSbFPSqn+sa7Pe/IrRoh0CRGA
	pU7bGAMRN04CkKm2zxeXnaFdzYUHD1GBn+PANWCxsATKBNA12S47Dg23z0PC6rAZzwjxIHBwiDd
	M5HDuBvE8g+Xm+QrRZcUinUA7iEukpZMH6ph6R6ZGDEF6uoDAnOTGMK0K15tV3XwarkjB7NJujl
	CiaRJ624u4G0XscQKddBseEk1fSreGBi+b9xLlnAZstZwJp3/n0H4huzxi60w3y6Oza9ZEpgLOv
	q8y0EvVijtcz1pqxtMk/OkIdcKVARTY5sbpmIkvNtJ0w==
X-Received: by 2002:a05:6a20:7343:b0:425:b82d:812c with SMTP id adf61e73a8af0-430daddc417mr9376726637.11.1798173440365;
        Thu, 24 Dec 2026 20:37:20 -0800 (PST)
X-Received: by 2002:a05:6a20:7343:b0:425:b82d:812c with SMTP id adf61e73a8af0-430daddc417mr9376706637.11.1798173439814;
        Thu, 24 Dec 2026 20:37:19 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:19 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 4/7] wifi: ath12k: skip links without channel context in ath12k_mac_get_vif_up()
Date: Fri, 25 Dec 2026 12:37:01 +0800
Message-Id: <20261225043704.3915154-5-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-GUID: TiuNQ-LLhEKvURrMlS5P6ZcB7fkkclVK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX8IymaRCzl0Ke
 mzNNNo44SGt4kfgAESfo8cViZPnTnMRbnB2cLV2bqVNujGa4jMsDhKC3F66Va3BxawpOtd6Ul2Z
 gQ12G2CiK8Fh+NqZTR8igs6p2hR6fjKc4XdOyMGNHurDz+VvVR5fH4RFTQEtbxIh2XInyDlcDXi
 iDVfvFV7yELlRnvHmORXU5D5ahPsr9dZS+dKzFMQ5VSIoWvfIeI65nB78EDoRytE6PX03z7n/Iy
 VQLkPs7i/cKkCjF4C1tWK4nNbb1RpzWLrtb+NmNHpuzd7gHmMzcw5+IwSyTexmec+QOYPy0UJVa
 BINmkY+wUSBBc8AOVbt6kwSHrebnhEkXgS5ooeNl7sMYocgFnboZlHC91GUkRqVu7Ec/SoHcmiW
 06C6k5VEf5KspIhuKyxWuAujKyf9BDoBKm7PiwPzn7J8f+E8Xibr5Zt3a5371aDKO3gkEwaYgSy
 SR5ctQDJv96n57W0iTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXyCQg0j5+Qqdd
 3PVg6ICTwKioPsl9eL7EUO9BG5VF7dF0xnRtmePoXtnk8h5BDG/BTYGA82tXEf3P0KoSdgNXLie
 3I+z8jvcASwEdbcmgyfCrj+Nqt21mGU=
X-Proofpoint-ORIG-GUID: TiuNQ-LLhEKvURrMlS5P6ZcB7fkkclVK
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2df301 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=gfZQdUK8Rj-w2-3WJ4IA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

Active-link deactivation releases the channel context of a link while its
vdev stays up in firmware. ath12k_mac_get_vif_up() returns the first vdev
that is up, and that vdev is used to derive the target pdev. It could pick
such a deactivated link, and ath12k_mac_get_target_pdev_id_from_vif() would
then find no channel for it.

Skip links without a channel context in ath12k_mac_get_vif_up(). The
WARN_ON() in ath12k_mac_get_target_pdev_id_from_vif() is kept, since
callers reaching it are expected to have a channel context.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index b018a2c8da36..69d0d147f20b 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -954,12 +954,23 @@ void ath12k_mac_get_any_chanctx_conf_iter(struct ieee80211_hw *hw,
 static struct ath12k_link_vif *ath12k_mac_get_vif_up(struct ath12k *ar)
 {
 	struct ath12k_link_vif *arvif;
+	struct cfg80211_chan_def def;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
-		if (arvif->is_up)
-			return arvif;
+		if (!arvif->is_up)
+			continue;
+
+		/*
+		 * A deactivated MLO link keeps its vdev up in firmware but has
+		 * released its channel context, so it cannot be used to pick
+		 * the target pdev.
+		 */
+		if (ath12k_mac_vif_link_chan(arvif->ahvif->vif, arvif->link_id, &def))
+			continue;
+
+		return arvif;
 	}
 
 	return NULL;
-- 
2.34.1

