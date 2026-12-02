Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211390;
	b=ZCIQM/v3k0EcHCLRdjQE85rn/5A2uuDDhq5inxGXNkx7nVox2dZ8aq6vWOKRCQP8Et47
	 P0XsbBYRfVT4HMka3rmiKgp4C1048eVwS5aoOKTp/AakW/UvKSlDh0jyjW/BrH6V1Pcpk
	 0eOkX/Q6vkQc9enmbu6WBXrSMm5Jd3GIxYe+oPgCZcEGl+sj+IfGzGvlxoXGjsScTsOlx
	 jAnOoUoMBj80hClHRvNCDtY90FqUaCgQm+bU34T0BCXesh8NMrWkgRhgki9KlIddR87PO
	 gAj+T/9JlnWYKKGNhuzvKv4xRFDiErklF2gl9zXtPMvuu/qiJTWPuBcjeC4/bJXfEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CmsZwsmqlrqymzCqQpdFp4KouAJgm96rTeKzssmqPTI=;
	b=FWi5i5v5cIeA+9coznJnKHlZiyrGt0YDAcUgGilRyHXe+EPbYsQC58odMuU9IfF9GeaB
	 UOlUbZG8Lx5T7Yqy9SZ5ozdI9TFBwwbf40sGreht6yE2pjwKJe8EDfjQ09w1vlBpHSbu+
	 Y+EWly8ABdOSOQMKPV1evyzePdrcjHnOGWAv1TwKpPEFE+RVsAcZcPY2n2yd4CCViLsBj
	 xpj4UjqG7IDk8kvdNvDV5Eb/exD/d44/eMtIDGl5FyiPKApYsdv6/4uD4x0d9pZYBD1Km
	 Q8R/Cw46SCiaNSGvvK1cOLcO0rIQ5T45FRl4jas5GQP/ZFs8wq18L2i0EiRFWyaKMvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cLiA6MrZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYHiIHAC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78589606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78589606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cLiA6MrZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYHiIHAC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BV90o019058
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:36:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CmsZwsmqlrqymzCqQpdFp4
	KouAJgm96rTeKzssmqPTI=; b=cLiA6MrZOKpiDoZZcXyk4k+UlDxD9yKw1og8nE
	snNhJAk1RHuQ4R0u1skdNP2N7aRz1gIApI4KJuSHAX6i01cizLcD4y8Rb5L4CSLM
	lgow0CQNFd1NwwqY1kVPynona9Ceifgo36cOmg/2kOnZX+Hdbl/aVXg7C6JX0hBH
	UxlEGcU/8c/HfryTHzO107KgqJwC/XIKssKdogw7EKct3aRRkKYfL6h7AzKGLEkA
	KPuU9jwLLMm1SzhzdPxOqxbA6+7bd5qOcTLFQtDmBSKoj+R8ebKWkCWObmWeIgh+
	P/0u6F5XV0FweXDemkz00hnsJWhSusU0te0utFOdP7mcGfvg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0bas0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:36:28 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so16484587a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211387; x=1796816187; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CmsZwsmqlrqymzCqQpdFp4KouAJgm96rTeKzssmqPTI=;
        b=fYHiIHACFP44+6AvPxlOcPJcEbFu6gjxwXXOy3JbV2vA4+hDee86LhDXC0LZ9rfhKG
         z0EhJFHcgPb85og97iE2pnzdsj7acou3aeQU/9ngerMjIW6qMWKQJuG99RR/aFD2M9xx
         bi3kPRCgvoUTQsCA81YL2C16ffNO12lLuxpN96lExwFQIjPOk/ndpV8ZRK6TZScuzNCX
         5rA/YD1PMIaFSbCfDDGOjVgl+Hy5cVy0J2tdMtKOnJZaSsseIzT+z+j13CDWgtIgAEI/
         7DjiEdZTOZ4zGl+w4CRwNcGvIjWfCcVqCQwwZE/ihLseBt2UjqdKpoRGu3kI2JoxVEit
         FfLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211387; x=1796816187;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CmsZwsmqlrqymzCqQpdFp4KouAJgm96rTeKzssmqPTI=;
        b=rCpzOmIVCwLU5xYBvrDNyVnvAUZiqEqvqBSAHFBJeSC20YSthcmH3DKdrqIDxHnyCm
         39uyGJ2d6EZp6R7rYai0QvdMp65Xf1rO3vCJtg4UAvSX0t4i8dhNgUC7ci49QYJpd8cK
         Ts9o3vKz82Hj5kyfc3BuHzUPirho01At6/1BoO03geN22mRZ0bgzzuWzbr3lxE/VD+vz
         l0hOYNRxJHRyCC0wa9zQJ52HQ5jTxN+lRBW/zOUCuZPVPXFoGizrTanb5u9FWoE9gNrd
         mxkozVnZgJvdSnCw8Fgkgz3KIDbC0kCDH9DFA72FNjhlnF4tSegWSvjgKpQMVfUoELRS
         eZ+A==
