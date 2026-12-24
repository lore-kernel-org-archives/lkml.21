Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094692;
	b=uzoEF3VJlhC7pQvgjW9RqUWSEmXJvQ3GLoev4d2ZHtdNCsOFipjaEdnieEABh1/iFLGV
	 6XerXJ3/bbyyFp8lbxzOrKb2dz15eA6UGsAPDNfB3BnW/OujLmxYKvwPOK10ucFadlMxL
	 WUN4ZbEPn6lD2WclPpGA5ThxsCN7WU3Nomr52+6Xz1Tg7wzTTPGddjmSLzkot8mELvqha
	 vHr+NKhiaw4dIR0oLsQjY0xBe1Vxm76WbaHn7jrB/SgdA1xPRNhJVqq/DTJIzFfrwFD/B
	 JM8YF2k/ZMfR2vGMkylBMvRfY2mtOWXpDf0IrTDP33mH3jfd4E9DNaGWC1sueQgrTHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rO1xgImxAE8hwlLn6maCXkEMTFhmOAlIq3jNCs2vmzU=;
	b=XeqPEpcOwH8nubCrmpnzUM7YcrWxtBf6jHjEmaN02tjuNVjvQwWTiWGq96yhFIClG1lS
	 TeuaoQi3Hf0fD6wUMr9CE5KzKTdVdPKV4VDroq9PloGMIBbb8ajd2nzl6kMOVQL8yYv0I
	 Mu0yC+2iRIgJYz9U+jIQiqMAisEIvmOHgWeuGO/rY6Capm8oxHtlkGrBfTvknQfn1QJjU
	 1n4+XYRtUSeJrwlTzpeDHvJebtPfRTu+eKbRNUSMI8JNs2QZGa5z2sSSsjIOfXsxQAEOm
	 7o49zHJuXE8aci3IZY/XsRJW3wtwQ1z3qwZBY+Tr5A8hdT1QDwiM0LDOfPhqzQ/BviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnNZfWyv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2jMrAGI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F54606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F54606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnNZfWyv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2jMrAGI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SFwj518246
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rO1xgImxAE8hwlLn6maCXk
	EMTFhmOAlIq3jNCs2vmzU=; b=NnNZfWyv4bgNP8qXnh7AAo8NZEy/8+u+cLFbpX
	h3jx7QtomZZuKbUVhHxhOhQPwOmHHabxHGgVfYtuIFwAPcYBVW+/1GjJgfxMq/Gr
	qFNLuCiV9Ojsf4OjfAlEua55TgWUqXJrrk4Jd1UwO9H/CL9IvWbtKFrBFIGW6epZ
	XcE6RLAvJDY6gZHDYglSgmoWSX0AhDkSjf7bxPiVI/49u09frkgT7WXtvZvAXLX/
	ViJEG4E5IQ+J44cXWl4t3aycuzR/0gfCi0C5JPOEkio7jkvrSsqNMZ0bnN6jaFAB
	aAt4pZzNHWaW7eGzrr87IDxnKLKGLGqmvkSXgIIGaVjgirAw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamsndt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a9cf1534eso2470384eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798094689; x=1798699489; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rO1xgImxAE8hwlLn6maCXkEMTFhmOAlIq3jNCs2vmzU=;
        b=M2jMrAGImfliuEU8P+xKszgyl2+M7qo3Q7g7lZgPHlexkEaV8Rq5hwOH90KOEwBGp6
         kZkrRafAW7kPqkPDvWd0XvrqYVAI2EfJ8CREFkZZOpq+7LXDF6zgpJEsF2uUp4S2m3DO
         ziHCOgiWliCG7pjOYFFaUu3f1W/pRMckCqfs4JVMeGFt8nnPsKnjWVDm9lQI57ZBjBhU
         FFdKjd2EKonhBmvXzCtRHC9DihwJFEFQQsHVEfglpcOKu518hbWxdQPZ/0ucvPwgw2i8
         EEuq4QT6yEKDssouCaLUA8Les+fX84FExTLM8wvkm5w2wgPnVEqjka4W7zGTXUWBfRMg
         r1bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094689; x=1798699489;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rO1xgImxAE8hwlLn6maCXkEMTFhmOAlIq3jNCs2vmzU=;
        b=xBW+P3DMvoV311gvl/o1Se/HYkVqchnKwq3kRkhpuzdT5b88vb8a8rus+u8heLnOh/
         MizwCHXYIJ5tbJQdEFP9cDNebYXrqm1Nbkhg0em4xM9d22fUv6nZ3aYJDtNybjgQWmG+
         4dp3fM8HRw7GgO/InoPq6o00aKdFmQElluni7SxyfRpnfZMObIvOu3K8kydJHeisdrFN
         g7PL/N/1lgxPLDZS95eedmP/RbEpPi1VOV7/Bpz2B82QdDx0A6EiWBmGwqBif8RxEe5X
         W8jobZWAtS0aZBBKKkpBb6Jp17IhjtVJY9+qRISDtKZX9eqfGEdOb4KwSpenB6pY5DsX
         JkeA==
X-Forwarded-Encrypted: i=1; AL+hErFisZoJjvuYlCQ6XFFGLCpX7f7KE93kBzPNCOIppWG6F0lbTWPiI0XOrnBMc9/H3I10r4AIFPkLmeTwq0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnwYCnwGJF/sz3o6C118m5ul7AOJZuVY8/TFa/uIZWunGHXRjW
	C40vvnE5U3Mfc7waTxxWX6cCULs5JX0uIkcee9td+9QO2z+qSnCs7FEVmilsdPayum4lc0HD4N4
	k935OAcxujuZNn/lCqhfRpgUQa8tMFbiiw1fZhtnHKA6cFjq93Ef7ZjS2teF/jfyXcG2HRKwuRI
	w=
