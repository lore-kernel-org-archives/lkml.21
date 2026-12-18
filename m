Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594774;
	b=sBmeFM22vkYtsjqf9uStjsAucAETweNOanLD2WvXq1kFvWYCP6mn/EApk27U+9wocJKf
	 wFc2C4HtmyH3ncSn5Gl4AIF20MvG/5JYc0vP2s2eCx74OvWHhwpckHKosfdu2DuwwvmkI
	 m+/HpLqV3P+SHlBiaMmKxpAZB3BctL4OLYkx87AmUiWvszCLMuubZ5rnGJPzGVMSOVemA
	 qbKNStV24pPbXFyWq03eQMVGl3q/Xr5762xblgmDvHjEJzvw7pWA0d0V2ZJXac38opqOv
	 pxqC6Zr4eYA/1gT+TKiSwgVZUsZ1FUjw0u0wHpH+gzE/DBQpS6ATL88PtO7Eu0rYEig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
	b=pgufZKO4acmf/+OWQk8WBa+A+k1mKpw2PvtEVl/bXzDnfRtBbE3+XFWYoEWOnzouh0Ce
	 Mhmr8pGe1T/1D6S0dLPnI45jgQZZRI/1NsyEGKW1EebT0Y8HTYP37L62JBiLHLwR56nOY
	 a0BkQovj/eipuyn2K9CqJ0PfzjVb0JTjm/SXkhVqqJ9aG+QAjLPkH0ilDSm+79ND/PEbG
	 W5yb4M6V/tCX8TapTQUdv/ADyo7wqavVgP+A0DllF94AFsPOKco1Dm/4KWlQKFcZtBulV
	 9wYFpis5nav0gW9O+t7xgu6izo7pqlkyTsBoQSexqvZFIMlSL49SDcVK+dYZgt21+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DNJzPFlt;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581F4606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 581F4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DNJzPFlt
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso329098066b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594772; x=1798199572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
        b=DNJzPFltt92IawH5rA5mD7Ial/rax8EeTN/FIRfVe6ArRXHnzq9ynnTvAUUq5SjOGv
         hq8NISrxD6gflZjwYJHmTMq5uAGKOu7P86uMIy/e2PcWBg6GvpVW5WDsRQ3dlHzE+Z6D
         9Y/j4uJ4AVj+vZmgRRrBGjeWMp3FXY4thr8xePJS46dvL4qafGBPr9EmGG5JTixdwa62
         /i777DsMVY2JUyMJrR8JJqcCiAJX1wtK5HxIKjJGqQhxeHqWUr/Nt6pZ3dGr46aNey+y
         Cy7+nxpEe55F8UkebV/9GzOzTHOKNai7cv8K8SDNPeuEiUDNt4d92rtJRqikFSWJ3b4x
         YQ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594772; x=1798199572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
        b=f5oqlFgZ5KKJgDTA0WTK8vf5f3mYaxpBLG4a8iq8uq1VWfYUa1DOpaNt6alkMXdolE
         /USS/cQF+FKY319OzjHIh7EaIu3s5IFFp/wCS+nwgKoihvYCqa9zFkNrvpJFRiwSqxZ4
         mw3iI1hcKzom8nUI1R925rWtoz2ivWxt97BVNgr2prs5VGw5O+dP5ESFjd32cRapetJg
         Mp+cILNbuRDK4To6yLqHiO/5vaxU4fMmTJlZcc+fntKIJTgJRKVl+6tpuY5K4ojpbwB5
         8qqGFRRghiPbUpgoDuq7FOSbw+BQO1HICaufm4TPtXxVlPnagaRMVb8S9fm0QbNZN0Ag
         usqw==
X-Forwarded-Encrypted: i=1; AL+hErHhucqjSZP51zpJsuIlCDPDpXUQqvNL6D7b1KSFnHYhjUn4WDUct/T944c2nsKG+lYk1T4+raRyoTCOmX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHGzv1Y9QkdP6AuUxQJJQA/jds+4asfCCLw/kbiB34lrGHNDan
	au1qSQFULNImY8jhN7iL+p3d0YEQXh8MC6+cK4qT53HKB9Hkbl0iHOBuufNy4K2izQ==
