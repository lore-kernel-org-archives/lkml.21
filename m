Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399780;
	b=GvyXt+SoF9LXDNBPqFNqbFe9mINsu0giYTXD41pnGWf+oGLZaPS3ULzRD1dG3cDigpBC
	 uuUPfeTMpSVRRWB4uFPXxbndG2AN/RX2b3vOpxVzs2/85sjO9+xolteOTLvI6buT1f26e
	 J2DmralfVV3LwTNFY5IFdSyXSwjr7qOv8D2t097Z+fiW8Odk4VmUG/zends3TSToIXSia
	 r/PZe+l0zIntREjs2eebAvRZCXqVphwvyhF68qCHo4dvm+S7whGCLWMa4nF8gnK1Eo5OX
	 rec3rPNuzDzI2GxIcYyRXCdV8M0jZXVqGoBUWCqd6UbJZmaJVIwGO+hZuvq8Qj6eaUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tS+4jnCjt1vU+X2M4Nx7cMbsALGMv212AwHGBozvXqg=;
	b=jLrz/okPzVVU0aIBjeR/z6W/Yr7MTuiUjOP6z3+NlPORPnk7o/4rysP+b0kJSaSh1zK8
	 siPjj2GhYcp5NwcYKATUMPoPdFiP9CFMWR3mLMgwSU8P0/ahLzGPJjFu36DYreJ7zOyTD
	 tcIgebMeS2keXewdr3XkseQEuAlCu0+x+bo7/EF/0kwK5wfJcMpzlHlz3e9/tJfBcF1cM
	 Og6hxS6XNg46+ygyRWYeh+UxVwx93VpKpQYp7fc8lRRjv46YUU+thvKcB2y69RksO1mfw
	 TLcNcK7rB2mq+UEojU7xfxXYirjkJmxFOzaXYUvLr6Ff2AVUpHSxzVptSVI71Recr2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+ZxwOys;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+IVwVmY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655D7606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+ZxwOys;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+IVwVmY
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bbbf3735008
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:42:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tS+4jnCjt1vU+X2M4Nx7cM
	bsALGMv212AwHGBozvXqg=; b=F+ZxwOys1CrIofH6Hf51N2qtdeiA+6LMbX2rv3
	r4Vj9e2UbctnHzj7Gpry091B7ZQccSM4NvCQFcwLjXb5s5WpkjKHd3+dOMfmRfGK
	tyKzyGAMVlm9EbjUC6uBgS8yvZ2XIHaRVw1dRhRGUDoKBgZQxHzpc6sou4D+eLTX
	0FmHpGvijmBzKABa9ru7GF5JjwAYvXXCFS43TF1YCpMSFYa1l2+VbOnKdywZTV/a
	SB0WRuWmyQNEJQmb0U/3byKLYqH0cHnDJieVCYrkeSvfGRyDgOeG2u3K3cpo6+q6
	882xijyQ4LSPwaDci6cRzu/W1T9ux4r/vlNCWhcVsqkXFaNQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yybawu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:42:58 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1220838a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797399777; x=1798004577; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tS+4jnCjt1vU+X2M4Nx7cMbsALGMv212AwHGBozvXqg=;
        b=f+IVwVmYbIReGGQPkK4ONoXZm3ubHI8uJwizNwtgoQrAunPCF8Y1GJ13khoRFr0l8n
         tzMqQv055rodjEFyMsft73MZiIz2T/uq/WeufNRX9vcn4ucyBtiTQvFqfr5XKn/DctQ8
         9LwvvNjckJMpmYe/HGK45jb4jmT4YuGBZObp7dATaHwYdHOze0v6fevIsRQERFzZdqhN
         DvriKPcdBNzStT7tYqY3x0c6bDxahgVdDslL3rHNddpwgmTWkc+vMvd7+5Y4bvDCbX7f
         Ff+9JSvFiBwR+ZFLsicJ5ATA+gV4gg0bhZhKoSOAXP8gezPr5oqGI6Hi2l4AfzKiSLm4
         XJyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399777; x=1798004577;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tS+4jnCjt1vU+X2M4Nx7cMbsALGMv212AwHGBozvXqg=;
        b=so+IpCKbmN3tEortF8CRZNTfM2hjO2fQHHbji0Or2R3NZaUeWW0MK2tmW+T9u68kFH
         GvCr+4jJ0eiE6BTOyPiS/WNBnWXmifcE2QOub9KB3S/ZTsYyxU6+khho0Q5oFqi+vVK3
         qu7jJCo7PtyIZC477XLExTZsVxQYmmo7kohiOzqM0Jn/s7rYAGrULteZkOpeIscFaw27
         HKzW5RO17AL8DCpLV87qgmWmOYSh/D5EUvKC6x/kzehAsJqqsDB50xUs0rId+NHaGjNS
         IWYHFk26DzRp8P8e3zoDBcvL7ikNRaGajLeFKtsnULBy+8yoXNVZ2pAC0GzhWmZx0hst
         lzqA==
