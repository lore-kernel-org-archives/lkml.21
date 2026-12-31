Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713689;
	b=FphxsMkaPtlEjqamupei2tNH9PM8Sb3PUTMI+tTU0BvL2iZooY9Yd1rckZXUERn6T9Yn
	 GG5Ct9L1tI57OHLTiCXWSc2feYaICZEUpqr6ByIljZrstza5R0cEE5ssaSAusANlVgxyx
	 vlM8WWzikJTm1IPUO6MUQ6xOPW9AOpoc2GLXnYhsAMkgIODl6f8fLZnx/EvUqaRO07QVK
	 7ZpSB1R0PBjFAk+q5LlfYJTEwhaASa/Mxni+ZFKfJQWoUIckNp4NBUXoKWko8i4Fv5cRm
	 f8su8V57BlUHGkJ7JQ5WaVgL2qTXOFz/ClnmgKyNWs9L4RCMpsp2YCq7Hc3IHS6KVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713689;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=P5A/CMU/47coTO7tSTSDdZJ8h3jtY1oz0x0Ji7Msee8=;
	b=mOXqtVDLu1yo9GW9OCaTCg+Fa8mjNcExxd4yf79DOwCuJU/bJ7Nn+ka0X8hLFH0R9op5
	 grFp/iHjcEjl/t0hlMIKRO/77dPxD0C1iHAlSOqIM58tI1r2tqbjzVDLgXYg1WWw0YApr
	 VM0hOuYMk+MqO0Mi43kQxMMtxDohluMzqzRL4o8lfa2h8sHii+TuZlHLdN9NOzdabLxad
	 r/MzItbf7x+ekXAnllWOwp9uIjUdaz+O0JCBatriMn71HUGUGycViU1defaPKonvQYivm
	 ZCCWFuumZ2wrkqCD+71Y6W5Cz5exDzq2MxQlb6UrQH44GyMsCBLHn5DVDnIs055ZJrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VZXjl+kL;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A41A606A31F;
	Thu, 31 Dec 2026 10:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A41A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VZXjl+kL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=P5A/CMU/47coTO7tSTSDd
	ZJ8h3jtY1oz0x0Ji7Msee8=; b=VZXjl+kLhbFHzBqA3Zw0OY8V4pxDR5H2pdJx2
	fIfCBRC/hyoXXEu9fc7Ej70i2ZdU18IALjHNc+mgTIvX0EsuDO+zTZNwcPwRtrLi
	vUFKnhpDEpiqiYZLu/n1EBcxwIq7YcdXLnq5Siy4mC80KkiuFDcOPRx8TFeG9Wy6
	1Gr1NI=
Received: from [127.0.1.1] (unknown [114.214.188.54])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBXyi5NMTZrwqizAQ--.2251S2;
	Thu, 31 Dec 2026 18:41:17 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: andersson@kernel.org, abelvesa@kernel.org, mitltlatltl@gmail.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 2/2] arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo
 Legion Y700 Gen4, a Qualcomm SM8750-based tablet
Date: Thu, 31 Dec 2026 18:41:17 +0800
Message-ID: <179871367738.772228.1697581001889823260@mail.ustc.edu.cn>
In-Reply-To: <ca8e1fe0-b849-4301-8363-66d4b528f2c2@oss.qualcomm.com>
References: <20261126052057.1544590-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261126052057.1544590-3-xiaqinghuan@mail.ustc.edu.cn>
 <ca8e1fe0-b849-4301-8363-66d4b528f2c2@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgBXyi5NMTZrwqizAQ--.2251S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Wr4rZr4kGF4DKr4xGr4DJwb_yoWDGFg_Wa
	4kCa17G34kXay7KF1xtr4agFWq93y5WFWrA340yFyaqw1UGFs3JrZFkry7Z3WUua98Cr9x
	uw48Wa1kZw47WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbakYjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gw1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxU273kDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARESB2s1lCgSeAA1s4

> This device tree seems a bit useless as-is - no USB, no serial,
> no framebuffer

1/2 on ca0eb21c2777 adds the PMIC files, RPMh regulator banks, vph_pwr,
UFS and the chosen node ABL needs.  No console UART is documented (stock
only enables uart14 for Bluetooth, with no stdout-path), so none is
guessed.  simple-framebuffer is left out because the MDSS core reset
removes the ABL framebuffer; display follows with the panel support.  USB
needs the in-flight two-connector mux series, so it is not described here.

> This comment is superfluous

2/2 drops it.

> Do we know what they correspond do? It's commongly NFC eSE, FP
> scanner etc. If you do, please add a comment like the one in
> glymur-crd.dtsi

Only that the boot firmware reserves them for the secure world, matching
sm8750-mtp/qrd; the board consumer is not documented.  2/2 says that.

---
This reply and the patches were prepared with an LLM coding assistant; I
checked the cited sources and the decisions are mine.

Qianhui Xu

