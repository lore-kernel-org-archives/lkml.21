Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208124;
	b=bmCGlkbsqtTPk4Epg2OF/VjqeSmjx3v3ahuMv7nRK3tD8gOGD8pY8aEV4sIbCaklIFdj
	 PfDt+YYlyI/IMqaYqTFng9HypmkLynBZXNBiILMQq0Srx6PCUKJHhjqO5l1VyeuvJEWTh
	 AGxxnWfM09/HoRqiue+xEdlCf/qvvGnhiq/rUX2z/oBx4To3+kropzkqJVgoqrf3eIDDx
	 f9OCsdjP5pI+K+DWoRcUEMfTLyETSa3LS4Y4im71HXFu++9LMrn5xM5vtGmvBWZZob9wE
	 YvpTEjoBSbbi/WAM+oMHtWVrJqXPWRdH+ZycfmJWxD4cSTSXbnSvaHlAcKXeAnncJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EbDRjqAdop+XgPVreWo69r8an6OuKfDP2YyFgJlHWNA=;
	b=Z3MYClVTOabU9ejeNHd2yXEd6yd9HBNbxZt+MagTtj9csrtRmD74y4DJxOZdOjhgbpzS
	 i4oYfT57MScNbJ9fx0BfVucobUpkMli1/A3UH2CNgIqoe20M9TnDV7hRzo+q3+RiNUZ6B
	 B6WCVR3cND/4Cr/Dlae8zW1Exij0OTSiXHJyLr26Oab0I6RsfJimEN2Ddo3+vCz/9aJ5x
	 +HlHfTvmOSSl26YkYE8fArY6nU+76gnQVRT+Bb776goQx2gfFJ/9n03IEaD+g11Sik0L8
	 tJSOnpUBsDYHyU9cl8+SgPnvFesD1slpWz/Vw0SqlRSCjxjqu+G8HN/DNJ+9JINXJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sx+RQkSa;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA99E606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA99E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sx+RQkSa
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9264e17585dso27847866d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798208123; x=1798812923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EbDRjqAdop+XgPVreWo69r8an6OuKfDP2YyFgJlHWNA=;
        b=sx+RQkSaeVz3t1pXPfXxRqVqoxVXQIHxXmzo+GrY5Q7qJJ2soVnXTfwcpE3w5/R3KY
         HnWypTm8sXq/DNramt2u6Mmq911p7svI1+szQ8ikEo7NOCqGOb4OGxfrJM0Pxo1OKqkR
         fubKs4vLOwALomD/+iMub23wOl6iwnRpTFkpRvpXbmRvKnVKlusCqNUy+EFfi1gOi1Tw
         afGWtPKC6D/f+viyER0Z+12fVxeNQPhFLF7QAJaQQba7uYVEDII1L3vDnyhHvxm+FJQt
         JXgh0sYheyxTUTp3sBYdPzgeO5WLl6g50zCidfS+DohQmDWTv6ZYih1+PD5RIwZiGHgH
         MS2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208123; x=1798812923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EbDRjqAdop+XgPVreWo69r8an6OuKfDP2YyFgJlHWNA=;
        b=20OKEVkruZZZaO8MWtQlWES67CbuyqWwo+mjhqfdnzNcnWaQqThHH/NjmwC02WiAMh
         pXWPimupmO6iIPmvV8WSOYZm1aTlIRf3buCK3CyXUBEanYl9x+a2yNgn9g1he96adtIy
         ayclFYpUQl0fdPqjmK9Qxihpso6rhRaNlia6KsdtEXbRgfP2G/vqzpyZxQ/A2t2bSq0a
         PLOoePCkQBrbT4/x62QZVawr9xJbekDQPR2XoWKdCxnW9PObMtZ2iBzc7RVamYtuyEV0
         hFcJ8DyAGP71fEOB2koOSFZnQ87fl6EBplAACyV4X9Xjt1agUNIuOH5yz6IhmlJQEunz
         1SxA==