X-Forwarded-Encrypted: i=1; AL+hErG921KNOTc6ogT7Y1sWF8hO/iAfF4GGHA5lky2hUqwTq0qXXiC2hDTnaAYxjFIRTlZsqdtjebC3vdpAODk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+cCuSAT+oxAKwgZDnQd9oGXoJNycinRNUZ8jFYhW6opzq2+7D
	gIg2J2rSk8KonDazatzmz7zyJYBl2/iLGU0iZlKK9spdfCY2819/jLq9DKvXATuWUJsDijxUyTj
	HnHJmqTgOcCzTTwP3jTf0saQ9RKIMz5HOTx9/B732hLQ3ErbcxO+k+eLDSZ1eugWDsH4=
X-Gm-Gg: AZFdTZcu707x78PEuJRbAL9s6q3pMhDs8mB9tjAjwkXNS6WeJJxDpTn8EqGaqgHanvJ
	nsbvrwE97WfuMs9E42gdHYgD2uEVHbn2RbT9WNY/W9Pn4ip6eTuztMUiL4cVEuDY6WUv8k7TEHH
	s3hRvfcuQzbSCgwDWnhB4ux2Vn1Z/g0x6+ryiWig0e1tHFUr9nWVg5M+uXW1lnp8R60Ym2uE+eD
	Bs8RdR9s7bb4g20/yvENiRglZownv2vwPrNqwdkOzxRkGKTSxcZm0ImhpjDICoSMfCCgkiRPKLo
	oAg/j3YL59EAJ064uWw7dD4OZkoCiH/piaTydBOJ6Bp1aZtDF4CY22cmOsqJvGohukOBorEUWR4
	m5NwyP+19Fe6phGYbHKJcbzMZTkWASsmKbFWjW+xkQ7v+obVupd3pHYpaDogQw/q6L9BugNKqJU
	CxgwRFew/hZCBlZi1y
X-Received: by 2002:a17:90b:2252:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b94ca0b629mr882245a91.48.1797399776947;
        Tue, 15 Dec 2026 21:42:56 -0800 (PST)
X-Received: by 2002:a17:90b:2252:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b94ca0b629mr882223a91.48.1797399776370;
        Tue, 15 Dec 2026 21:42:56 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm3924415b3a.35.2026.12.15.21.42.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:42:55 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v7 0/3] nvmem: add Qualcomm EUI-48 MAC address nvmem layout
 driver
