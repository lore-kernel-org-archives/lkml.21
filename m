Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091853;
	b=OM5w4zhFNtqoDAG6sM2gRo8m3E25EdgBblMm2xcU+5uMta/MBR0zphltKsDILAViauv3
	 3TpVXIXULoCpl2W+SzNiVvu4lFG1OgF7XmBfCIRbp51hJxMQxE+vwlK4LlamRBrv3vmYl
	 sLpDBuyGPdTbuE3c+qC+Z6JBhh09+cZAggpYpBXy3A7xUbgfEmBbMhYVfSNGbaG//KObi
	 Qa1sVKupdfKPkahbqG9CaH+EM+1mlJkC+dl+fcSZc1h7ylXDognIw4gVMZ/evgjMGz8oq
	 eTKlcZJ7aW2ZIoM//8z/+8eu575GJrvQec0e/xMNcPH5J+EdAVeYJY9OYw1Qw6w1wwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
	b=dikh6iXx0B50vD/hCVGTniyvzC15E4n1+QNV2jQYXPLcjkWAUnYagKFNxuBBj1F0g6eV
	 vDS39r2GmEwoBvlC9p/K0x5GdJQx9zLw9qwVRuitUklPslqlJkp8B7GVKkYWZVg5A8+aB
	 dN8StmYBGL05KQ9MzQyU27Xdp2Ma/46bpdSWZH7/vaRkaxDzIqXn06inw5jLURaa6lrcq
	 LGYM3LZkKsu3PfgFjRD81w7HFwKfZQzXATOgduhJrnc1ZD9srz/kCC1QKjFoIAxiqagYC
	 6Sbt2OEZ129MjMcDzoY3L1Ml8lrKkjDYryRYl5DFFjzgYeSm+57bb7dUfV/rtOW0tVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8naPzHt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNgtiq4G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB60606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8naPzHt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNgtiq4G
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SGsQ1695795
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=f8naPzHt5idwRPmw
	U4ZBZNAATvKRYQvJHruDGHE4nEMS5RqtCRTpQ38bRn0QUDmrekGwDTZWczsuNfcK
	CpQbBeOHwpko6S57zbqBpHObjioQXRhbVPX4KUBbep1Ohow6NbAw/mMgunTN5AvN
	7BmyweFWav5tYd+pY12N86pYhVS6sLl7sE8IgBBLlVA5xWupxvRAg0jAPqVUgJQ1
	GQV+bdgAPaXfqtJbKaDvYUYydhZEkxuAlwPgV7Vg0G/8kl/yZP5qHuMvVcr3BLcD
	DFoKmtngCLnwJn5E8RsboBhf04v5j8yMLQQ2kHHSexbn/P6ryG6NLbk0yzEcTSXD
	Njk8Yw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yueex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:57:32 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8eab13d75efso1499820b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091852; x=1798696652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=XNgtiq4GrxHJ7Bkwmpmk6rBqZp8etyPbNtoHvm0fTfRxLPWehtZQ+iCwji5K+hYbPr
         8WZmsOkjHERGDdxPS+6OieQZ8H78MsfU9Q3cfQdzVqlGN2/0e3B9EaG/TK9RczqR2KMp
         Kml10GAozITHwjo1CdaI+RNJIH0Wr2SqHxS9Aw3rIc8e6SGkGeVQLB3v2H5PGisL2dOT
         okawwsA+xHvmb3U/6RQ8t/L+IUorxwg+0drSW1CC8z75lry0+z6I4d9pNIpBxUOl0DVd
         cqH1HZw3u3y3Y/XSY+T36/A/qx/0oWksRS7RvlewoSzlOtSt5LgImDPDspvIOuzkaTCg
         fG0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091852; x=1798696652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
        b=Um//8PQynYPDQccf6Woag6831eumc9k4tnUz+aRi5XNxq7gklwzBCs5Sscvq58joMP
         3KcJia5IDpRdxuVhXvFgrfAoWYQUj4F8tewXWOevq9CekBTVUmQtmPy63HmcshTvxtul
         CaAyEKwL0mj/DsE543+4e5nlYX9cuIG2i1f5nZ5ynBnGGYE4AdkazxsUGRievGgRs+GU
         oBwKOljjmjhRhj+E/jrCQD5xLxH+Xw5Scd++pH1WzBIapiaaZIy3c7f3PCd19cKdZLD2
         9psYub07wudEa9Qp/3b5CrnE9rAakJ9r/9jt62jjfLUNWP84NjdziLdRagqItzOz4+PF
         7ePg==