X-Forwarded-Encrypted: i=1; AL+hErH1yyjWtcte+ipZCuVIX44MQJqX+QVlAwH1IBP7AXQHqT24QLz5BdMluXyz5BRxo/MnLpKA0jairRDQRW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWx167lA7Sc6jS4YfBdP3MYdQpA6dDtW+yTdbvCmaoqxrp8esv
	TjdWZIDaQY+5tqbuyb2/PTiP3lx08O8rFXI1ByQNktQNnOVuxjMnZMpfCVI3dIKnG3aAfROC2Qu
	N/fzlZ/hKd2Q9
X-Gm-Gg: AZFdTZfaQfbvffmHpmc39HYtpqL0z5bumzfCpa6WIrmbJZ+jI2RGTnyMrA+hAwz4Ik0
	YtjxPsEC8O0/0DE81qtIYKLSofs2556h9FgJqM/+Agl/a4+EXDQbrcLhTGZwq5XJ8kMJjcq6UR9
	zKpAGFn+KpoW5y8I/Oonq3NerKczexkKWg2TjKJBPmxJBUghefiZcQkFQNXivwfpMIJ8Fl4Qdmv
	50RexhqK/hA2Ry++8IyfHD++C9PIcVleGR5p1fCKeu+7qMWIzLuQY4d0Jzy/fmoJUf6al9Lr630
	P4KVpJEFFxhLjbPFaIROoSgpcKyw83nEb6yVBc0zD6jiaU9k0UKcXB1FW2k3mRqEQEr+/GYaD6G
	gjeMuPfhTsn+WNCe+uLLnEEDf6313OGHBRk1oN+FnzXdJK8oDGmewUGeBRBj3eaN214aImQ8bA6
	H8B/6qj6QX2oaY7o1beAn4/ym1u4COwxylOkmQtZlj0njPkexhUo+oS30taEeZaPY+x0PuILidI
	nRIHFwXK92qccdILbQe03eatpqDZIq5ihSpZYboNjbPHUFsClI+LzvKNrr5nAozUQCRg6Ax3qwD
	O45w06I90FY24V2komUMyz1RTkPQevBXgcvmA2TedXJFceYb
X-Received: by 2002:a05:6214:c88:b0:924:81f0:39c3 with SMTP id 6a1803df08f44-9249fe7b624mr234067026d6.47.1798208123045;
        Fri, 25 Dec 2026 06:15:23 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm27158566d6.11.2026.12.25.06.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:15:22 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Val Packett <val@packett.cool>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] phy: qcom: qmp-combo: drop stale pipe_clk disable in qmp_combo_usb_power_on()
Date: Fri, 25 Dec 2026 09:15:06 -0500
Message-ID: <20261225141507.27527-2-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225141507.27527-1-lnicoara@thinkoid.org>
References: <20261225141507.27527-1-lnicoara@thinkoid.org>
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

Commit f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to
common") moved clk_prepare_enable(qmp->pipe_clk) out of
qmp_combo_usb_power_on() into qmp_combo_com_init() and its matching
clk_disable_unprepare() into qmp_combo_com_exit(), but left behind
the err_disable_pipe_clk error path in qmp_combo_usb_power_on().

If qmp_combo_usb_power_on() times out waiting for PHYSTATUS, it
disables and unprepares qmp->pipe_clk that belongs to
qmp_combo_com_init(), causing the subsequent qmp_combo_com_exit() to
trigger clk_core_disable() and clk_core_unprepare() warnings for
gcc_usb3_*_phy_pipe_clk.

Remove the stale err_disable_pipe_clk label and return ret directly.

Fixes: f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to common")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..d859557faca4 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4410,15 +4410,10 @@ static int qmp_combo_usb_power_on(struct phy *phy)
 			PHY_INIT_COMPLETE_TIMEOUT);
 	if (ret) {
 		dev_err(qmp->dev, "phy initialization timed-out\n");
-		goto err_disable_pipe_clk;
+		return ret;
 	}
 
 	return 0;
-
-err_disable_pipe_clk:
-	clk_disable_unprepare(qmp->pipe_clk);
-
-	return ret;
 }
 
 static int qmp_combo_usb_power_off(struct phy *phy)
-- 
2.56.1

