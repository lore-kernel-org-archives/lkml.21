Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198347;
	b=QaH1BUJbJi6Nhzf/6EeFP+UIGyK2Vr2jaJiz1LWevjIRjFfG1ipNzIdSnvXdVHE0xi/X
	 /zrJnmQ/d1bGOaFRECaC/IpHyBgTP4bhx0aNgbO8YK99NkN///vTuDKZYpCdVrbxldamN
	 kDDKzHuXWlYUVDi6SQylMD5pc8M58XrFf2d2gSMvpY8b7fLiZFIv0uDnRBCWC3dLhEjC9
	 bj4B1Zd68Ddvl+KpjvlQMUqv/xReu/zfPeGh3nAWdZLUCA4Ml4BENmlV+yAgxqf811z45
	 Zjv8jDXC9dKe9qrlJ9v+tf+5k0xHR50F3ZxuyJUijTyvaejF3D/GMHQIOSAH9N4p/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xd0PPOTv6NW8c0NTz4vrsu7c52kFfK4QOH5G5aWMoJk=;
	b=BQYc+fRh+DdBEyQKU4RL7sinPG8pw7yzCnBIipX1UomeM5VF/YsgD0nuREpwtX4unh46
	 tUxgqSte6Fl39K0gnZPCb+0r2w7REqrAEZuq+2TOzMwFrks0S9/U5a9De6FtHJT/fMTYj
	 dk28mpdCJIGyxpEFa73QjdxyA/w9fU0ccxq6Gyc1N318+Yu4dwCUK8n3GltSXlj8wUotX
	 zlTCq5dCXFkOxxW0xpNci/M023yZ6LVwSjPqs0npJ1GhgC8H0hlO7q56oMqjrhX+q22S9
	 WA8JW09GkmfVmn7HWYr1IXMw6RWD2q+OFbIFlaWtn/yQAn95qyXYUGXAH6C3eSe4S2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTGo6iOw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxz4kzPM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4983606A687
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4983606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTGo6iOw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxz4kzPM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pHSf3829963
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Xd0PPOTv6NW
	8c0NTz4vrsu7c52kFfK4QOH5G5aWMoJk=; b=JTGo6iOwq3p3aB3+e9ffF6DUdSv
	ImuPGCezxE8AnWvqAoPnmIU9oiDeNr/NV+4aV1A4LFv5l8wNeEIbdhmBhQrbLEPi
	HHDCeVZOAY+z3gQRk/aXif22pH1hNT8ApGmqF7DBjsYhwk9ekG4Py5NLI784WQ58
	dR7IO27nGh6xPJfvScOaqZpe6CuWcyLUA9k9O04nT323MvVW+3qt6bUMP7TfhkPx
	IHA8RXKTyxTKesIfiiDl0Au9l31WzTW5yiqEc2GrVjptAkF9F5/dYWZT9WdVABWE
	o+WbzQdINS57Hw8woH+V3DGQZZmf21jdnPyJQkyUMF1NQZQhT1UawJBdkiQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jd98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:59:05 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so10049569b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198345; x=1796803145; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xd0PPOTv6NW8c0NTz4vrsu7c52kFfK4QOH5G5aWMoJk=;
        b=Jxz4kzPMbcwSQxMqLHW4h0YggDLYbPuilOsAtBxni5Z7YIrzMmVUOsLekJR/yPHxX1
         ARaUDP5AUlFm4BCFAHyteNF6c4DGM1MJ3HlKPlcITsLcDGnlnEPBiYc+Hj3a4/hSPt+t
         Lvf/peTVRkCK2odytE4uPjv4a/c+bu6vK4c5u7pNbHWKkxxUPUMDfzgdHJSk5/HTjI+d
         d2T4vABuYFJ0D36EwbQE0Kzg7nIR9twRpUDpLdJtmhdSSYAjl4aiaQU84HZaeMRDdo2/
         204nLkzzWtNKHwae+3KmjmMND8daTCyah1huMqWbF9BpwiW/ieJ75uNanNAzo5y68AFc
         JvFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198345; x=1796803145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xd0PPOTv6NW8c0NTz4vrsu7c52kFfK4QOH5G5aWMoJk=;
        b=pZHdYqZrhEYFZmPB4VMQcnzzQr241rcwePEgzm5VDm+ye7in8LaaTYCWu/vFL922AM
         4eNSbwGdhSAQf+VCcYjWJ1JhFstxJxfnUhuvE3BPL5XkMp7aH3ICjuy2NfeVyT4A+ugo
         wdS50UF2y44kZxpstkU/OacNDdXh1czgRV+lqf0Y36D/+l3Bie4r9J++LE0LYXcqAsUW
         64M8dPE49IS1Dxd1Yh5HXsRlRzmejq3JPNYhb1sKeK243m0cD45ZW8CNEMYEvSr3LjI5
         fFOnnRMW6NZ0lOg4yRPOaGDamBo/KCUFoXaowoFRMT3eWAqvptTK53yn5J4Vm9At8hmm
         HEkQ==
