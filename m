Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821678;
	b=mCc/8UKVfVwDFle6bwMHQVV9h+Qm8+pJp6yVQvoCYxsqOO2N9m2CxHB2REFBgfdKY0IF
	 VP8f4VgDOkbyt3ctbSD/JfG8zL2A5Tx8bUrJESzWMkat9dlukHckEwY2g84++0PGcX4/p
	 AaZ3tDvHTolVROT6PzIWVMlNuuht2hPjhn6Seq7hmxZu+UqnmYE7zTky2wlckoQLB0kl+
	 S8d1IhO76kHrfp29FJH9qTUP32V4PK/FHZNnA82vcDz2vgUHtuZhUTYkdR0H73PpzHzWR
	 Ko8XKK3tvGIPIc1+vnNryIqcTabMWGN0hz/yh7Ti6A5XOEgfF9yL3jZpYuld78caa9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQPI/YwKzQ=;
	b=qAtRoTzCh3H+BNcmlJPvS0dIWZLyUVlB4zDEotzDbAywcDwjhiBHGDfkxniw3oqtFB9i
	 ARQWW6QvcNBogdk6bMqUIRxWRc+qQ4a/FEb3D8kJxz9Gw1BbcF2AeBmNXkwftsX8we+Z0
	 7GpM+KD/tqGI5zS9SiGQ9O0RdAPbIKyAPVQrMWFYGMmRlIdjYP8p8SpEt8xQ171zQn8eI
	 l1COGNahkgIdDSBFp8Q4zgRQWYFgUl/6M+SEyrpF09NJI7guakWrxs/t5QWQNlsA/gZYZ
	 CkOPP0+UnqHDEbPiXk6vDGLm8cqjiJZVEzXnqg8y26SFJzreCJWmgXnzvo/QfjxFCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oshJCfN6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzsLj2dE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C6E606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C6E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oshJCfN6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzsLj2dE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmBk3088610
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 13:07:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQ
	PI/YwKzQ=; b=oshJCfN6TFqW1IFFuw1ECo3NIFI5aAEFTOfgpaiGJvCt3AigXlT
	zWpBkg1pj125bPIC/VQtME6ofgOTNIvWByrqYlpu/eZXF+wmre3TTiHh5l2Trytg
	kjhmm3wYYB/1QQV8+OF8iz5Tgl08Ihjm51/MsetN24KEGnP3oHIeopTkvFYfmDFS
	ZHp3Tk1E0Vg440gqDxpf1a9KSpOF2vcZalBCEpf0yw24UfsLslHOocXx9h1limtu
	d2nPFzlM6KK5flvZDUYJ+Hr/AEqScRW0xZOqLlAlE/M+pYM91BX2SYOih0ZqtmYy
	lBds24x1ipvwoiFlE7CANjmiA8HOlGiis4w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173sjqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:07:56 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso2172565eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821675; x=1797426475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQPI/YwKzQ=;
        b=SzsLj2dEFJE0Qbu48m66VxI2Pxbh/GNL2ZKVRM8Nwsjbd6doL3Jd7YddSphga9oX5i
         9id+wkrSt5n+/wcKq1vy+3DauDVRcb6/U4chHp5pS6/pCkHtbZ0wqtYZz6Fs3XSwanPc
         3QcqA7UPFu88WqJPEP7BsXCWjCIe6ABkYXD00eguOwu59y+GBEHvf0yti+pqx71e5eYF
         AL7AfMEXc1iFtUVaMutRgpgFE6b8CKCIZcuPJtZEAiVVFl2hFCCOXC58PrmxRbYOFF+B
         7BYT72g6ATDReX/dou9rN+wOufm4kYUImhx1CuBHJBj5PcNmswZ/dL7dsmXPQVu+B4Mb
         izHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821675; x=1797426475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKz9luARodubID+s8kyPqFAMVPy3faBP6WQPI/YwKzQ=;
        b=yXKPKUmC1Tt1g9K7ZDNDxrWBZ/mx+g00VzzvpsnitApHfGmUAwbKsH7Lxi9mn5K3qU
         O+a+cITuLkpmJ7VoiUY85gJX1m8HagZwcX/R/1ubT7dnhBhHz2HuwlMy545f4PrNTAZb
         ND7yMOvB8yiIwhnqlXum0B/BTIAXDvLiYnjSn1nlhdORdOxOdV/lr89p8zrzSDNW6GrY
         DSUK9+rs+hzI6l/6WtUyN7KLaXTxj4tcL3OO6iVhT4meUsXleZpYSUMhbXM+ClAaaezd
         x0aRn724krnC/ALS8lpopDT+mUGoXTh9nbZjZhmycq+Evlrwjl9WraaGldTEfGnNgIgE
         J8aw==
X-Forwarded-Encrypted: i=1; AL+hErEsR7TqrTqNuv2tgd/mgwiJOVKukTOfymfxOQr65fogxg8ht+uquAbc/2ICfhYfdFz7igREcjuKBfuIqls=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4gHdRqTNVU10XkZ1jztKx/fvCkGpDN82856FNpRkPOZrESdkN
	qvBdUhjQDEnMPbgmdncLNaubzKfC2Q/2VTiN9irPZ4aWlVkruSUCh9AhAYLXVtJzM+oTmhVyHNl
	KFlBx4HfrLWpWidH6fBGPH9g7ryu9ABdZhpGyWiYKFIBvHNWwkXnup+EcUaCJVuj0vQY=