X-Forwarded-Encrypted: i=1; AL+hErEKp9l3rOutz7I0UTX23KUtuzhQWXGbhBJG9nBOTFQfEKVdsXSv1EmHFEPZb8BYaS25IRvZm4pEN4FEFxY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UL9cByu+g4JHx1ZbDx6BtSjGdlmWYa/4Jjur8OH3Xyzrt2s1o
	F3gdyXRo4n+UXX0chgPhNRRCYiWi0/qUKvt5PMg9Fnf8cZUaI9CEV6ofIddMkrB5u6bJNesVjt1
	CsEWd4hRVTLAOEFqIozJCVpo5aoMPZBvxAdiZ9rU+YTTuptVBVcJoln1LUK+HwqFV5P0=
X-Gm-Gg: AZFdTZfh63CgJo9PdgBCDwhBtGNhk+RZQ0Sqco6gRBU2oMkF/hLFwPkozRF0cbNXFaY
	V1RxONNuIWhkPcNA6gYFNHcbCBLf7WpOYpeXi3CGl57j2zFcMaazaomHE/T9A0ptiO79vW2HXS9
	6tMRqeMDfvHzDapF4CZ/yBl5mnXfBFTFOI/41ZswMyI7F5/IYuGxcVuoax0sDzzxw/yif2gWNGV
	SsZcH4ci9BYmI82BuYFJygIXt57X2Penc6Dlm5Ao0WR3gWqz8EBrmZWHAQP8gdGOGLEB5i6GcyZ
	4RWMiajHHKU/ztqt6r8GLG4ylF4XkF2hMQMOo7jV9x3O4DS3tsRE08g07WseO+dKN+0SksbPDq+
	DQer75tXfYCYW/ovuR7YAxR/gySZ6dxiaZyKCvXPLQOw0Tf/OoX/3F1vttfI1IljskAlYVdoOV3
	g/4XuMC5AgGgmK/MNfz2xSy7SFRWhSH39D
X-Received: by 2002:a17:90b:1a92:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b41c85283fmr41184519a91.6.1796211387159;
        Wed, 02 Dec 2026 03:36:27 -0800 (PST)
X-Received: by 2002:a17:90b:1a92:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b41c85283fmr41184490a91.6.1796211386597;
        Wed, 02 Dec 2026 03:36:26 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm31078342a91.2.2026.12.02.03.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:36:25 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v4 0/3] nvmem: Add byte-mask support for non-contiguous
 byte selection
Date: Wed, 02 Dec 2026 19:36:17 +0800
Message-Id: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALECEGsC/43OQW7CMBAF0KsgrzvI4yS2YcU9qi6MYxe3OAZPs
 IpQ7l4HhMSilbIZ6Utf78+NkcvBEduubiy7EiikoYb2bcXswQyfDkJfMxNcSETkMJToIuyvo4N
 o6Bt8ykCnYxhrtKbvM5hWbrRBoXmnWHVO2fnwc994/3hkuuy/nB1neG4cAo0pX+9PFJx7z71mw
 V5B4ICN9go7j9riLhGtzxdztCnGdT1sni3iFZZLYFHhjfSt4ZZrIdt/4OYVVkvgpsKWC1RKdtp
 L+Qc8TdMviG4kN50BAAA=
X-Change-ID: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796211383; l=4083;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=wLsqIwbNN/e/7uZybsa7vd+uDRLf4++RIE1SdB/D2pA=;
 b=wUC0KhgCnIMKGK+J/e+qQ/HsgsHbu4s9gIlAI5R5ZEgrnNWh+AVzMSVbyYFdMt5UNBCF/sQSr
 HARoi8huEnSDd5gOYB1sPSRK5wVMCWQH2OeeRS6kaVCfM1RQcom9fu5
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfXwYuMl2R6FgOp
 QiwlJKgt/NSxL+/T+mYRCg1r+9d1WlyEWbg+GwNvP8GJ6pvAarsq/qcq518PC7BkCJIGLS0ejEn
 b16qoD+3bJcvWjlsw/b8jPtMjevVORPC3iXMlmArwnCzkCHZLIIZuUWzHsSG9zbZNdqBBXxqCQx
 yOKUEdcmMmD3piTjOKCPIKCyACi2bOxMtMZZFGfMUxfsuwTZAlJq/5r2qYCDhLd7mOBOLIzWUF3
 GcO59+iA8mJFuMigbIQdGHuOn/cAnxvcBwKDO5suuet1o0H5UxyMx64iiXRE8uqztHkdlXmP4fE
 /OB2SzvKi2kE9imNDw24XFaGDMWFZKBMg4+2bba7qQ/SzeW1vbroubUxDz/03jGIkiyNP6PxdD1
 InClKWYKc7UYrcIVI2Y4hVtUQY7OS4kOBYh1XOH7NRYxXPy0f7zZTxaZnXsvyeg3yeKslW3y4iW
 wa1hxgyA18b56ROx+rw==