X-Forwarded-Encrypted: i=1; AL+hErHul4y/pqIJMOS+3WLGmiF3mYc27x/DCXv1LGbQUJgOz5Tq1eDH6ym9aZXPN8eFMvTEIfuuR4gFbV/jtOA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vvGxt6Hr1ArpX8PXRPh5zS9trUZ/AmDRqezaoXnQ8NBpOWWr9
	i2+740//Sys6KYS6AQJWKZi6jy7p+zHRTfvWS8bobu7tpUdaJVeFCdzicwpNJ9oa+sJ4fx4Pcaz
	Y6ZXmUOV481pBnZuMKkI5+3ZAwviS2Bi96/W4PxTPRo87/omhZ2UyntaMue7C24sAKlYgo2IpXt
	7xHw==
X-Gm-Gg: AZFdTZezwuyllJZFzcRdLcLvfT6oUX4adLu5IqxQOxyp1kK3AMQdVY5MFbnlATpmuGU
	aJqHp9X6/RmT06Womt9A/MdxbXKsoaFmMYCMVgWf7WHvGU3WzMo3lVUEy/iTs/vfO9F4y32aFMm
	d0uO74fS4OZ9N1K9ERuAT9sB5PFDefdzCYz5r+rLSz1v4Hx6afqCvgdUqUZCXK67YHSkwc8z8jD
	wLtrSCtUluiZoIO8Nr44EludmRD81cdoDAB/H1FHSaQMWJ3kasOCZEOw0Ouvwzj3v6GmH+M8p+U
	kpR/IhqTAcy4anJ7iLnKG32UAnq9rcaNeZ35MEvFxr+FXVCdTWu98QE0LYQDz5jG/OVveb4LXl0
	8GuvVIqfIoFGzNeMOtwSIN5zqycQ8i4I9wb0KfcCaPUsZCpurgWIJr8rVAY7OYCV1BtuZ4uVS6J
	aMM4eKF/ydJ136ZZL6MQQgEPeaBGfio3g=
X-Received: by 2002:a05:6300:8941:b0:3e1:e757:205e with SMTP id adf61e73a8af0-4014da5ea9dmr43605818637.42.1796198344735;
        Tue, 01 Dec 2026 23:59:04 -0800 (PST)
X-Received: by 2002:a05:6300:8941:b0:3e1:e757:205e with SMTP id adf61e73a8af0-4014da5ea9dmr43605801637.42.1796198344290;
        Tue, 01 Dec 2026 23:59:04 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:04 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 2/7] wifi: ath12k: send overwrite flags and AP MLD addr in MLO link set active
Date: Wed,  2 Dec 2026 15:58:49 +0800
Message-Id: <20261202075854.709417-3-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-GUID: o7lnaXorrcuVCwD_wDIlRYjfvEqeLyj4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX7bCGxixFkGyl
 nCnURTHQ/nRDjUbwGhi26zF3jQhtASwMY2Rpwc8H3bOs9nYTehxvGtPF++ODiHm3zo5h/+V6giU
 yMgf3gGJ062njNpNpLpiXMhHBu3Q4kI=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fcfc9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=2wyP5r7tFOAPNzKROpoA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: o7lnaXorrcuVCwD_wDIlRYjfvEqeLyj4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX4uSlQiOwHWhC
 wRoQND2eyDsS4kGRc3xM/Il2K4t0a+X1GtTTT3YrYj1LSt/eleCWY2NrInqbUQoE8qPS+hEZxZs
 NexzTebnabMuj6rO95J0jZLH3XwlBlLrqou1ww4Ovn8ObpU5IwxJ5s190LzO9dG+Bxqx/Y+5EGf
 Ci9FmPDQNooiH81M1g7RWjkRffyNMfuW8gg3Fko9wXVLNl4X/GexAL5oBHv9Flc7DFeMwz3vz9E
 HXYjz3ZimuFmIqHG3Ue8fnRjoReToRAD9yFUOPh5JMakiQIpd3LyMBiJyaRSWDAkVCJuUoOKHxF
 yoCn++xOr3sryZwcdtJ64o7Q5HcOS3jf0tsUKCIp1V3TZTCTI+5nsGciEwayCrRLQuVgKUhpBh/
 7yMyY+dH2lR4OnRA1gCjPM9xh7RdX8PSxMsMZUflRgIdGON7xlkb8ne9IVerFGtWNTL76qqT563
 T/K7MxLsnN93wAqyWQw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031

When CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP or
CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP is set in ctrl_flags, firmware
replaces the existing force link bitmaps rather than OR-ing the new bitmap
into the accumulated force state. Without these flags, successive commands
accumulate: forcing link A active and then forcing link B active would
leave both links forced simultaneously, making it impossible to clear a
previously forced link. With the overwrite flags, each command atomically
replaces the force bitmap, giving the driver precise control over which
links are active.