X-Gm-Gg: AZFdTZeBngM0l/iuLZl8x2yCSIoT6rzClpFguF+wVEtlVqQqilik3PFa6lkd5D34Um3
	H992ZyX7n+Mtl1C+aUNJx5Aw42dJ36U7tVHn19BRoADw+pGJSyzVs71izGV9JMs8Sbh87yVDqb1
	1pdxjmtzKOasON53oOyxsn/DhLESchdS671Lo/tSE1KjQ73jejAuzKEx57O2nuzM2oTsqz0nKJY
	D6L88QYcchT6nGza9v5iiG2+AhlwVp3X457CTUONqaajK/USV/GGzH3zSayUI7tSnuEEHDvR0fv
	RUm77zMwCAAZPb6dQQHMnAHIVY4iXV1qvuLTksr7AXZ8GL7m7t6Bv9bsOcZUfIr2asDL6+xBB/6
	L93jegAJ/wKGzIe5sh+zNgJSlrvXQ9iJ66ceP25ZInEzPMZ2fxpGO+GU1yYvPpkdBmSAM
X-Received: by 2002:a05:7301:da18:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389bc3312bemr2541066eec.3.1796821675241;
        Wed, 09 Dec 2026 05:07:55 -0800 (PST)
X-Received: by 2002:a05:7301:da18:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389bc3312bemr2541048eec.3.1796821674766;
        Wed, 09 Dec 2026 05:07:54 -0800 (PST)
Received: from debian ([59.92.237.189])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm10864365eec.27.2026.12.09.05.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:07:54 -0800 (PST)
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: mani@kernel.org, Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Igor Velkov <iav@iav.lv>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        stable@vger.kernel.org
Subject: [PATCH] PCI: dwc: Skip suspend if the 'pci->suspended' flag is set
Date: Wed,  9 Dec 2026 18:37:43 +0530
Message-ID: <20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com>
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
X-Proofpoint-GUID: 8bAAdxddNSzpbMBIZo57P7MiB927Stt_
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1952ac cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=i/+l64CVdkz6ZpvmSO7jcQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=CuNw874JguB9DiGqoSsA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX11tZjivYr0fa
 TW13sds+Vylo/ZqpjnNUh54/w6bzP/XVzcBXFI+NpGQO9/vRw7FC2XwK/881rapnMwuy9Bit7vN
 +KC1uOOAl/+QfYlGExIxFXkh6GPQwzs=
X-Proofpoint-ORIG-GUID: 8bAAdxddNSzpbMBIZo57P7MiB927Stt_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX0NVvMBxB08/W
 YNFVQn0Q9jed9XVv7gB52lOg7d7xJM+eUzGmpIst7Q4qVyx+4+7lVdgw7EUcQcmG6hC1Y/JmuLk
 m3qmGIQJD5KTgbL6jZNEj1F5yAHiD2m7hBgu3FQKhNq0iTLhIzZcymSed9AvFmPzJ8KIVq+z4Up
 mbMaMe8Wnwn1kH5KHP1ueappXLaSOWDdd2gOuY5Sexk0+dkws9qXEaqYGomqbp6KDH6Pr9SYzz6
 chry0AyTPN9jAXb8xpqOFWXwjIBKUFYaite8Ep0Qp38SOXmoYx+U7+hR82TV763DynZKyFuohFG
 2WkaNBwlr4pJ8yoAkD0vOegCda6dnW439OAmk9fgtoP12QEBtNYWkOgVHs2l1jy34Ba5SlXjao0
 GskESvHCMVxX1idriEto5BgG7RXOaKQsWhBpRARdFf8ipGkqlxZnAt9i10dF+te3vLsXUL4MJoK
 jZRlyyG5tXr11DrXDwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049

'pci->suspended' flag can still be set when the dw_pcie_suspend_noirq() API
gets called. This can happen when dw_pcie_resume_noirq() fails to resume
the controller and the host gets suspended again. PM framework will trigger
the driver's suspend_noirq() callback even when there is a failure with
resume_noirq(). So when dw_pcie_suspend_noirq() gets invoked when the
controller resources are not active, then a DBI access can lead to SError.

So to avoid it, check for the 'suspended' flag and skip the suspend if it
is set.

Fixes: edb5ca3262e2 ("PCI: dwc: Perform cleanup in the error path of dw_pcie_resume_noirq()")
Cc: stable@vger.kernel.org # v7.2+
Reported-by: Igor Velkov <iav@iav.lv>
Closes: https://lore.kernel.org/all/20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv/
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index 869a39107a81..f7d249de8d26 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -1241,6 +1241,9 @@ int dw_pcie_suspend_noirq(struct dw_pcie *pci)
 	int ret = 0;
 	u32 val;
 
+	if (pci->suspended)
+		return 0;
+
 	if (!dw_pcie_link_up(pci))
 		goto stop_link;
 
-- 
2.53.0