X-Gm-Gg: AZFdTZcOWk8vv54xJs7+gaENhr1GeC0X3s/mg4KXSzF9L2Q3Jp2WZUJAlafmyA4uCyP
	D7ke4jmdvHsWOrL740lRwhWken9TzsiQCOoIsFYtvjv3N5zIPCpP2vC+PmVctKiFHFpFnYSBqEJ
	0DPWHnDgnmo6imv+KU7qlM/sZLG7VTcrwqm9bYupdGi4N034eaqWRXuOqWOFmBu4HzU/FMzyVdM
	OHaI6hwcRRPcLVstEQhvlp9GxUHNPBGkmvbgUQV0cVorzLhohZ8EEbtKvBnpgvxozmkXb/DU9hG
	KHNilSt7CTdUiBPsTmW5Q5xRO84v6QECyZ2CF3p6CQgcMmHDc97gFPfpqvlyyvXLy0g6wyRTRmp
	UF29Pc4clxz0rv0FvxvHzEPMVK+GdqDzk2uU97dQiONdxjZNYWRLjHk+NvyIVkHn8AQBbnKt/Rb
	92ec+jxcFZ45Fki4LQT7zfPND24HB3SXHaIswKyETSfyDNhAPJBkDxNttnQGnrjw9+hSqJ2Pksa
	oqH8xZd29Mo5QGMPxbBbnn+2ugqilQEbcmYfhoU/xpy1HrwuvJwxfXCAWwTW0cdnrxYD9hPS9w6
	tPuR/wOVtZnXc7/Sm0opu1XnsFbN0t1NfYQI4KVvUnjo/BV2l45nJODWfRT25kr7M97zBJt0lYw
	DFWkgUOqAG+X9nq2dWhgCTjf4MfHquPBr5h9pr/AdQZoO/G9IDdbjSoKHwQrTrgaJPd3zsuQ306
	iIBgxroLyID6sI//R/g+6uwY0x4nIf0bb/xgXBOGRUR0dDkCObg9iY3Hb8rN4/ACUGBAlB46/Sd
	GW7TKuSFaQ33Y7CmY8jDsJetcLrKQUl2BJqx7Eac4FE0Ji21Kqpt+cD8MJKvOlkIG4fkKC79YGN
	jc4c4tEGge3w6k/tI07uhPgE6CtBP1b/Mlo=
X-Received: by 2002:a17:907:3d12:b0:c55:53cc:a873 with SMTP id a640c23a62f3a-c56a37606cdmr406727266b.38.1797594771586;
        Fri, 18 Dec 2026 03:52:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 0/8] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Fri, 18 Dec 2026 12:52:43 +0100
Message-ID: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

TX completion and peer lifetime fixes for ath11k, and the ath12k
siblings of two of them, found by an LLM review (Claude) of the code.
The ath11k ones were first part of the RX fixes series [1] and are sent
apart because of its size.

1/8: the MAC id of a TX completion indexes ab->pdevs[] without a bound
check; the radio is taken from the frame instead. 2/8 and 7/8: an entry
on a TX completion ring that neither the TQM nor the firmware released
is taken for the completion of the frame its cookie names. 3/8 and
8/8: the TX buffer of an HTT completion with an unknown status is
leaked. These act on values the hardware or firmware supplies; no
released firmware is known to deliver them.

4/8: the RX and TX completion paths can still use a station mac80211
frees right after the driver's NONE to NOTEXIST transition. 5/8: a
station whose vdev start fails keeps its data path state. 6/8: a peer
unmap event for a peer the host has not deleted frees the peer while
it is still in use.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de

Julius Bairaktaris (8):
  wifi: ath11k: take the radio of a TX completion from the frame
  wifi: ath11k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath11k: free the TX buffer of an unknown HTT completion status
  wifi: ath11k: wait for the data path before a station is freed
  wifi: ath11k: clean up the data path of a station whose vdev start
    fails
  wifi: ath11k: keep a peer the host has not deleted on a peer unmap
  wifi: ath12k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath12k: free the TX buffer of an unknown HTT completion status

 drivers/net/wireless/ath/ath11k/dp_tx.c       | 29 +++++++++++--------
 drivers/net/wireless/ath/ath11k/mac.c         | 11 ++++++-
 drivers/net/wireless/ath/ath11k/peer.c        | 10 +++++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 10 +++++++
 4 files changed, 47 insertions(+), 13 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

