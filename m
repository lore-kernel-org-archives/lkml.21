Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162949;
	b=PSqk7FtQ41BECa+DlOZBa87bjzRVH1mCwnrRv0E3ci39XNc4NIExUMesrymOnVdmnKR6
	 FPxEvF+Q8p0FD+pL34B2EvqbWKgAiZz3xIYRnFHkimmoEV73JfcxBj0GjN076tXV7FUlP
	 9oMaYfiKh5saky86NuwjlvV/t+NFlU1UNtlx6XXnC5N6vAB47pZC3l1EwxcGW1Wbw4asT
	 93XkitBwiRlTn1qMFRCG5VxWnLCnroIaq+Ag97nsmQruNwdUcuvIuw0JSpIGTCxFAP4e0
	 3gIqwEh/kdhtXv5OeRz/mCyb6AkeJf+YpuC5jZPXQiKch04CMy2YQWIe2u7OcgIOtkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=;
	b=J7GnUOTdvrJiFjYR3JyMb/LsCKLf8XFswL2tl6q6HJPYR/rAJqbbwYoeGkvpfizKMcBo
	 8s06Zvn8Yvs9SEQ7YwYlzxZoV77u6mpPtsG6qhwvjFQkHvkxSHKrGKPFVP2THEcKcgy5u
	 dilv/cRE8+wrzeJaCzSE4LTsCRus3RlT7g8/pyvge9uMp4xJcy5UO//7pZTyjTazkgpMm
	 lGZGuc/hw0+1EvTDQRfO2dG6lFl6HjSfLqopmI+72ssqz/dsPE8kRtynhY/NQNFOwDzR3
	 i4IlyXD73hi/dYy2i+05+rWhwAQapiFu51T3toI0F/5L4e5xY78M872ds3lRQBTBJdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FiSXySX0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbNiQlJb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A061606A691
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A061606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FiSXySX0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbNiQlJb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0r1O2001254
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 22:09:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=; b=FiSXySX0cnc68B0B
	1KnYtH9AUHDZS+jm2DfXiydHM1wx7MMIFAEnPlMuSx/Gz7vie/UcgM0eFBiPiFPi
	ZW3jmoUnyySso+sPgfPzFNDWQI0y3W0swQcjhLFtrJaYu1ZJxtdGO0VopGC2o2Sy
	ttXszxuofPGJcBuuycPziTCrVHddISbqeLl5aeqvDIUB629WP3uJkW8xxvGuUbx0
	x0BuXCeKlFUoQXl4Ct7rObWsEreDy6UiBY85uJ1KyY4L5OHKtyfSHjDg+x2T9LEC
	Ueo5Ql2cq5L+H4J9cEeg1UBpwdWJDZfRHzjQV0/I0TYlOvP/znjvLLSBxnbEu9Sf
	OL/ndQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj0tbn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:07 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so13367009eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796162947; x=1796767747; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=;
        b=CbNiQlJbS+I9fnZXvAN+Jw0pmREol2phXPWrOSICdaBHtblUbs57Wd/AgM0u0FuqZX
         J6uCjRQLkx7NyPHuRw5ut8rXIpAPJFTfFXUV9DDu55i90d59TddmchzDdM58dLFd8ugL
         mJvrrj70LuxqPJta9XN0/ofScHxM/Sg1+vi2DmdzFvEtN2u6IzgJ9BQYxp03x5hdN8u/
         JwqtItovgH/hreVvpIIDeG8LTpe+l6MB0bOdbC8OocN90Fjr05NYrclJ2LJwaxNsbAnG
         JsTldQKezGT35jPjEh5+UxegLJPl+vqTHuxxtfkYI5ClFCq6gSyBShLxRZQBAv1cZlda
         WLbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162947; x=1796767747;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=;
        b=blWNnOQql0rI7idcSMAF1332hUKRIhaX15qOi5EVCobbh2aScFQr1mQb76FR6zYJtN
         NdP7wZsEGmjj/tdgQZWqJCvt2Zu2sUHsZhbKo0nJk6vOWwDb4Dbby28U3LWr7Mk0/Hn4
         VP8OFRifq6ttmYJ943kWnnANIDWCr+BhpGfpoMPMNe7I/Zh1XImqeUgf9Xw6ZRqhM5H5
         HFS2+vdreauPcGl6R8glbzjiVGEqa4hAkfLfTAr2O6YM5mLKWxt+P4KLh7fUM8Ar1y0S
         8C69CtL8sOtlN6ISbd8gaG8/hmvMsDZRSHCgfE0j/xyLmIFK2syJsWOjjJh0XBoiLYet
         67Fg==
