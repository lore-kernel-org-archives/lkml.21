Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476755;
	b=LZVSQbSjbA/KMc7jqpZvjiusF/7RQc+2GzNE7DEwVYpFlb9ERAiR329mjbLi4AICDYVY
	 fswZ5RNTkZcZW1C8DTCzuLfILPkMUZouLMjjMkAbVY6tVRhBjS1FvsxH6yfupLk6o2HtR
	 ZcvF1NY4X3yA4JshhOD8blQCp618TQY8WAlel5pxaBdDPTGrYt+CDNsMajbDJMNy8s2Mo
	 vGw7mQNSWjWIN+mUxJdt0fGUsarAXw6B6rFnEEQ3dqDCMOY/hsjzJWJ3UMjsVy17kl2G3
	 6hYWjKdYsftyd4Rnxar/ew4ZBad4lZSG60tmZNkwlGIWzcetDF0bGNnOaFM9Oub8+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1KZtQGjD2YTgePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=;
	b=gkKhO0R+xuTh2kBWbtahKPxGFsI2yjLZSbXHEIHs2u4XOuGijuwZ3SOn7hmlxApwRxXL
	 d8mz5kgKdaiLo10MXGWeeFsKe52LvkttuuWiPwW4FwkqUmYzOZ9BHZaAp7UW6Hr3fwP5d
	 PVcwT5Rp75tJvWYfu40JsmZz4N1RGxENMuY+Oz4RJx0nrxZrT5svneLkejmUCs/MNKwBN
	 ZY2Dsxh0EU21TIxAaCBbsmmenTir4YJ7LOT87UONoFKOx8L2E2Kdkh4PA4cj60Cq/cAK9
	 UYEzeZ2tbeTS5SG44uK9X4GiYN/4iSsx3SbzrJa6NqvB+FonrdZIbhX1VJ/QswrdjXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kY+sZwVS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b7CEHTRF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38329606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38329606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kY+sZwVS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b7CEHTRF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuK3W392408
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1KZtQGjD2YT
	gePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=; b=kY+sZwVScyS1p3YHokqKNzxBm0/
	2ptdMPNA8KXVna6XicE2kSp+H2F0YXGmQ9xPxgrewFhZyhuIS1NuQcMZTlTuCOhA
	IeuB1yruPWYZDw2noqGKz1zwvQk9RHkAGPb1OAldZoPShH2bsy5Vh3pt83TDny5w
	8Z5cUENDxFV5iXjdI2hCBNGfgNAcc/lGt6dK10kbakoch4dQqn+m+aISrEXsqca+
	+r78vKfrSMyOIXHIcpZkzDkUNCeQoo909KrTkxKNGAqudsxpXqh4lNuTjUVgwNc3
	b5X4ksQUkJpV4mNcq1uw+lbSzPUj7OEzebOLLsuRK8jYPnhqSVjZ4bjD/Ug==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46m4qe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:05:53 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso219305b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797476752; x=1798081552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KZtQGjD2YTgePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=;
        b=b7CEHTRF2M/DqvpRXwcVHadDxDqTuqFtm5kh/4bh+dna4fEkJrYsng3aCAbeVc6o2K
         8QWQkdktct+k48SakKxC5kURWzbSWCt30PPzbbrA4xkdyxOIwQC/7+FLi8LhXNWxct/0
         I8WOLk42Lg9VzqVopklAfKaIZvyzwkHkwi6IRhywOL4APQLDSl+BjuQP2/kgmd7nDuxM
         DD/KVj2yN6zgh6OMD1OQjUWPT4XDaZoQ8vurtn1smCJysdQThzlb681IVlRmXKt/mfXT
         umZs/XH5q26e8vF5g3zw6XOYJQ7hxrzAzA9reODq7ozs4fbrbALiK/2zbuOkY8uQbr+7
         kkVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476752; x=1798081552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1KZtQGjD2YTgePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=;
        b=lgNvJFs5LNN6/va91H/qBLh/IBDyp/A5elLPrR1p6HjD81JTQZgLkR/aAIygRplACq
         SYkFd6d8ziAX9XX8lDatscgbVXAmCvtvgVlqTNvwtwTQ8CoP3IGxGKI/IcDacyHHjWAi
         a1TJyU2fTHe+O/RaN2FqZ666o+dbVBHL+A5bsRoM2KO+0oLhuZAOfl+kdSpER2InquBD
         rnWBvh9MgoXstJtOwRoRkYPe9UIGn0+jq5wyN2mbUbt+jldWesIwpjc3uY/LIkTQ1fST
         aKYnTRN73d7AoAPnBUI55Fs4RQFbfjy5CBHl831t9g3kyj+umHJdatjUVg6pw0MQwesC
         wrgw==
