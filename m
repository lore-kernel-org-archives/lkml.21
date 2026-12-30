Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613543;
	b=HjsQIfFPdugXKtPsNwj3jsZS5iKaXj0W+rRHm7pklfdMRt20IiQWwdlYli3UoNaKWAI2
	 5Ztde3u+1EuybCbpKYV9msKqyNKii87Ga/B4RKpn5k0RnFiVQpT9ZII8yUGypkaYRJHC9
	 9tY9upAOWM+UH6XBhHeqROQik5u0uP/ouhsnhhHXaP/4ywtalH7NwDhioluKAsfR0q+QP
	 iQWXycCTxpd9uPcxmwi7ndE/vzU5dHZjO2j9XDqCX9mZxyBv7RZnSwQgCwMi9Fc51b8sC
	 cUooSwmHNAK1BCSEKz+7D9r21ARBLTbFY5pXtcuOztY+O5Q6LT2HLaFmqd0+o1ZaOQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613543;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=;
	b=Wjdfk3tfTNtd+4XgR+ADxYl3ISs9I/5R9UgUleVkoiwtwhuD2paIgkU6j/sJOx9rCtYa
	 JPbRtBBf0/tJABjQeOGAbTA1Cd8aNlphGTcyFRXTlvYaZ+Pvla+8MiBI2y6JmqxPpgOkS
	 QmJmvvzlNVpxFDrj0mRDvLnEqjkjmevLCwaN+6yS/Sc2it0BydFlpoUWb1tdd2NaZBT5O
	 ab7hX1QRD6wUnMX8wxlyXy77bIp6LmxLBA+Nzbw94uwJdv3eUtYD3RsMPRtXxlYF9AfFG
	 ou1hYkRpnyze06EXOdWkHgiQQxTEI5Z7UjrykPwfcmNlZwqYHhCOhXDTTFmkgMnbXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RMrVS0XR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ta57h19U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827BE606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827BE606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RMrVS0XR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ta57h19U
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6ZqeW973855
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:52:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=; b=RMrVS0XR/tj45Opu
	2D9f4JhckBZur6DJbs4J0S0Gmy/PQaB7ZlqiPN30MJIpW8g3zXO/v3H7JrXPlUiG
	VSc2aN+xuwyjIj0WCo221FdRp+2HxCLdmN3Zc3G8ud5G5hjQ1E+FJ0UTJK8vux2v
	Dwk9qja+XIKF30I58j6e6hwW2knInFcMK7dy/nPH+IiV/6rfTUiqaNMDvrlIHmxj
	CngFEmMbNHzpZWOTSxTMY3MwPxu+0Zdrfo5dm13fctQ6olwvjkr9DsBpErm7Lq7u
	pHiPLYQRV4lDZUWed3b4zXix1OE48iFbjExS+WufAlwZWtcyg0S/FmPRC9lWR3ec
	EojqEw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayrcb0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:52:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bce26e95d6so537145a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613542; x=1799218342; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=;
        b=Ta57h19UAKgwgm9Zi1ZxTIAfEK29XX+3IlQFbHIT1M1805JrhnBNsvJMnCJMxlsW8T
         HlO2kT0ZMR4diX0k54itLciEeADwuc2S2RsKgcmZPl8odBO8HMaO50BllR2cXb5ygI8+
         WdC9etyUIe9e+1By+Aw4aC9Q2qMU1BJhv56fzH2NCZ/Z9D1ixFaj3RJHmNFA8Cy40b8/
         COUGUl3QZR2qG5MjeMh5ZUaOXkrEPkqB9V2EKLaw3xVWz7CoUoT8u3ZB6Hb+fJ8XsiC6
         kF9gpggBbOpmQVP3QGkFs9I4H9EpkdlLc8GqOYqzag0gWS9q27N8jWGzp4NbF3vf+WZr
         0PiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613542; x=1799218342;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=;
        b=BKq+a2oQBUXSjdIRbiUihVaLRrQahy5AfjL2tBBZ8ftVLvmwkcKGlAHDukeZQW/3lY
         ixIRsbvSLJ6QOu92vwe4UNek1ip3Jqcy+MLtO34dANywQYPbgu9nVMxjgmmw+Kalrmlm
         p4C0DGY/8yI1t5f94ChwxcDsV6G0Yeb4QDhUp0rdSa0nSNd+lNxsislVJqWHptlPVNfM
         CWmXGvQzReudi/4vYmcrx3t7TgMoLdwstICRwGbL0WOcf8OeVqg+KVtNzWsC0yHWir1A
         cjOrvvGN8G+Ks8dTudEe7qJp+gdLwKsOQGByAGFR1WnFyflvat2mlGLz/550jjAYMbOh
         oh1w==