X-Forwarded-Encrypted: i=1; AL+hErHrfWZDfB5LcImbwblo1dpnTJIxNAicImTRmJZG31gq1tcEAtukZQ0+EX7604obGS/9jmWOQoPQjxeSXmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S8XKyASL4JvQjiTDWrVsL3dD2B+3kCqB6JUP5ailoboWiwyRt
	k9VsJc+x+j9usNDmUgzK5+JPGBpwuR7iHKtDRWN00AF8LUGC3T5KaxtN9p2wwRiZgvvLfuZvA++
	+bhBi9Cx2tgMUj4cffdfUr7zR5wiC6Rv8wXNaLBFNA/vIkc41ibHUPizzcGuXK2WP5lw=
X-Gm-Gg: AZFdTZdse0b6XbMSE87QgPxEZuGc43Pa6yNcUHnD4AP9lRhL9doMqM18CGDo6Aru3df
	Lbj2lRod5XXPoM/FzecA007F7K5svVJK1MIXnViHOQmTPFS8dD8+sA1zwdL8OdWxgC4ncZwnmeQ
	IFVPfi9lwd/W7vK5GAKAABwGYFVRg9rgos3KyisK+e0Vqbc7hHK7ndooZGywUvJvt4l0Y5lMMla
	S0HrkrNrA9vcEhrvCOBKsLZKR1r8pflTNX2eF7aytZ8/2IFDOJ/6IokfoUAiFwRJuS/8VkLzYm6
	VeIMp+g41XnHX0FE2iWsSLYRG5wNkn3aWSWbQH1xggS6T+DGHlFrapL8JwpckCiMl5D1sOm5Uj+
	G2v3fmsWqnLrMzG5XJhD43paa3OHVor+YPy7DQ5FnCdC6uUOIJK9G9us4BvBUESL9LDU7UUf11A
	6/kHRXdJD4LtIDQH853vCnIAtz
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr28371915eec.35.1796162947038;
        Tue, 01 Dec 2026 14:09:07 -0800 (PST)
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr28371885eec.35.1796162946533;
        Tue, 01 Dec 2026 14:09:06 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm38279881eec.27.2026.12.01.14.09.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:09:06 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:09:03 -0800
Subject: [PATCH v7 4/4] ALSA: usb-audio: qcom: fix xfer ring IOMMU unmap on
 16K+ page kernels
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
Message-Id: <20261201-16k_offload_v1_b4-v7-4-ad9ddad2530d@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
In-Reply-To: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0f4583 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2sccOLmyyyIGCYaHHw4A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: Y8JEyYlRyeeYrYR2nvOaTrf8J0BGbdzH
X-Proofpoint-ORIG-GUID: Y8JEyYlRyeeYrYR2nvOaTrf8J0BGbdzH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX65VIAgYa8sCr
 5apDBy5TT/SXT8oGkuzygG2X6sinXR7YkXRr7V8UXDGH2T89XuH3jdWlAyq+6jcQmc1gdeukGOu
 3P68VZrWALueG7w0MbDoTLLvU49FDfE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfXzJcffTI/aMS4
 irG7G/yPU6kQNgMnc3zOH58JgXOi6OEneRuFQMiLk8KSGbN37yCmc3gdCE+njEtSGe/06OQDI/w
 Z94Cz04s2AodQlfbXnuZRqdnQALjLVxeDdCANTAu6C492i7U9QTWi9QjIdUxbRfdnYxkXeK91xg
 a/FkMuvkA1q8d4vGoWN+C0QgjyWKkcptrW8Qn6yku7Ag51yCZBFtahzhH6ZTVDGT1upribl7DTC
 CXBm54MmdhWCTIiimJKhSx3CPe3cUbypangFOiDEbpaAy1f+2TixIbyHM9xLd/qT88fr5vRw59E
 jj5PPotu3H+hJEviGloLbnQJAj6wg45wosS6b55Tgi5vJLHZa+7wApGS+8N4Mcf4dePCBY6Xotk
 0qCuqAqPzyBWKP/u5Ctm25AFf5emzMumxlUIvGNTNLRVCTgAjBMNaml8xCWw5TaK67aJcDdMMIK
 FGJAT0kNfuxmFqCMmqg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010088