X-Forwarded-Encrypted: i=1; AL+hErGzNzzSLI+Vblv6wjtaKPjms5rhAieloMlgSyGcRXtEpQPravPJgjCcZtzgsSwItXXbVGyYxMNckfCy2mQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDvgQ9sAyZn35f+j/RR0cGmdV7WzASyKoHQUXQPPQtOMsRLUH6
	pkP75N0bfIw/TnhtdYB2yyMtgUFhI7VR7i8uqP7I3wlc3U5PIEVf3KHu+gNf8PDupsNPsyChV7c
	+TasiQWma9bCa9QXLjZ2sqleY2xKux89JiDfHOvFtB0yBsLMiIcWN9HDOHlkL/Lez2Pc=
X-Gm-Gg: AZFdTZdDH40/hKgC/ktsp63YJJEFPwcF1U403Iyu79Uj7JE28I9tb7F5Jpm/UCE68hd
	opNNN5W7XIAxXizwWo3zzxjbbc7YuEv/Ce6A8us7GQlHpZZ6MxhH8QY236h56nkXsC6otJKKOOB
	7i2WnlfiWlvb4sho64bQOyok3dEHQaorI9ZHNGI03LBB4tVPlHRtPfatRFSYJVm473R0ZJ48dfv
	027Iged9+lUgJ5Nbm1in/gkuD1Wj6oGbuZ2PVJtqwGcvblc3MfNiY00XL5XQF/7oMRAyhzd4yce
	ARxJjVn4Jp0N9LilEAF/EgseP2u+WWLCYgnX7amm57VV8ER+fzZVD6KAxopaeOE1ifM+sCfx1c/
	Xd9divJDxumNB+hAUiS2oVS5d9c8OPCTMERKtshK5KuLrT32cS4Ir+uR2nrUYCxZ8h02Q3ZDlrj
	w6ucZECQjZ6UbhmO2v+UA=
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f274dfbae4mr6193852b3a.47.1798091851685;
        Wed, 23 Dec 2026 21:57:31 -0800 (PST)
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f274dfbae4mr6193843b3a.47.1798091851227;
        Wed, 23 Dec 2026 21:57:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:57:30 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:01 +0530
Subject: [PATCH v4 01/25] virtio: Add vendor-specific device ID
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=mjuTU8sOv7RxsoIPJv8wpKpTuPIOWobERPQEeiyXFB1hZL+Kjx3s1jMSaCH64qzBd2N15Y5dO
 X7QihErcitCDO0RToAs+lm2qHRD28YKx1DtOnOhgNE0YvI2Ng/Y+dfk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: vIw115Fy0wQaHZSck_kdfMTNlzFBOHlA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXylKhjrx4DwwI
 re8Vpch1AsrqasiXizYtwpMmjdwsbI93jvl8Dzia68s1A3afqLIxPpyaaTGEWEAuJ3mCkx/AN+5
 ZlQiIEmKVq/LopgEc5ZiZAAtKEOfCn6E4htkIVZcCDgs+xnFK6qVtTcU600f/hweBmE9HOcob/d
 AgHd9nLK1wYq8tdccHbS5iplgABhpq9bS1vdQc7w6EyZMzeleCb2Ii8zaeQzbhXNRNCCmY8ssWs
 mG1+veYdqvDYofDfLsmOsV0LYE0ahCGbqxWnhIc8VyOzXuR0YrBZcCMDViX61mutBlrggx6/ho4
 6ew9LAhxPkhNF8mLY+QiHRXWMnSAwDLDCRn/MOs3b/8PJv9+J051O9QP5aNj7zz0EluWSo7rg6m
 0z43fHxf/8cca5JHhUxFB8RqxaVjr7MeJCy7e2jtcZMnd2+6GhEN2LdG8Mdw1e9619UTtL12Pmx
 IYSGzw0WxSQlMWSCKKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX+RoZ54NL+zAC
 mZotDcDNungDaDIgl/917dTxT6n7KhqbjMacVSOR+S8DSF8pAgg0ZNdhv+QwXylKNY3Twn3SW/k
 jUH/M/V6k2sbQt+c5rAcszRivPblCdM=
X-Proofpoint-ORIG-GUID: vIw115Fy0wQaHZSck_kdfMTNlzFBOHlA
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cb44c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
vendor-specific VirtIO devices. This allows vendor-specific functions to
share one VirtIO device ID and be distinguished using their vendor ID and
platform description.

The value is proposed for VirtIO TC allocation and must not be merged
until the ID is formally allocated. The DCP function driver should match
the generic device ID together with Qualcomm vendor identification and
the DT-described transport.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..9a8b6a6a03a4 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
 
 /*
  * Virtio Transitional IDs

-- 
2.43.0