Date: Wed, 16 Dec 2026 13:42:43 +0800
Message-Id: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIANQkImsC/43QTWrDMBAF4KsEraug0b+z6j1KF5IsNWpjO5Uc0
 xB898oupV7UoM3Ag+F7wzxQ9in6jE6HB0p+ijkOfQnq6YDc2fRvHse2ZEQJlQBAcD91vsP2Pnr
 cmfyBw5Bwvl7iWKIzbZuw4bLRBqgmQqHiXJMP8WvteHn9yflm370bF3jZOMc8Dum+HjHBsvfbx
 yr6JsAEA9NBgQigHTwPOR8/b+bihq47loGW2oluYVkD0wI3MnBDHNFU8h2YbWFVA7MCO0JBKSl
 0kHIH5n9wGTUwLzBhTQBLTPDO7MBiC/MaWKw/dkBN0zDNwg4st3DVK2SBDRWNtsCNtfYfeJ7nb
 +MCvVCoAgAA
X-Change-ID: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        loic.poulain@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        mohd.anwar@oss.qualcomm.com
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797399772; l=6999;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=jWEjDZNwdQb3+z7SMyItpdPEXuu3syjkKF5sTWpC5dA=;
 b=9KIFa6vlwp1pef3Ueqmz9pgYEfWguu2QC18EXH979Cwb9Vn2bMeQkzIM/1bQFcsZ6X2CGbXwI
 Q00JJ1rCUIaCivyP4OBSzTonmIOtTBE4JQEJjGj09LZWiK8Rfq2bkPX
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b2224e2 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=k7RDWn3of4RUgN19HO0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 4l2Ym-8NqxeSnT7JjwaEk6v-0jRYLd9g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfX8IeZ3znpy5Q9
 fF7JM2uKv0h8bId5Use79qIeaNd995dgIvb4+w2c+LvGyO1Odrg1mMll/XHLawzmwjiReuxqsRv
 uS5DfEkli74OiP8ZMHPdV1wDuGV0eFITwcXfqVJgpShItkHjGPYwFdrLrw9QAVvx/cj+CQTlyio
 9eIAY3dPeFrf8Rjx75tMtlqjtaJ0Z4jkeVcxxkwh16iKEFJCRT/4e+s4I5/CYj/899tr92IA+F5
 ohn1pl6AdTuWGkIQvWoT3Q7o2qizGCSDW4T7OniEVC2gLJPvTie698lqir7K9oRdAaL9QfDXYps
 A5UAj0oTYq7uS95rLshPDP8gawzfzuP6wi6F1X5gt9JdGfgwQv74KPf+3rbq/X3oVMZ4O93FtYN
 ZsTF4TbzXBdolZiUchrY6FM+VvzUS9URr3mE71fy6j8bPngz2vT1I2eb9dTrWKqejjchVsUIDY2
 vhD4pyYgYYiqvspwPwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfXzaohLaQU3dZE
 /VPM+AyrgyJqjX3j8oPx4vWzuOjbuDLjD3ikw4hO+70v0wP5nU8WQ5c1SeDrghb8Rmf0mGalkEs
 LaNP8sqZKK2POGEkeuJRm98zZgCuj+Y=
X-Proofpoint-GUID: 4l2Ym-8NqxeSnT7JjwaEk6v-0jRYLd9g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160022

Qualcomm QFPROM may store EUI-48 MAC address bytes uncontiguously, for
example, bytes 0–4 and 6 of a 7-byte region, skipping byte 5 which
belongs to a different device.

This series adds an nvmem layout driver (qcom,eui-48-addr) to handle
this. Each cell node in the device tree specifies its physical eFuse
offset via reg, and an optional qcom,byte-mask property selects which
bytes within the span contribute to the 6-byte output MAC address. 
Selected bytes are compacted in ascending bit-index order; unset
positions are zero-filled. Without byte-mask the cell is read as a
plain contiguous reg[1] block.

