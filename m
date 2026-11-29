Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912766;
	b=BvFggq+ryboBCtjRJAWfo2qOY6gV2sTXK9Zhv6xfUjPHBQZVJyISJkn4F3D/DrRP9V1W
	 jrzhmn9KfYFcMGuLoqOfPvDIyPvmfVXY20NgPuFcyYv7zckHUcVVdqOJXUjGYgmcWU0l/
	 k3g9jjyp9p09fFa1SrusFr64KzQQQ2ctLfzZpCzwS+WWgOlhu9FWyKAAcRC/x4lpoAnYr
	 TdC3f3XAfzYUAYh9gA2eYGTf/8a5HQtPJIYIBVzp3gvr4pRU07wOQ85XCiMtUhzunA5Qn
	 LFg3H4ZinF8+segd489jUE4swSkiI/x6haOKlSzkV1lgl51BtOrON6lkM+saR0eT51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912766;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YKDAax7cfKOpEiM481DZ2Wn3I6Ngi15BfHkoa5DCQZ4=;
	b=i6SWDHp4RaZwj+nh2tyC4L9mh1t5gmnGMQBx1iy3nO/3xKW+GohVFJsOWB/1l7srV0K9
	 RYutdrtpn5s9IaQ9yFhO2atqcU97Y6MSxOyl/lOdC6HJkk7zps9AUpWK5cNiTk68Kz8XY
	 wNVkxgQsRwalkTdjqFVt93MAYqdW4TiygFieNtSxidXh+g1iDS0jtmyCtuTMOOOqFuXwB
	 2aHXu+yJYPB24EhKktkejcSDaeygJZCNwKRlJxJj5E8PZs1wfgF54t6F4tEEqO4yLs4mP
	 YJsm90AkIK3MBwv3Q+zs5fffa72mWSlSMuKSYeIxeGoh8AHD35LGLkUr99HGl/Vkc4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=yCgxsQfU;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FA2F606A323;
	Sun, 29 Nov 2026 00:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA2F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=yCgxsQfU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=YKDAax7cfKOpEiM481DZ2
	Wn3I6Ngi15BfHkoa5DCQZ4=; b=yCgxsQfU4jq1IE76zVZFvyWceV1IFHgdmrWXr
	6lIwx5hJ0Z6fsb4Lx2Y2YQfBIF6a56wyEw9dtTxWHM2feriZOtIWSK88iImWrj1Z
	2g1gmYhlnA0mn2qDm6i05Ml5mqRmJfCZtQ0fEG7racouDnxHhH4Yk63GqeRtZOGl
	1B6EZQ=
Received: from [127.0.1.1] (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn2S0vdAtrjy4KAQ--.5130S2;
	Sun, 29 Nov 2026 08:39:11 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dpu: reject undersized gamma LUT blobs
Date: Sun, 29 Nov 2026 08:39:11 +0800
Message-ID: <179591275120.1950387.17579495841689048012@mail.ustc.edu.cn>
In-Reply-To: <20261117052046.32092-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261117052046.32092-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBn2S0vdAtrjy4KAQ--.5130S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYg7k0a2IF6w1UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j
	6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr
	1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY
	62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7V
	C2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v
	6xkF7I0E8cxan2IY04v7MxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I0En4kS14v26r1q6r
	43MxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xv
	wVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjx
	v20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20E
	Y4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267
	AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8FfO7UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREGB2sLZCEC1wAGsn

A gentle ping -- this has been quiet for a couple of weeks.

The defect is still present on current master (7.4-rc4): _dpu_crtc_get_gc_lut()
casts state->gamma_lut->data to a drm_color_lut array and reads it without
checking the blob length, so a blob shorter than expected is read out of
bounds.  v2 rejects undersized blobs up front.

Happy to rebase/resend if the base has moved, or to adjust the check if the
preferred error path differs.

(AI-assisted; I reviewed the patch and exercised it on the hardware.)

Thanks,
Qianhui