X-Forwarded-Encrypted: i=1; AL+hErHNVKT/mdcqXrj/ZxoNjOJR9daix+7Cc7zOA/4hglMegACvnCEzxjVdD1bQ52TKFmbLVmTBECD6kqCB8j0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4iXSTSPosB4ldz8pHGu+S3X/Pt8gPnxwitAvac/f2BPl6mFbO
	nA4PcnTPrGYFc4Ws/W9Yq3ybFWLDteMrNuiSAC6mE/6PeR7BSZKVjcGgqV0iF8LMI7AQ9ECpBFV
	YPClnEr3V3HrtKnP3RmpR/jcSykJQeLrvq6pwwjOokr4AI3N450gKqGek+Gg2nE1CNek=
X-Gm-Gg: AZFdTZekspP2wa05C2PD+pYQ/FZH1B8XOW0ZMOUTISH5uSlxj08Nt7BYlYubK+vwDzG
	YyFyR8K7crgSpAMz2ylkjb31xirP3jcSxsQsA4keGza7m4I6nNTO+CmtntWWLGBk1fo5ozxjaui
	AAzjNROkziYh0Sn7JrmcTIJNZKm+/o6GBs4KMt7XToCCJdeW29OqX2x8c9PAv0yic1rN1VbsByY
	vS6vZSujXEZ+SGScj5cDJz00tEvUyun/yEwX3ZrIXGRM8vQ06KHQMyRbC3k9o4VRB5DW2PLvNrj
	3xvol15cuTo7LnUt1hzdF3iYcZVYs+oNm+4sFE1Z+Xpz/NPM1e14qSzusfUpm7Ugg7epCwDdY9o
	XCen20x9+1+FZmerc0JSMuzJ8M1SSGdJS4alW0EqC20NYMh2RDVPYbwKqrchAN0LrzTmb85KyCa
	Nb6yDJS3PFEBQ=
X-Received: by 2002:a17:90b:580f:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b9702dcb20mr263305a91.53.1797476751494;
        Wed, 16 Dec 2026 19:05:51 -0800 (PST)
X-Received: by 2002:a17:90b:580f:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b9702dcb20mr263278a91.53.1797476750903;
        Wed, 16 Dec 2026 19:05:50 -0800 (PST)
Received: from sdciot-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm13429969a91.11.2026.12.16.19.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:05:50 -0800 (PST)
From: Wei Zhang <wei.zhang@oss.qualcomm.com>
To: jeff.johnson@oss.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org, wei.zhang@oss.qualcomm.com
Subject: [PATCH ath-current 1/2] wifi: ath11k: halt the radio when WoW resume fails
Date: Thu, 17 Dec 2026 11:05:37 +0800
Message-ID: <20261217030538.2426787-2-wei.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
References: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b235191 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=wAptwbiWHf1Wqvq_76sA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: iT3or5RyAGxwflzba7-CN3UwZfO70B7e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfXybBr7oxgJy9b
 LRKO+EWH6YVmtm9MVQbhuXnMQqRG4Dkuq/Qxcu9fE0juANsJ5mTWG9jA5VNQ+6c+Z7yxeDSqxeb
 jugV7Egyxx9WJCaf1s5gtre3R+MWGSk=