X-Forwarded-Encrypted: i=1; AL+hErHrzjXu6Q9yLV1F1BPPmGMp6gWFUbh3dh9sOMLCZ+mFgETVrUcFEtCDZO+640nBnaS3doYkE15FfgMppn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXpgFh3AOOE/G4YbQ7ogsoXJ+b/MQpxbadGWCtM1GU1btxe/DS
	I6UaiocjEoPCpi1Sox0iU9m8n9QajKqxfQwbHIt3LviLfRxaybxP77wnX/RICpz6fS81UQ9M13f
	RQ43A5bej7N0yAPtBvCOSvnQSJGsxDMc8gYqubIJcDt8nlDYpBweaR6fF3z3Gx/cvHnk=
X-Gm-Gg: AZFdTZeDOLR5PW8bKwqwUKqJ0mZWF5arvvXP7tJBlkkv2wGL6Fm5sakccHTXb6/WYd0
	OvFiemcwB8efuobukrZFdF0EcSE6mhNdykLX3L1RY0qn66TQC/qkQGwlRRtlZlEowpukP+KWR7o
	WBdY3aby2NofANEg49ZSr1Ksd8O1m7p39JxgZH3pUotOw4IGXVj8O4zWnGojkPhiGNpEuZyDHCl
	uq4dPTKVD8n46FaZcGK/xr5zTlWpCjoOGxo6T2JIcv4hLTD/Ks87qudW27eCYRwfnyqFKHnKNme
	FCH2YPsCbu8yqCAWiiVWPIlUueKXO4WaKtLlNtfpQjo+a4Ps27aM3tI12O6rkodHQHUUXchkVTq
	V9SpZsLLgWD7pJ68Gp0B+QTXf6On2XWXvhyC9szk/qbDCpUURlFlmILhkmgChNDONrqZLNkj2hQ
	McuXhhMoK1HKgVuXN2Gw==
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr20546438a91.43.1798613542192;
        Tue, 29 Dec 2026 22:52:22 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr20546411a91.43.1798613541673;
        Tue, 29 Dec 2026 22:52:21 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51135838a91.14.2026.12.29.22.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:52:21 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:22:11 +0530
Subject: [PATCH v3 1/2] arm64: defconfig: Enable Novatek NT37802 panel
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
Message-Id: <20261230-b4-jshekhar-maili-dcp-enable-v3-1-eef0f904c981@oss.qualcomm.com>
References: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
In-Reply-To: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613534; l=738;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AyixnO+xCq9zQQAlD7IlS16+W8Hm+p5fFlSZ89F/5F0=;
 b=7oofGKzTmn4EeloZZJluvi8+m0TS9TTQoKbE9Zpd9/J172+gvflDRP3D8OI5wutqk3RMwTsGs
 dtiWSzVzgMiC24nYLL0qq5lue0uQbvfqUvWQ/RlvPCA6CvkUCPc3Pg1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfXws50hG9X2dv0
 d+OTwTATHpdjwaaFToW92uwDlFvSvKAYY06m0tKxc+FlgX0rUidAzd3/tVwNeWLo6NIdb60mUop
 10EY/7xJFdlUtzeweSZ//uYfLnuv9qo=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34aa26 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=XSeZUAT1QIYi88P3lk0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: iPgEhbLepsTdaUkN7b0hSHdnOiOM9DKm
X-Proofpoint-ORIG-GUID: iPgEhbLepsTdaUkN7b0hSHdnOiOM9DKm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX7dpeBz/STsm1
 zy9mbrhCo6UgsC6NI6gaB0oj+tKaNjC8/WXdAOYSsrnQTy4NN92s42HOviQwisfmGcLUYRL9krn
 0NBuZwoCMCgFqMpmoYZWOiUDq+Gj1QqwkKfzN323vMwrvTPJTjF7WF7ESTluwJEPiOkHY2HuvaR
 jn1gccT9qfuhMxgOrmrwgdUokupcSDcCqwdwt+pFDe4G/x3JBgxM9orgACkRnLEVpERnp3rakAd
 +TfsueGJzz4X7E0uutV7vIculfT7QOAGEPemnvBkPDb6XQICHbGRjRcmZBhmrLYehlZnTjWoHGp
 zLXnAw/lsH390uq1y5MaQdE+/K8xNjq27AcuI625hohuZy3VYBFUgeA1XuXEscN86zQq2+XcvNo
 xarjTb2pKkMRAv03pUYe2Xys6W4gohuacJ9H5KT0o0EFRO70cAgC+/oEmyw7uo1ONIFIsoubRDg
 3HYkq5zqw42N5/fvjGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300027

Enable the Novatek NT37802 panel driver as a module in arm64
defconfig.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e83..7cbacfb965a2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1048,6 +1048,7 @@ CONFIG_DRM_PANEL_NOVATEK_NT36672A=m
 CONFIG_DRM_PANEL_NOVATEK_NT36672E=m
 CONFIG_DRM_PANEL_NOVATEK_NT37705=m
 CONFIG_DRM_PANEL_NOVATEK_NT37801=m
+CONFIG_DRM_PANEL_NOVATEK_NT37802=m
 CONFIG_DRM_PANEL_RAYDIUM_RM67191=m
 CONFIG_DRM_PANEL_RAYDIUM_RM692E5=m
 CONFIG_DRM_PANEL_RENESAS_R63419=m

-- 
2.43.0

