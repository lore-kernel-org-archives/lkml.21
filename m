Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976515;
	b=Sn88Xrxo9wVwNwQJGJMWE+QHw+gz/DlRlpqhDs18+3iMBAX3IRunHFHklsj+83oy3o2R
	 GC2xqdpwy3F9NJtDZZeZLKjvmbMvWZMinJRdyp4UJQHTcjYgoFcawlYfRaIYUVFwd4K9v
	 Lj4Etwr6TGaJ93fi3GQanxYJfbw7T9MZRuMLPRZm1FoeC3xvnFsJFIw5WsbLX68ftxGrQ
	 G/JikxPVQlVllu06fJrjFHnf/E+83cUkDgN5/LSLSQdC/aZ9mLuSGsgFeLDpOonNQQ2qM
	 Ut9wgeQO6A8hc5bTCoFRTnwBjpseLjrtQccjLSV5vy1ThoRBNlRYc8vQtjHDrbdDFWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSK1AQC3qnoseQ3wM0uPdCxvgNa5q0I9yawaW0tHXME=;
	b=ddMNS271Nheyf0xdA/Hi5+YTQ9g9ALBfRSOYbjuTu25F/3+OGAIgtI+d1w/CPhOvItSV
	 WYwdSd5KI4G312dLhZbMM50/nG49SsWpfqvoW4GEfpLR/PfU0lQdWCuneLW9BxjpjCz+g
	 Fo74XFUwJ2mnPRDRB9op/GaYXAi7aN/htMS8xI3DXBQEhmDZCH+l4HFTD3J2xOIcmEnrA
	 vM0aA+Yphatp3hfbL73deeoFn7n9TP99TBC2YfyG7yjVTpDo1WwROUSM2JLbwgcZ1Noii
	 D2F6Nog5meIMWlRTAXOjdSYghGFwhnkLNIWo2esn+LlEMxDmLpFmWFrqKl9IG0krMPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xYzgf0Hl;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87349606A688
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87349606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xYzgf0Hl
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso769564a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976514; x=1798581314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSK1AQC3qnoseQ3wM0uPdCxvgNa5q0I9yawaW0tHXME=;
        b=xYzgf0HlIShZHrA3u7TVQ+jSMpMXuSlFwBDRhiclfkyEI++lxPc0Bx2Z4rwdMQ1Rc+
         Vb6jEgYv1SXWHeDDP0I8HdkoNEKlHVVIKZIirDCH7MhBa/bGFKtkg2UzXxcyNx3p4il3
         pH1TIbGf0gVaHSxd70fHe02LT8Jgs2/VjigZuepCmIoZ/9PnlsEFQ/kV7r0iy0PP3HCj
         0imRBame1duiYVEXoa66grwVhF7llR2C0ZsffAsmuQRlZ0uMBTSPm5F3JFBMhWbXoYd6
         YZLAaGqvitqDmehcxtu/eQ1/WruY/EmiTFnBk+JUXjJuAVcLT/XHZKJZjMdQKC+5PKQs
         zJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976514; x=1798581314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSK1AQC3qnoseQ3wM0uPdCxvgNa5q0I9yawaW0tHXME=;
        b=RRtuYWRx5GqOMAjD6I+reaDI6tzv4XH1/XClxqz06QazFMEIOKfEyQ9rvGiascKE/1
         BF2lNmwYqa2xdJ6Y7yJiOKJ1QfjXSZUqvCbbbhzrak43AVK1e5J+5UwKZVYCZ/zxOjWp
         r62JiSKlT2nBIvlexYrOrE+fIwQaph7gkjhJDrMtfdUnI4rzipLIIZjqPnRJgnr7POB+
         wFRMvms3/xF7et90k7v6i+NJV2yD0wYvndKfCJEbZagyYgtG5fho3jk0g6KDezEv/xXR
         f4u9gHd62dYZ0sS2Nr0LIvnjdn/QD2H12/6Ap2bVW5Vi7D2VhCpUEx3b+asw9gr0XwbH
         fX/w==
X-Forwarded-Encrypted: i=1; AL+hErHxXZACdPp4RN3cAqNdPbcTV3daAStkknQM8pSCCyGHBicJoiBnkyf3AK0i31Q+OcLotb6jFD2RfrZR41M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Moiem+/JYilUoVTPLHyBaBTEDjs5fOGxUN4u0leiguSaufRn
	wB54nGgM7UnZbCoRdlhePCKQ018OyljWp4xhfieAIqfzf4qH6QitzRfbKP5smHn7Bw==