X-Gm-Gg: AZFdTZfuaIIJZwhXZNHxjebRjMGqEf1POiFNttoHPlQEbdBpZsg5Qr9HyutVOOUiTdF
	q/mnZGFmGaAq9+P5m8wtinIG/CPT1vyeOrCZ6CDwjWfxLwpG3e92lXgquQ18zFCCquZHGhvnqS+
	V+zMNiwKDP8pbOgzi19ZQOAG++YufN7Fqllj5aKi2rJ9jpk2qqI6h8UqVDn1XKIJBfbNNIHa4wG
	oZytGN38uzjXf2T5P+XYey4679mt6vt8yXwDGExNT6NJara+WbnI1XJSv4trtLhqU6t+Uafd5km
	whLAUufnkSpnJebeOTDQJWLWQ/IOfMSy/7V8aq2aFoyQtjf4QT8Eq3xaxYo6ux+MVAGWsoygmKj
	qpj+fQKkIBnVP5L+sd01U0tFVZz0coNHeTGDUlFDXagSOZzevo/0nYAtmbeNY7wOt9z/27yaq2U
	xVBqdl+hzxdF1h1Bs=
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr8853685c88.6.1798094689448;
        Wed, 23 Dec 2026 22:44:49 -0800 (PST)
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr8853664c88.6.1798094688868;
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52205088c88.8.2026.12.23.22.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:44:43 +0800
Subject: [PATCH] pwrseq: pcie-m2: add QCA6595 support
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
Message-Id: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFq/LGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMT3cLkRDNTS1PdgvKi4tRC3SRLA5MkCwtjI3OTFCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgDBuh4KcgAAAA==
X-Change-ID: 20261224-qca6595-pwrseq-b904b883274d
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798094686; l=1651;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=R70nWKMEhHy9GjynYXpOgSxURhDTDPLlQYSY5+woTvk=;
 b=+chiCI5U7XaiFGMUYfGC2dWQLCxQBM9u5a0/Hksj8W/LvD4Cz5TVYPad8/BzC8dPQvXzkRQGY
 1MZYkEqr1qXDsICY5ovJPsiedGOhhyV3b8CjtPanw4S6R17DKaYOL8H
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX8/75VUzS33EF
 uPJP5trgn/TGAxioTBmtzYyFQ7T23DOkSr/T9lke9uPDZDbUmjTM9Wu43fs/TrPvfW0E/yz33e3
 tY6L1SL2RTePWN/2rS4B16GOHeH4F1A=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cbf62 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ohc_vuBGHJ6k7NFuzkMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: tcoTwsthQKW7lomxEHJ8huokauqkuoEb
X-Proofpoint-ORIG-GUID: tcoTwsthQKW7lomxEHJ8huokauqkuoEb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX4HUDPUDZT80e
 1S4k0AIqftthcyK2a2fHmfVjug1QzbpqvWJCTVfWWWnF0qYW4wqvzqrSXJWBXa8chaCHUY7pAdO
 G6CP5izfpVu0+LzUGttsDNkz0C/uunSIIYh00lm3KAbFvlH5/DkAMR1WMK4rcJY4TQ5pyeKLD1x
 DjJmEF/f8iZyLKwc+ZlCcR7FalYLasgV3Zl2W/HDG0By+s6SAjRUMWLBUB3DHgzU7np+QxBgF+m
 /POMjfe3nSJ589WkcbUV9lCO8ZAkqyQfzKmEjyjP+KQu6s4ofI0+QBrv4OL6Nn3AqKxUzEXT6aK
 D1cFCwoA7j8mrYB1XVQwrOV1nzbpU3vzLxp/gQ4HiYEU85FNpwpk8Fhvzu5j5WxNd5qr9Mi2eXR
 pIdIItnOTfWHrawgF1pYE3QskPCudei4FPOKLrCERo3No14s4K4h/YeYuYCn+8gOgcRiZ0yrVSn
 yLAVb1pJeQnm1vtdTEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240026

Add the PCI device ID (0x17CB:0x1102) for the Qualcomm QCA6595 (Genoa)
combo chip to the pwrseq_m2_pci_ids table. When PCIe enumerates this
device, the driver will dynamically create a serdev node with
compatible="qcom,qca6595-bt", allowing the hci_qca driver to probe
the Bluetooth function over UART.

The entry is placed before the 0x1103 entries to maintain numerical
device ID order.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
Add PCI device ID (0x17CB:0x1102) for the Qualcomm QCA6595 (Genoa)
Bluetooth controller to the pwrseq-pcie-m2 driver.
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 56c5d51293c1..48f437c86795 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -215,6 +215,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"nxp,88w8987-bt" },
 	{ PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
 	  .driver_data = (kernel_ulong_t)"nxp,88w8987-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1102),
+	  .driver_data = (kernel_ulong_t)"qcom,qca6595-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1103, PCI_VENDOR_ID_QCOM, 0x0108),
 	  .driver_data = (kernel_ulong_t)"qcom,qca2066-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1103, PCI_VENDOR_ID_FOXCONN, 0xe105),

---
base-commit: fd2d5e9417a86d015a4c7b9759d2d3d6182fcd7b
change-id: 20261224-qca6595-pwrseq-b904b883274d

Best regards,
--  
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

