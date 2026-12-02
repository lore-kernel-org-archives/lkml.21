Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191770;
	b=zVTCo2iF4D7G6LeW08jchdP9isU29fsIiaXabTPiaGwJI2yccXc9VvHSFjFboGMQocv0
	 0fKq1a1sTq8JBjKgNmesGsJ0Fl0ocYx3iSZVx+PQYoHIvsUx2H0fMV7Kpqe4eg3yCySRk
	 UZuLuJ1UHk7aNfR53HRZE21wGrGzqbNT/MdgjasmK7AV66p6nGPqKpcbcPrh0/NLF/TxY
	 PlY1UhIZpSgxiXJaxYRIupnCyRS0jQIQnascaTMzo4yQjKeK4UT+q8W+LID3xHBhC5jO4
	 RvwU6MZbm+zL6Nc/aD22eOTn5bw3HDFtTrcjBz9r+FL3/8CPMenDXTNxC5vrOrB+FHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=;
	b=aRNxz5LXASmiH/TNk0lrtLirkGbBEm01BvrI/wbWDYBogFXsbfsnrh+Y9hFQA7DS/G7r
	 UKYCz6nsFAKhbx4PJIYsXC27Li47y38SdAYyaT+mJbvpCzW1shoWaiwR/5NyQR0lEXcTq
	 IEMatkNbRs9goXmCPB9v9cudvJWFhkm42sjW/PdvAw0NePRZJaiEXidKV6E7Xsc5h3BJN
	 lvg0lkyy+GNIFMur3vAGXy3OySCnmP+7QhetPT8znfGPnb6gh6uUSqMihIvcdURwrGiP0
	 Pdz13UaN2aPML1wk/FStTaqHCNic0ZuWaH2eAUxT9iwiTaHgyx7m+yVM2FnTUgaNrlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dOpIlgsl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fl/wfYn4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7AD606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7AD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dOpIlgsl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl/wfYn4
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uKgT3158962
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=; b=dOpIlgslVx6BqS5R
	5En85RxkeE+yqv7NhOJ8yB551DS5jDNiQ/49BTMhI8hfHnLxWXYRWs05VV/q1Bsy
	ukEaaiAoPG7QZKDWuLJML0wy1n3houfYG5SeyOwyXgBxx2N7VoVDylfHg/Hk0tNa
	bbGt9l25AezA5GUPhiClkdzUBH2ctjDBkMX7BxlORiSbxY8g1oQFZAzVON+PaUJB
	OhpF58qfReffESewk0F2wGz3RU27Bq/XqWdzw2Ofyx4i/Uqj48TM1C+Q6G1vr5US
	ZmKJUV3zscn5KFj/Q1nD6nML7Twje29hcFl2JY2aEWwNzXgjxUHZcywe2A1g9on+
	hMYxlg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1a1n7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386177b0516so6206398eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191768; x=1796796568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=;
        b=Fl/wfYn48FGZKMB7vUB74nsXBlF1HVvWXIT1RVebHRjJUB59acM0BceCsTXgtIG1Ot
         rolG6qAPJ2OLHZtKeVw3FsiylW8HSVATfLMoDkIi/UUpmgE5ckjkdBlW3GZ5ajB1EgLA
         8F6WQdH2Xilu/fCq5YBar3sD7Ni5Na6n03e1qi53swKVHfwLXlbOJ5V9fflwzYNUwbzT
         1r/YP+YrLJ3zK3d2PYs+8cj4Heiz4tkZkQ0g1cYYOf5gbXApfXKMvPRfFIEiuWPKvmng
         GN76zPqL5ihuv59DS6TY9g+L/UhP1fHNgQFomBXnkZLYmyrsnaIusg9PFmWlrXHd5iFe
         9BqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191768; x=1796796568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=;
        b=nFGP8Dzv8DN/eJ9BPsLaBxcCdVJUZ00Ty7xrVAyz+CDxkwISOeBRbaRGGKjJLbcBD+
         bwyx+O1zevwKPFdr/5RoKn8aejcyKp3+nCcKJcOwoO158b7pacYo6m9awxpoBOk40UME
         g4ZHNGHx/isKClt3pgkMljHnz6nbfJtQEy16Ra12+MsPqdeKZ+XeH/t21wYiFwwc6lT9
         52XygDAiIsxo8pv7nmGk2ZJ65etWK/m5ZVb/h6f2k5A4Dn9HDM7M7UZ9zBQOuL6IHG2H
         KJU2U2tK0utPHAuQSu/Wjd8sEOcvOjTPntfLvEVNdEZVOVyTgmRTn6h6Juq7g7apL+wS
         L8iw==
X-Forwarded-Encrypted: i=1; AL+hErEM75zBuOKVOQybU/Usp8K+OMB2dx/U2+hyi1BIVLdJZ1Jen7pQLS0Ut4QzXHs7afBCUMBf187V4+INa84=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hfGre30xrxRXT8aqF+mMBbA+q9h+75XOZCYsivkZKBb3cd1Sw
	o6qONmyNIlA4X6F+O0hBpwtu080c8hvglZC9q4nlgKBh7fvaOP4y79KUXqG43t7znZkNTfYdfvR
	jsFJW91mAY+OlIPF6qxrOFIPsEvKi8bNq8Lp870QtPM+gTos6Wbz8KmmEPYMlRDUPJJO5RmJg4V
	Nd/A==
