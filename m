Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565895;
	b=ujCUKPayjFQ0rtvxDSDYCNDvCKziYyLlO/ZE+mdRzY2RCOXGtMz2FgOe7aAgiqS8eWxf
	 YfLBWW4weXvps4lCfp/MzUKgLlFCnXrdKIk6/XS71seU9LJp+I4TK+ILe0b7o0z7F0+dK
	 8+dLPCGPk30IKzslSDuNBqM4MGXHum8wpXUMc19ZxlMlpbmPOA9WDfDc5jEIgmMHbRzI+
	 HBdlMPlvmgkEjRRjZZ7oRdJAd6CD+ci+iKZnzGsVbdSRNam+MY7N5x0XX+GlYab8iQVIh
	 x9NiIf9qtuf2XxzbaG5R8uyDqkMn3AMFCYOD3u1VlSc5VRSsSJM1qDvfZvWi7ZLvrWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565895;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9/s8Sn7ZpQWViMkU1sUjbunaAtKdYnLb310+5ENYGIc=;
	b=SdYjB9LcxPvS2Ej6TFwGOCp+TsCJdthtTpFy5O9FNGjXmwS9C6sQVq3oIMXoBurKX2VS
	 Wz7FEBACHWN3A5QG5YGOvhQUWjbQ+P+cpEB+GjtGBYmSGNHHOtSeuG1PX+zB9Ie+08LB/
	 rtkQIJFk6go36RueCcUOOVSXJHnE1HEhEgDdPugWwS2iSKJum+4E4fsqtQIZRS0xI/5sD
	 rErmI55hfCcBgRoVYxGsBlTrNwCartyKxbC4N9iIcBz7yplrbE+/DWZvUAkQzxjMOcZeu
	 QG6agwtALE5YlWJsX7H/ejF02vegPX5XpXdqr7KRUDhO6jms4Vah3Qopr8fyR5hf7rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=cbtTdgOP;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71004606A31F;
	Sun,  6 Dec 2026 14:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71004606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=cbtTdgOP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=9/s8Sn7ZpQ
	WViMkU1sUjbunaAtKdYnLb310+5ENYGIc=; b=cbtTdgOPyoh3/JTuSvl5gmKTrv
	feYwUD4k6M7y2bOR4QYxByIhEzNn5GAMmmBcU0urAquiGQk9A6QIGOHFOD/Pd95b
	WfvEAWZvXpGAU0DRPlaURVwwc56iltDcMblUZ/pvUvt9tyXUAbxqlczsGftznpEf
	MLZ2qMFC68nqDP5oI=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnJTp5axVrj9MzAQ--.813S2;
	Sun, 06 Dec 2026 22:04:42 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abelvesa@kernel.org
Subject: [PATCH 0/1] arm64: dts: qcom: sm8750-lenovo-elden: camera PMIC inputs
Date: Sun,  6 Dec 2026 22:04:40 +0800
Message-ID: <20261206140441.3420706-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCnJTp5axVrj9MzAQ--.813S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KFWUCw4kAr1DGry8GrW3ZFb_yoW8WFW8pF
	WfGwsIqw4kCr1j93WaqF4xXa4fua97GF98Jry5uFy29r15Jrs7trZIkw13uFyYkryrAa42
	vF9IgrsI9a48ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkSb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r1q6r43
	MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJV
	W8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAI
	cVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU7YFADUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARENB2sUnqMX9AAisZ

Follow-up to commit ca0eb21c2777 ("arm64: dts: qcom: sm8750-lenovo-elden:
add Lenovo Legion Y700 Gen4"), which took the board file from v7 of the
series.  The v10 revision of that patch additionally described the four
VIN inputs (VIN12, VIN34, VIN5, VIN7) of the WL2868C camera PMIC and
rewrote the comment on its VSYS stand-in regulator; the binding keeps
vin*-supply optional, but this board uses LDO1-5 and LDO7, so the inputs
feeding the LDOs in use should be declared.  1/2 of the series
(documenting "lenovo,elden" in qcom.yaml) already landed as 65f5541efa94,
so this one-patch series carries just the remaining v10 delta against the
applied state, not a repost of the whole patch.

Base: the file as applied by ca0eb21c2777, byte-identical to the current
qcom for-next state (checked 2026-12-05).  Built and checked against
v7.4-rc3 (aebb7274476), the base the original series was developed and
reviewed on.  git apply --check is clean; checkpatch.pl --strict
--no-signoff reports 0 errors and 0 warnings; no binding changes, so
dt_binding_check is not applicable; dtbs_check with CHECK_DTBS=1 on the
board DTB reports no new diagnostics versus the applied state.

Disclosure: prepared with an LLM coding assistant; the trees, the checks
and every number in this letter were run and read by the author, who is
responsible for the content.

Qianhui Xu (1):
  arm64: dts: qcom: sm8750-lenovo-elden: describe camera PMIC inputs

 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

base-commit: ca0eb21c27772d08352fa34281a7991ab1aaa898

--
2.53.0

