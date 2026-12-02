Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191777;
	b=vlE0O0uKADWjw3NAyP3cEVAyyAScsRCkrA/3Z044bN68zK9NVXPo0qC2T6mXli53+N1E
	 ZXYAvSwriJ/u9hBrLOlkpG/40NX54mtyaLG99lP71MtqDukCZzbnP3JP2G5BIMvZ2cml9
	 QInalYXpWjAm7RloQRYqHjgm5Nq3W04EXcmFP5keaoxdXTtUgI6o+MekZvtgFo3sWQp0z
	 OCgUsgO5tRp/+mVY8dP0KToljnEbszVxJTxwl4/o0zdrdIBHv6o3Cz2Xi/p6ESRWAgGI1
	 6AGswItNrUMCD3dMKoWNUtKnXI0qbauM2TdxMDapS0q+PLuq0na7COSYV5qc833PzRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=;
	b=hSj2DHXrD7keEfFEuC2QkXspRpiZ8XRqGiDdGp+1VJIfvolS8euE8fv1XSQ/R7ppxGhU
	 aUjD2CY6jaL1+RPLL36kgRFKmw5IgbbT0bVuyUlF2KfpJeoa0Z/ZjKyYSqgbe779TGan1
	 rUwtfxCHCFfLYYRNBKKZhsHIZHS4GsN1yu2+SPoSzL2rQF3qS4XY0ezrHPlVwHERmkS95
	 7VBjdN08cQHVdot+b3UvpGOi3ILBpHUJPtCPxzjuDypE8e2sgOKKClzqRJzjXEm2LbxfN
	 6z6vXz7Pl+qYOQyePzcO1ervQ3UMpVdRncnMdTbNXIGbi++X8aHyqFx6Y26DvrZhksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QipIK+Fd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkq+T75a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C2660A2614
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C2660A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QipIK+Fd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkq+T75a
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22tx5c2665453
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=; b=QipIK+Fd8ke03WRj
	A3ejCkhXazh4MPnPxvLYqNyVcj94vRUPKzr9CsjZ0xb2H9um/SE8tY8rUxLvvPB7
	WWL6KSPvmf+ccCXREtsJMb1Y6x+JLhlAduwrk28pFOXJ0j5SiQpDRBd0pNLkVF0+
	L+Uj3TGwiUy5YmuhR3Zq8vas/1E6inS/nQx6Cf7RVa7UvEP4VVCT6M+mrMq0mS9W
	mpTQTXSkJaeMUT2X5HknF6dN+xb1xGfUZeu3YPJa9ooBrEHzs8tRJFsZUQzJzExl
	exiBPso6EKMIk/+80XCpZe4pnX4sDFPPinNqmDm6rxzyAjrHLcpFcpX4CWAHoupC
	OJUfew==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m921w9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so12081300eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191776; x=1796796576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=;
        b=kkq+T75arL/kDijc8CPcw+8N1NAfhmmsQ4RPfycWm5o1E26IMCsiUnHpl6mp31ch7x
         HNTNIIWLBz3ynoCEeaJmsBEitpqZMMUP0jYSerIfZl7HyInDRey5pdp1CyFlPkUkPo+J
         ShUPLjNxeMU/wMgICnzCyX+zyI3ZTFB91vzmF9RTikq37DXx1nxT+4ASn1gEbXD+XEmx
         IwvSfR+J1BNVOoNVP7FFaD1hkj60J+qEGdN3NUmZyvbV3LwauGTEauHhOEfpOgYrvh/7
         jIDIdaAFgwpcb4XTYqVqT0MnACpiiJremQWesnCpx20hApVnolYnAPMA8aaYNIEuhWkq
         OMNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191776; x=1796796576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=;
        b=n2R2rPsoMnXdX9ZDxk5AZdvnB8l9Y9zNHMrORQBMPR24AgZo5ZgpQ/b9NriloJKZ9V
         EM1xGV2YrcMhh3DAbdB/DYU6xd2LwsvJvW+BDH57YmRI1T1KYV3lxm3MWCfT+iUKohRU
         kXU4uM9sxXuSFYDl/aL1+eyntCsOMGxamfE2L3RIxNmc1Tz+4SYVAxSNHjfEaoJpLsKU
         e/FR4QAzq2XbeYSA/m59rGjcCaNCVc8/+gc8rf8mc6E+lw1nD3RUB147j8JFBZeqLb5J
         OYzuYWIetY42YKCZ2tO0q/TEtjfm+MauKrPqjH6oTQtyPbOzhjL55tDOsomyYCp3fUl7
         +W2w==
X-Forwarded-Encrypted: i=1; AL+hErH1pQrmlq6dtXfppZAOygBrv0sdTl2yDBbCyM24oZsm5vDnDJAn8+KCsQkVYZ93IpvVJkKznQc2rcggu40=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nn4IdhFGXohr6bnNaHPFCBeCWV/krC/8RVi9IyIRN2mK4S5Th
	lO1TfDaF2/4hRFZoJkiFaSV9i7aoILowiUZOqR288dTZkpVqRHa2i60k6+HorRbgoMnGELBAD2Z
	uoBatHPQayJeFMJPvJ4H1x7rYHa27CXpxQfobwU+EgFrJ7OI1aPdBCWvyjYAuM74aq5Q=
