Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202588;
	b=TVx6g33lXyylNR0VN4AuqXFNeJYz2GZweR66iF0fdSfHms2FOqK7dJGxvYJDsME7ZJWK
	 rYgNSIYjwDh3paGYXlhcgixEcJ7ocoiEGOVxBoKI2Vy5LjYPlgztmGh++KtJJNb+Vg+BA
	 MIHU49iCUHc75abhZ/gLCiHaxAStvlOGP3s9UuVgybViSCiEEEc7ocIkZVa1zSFK+7zvD
	 bZ7aHnxoy1AiSOuvf5AmfcCACYpjcId9te4++6T9U0bKnqqf7Wn7f3WkKUezcXAswyuVV
	 8egPGK3fVJvsls7r4q0J2/qylPbTjeMrhchASybgyCWtdf++JJ447/WN5Iz+cTeywcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202588;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:separately:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ed7dvCnRkVhpCOP0sZ6yfXT5z9VDZWxBZ/I/dOYJhE0=;
	b=G1UjSH8NW9wd2cdqdxpuUUjkHtV0h6iE2GfOTPcwlp7kmYf9hJsbwTyJaZbINn3caafg
	 0BJ7LQq1apFn50FqnVvf2UfsC33WODBSlUDeU+NUNoLcQwz+fnHzbRzvktRNGBFzE6zW3
	 AXIwlSFIKwZLa3zbxtDAEbibVSvSzB+f+eL9nzpxvduLBGQwxylSw5TnKR06iXfP8TDZF
	 0Lp0vjC4/AruPzCES5nseHON2Rq5xZmZPrdzHvKNpM+nQq4cRw74o+a0LA3nU5AoBgJ/I
	 NW/GsZ0zysIU4AEgZrrdD/n061W4J839tBvXOqTgQVMkTkuBUAxxij2i/2QJHVaKaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mxlJWaJR;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 337D4606A336;
	Wed,  2 Dec 2026 09:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337D4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mxlJWaJR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:separately:Content-Transfer-Encoding;
	bh=ed7dvCnRkVhpCOP0sZ6yfXT5z9VDZWxBZ/I/dOYJhE0=; b=mxlJWaJRF3Ju1
	UWqvirM6a2zCIN8adwX9UrD8zjfvn/Ll/1pXUhpt19BY+BrmES7cHNYPwshnU1pA
	FHtsRbNTC+I2TTNgnlxU46r/g6p9ATyrfeIsK77n6CnJ78tRtghkAvlAkJio/5KJ
	0FStvNO6lE4IV0bNOBJycdGYiZSpiU=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnJzxN4A9rpSQcAQ--.730S2;
	Wed, 02 Dec 2026 17:09:34 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>
Subject: [PATCH v6 0/3] drm/msm/mdss: reset all block resets described in DT
Date: Wed,  2 Dec 2026 17:09:30 +0800
Message-ID: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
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
separately: it has its own GDSC (mdss_int2_gdsc) and its own clock family
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgCnJzxN4A9rpSQcAQ--.730S2
X-Coremail-Antispam: 1UD129KBjvdXoWrtrykGFW7uF1UuFy5uFykKrg_yoWDZrb_Z3
	40ya45G3yjqF9xCF9akr4SvFyF9rWDAr1rur95tFyjyry7ZFyDAFyDKa95Kr13Ca13t39x
	CF9xXas3ZrnxWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbckYjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVW8JVWxJw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l
	42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r
	4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAI
	cVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jF_M3UUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAA1sW

Changes in v6:
 - 1/3 and 2/3: the second reset is not a reset for the MDSS core INT2
   interrupt controller; it belongs to the dispcc domain described above,
   and the commit messages said otherwise. Only the messages changed.
Changes in v5:
 - 3/3: the same correction in its commit message, with the diff unchanged
   since v4 and all three Reviewed-by tags kept

3/3 is unchanged since v5.
*** AI-assistance disclosure ***
Prepared with the help of an LLM coding assistant. The author reviewed
every line, checked each claim against the tree and his own logs, and
takes full responsibility for the content.


Qianhui Xu (3):
  dt-bindings: display: msm: mdss-common: describe additional block resets
  drm/msm/mdss: reset all block resets described in DT
  arm64: dts: qcom: sm8750: describe the second MDSS block reset

 .../bindings/display/msm/mdss-common.yaml          | 15 +++++--
 drivers/gpu/drm/msm/msm_mdss.c                     | 10 +++--
 arch/arm64/boot/dts/qcom/sm8750.dtsi               | 12 ++++++-
 3 files changed, 31 insertions(+), 6 deletions(-)

-- 
2.53.0