X-Proofpoint-ORIG-GUID: iT3or5RyAGxwflzba7-CN3UwZfO70B7e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfXwIvaFkjRCIVz
 QM2k8fJv/6cQxf6UE2xV7McY3KJ6vD1X3gZo/vO5JFejIWWQo/vFcjEmzqUiADKyiHOcCweRIUf
 XUPtkVPLlucclXxS2YZ8lGxiCKy6jYD8ySaZs2Xvub3BV0KiggbbRxB4O4SoYFYSRI1pXKFu3EC
 J7GEqOlfFbJjhuAV6yD/IsiYj0uGvOBbZjZfBHLeNI2gL87Jkgf1fe79V6vs3VdA7StjfNlon+Q
 OqusKxQ3VyX2YAwDf+q+H+EB4JU16FQtOpWuMTUSPS7UP/j51OxBa7TvfA1LNcg/BW5yz4vArHK
 g4CghI8SzDgFqoO4R2myCZp3eB3tcz1FsG/lMlhgb/92QUk39mB7ENdUjkZnLs58BBa5QxjjCLJ
 MMGxCsVM6Y0HWqlw4JU9lbP1erSw/Nxxyik48ZMfJ2Ayqbp9NyTFad07Nn3tWmKV3mYthpxlZtl
 H0BL4tCN9Brn0yQegAA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170011

If the firmware goes into error state while the device is suspended with
WoW, ath11k_hif_resume() fails in ath11k_wow_op_resume():

  mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: SYS ERROR Detect
  ath11k_pci 0000:01:00.0: failed to resume mhi: -5
  ath11k_pci 0000:01:00.0: firmware crashed: MHI_CB_EE_RDDM
  ath11k_pci 0000:01:00.0: failed to resume hif: -5

ath11k_wow_op_resume() then changes the state from ON to RESTARTING and
returns 1, so that mac80211 restarts the hardware. The firmware itself
is reloaded by the reset work queued on the RDDM notification, which
runs in parallel with the mac80211 resume path. Unlike the crash
recovery in ath11k_core_post_reconfigure_recovery(),
ath11k_wow_op_resume() does not call ath11k_core_halt() first, so the
stale host state of the old firmware instance is never torn down.

The vdevs, peers and arvifs of the old firmware instance are therefore
kept. When the interface is brought up again after the firmware is
reloaded, ath11k_mac_op_add_interface() clears an arvif that is still
linked in ar->arvifs and links it a second time, which corrupts the
list:

  list_add corruption. next->prev should be prev
  kernel BUG at lib/list_debug.c:29!
  Call trace:
   __list_add_valid_or_report+0x70/0xd0
   ath11k_mac_op_add_interface+0x368/0xa00 [ath11k]
   drv_add_interface+0x64/0x2b0 [mac80211]
   ieee80211_do_open+0x51c/0x6d8 [mac80211]
   ieee80211_open+0xb4/0xc8 [mac80211]

On this device, this panic is only reached once the IRQ imbalance fixed
by the next patch is gone, because until then the recovery already fails
at the HTT connect. Fixing the IRQ imbalance alone would expose it, so
this patch has to be applied first.

Call ath11k_core_halt() when changing the state, as the crash recovery
does.

Tested-on: QCA6698AQ hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: ba9177fcef21 ("ath11k: Add basic WoW functionalities")
Signed-off-by: Wei Zhang <wei.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/wow.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/wow.c b/drivers/net/wireless/ath/ath11k/wow.c
index d6c2725903cc..1cde779bb34d 100644
--- a/drivers/net/wireless/ath/ath11k/wow.c
+++ b/drivers/net/wireless/ath/ath11k/wow.c
@@ -837,6 +837,7 @@ int ath11k_wow_op_resume(struct ieee80211_hw *hw)
 		switch (ar->state) {
 		case ATH11K_STATE_ON:
 			ar->state = ATH11K_STATE_RESTARTING;
+			ath11k_core_halt(ar);
 			ret = 1;
 			break;
 		case ATH11K_STATE_OFF:
-- 
2.43.0