Encode the two overwrite flags in WMI_MLO_LINK_SET_ACTIVE_CMDID, and copy
the AP MLD MAC address from the argument into the command. Also fix the
CRTL_F_DYNC_FORCE_LINK_NUM typo.

ath12k_mac_mlo_sta_set_link_active() takes the AP MLD address and sets
both overwrite flags when the mode is FORCE_ACTIVE_INACTIVE. The existing
caller passes NULL and uses INACTIVE_LINK_NUM, so its behavior does not
change.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 10 ++++++++++
 drivers/net/wireless/ath/ath12k/wmi.c | 11 +++++++++--
 drivers/net/wireless/ath/ath12k/wmi.h |  4 +++-
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf..0411e8a4e309 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7575,6 +7575,7 @@ static bool ath12k_mac_freqs_on_same_mac(struct ath12k_base *ab,
 static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 					      enum wmi_mlo_link_force_reason reason,
 					      enum wmi_mlo_link_force_mode mode,
+					      const u8 *ap_mld_addr,
 					      u8 *mlo_vdev_id_lst,
 					      u8 num_mlo_vdev,
 					      u8 *mlo_inactive_vdev_lst,
@@ -7587,6 +7588,14 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 	param.reason = reason;
 	param.force_mode = mode;
 
+	if (ap_mld_addr)
+		ether_addr_copy(param.force_cmd.ap_mld_mac_addr, ap_mld_addr);
+
+	if (mode == WMI_MLO_LINK_FORCE_MODE_ACTIVE_INACTIVE) {
+		param.ctrl_flags.overwrite_force_active_bitmap = true;
+		param.ctrl_flags.overwrite_force_inactive_bitmap = true;
+	}
+
 	for (vdev_idx = 0; vdev_idx < num_mlo_vdev; vdev_idx++) {
 		vdev_id = mlo_vdev_id_lst[vdev_idx];
 		entry_idx = vdev_id / 32;
@@ -7685,6 +7694,7 @@ static int ath12k_mac_mlo_sta_update_link_active(struct ath12k_base *ab,
 		mode = WMI_MLO_LINK_FORCE_MODE_INACTIVE_LINK_NUM;
 		reason = WMI_MLO_LINK_FORCE_REASON_NEW_CONNECT;
 		return ath12k_mac_mlo_sta_set_link_active(ab, reason, mode,
+							  NULL,
 							  mlo_vdev_id_lst, num_mlo_vdev,
 							  NULL, 0);
 	}
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index dde7721182af..7e06dbb1e884 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -11832,6 +11832,7 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 						 sizeof(*cmd));
 	cmd->force_mode = cpu_to_le32(arg->force_mode);
 	cmd->reason = cpu_to_le32(arg->reason);
+	ether_addr_copy(cmd->ap_mld_mac_addr.addr, arg->force_cmd.ap_mld_mac_addr);
 	ath12k_dbg(ab, ATH12K_DBG_WMI,
 		   "mode %d reason %d num_link_num_param %d num_vdev_bitmap %d inactive %d num_disallow_mode_comb %d",
 		   arg->force_mode, arg->reason, num_link_num_param,
@@ -11844,10 +11845,16 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 					 sizeof(*link_num_param) * num_link_num_param);
 	buf_ptr += TLV_HDR_SIZE;
 
+	cmd->ctrl_flags =
+		le32_encode_bits(arg->ctrl_flags.overwrite_force_active_bitmap ? 1 : 0,
+				 CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP) |
+		le32_encode_bits(arg->ctrl_flags.overwrite_force_inactive_bitmap ? 1 : 0,
+				 CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP);
+
 	if (num_link_num_param) {
-		cmd->ctrl_flags =
+		cmd->ctrl_flags |=
 			le32_encode_bits(arg->ctrl_flags.dync_force_link_num ? 1 : 0,
-					 CRTL_F_DYNC_FORCE_LINK_NUM);
+					 CTRL_F_DYNC_FORCE_LINK_NUM);
 
 		link_num_param = buf_ptr;
 		for (i = 0; i < num_link_num_param; i++) {
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index 68dd13cafe51..6d590b30ecbe 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -6385,7 +6385,9 @@ struct wmi_vdev_set_tpc_power_cmd {
 	 */
 } __packed;
 
-#define CRTL_F_DYNC_FORCE_LINK_NUM GENMASK(3, 2)
+#define CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP   BIT(0)
+#define CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP BIT(1)
+#define CTRL_F_DYNC_FORCE_LINK_NUM             GENMASK(3, 2)
 
 struct wmi_mlo_link_set_active_cmd {
 	__le32 tlv_header;
-- 
2.34.1