X-Gm-Gg: AZFdTZf27xmCTpuuvk8J7nD2h0Y7WUvuKpXnoAoVbRaIqrg67xEOHb0FH9TlJShSv8k
	j5iMo7uAehW8iYzIpPe/axIVvTaIjIuuKjqtI1tsyQZ0JTiUdGglfDQylnluwxa9YoxCPGE87jq
	SXx0rPYsqI/WFGdmFEjLzKD22oV9EK6LKp/enAeEF3EEnh7WObLcBkpxdWqyFFHzqEXJoJBvGBA
	Aq3QkbM14t3zIdgFuuUl/G37oejdmCmdPzB1Nk4k+ZUOItyyFF5sVNHvqpyrhARmyVqnOaIqdV6
	lBuIEgDmdgacOo3qLAtOWnJuJbFPSqzYBWVkr0oEpJM8/R9PhiErFVeeQTIftRSD5G+UYEHN3AD
	lRaSV+oNuAbliigR86dfqBQ0BjN1RRPdFdyb4IXiWmNhAWHM9ZonddciTjNiLevRAc719oFE9EM
	kt3D8Wk9xEJTU0xS4UjiPZMony
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40727193eec.7.1796191775623;
        Tue, 01 Dec 2026 22:09:35 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40727176eec.7.1796191775118;
        Tue, 01 Dec 2026 22:09:35 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:34 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:19 -0800
Subject: [PATCH ath-next v5 10/12] wifi: ath10k: reject scan requests while
 the device is not running
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-10-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=1791;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=PersES4uSNF624lc+VRlFFjQk3wfpKh+M0H6aGUwvrA=;
 b=lpRMjCjZU555XBRzQzTtcTS10atglM4a7XG5O7Q4P/GsW69cb9PJZ4hWJwk7sCVepvblTwgTr
 hcEG+PLgTnpCyahedUdjWq7BVfAhsjCrbqEgIFAlE2oEKLYEDmWCF2l
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX6RKJAuMCTCe7
 R2RJeipFl6uhGMGGF0lrLDkLH5692nCmO8r7Rkq48kjwzNWulH7Offwv0R+f9KxrOC75BS6Kw2W
 bo/GwWR3v808pI1eGMk/MZ58+Z+5UD+DaS3cZxVZwG2Qc9jPVzWPxBqJHFqTCw/3lK2RKx3HeTO
 ibN5mK1NypwiQ/rYdDpRUxgHh4VDqhBO2uEucMWEaU3f+M5GILUE0MtINiggIJ2elv3D897mCvo
 5vJktt5rhciMhh3GKK0eseWDR3EO7J9wmr+ndN4lz98Dh0JVrlfiXYHOiAi2ePWyDYhpFrVRwAS
 tEP0cKpKeBnl+W0FnEAUECjioq+pm2JP4jDvJWNiA0WWovdUItuW7XaGSw602h3QTxYvPhcTzO6
 CCMUiJh63qubUHyNUGxpWJXy8yNrzK1mOlH55ElxpJpIrJqdsiEuzJMLgwpe6UNhVSxWbcfygO6
 G3bSnUx1aRl80pZL1rw==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fb620 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=bVNB9YUvG8vYEfrUsegA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXxdacnn+AVRhP
 OBcBJP0s+we4cSnAgngVZDSxYf/EUshtG5b2LiyrIhFEaitl8elaWYp8eHpV4OS7M2kXxhP7BWU
 VJI8oWaP/U1k+gwn5KQXQXGV2OpHJWw=
X-Proofpoint-ORIG-GUID: 0-a5hzScrVSWofM455xMekwhex4yY_nB
X-Proofpoint-GUID: 0-a5hzScrVSWofM455xMekwhex4yY_nB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020024

ath10k_core_restart() releases ar->conf_mutex after halting the
device, and ath10k_start() later takes it again while powering the
device back up. ath10k_hw_scan() does not check ar->state, so a scan
request may enter between these operations and be sent while the
device is powered down.

On SDIO, ath10k_wmi_cmd_send_nowait() queues the command on
ar_sdio->wr_async_work and returns success. The queued mailbox write
may then run while ath10k_start() is initializing the chip in BMI
mode, resulting in errors such as:

  failed to stop wmi scan: -108
  failed to start hw scan: -110
  failed to read from address 0x868: -110
  bmi communication timeout
  could not write board data (-110)

The BMI initialization then fails and the driver may enter the
WEDGED state.

Reject scan requests with -EBUSY unless the device is in
ATH10K_STATE_ON or ATH10K_STATE_RESTARTED, matching the state check
already used by __ath10k_set_antenna().

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/mac.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index b79f12103d3a..74fc667d5252 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -6414,6 +6414,12 @@ static int ath10k_hw_scan(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
+	if (ar->state != ATH10K_STATE_ON &&
+	    ar->state != ATH10K_STATE_RESTARTED) {
+		ret = -EBUSY;
+		goto exit;
+	}
+
 	if (ath10k_mac_tdls_vif_stations_count(hw, vif) > 0) {
 		ret = -EBUSY;
 		goto exit;

-- 
2.34.1