An example: assume a MAC address is assembled from efuse registers
0x360d4320[31:0] (bytes 0-3), 0x360d4324[7:0] (byte 4), and
0x360d4324[23:16] (byte 6), with 0x360d4324[15:8] skipped (byte 5).
Map the efuse region as an 8-byte nvmem device and define the cell
skipping byte 5:

  efuse: efuse@360d4320 {
    compatible = "qcom,nord-qfprom", "qcom,qfprom";
    reg = <0x0 0x360d4320 0x0 0x8>;

    nvmem-layout {
      compatible = "qcom,eui-48-addr";
      #address-cells = <1>;
      #size-cells = <1>;

      eth0_mac: eth0-mac@0 {
        reg = <0x0 0x7>;
        qcom,byte-mask = <0x5f>;
      };
    };
  };

  ethernet0: ethernet@1a00000 {
    nvmem-cells = <&eth0_mac>;
    nvmem-cell-names = "mac-address";
  }

  With qcom,byte-mask = 0x5f (0101_1111), bytes 0-4 and 6 are selected
  (byte 5 is skipped), forming the 6-byte MAC address output.

Patches:
  1/3: dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
  2/3: nvmem: layouts: add Qualcomm EUI-48 address layout driver
  3/3: MAINTAINERS: add entry for Qualcomm EUI-48 MAC address nvmem layout driver

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v7:
- remove deconfig and dtsi changes as nord ethernet node is not enabled
  yet, will re-enable after nord ethernet node is enabled in later patch
- change cell unit address to @0,0 @0,1
- split cell format/parameter check and child parse into 2 separate APIs
- perform strict malformed qcom,byte-mask property and bound checks to
  avoid unexpected execution
- driver to make sure the offset is 4-byte aligned rather than strictly
  reject any reg[0] directly which is not 4-byte aligned
- Change contiguous MAC selection to read reg[1] contiguous bytes
  instead of fixed 6 bytes
- store the byte-mask info to the pointer priv directly instead of heap
  allocating memory to avoid use-after-free error
- Link to v6: https://patch.msgid.link/20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com

Changes in v6:
- dt-bindings: rename byte-mask to qcom,byte-mask (vendor prefix required)
- dt-bindings: add minimum: 1 constraint on qcom,byte-mask
- dt-bindings: add $ref: qcom,efuse-eth-mac.yaml to nvmem-layout.yaml oneOf;
  select: false without this reference caused the schema to never be validated
- dt-bindings: update patternProperties regex to ^eth[0-9]+-mac@[0-9]+$ to
  avoid duplicate unit-address warnings
- dt-bindings: remove labels from binding example
- driver: rename byte-mask to qcom,byte-mask in of_property_read_u32
- driver: add fls(byte_mask) > reg[1] bounds check (highest referenced byte
  must not exceed declared reg span)
- defconfig: change =y to =m
- defconfig: move entry to correct savedefconfig position after
  CONFIG_NVMEM_LAYOUT_SL28_VPD
- dts: rename cell nodes from eth0-mac@0/eth1-mac@0 to eth0-mac@1/eth1-mac@2
  to avoid duplicate unit-address warnings
- dts: update byte-mask property to qcom,byte-mask
- Link to v5: https://patch.msgid.link/20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com

Changes in v5:
- Moved byte-mask handling out of the nvmem core and into a standalone
  nvmem layout driver (qcom,efuse-eth-mac) instead.
- Dropped the nvmem core byte-mask patches; the layout driver is
  self-contained and requires no core changes.
- Updated dt-binding to describe the layout node and its properties.
- Link to v4: https://patch.msgid.link/20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com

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
      dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
      nvmem: layouts: add Qualcomm EUI-48 address layout driver
      MAINTAINERS: add entry for Qualcomm EUI-48 MAC address nvmem layout driver

 .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
 .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   |  98 +++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
 MAINTAINERS                                        |   6 +
 drivers/nvmem/layouts/Kconfig                      |  11 +
 drivers/nvmem/layouts/Makefile                     |   1 +
 drivers/nvmem/layouts/qcom-eui48-addr.c            | 234 +++++++++++++++++++++
 7 files changed, 352 insertions(+)
---
base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