TRB_SEGMENT_SIZE is hardcoded to 4096 bytes, but on kernels built with
a larger PAGE_SIZE (e.g. 16K or 64K page arches) the IOMMU still maps
and unmaps in units of PAGE_SIZE. The driver maps the page containing
the ring segment, but reports the start of that page as the ring
address and PAGE_SIZE as its size. This is only correct if the segment
starts at offset 0 in its page.

For both the transfer rings and the event ring, add that offset to the
mapped iova before sending it to the ADSP over QMI, so the reported
address points at the start of the segment rather than the start of
its page. Also report the sg entry length (TRB_SEGMENT_SIZE) instead of
PAGE_SIZE as the ring size. The offset is taken from the sg entry
rather than from the ring's DMA address, because when xHCI is behind an
IOMMU that address is an IOVA, and its low bits need not match the
offset within the page.

With the offset added, IOVA_MASK() on the reported iova no longer gives
the page-aligned iova that was mapped. Have uaudio_endpoint_setup() pass
back the mapped iova, and use it for the cached data/sync_xfer_ring_va
and the drop_sync_ep/drop_data_ep unmaps.

Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
---
 sound/usb/qcom/qc_audio_offload.c | 45 +++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/sound/usb/qcom/qc_audio_offload.c b/sound/usb/qcom/qc_audio_offload.c