X-Gm-Gg: AZFdTZd5TdHPsn3/BM2K7aV6nJT/5YmqG/pxQgZy59Wvr7ATBXDpfxuDWkIOn7ofxJW
	forekcijsQa6m3AW+cUXGFGIELZ8r8Q8ciXS4QbQetkXOXiPQJaWgwnohTVDaT7XqPK1YITGvRx
	UH1AGsoMhyxvADXgJnlTUz9wmOkaVjBAF/p1dc1OeSRqLurqqvQWuvRXnC0+ZyhlseK0I36de23
	4MPlyNWwLRUbCWR9yVzspu2ObibOwGnpIHCZl/HDfqCPwk6vaEu/keUR1+BGu+4EdE6RFUjfhu4
	9LtWVLWQFwhFWO/fmwgy7zQeIbmRyrbcK1/2btWT/pzeBk/7/i20b0xATFFSgwnxsj5DovoqslX
	3aAYgSuUOS0Ma6PVxa4mmpr/xqLnapZ8iakvnm4x5XhVGPDWQEj/GZ3tKam0596HU6jiaCXCbDY
	DpG5aYHTV0bPWghVq1QKVQ57D+
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr45018311eec.13.1796191767697;
        Tue, 01 Dec 2026 22:09:27 -0800 (PST)
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr45018286eec.13.1796191767060;
        Tue, 01 Dec 2026 22:09:27 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:26 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:12 -0800
Subject: [PATCH ath-next v5 03/12] wifi: ath10k: shorten the recovery
 timeout to 10 seconds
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
Message-Id: <20261201-recovery-v4-v5-3-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=1360;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=btfWnBY4VxyQSS4Io79nt93ZFG9WrZslz0YUh4FKXmY=;
 b=l9vPAVmurz66BcGqVT32qMJ3xDEAe89BY083Ush/PK/rU/7i9UHfXrn14BRFqXZiSuamWUW+h
 ZDmPiQfHaBUD0HFLNxfAjLG2YJ0xIJzMjObq7DVK2GFx5oYPp7dmyYf
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: QsImhs1OhR7j69cBgqUR2GIat6NXrGPR
X-Proofpoint-ORIG-GUID: QsImhs1OhR7j69cBgqUR2GIat6NXrGPR
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fb618 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=x9xSq-7xJWTp6YDNavQA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX7J9E4yV12db4
 jAK4I+m7VViFFLdg5r/Xp0D78eURB0knLh9lJn1SUtFPcJgVcJMS9fe8YudewAvBJuAGelSDibs
 FclKoJbBF3y+7lAts8weA+G6qbfa2QRYV9Isq1ahr4yyQ4KAlSEF7Gv4lF4JP9+rzm7N3o3dR7Z
 lPKEE/9OlQ9coZNn8rHftRHKe86caxV9TUVQQKq8iQp9llyF0LtLPERdZurl/sikAj/MiNjbIgz
 /+p2pg86LqK1SjEhL6JvX+Q8MmmPMsi67y1rY1eFcfuluy8H9mkJXwcM+O+Bs6biRtaN4XLLcZz
 EC8HiMZmAwp3TgHeipEOWlkRpn1rshu+qRn+6nrtAlyDuiEhXXiRgHyV3oPU+G2y0AOM15HTtrB
 dlyqZdbYRp8bp7zY4qM+Rf3kjuYuM46bTR23geciLvF61h1r2+6YhTUtA3AWHNmuQ4Y3SnWBmzL
 NGY5d6iDhtVteOGsK5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXxUGyfQIMcU6r
 m2fzUzT4oCKQaLVYNkCcmzXPAn22CK6WGlGh4TaWlPedmICjQ9z2yY/1ksv1+KhRWsYT5RneaRf
 0nOLo5IZcoy3kEy5SZAMc3w/HKD2/Vs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

A recovery that does not complete within ATH10K_RECOVERY_TIMEOUT_HZ
(20 s) marks the device WEDGED. Some platforms configure suspend
watchdogs as low as 25 seconds, so a recovery stuck during suspend can
consume nearly all of that budget before the device enters
ATH10K_STATE_WEDGED. That leaves insufficient time for blocked callers
to exit and for the driver to complete the WEDGED transition and shut
down.

Reduce the timeout to 10 seconds.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index 2e100dd246e2..3e4d19289de1 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -87,7 +87,8 @@
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
 #define ATH10K_ITER_RESUME_FLAGS (IEEE80211_IFACE_ITER_RESUME_ALL |\
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
-#define ATH10K_RECOVERY_TIMEOUT_HZ			(20 * HZ)
+/* Keep well under the 25s suspend watchdog some platforms configure. */
+#define ATH10K_RECOVERY_TIMEOUT_HZ			(10 * HZ)
 
 struct ath10k;
 

-- 
2.34.1