X-Gm-Gg: AZFdTZclmBwDn/8u7X+XnkeU3RIohITepcQ7r760gEyBFjgAXljHtKmoyv8gZG9GQT+
	KFSjXLTG3OKzbUszxAbuvz3ZyQHRne0aWDtzaXkp4TG7U8jLfPVVgw9TQHUM4I3jwh/y6qJPOF2
	CSVu2gqeZxJioaC/FP1SUekEXrvho7XZXw626xATilaoe5MpB+oWaJOuuXUeS0vOLLrqnccjIOU
	D93vkv9EIJ/2lHUiyZRlwClDgrN7y5GLsOdK8iB9D8h1kjFpJCxGUE+2gsdeYYtIZ6EdTzF0bmC
	brXrp2j7vwkm2tTjLAuQyiTrvVReLV3oSi4vdHrdYsWCf5MHBHmyPkvXb+tYuRqTEddsrAKG2b7
	zWhfXLHT3dFvXkPVLQeTANM/PEefp/T4dlLkV74Wi5uhXOYAjDG6VWUHunq2N0C5xGzY8EpkMgZ
	x6M2lyBG79KYgQkylrzC/SKKZvJJ/ycEZpxDzM5KsjD/2CqInctVpQ0R+4jr25n2Wd4Ed3pUWnK
	L/z1KOI1P5lPFd1Hyrdx2a2l/c/Tvv3EcB8r/opLPKVW7024AkUIG4xQugyNFZcqpi+jJSRf2gj
	sJdkg1M0/PkWHBwTr2HXRuXAuAqDrrJ962xUEYjDKCA/JXmBxI4EvVmYV+Y2OnVqRU7dbJwGwk3
	etY8AgP5exNDjOYpoZqcFtP2KB0ZZ7HH1er0AJmWGdajSTcq3ulcPgY2JKy8vw/G+VuEQueCXcS
	Xamn3kuVx3bdPdNBbsUIui+1D+zYxhAgz6a1Kq9f1VpycuSD9okeXc5Xg4ez7uc9Jo36nuSDk3a
	9MC83n4i4ZhC6wT+QMLnX1aJUaryOEWGoqTi/wKK6u5pyJanvbGYCLOL8oAFELsW2cwozwY3BYw
	h2lpT9q1rNLwBWftoRhl/cs58LulX4o=
X-Received: by 2002:a05:6402:4598:b0:6cf:bb9b:a1b5 with SMTP id 4fb4d7f45d1cf-6d2ff5e4a7dmr2083833a12.21.1797976513881;
        Tue, 22 Dec 2026 13:55:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 07/15] wifi: ath11k: depend on RPMSG instead of selecting it
Date: Tue, 22 Dec 2026 22:54:49 +0100
Message-ID: <20261222215457.2646267-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

From: Florian Maurer <fmaurer@disroot.org>

Commit 32ec8488d75d ("wifi: ath11k: fix sporadic WLAN initialization
failures") made ATH11K_AHB select RPMSG, QRTR and QRTR_SMD. Selecting
RPMSG makes it impossible for ATH11K_AHB to depend on
QCOM_RPROC_COMMON, which is needed to use the remoteproc SSR notifier
when ath11k_ahb is built in. Adding that dependency gives a recursive
dependency error:

  symbol RPMSG is selected by ATH11K_AHB
  symbol ATH11K_AHB depends on QCOM_RPROC_COMMON
  symbol QCOM_RPROC_COMMON is selected by QCOM_Q6V5_ADSP
  symbol QCOM_Q6V5_ADSP depends on QCOM_SYSMON
  symbol QCOM_SYSMON depends on RPMSG

RPMSG has no prompt and is selected by the rpmsg bus drivers (GLINK,
SMD, virtio). ath11k_ahb needs one of these transports anyway, so it
can depend on RPMSG like QRTR_SMD and QCOM_SYSMON do. QRTR and QRTR_SMD
are still selected.

Signed-off-by: Florian Maurer <fmaurer@disroot.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/Kconfig b/drivers/net/wireless/ath/ath11k/Kconfig
index 99f625b82fe1d..2b608d4ed2638 100644
--- a/drivers/net/wireless/ath/ath11k/Kconfig
+++ b/drivers/net/wireless/ath/ath11k/Kconfig
@@ -13,7 +13,7 @@ config ATH11K_AHB
 	tristate "Atheros ath11k AHB support"
 	depends on ATH11K
 	depends on REMOTEPROC
-	select RPMSG
+	depends on RPMSG
 	select QRTR
 	select QRTR_SMD
 	help
-- 
2.53.0