index 7e8bafd124b0..d3d32d9f8963 100644
--- a/sound/usb/qcom/qc_audio_offload.c
+++ b/sound/usb/qcom/qc_audio_offload.c
@@ -1177,6 +1177,7 @@ static int uaudio_transfer_buffer_setup(struct snd_usb_substream *subs,
  * @card_num: uadev index
  * @mem_info: QMI response info
  * @ep_desc: QMI ep desc response field
+ * @ring_iova: returns the iova the transfer ring page is mapped at
  *
  * Initialize the USB endpoint being used for a particular USB
  * stream.  Will request XHCI sec intr to reserve the EP for
@@ -1188,7 +1189,8 @@ static phys_addr_t
 uaudio_endpoint_setup(struct snd_usb_substream *subs,
 		      struct snd_usb_endpoint *endpoint, int card_num,
 		      struct mem_info_v01 *mem_info,
-		      struct usb_endpoint_descriptor_v01 *ep_desc)
+		      struct usb_endpoint_descriptor_v01 *ep_desc,
+		      unsigned long *ring_iova)
 {
 	struct usb_host_endpoint *ep;
 	phys_addr_t tr_pa = 0;
@@ -1196,6 +1198,8 @@ uaudio_endpoint_setup(struct snd_usb_substream *subs,
 	bool dma_coherent;
 	unsigned long iova;
 	struct page *pg;
+	unsigned int ring_size;
+	unsigned int ring_offset;
 	int ret = -ENODEV;
 
 	dma_coherent = dev_is_dma_coherent(subs->dev->bus->sysdev);
@@ -1220,6 +1224,8 @@ uaudio_endpoint_setup(struct snd_usb_substream *subs,
 	pg = sg_page(sgt->sgl);
 	tr_pa = page_to_phys(pg);
 	mem_info->dma = sg_dma_address(sgt->sgl);
+	ring_size = sgt->sgl->length;
+	ring_offset = sgt->sgl->offset;
 	sg_free_table(sgt);
 	kfree(sgt);
 
@@ -1231,8 +1237,11 @@ uaudio_endpoint_setup(struct snd_usb_substream *subs,
 		goto clear_pa;
 	}
 
-	mem_info->iova = PREPEND_SID_TO_IOVA(iova, uaudio_qdev->data->sid);
-	mem_info->size = PAGE_SIZE;
+	/* add intra-page offset so DSP IOVA resolves to the correct 4K slot */
+	mem_info->iova = PREPEND_SID_TO_IOVA(iova + ring_offset,
+					     uaudio_qdev->data->sid);
+	mem_info->size = ring_size;
+	*ring_iova = iova;
 
 	return 0;
 
@@ -1260,6 +1269,8 @@ static int uaudio_event_ring_setup(struct snd_usb_substream *subs,
 	bool dma_coherent;
 	unsigned long iova;
 	struct page *pg;
+	unsigned int ring_size;
+	unsigned int ring_offset;
 	int ret;
 
 	dma_coherent = dev_is_dma_coherent(subs->dev->bus->sysdev);
@@ -1288,6 +1299,8 @@ static int uaudio_event_ring_setup(struct snd_usb_substream *subs,
 	pg = sg_page(sgt->sgl);
 	er_pa = page_to_phys(pg);
 	mem_info->dma = sg_dma_address(sgt->sgl);
+	ring_size = sgt->sgl->length;
+	ring_offset = sgt->sgl->offset;
 	sg_free_table(sgt);
 	kfree(sgt);
 
@@ -1298,8 +1311,10 @@ static int uaudio_event_ring_setup(struct snd_usb_substream *subs,
 		goto clear_pa;
 	}
 
-	mem_info->iova = PREPEND_SID_TO_IOVA(iova, uaudio_qdev->data->sid);
-	mem_info->size = PAGE_SIZE;
+	/* add intra-page offset so DSP IOVA resolves to the correct 4K slot */
+	mem_info->iova = PREPEND_SID_TO_IOVA(iova + ring_offset,
+					     uaudio_qdev->data->sid);
+	mem_info->size = ring_size;
 
 	return 0;
 
@@ -1435,6 +1450,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 				struct qmi_uaudio_stream_resp_msg_v01 *resp,
 				int info_idx)
 {
+	unsigned long data_ring_iova = 0, sync_ring_iova = 0;
 	struct q6usb_offload *data;
 	int pcm_dev_num;
 	int card_num;
@@ -1467,7 +1483,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	resp->std_as_opr_intf_desc_valid = 1;
 	ret = uaudio_endpoint_setup(subs, subs->data_endpoint, card_num,
 				    &resp->xhci_mem_info.tr_data,
-				    &resp->std_as_data_ep_desc);
+				    &resp->std_as_data_ep_desc, &data_ring_iova);
 	if (ret < 0)
 		return ret;
 
@@ -1476,7 +1492,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	if (subs->sync_endpoint) {
 		ret = uaudio_endpoint_setup(subs, subs->sync_endpoint, card_num,
 					    &resp->xhci_mem_info.tr_sync,
-					    &resp->std_as_sync_ep_desc);
+					    &resp->std_as_sync_ep_desc, &sync_ring_iova);
 		if (ret < 0)
 			goto drop_data_ep;
 
@@ -1537,11 +1553,9 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	uadev[card_num].usb_core_id = resp->controller_num;
 
 	/* cache intf specific info to use it for unmap and free xfer buf */
-	uadev[card_num].info[info_idx].data_xfer_ring_va =
-					IOVA_MASK(resp->xhci_mem_info.tr_data.iova);
+	uadev[card_num].info[info_idx].data_xfer_ring_va = data_ring_iova;
 	uadev[card_num].info[info_idx].data_xfer_ring_size = PAGE_SIZE;
-	uadev[card_num].info[info_idx].sync_xfer_ring_va =
-					IOVA_MASK(resp->xhci_mem_info.tr_sync.iova);
+	uadev[card_num].info[info_idx].sync_xfer_ring_va = sync_ring_iova;
 	uadev[card_num].info[info_idx].sync_xfer_ring_size = PAGE_SIZE;
 	uadev[card_num].info[info_idx].xfer_buf_iova =
 					IOVA_MASK(resp->xhci_mem_info.xfer_buff.iova);
@@ -1575,13 +1589,12 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	usb_offload_put(subs->dev);
 drop_sync_ep:
 	if (subs->sync_endpoint) {
-		uaudio_iommu_unmap(MEM_XFER_RING,
-				   IOVA_MASK(resp->xhci_mem_info.tr_sync.iova),
-				   PAGE_SIZE, PAGE_SIZE);
+		uaudio_iommu_unmap(MEM_XFER_RING, sync_ring_iova, PAGE_SIZE,
+				   PAGE_SIZE);
 	}
 drop_data_ep:
-	uaudio_iommu_unmap(MEM_XFER_RING, IOVA_MASK(resp->xhci_mem_info.tr_data.iova),
-			   PAGE_SIZE, PAGE_SIZE);
+	uaudio_iommu_unmap(MEM_XFER_RING, data_ring_iova, PAGE_SIZE,
+			   PAGE_SIZE);
 
 	return ret;
 }

-- 
2.43.0

