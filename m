Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051527;
	b=ES+/alY08OFHObdWYqzVW4q+nLbruzVGPsO/HiWYavlB1UqV8t0eBkLcBM9QQh8ZKxcl
	 xulBqbKtwsvK57D2Dk7bUwPT9/+frUXHmi27xblWdjBHvJW85J+vSPEtxMTw8GftCvSyQ
	 gOTSV0/kKx/NYGGdq1Ah1fFov39iv17YCd9RRzJcMq352OyMje+UESYjdBJabFjtvY5o0
	 /bPcku3VtwyeaKFjoYTsD8XXPYwdSEx2C3vNKlZZrHsxI/IIys5oPNJJOWTrGs31jjNKO
	 GHGtBqY5gbZl76lf2T1t13FHMEqiZWNL2zGYrKqF75n1uz3zH23UeZvS1rZqFmTD+wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051527;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pkjkuIPz0KHAnPFY6ECoMdYcs+jjmuwXLTTjBMai1mA=;
	b=WFUzVkS6ETTvlSIzn4MsAKU7qRVjeLhaddDIOCh5RfMSkwlEwUF0BUugkh6vRHo98j8F
	 IOwzPjI87aswqFrUfjKC9Fjh9o4Rs60FgE56D+CT+vjeWk+RbneXyESB8HGhpsRjC+2au
	 id05svv37BEo4fYrF8b34Ydp1HAqJW2aQG5CnxyJ2faCayBv42NgwqEWg0cG0io81Fxty
	 /6ZpxedZ5PCeMY27yGbYKIdfEKn+7riSYIc+P9ZocSyA2NwKClcpxvWKFmM+SzhCKSR+/
	 hdGvx25xjqrbYDhdWB+wqrCYP5FT4eRKuktNXxLUlmRzyDQR4SxFSrdmAY+VPnUbssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="qgf0P/MC";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9722C606A325;
	Sat, 12 Dec 2026 04:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9722C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qgf0P/MC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=pkjkuIPz0K
	HAnPFY6ECoMdYcs+jjmuwXLTTjBMai1mA=; b=qgf0P/MCxJZOvHmqraNn0gKb2g
	tiWRk7FHyziUYtOI7UYzuM7FQSDSryTadl5PL4IzaRCQsPEmg2pbD8dMAdn8AqSn
	Pj3GRgVSLzD1d4HbogQfhSyTL4EE7sHw6CfLgv0MN8FiGS3LvhH8jBWSPxkrQ+am
	c/Q9SBuU992u8lmKQ=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.176.8])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXkDR41BxrR45VAQ--.187S2;
	Sat, 12 Dec 2026 12:58:33 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	lumag@kernel.org,
	abelvesa@kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH v7 0/3] drm/msm/mdss: reset all block resets described in DT
Date: Sat, 12 Dec 2026 12:58:29 +0800
Message-ID: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAXkDR41BxrR45VAQ--.187S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uF4rKw4UZFyDGr4fCrykZrb_yoW8Wry8pr
	Z8C3ZxJr1kW34SvayDCa18uFy5uan5tFy5Jrs8X343J3W5Zr1rtry3twsYgayUAFZ7Z34F
	vF4293sa9FW8ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxU2VbyDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARETB2sch6QIAAAbsD

*** AI-assistance disclosure ***
This cover letter and the three patches were prepared with the help of an
LLM coding assistant.  The author reviewed every line, checked every
statement against the tree and his own logs, and takes full responsibility
for the content.

This is v7 of the MDSS block-reset series.  It supersedes v6
(<cover.1794558882.git.xiaqinghuan@mail.ustc.edu.cn>) and answers the two
review comments on v6 1/3 and 2/3.

1/3 added the second reset to the binding, but its diff still described it
as the reset of an "interrupt controller" - the very wording the v5 commit
messages had corrected.  The description now reads "second MDSS core reset
(DISP_CC_MDSS_CORE_INT2_BCR)"; the schema change itself is unchanged.

2/3 called devm_reset_control_array_get() across two lines.  It is one line
now, 84 columns with the tab counted as 8, and the statement in its commit
message that promised unchanged behaviour for single-reset devices (which
cannot be asserted for every platform) is gone.

3/3 is byte-identical to v6 and keeps its Reviewed-by tags.

Qianhui Xu (3):
  dt-bindings: display: msm: mdss-common: describe additional block
    resets
  drm/msm/mdss: reset all block resets described in DT
  arm64: dts: qcom: sm8750: describe the second MDSS block reset

 .../devicetree/bindings/display/msm/mdss-common.yaml          | 4 +++-
 .../devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml     | 3 ++-
 arch/arm64/boot/dts/qcom/sm8750.dtsi                          | 3 ++-
 drivers/gpu/drm/msm/msm_mdss.c                                | 4 +---
 4 files changed, 8 insertions(+), 6 deletions(-)

-- 
2.53.0