X-Proofpoint-GUID: lCIW84fk6NZ6q6Iojksz4xBj90CqmOT9
X-Proofpoint-ORIG-GUID: lCIW84fk6NZ6q6Iojksz4xBj90CqmOT9
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b1002bc cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=XmgH6ap6i8K7Bl7ZSpsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX5knoDe0UneyV
 95fKxnUVi/KUoRPKVDz2L+cUlcUQXxa3/PRT208T4w10L8VRWXHQkTSRNpemKApnIZCbhgBDbLN
 Y2r1fKyme7TQJSo5rBLgOKnMQfb0Clw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

Some hardware stores NVMEM cell data in non-contiguous bytes. For
example, a MAC address cell may span 7 physical bytes with one byte
unused, requiring the driver to skip that byte during readout.

The existing 'bits' property can only selects a contiguous range of
bits within a cell's declared region. This series adds a 'byte-mask'
property to the fixed-cell binding and implements it in the nvmem
core, allowing consumers to describe and read cells whose bytes are
non-contiguous within the NVMEM device.

An example: assume a MAC address is assembled from efuse registers
0xFFFF4320[31:0] (bytes 0-3), 0xFFFF4324[7:0] (byte 4), and
0xFFFF4324[23:16] (byte 6), with 0xFFFF4324[15:8] unused (byte 5).
Map the efuse region as an 8-byte nvmem device and define the cell
skipping byte 5:

  efuse: efuse@ffff4320 {
    compatible = "...";
    reg = <0x0 0xffff4320 0x0 0x8>;
    #address-cells = <1>;
    #size-cells = <1>;

    nvmem-layout {
      compatible = "fixed-layout";
      #address-cells = <1>;
      #size-cells = <1>;

      mac_addr: mac-addr@0 {
        reg = <0x0 0x6>;
        byte-mask = <0x5f>;
      };
    };
  };

  With byte-mask = 0x5f (0101_1111), bytes 0-4 and 6 are selected
  (byte 5 is skipped), forming the 6-byte MAC address output.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v4:
- Add nvmem-layout eFuse node in Nord dtsi to expose EMAC0/EMAC1
  MAC address cells using the new byte-mask property
- Update cover letter usage example to use nvmem-layout style
- Link to v3: https://patch.msgid.link/20261117-nvmem-byte-mask-for-split-macaddr-v3-0-c02177658f66@oss.qualcomm.com

Changes in v3:
- Align cell->raw_len to word_size in byte-mask branch to avoid false
  unaligned error log
- Remove redundant nvmem_validate_byte_mask() call from
  nvmem_add_cells_from_dt(); validation already happens inside
  nvmem_cell_info_to_nvmem_cell_entry_nodup()
- Fix DT binding commit message: remove misleading "multiple reg
  entries" comparison
- Update cover letter description for bits property limitation
- Link to v2: https://patch.msgid.link/20261116-nvmem-byte-mask-for-split-macaddr-v2-0-96f4a0c08264@oss.qualcomm.com

Changes in v2:
- Move nvmem_validate_byte_mask() before the nbits block so byte_mask+nbits
   is rejected even when nbits is set (mutual exclusion bypass fix).
 - Run nvmem_validate_byte_mask() after fixup_dt_cell_info() in the DT path
   so the provider callback can adjust cell info before validation.
 - Set cell->raw_len = fls(byte_mask) instead of nvmem->size - cell->offset,
   limiting the physical read to only the bytes needed; avoids large
   allocations and read failures on providers with protected trailing regions
   (e.g. sec-qfprom).
 - Tighten the device-size check to ALIGN(fls(byte_mask), word_size) so
   word-alignment cannot push the read past the device end.
 - Zero-fill output bytes beyond the last selected byte with memset.
 - Simplify compaction loop guard from i < raw_len && i < 32 to i < raw_len
   since raw_len is now bounded by fls(byte_mask) <= 32.
- Link to v1: https://patch.msgid.link/20261113-nvmem-byte-mask-for-split-macaddr-v1-0-138f715f18c1@oss.qualcomm.com

---
Hongmei Xu (3):
      dt-bindings: nvmem: add byte-mask property for non-contiguous byte selection
      nvmem: core: add byte-mask support for non-contiguous cell bytes
      arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses

 .../bindings/nvmem/layouts/fixed-cell.yaml         | 21 +++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
 arch/arm64/boot/dts/qcom/nord.dtsi                 | 22 +++++
 drivers/nvmem/core.c                               | 95 ++++++++++++++++++++--
 include/linux/nvmem-provider.h                     |  8 ++
 5 files changed, 141 insertions(+), 6 deletions(-)
---
base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

