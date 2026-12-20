Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730028;
	b=YoQ0TRvJ35ipTSx3pOEIjDkGiGlQiyfZx15t2DoNTyiert8z6F0DSUiEmMSkRTS2SWOP
	 ytCLMOlMJrocWzz8d2fV634FWS9YLBXEq32j28ZCr3XXpVhBuERoh1c83Qc4t3Usm9XcL
	 LqSMvR5SwJZ85//jT3nzuyiRGNkXn0sw5NXIbUIo99LzYucBnfC6lHaL2hwAxWqQTH333
	 Yi1nNo5qLoDZuv9Vq6A0bC1Kxnu8mrAB9wtovjxw21GVdDZXjspbR8cUb+4Rel/1S9bxQ
	 VrEpG+f73kFew98VhAoBEdP67cBMfi64W5B5iolmeTLDS8kgRXsUsuHzZtH5IPzXHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
	b=xAmE7irpyTsKuB+vtyCyjRvCC/TrbJSycMWFPL5AZ94QUzunpMqxMn4PaXl66R/8qP8i
	 JJfGJe7UXGMR+uU3TqOo4Q1IAzly/DluUGQesX3FjtOnJL1bL/dPuvKZy26AHTQehqqsy
	 5FhaLRhccuFSE+va3Pi8j4mw/u0g+XpK9AjbAwf15CHVg8pbgWRmXA8AKUCwDVWPEcbTw
	 AKrSJ2ovqE5HeCH6lGVXc1/S5YuKsPdOhGNp2MoehzMMpBxJj/mAsjD4NPAGQhWepX/g9
	 uUSTQkqsKevu7b82EM74xiJWnlT0zAFXiMcmVwDzfaTLbqZ5adDdwaK1FQmhpFiCYAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cukEirHD;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D1260A2608
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D1260A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cukEirHD
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8665653f0b6so238473a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730027; x=1798334827; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=cukEirHDyrtVSbxMnA0wbA/Dbg89rl6ZD7QxTxfU5SslahbRKQFFtE9/WOb79Nfgs0
         MTXKCnHuUeZS2eLhbfy4ITb2kJ/cQJVQGNWy1EX847sd/+3MhcKfGgZJyBEtbjsi99Hm
         G5DYfT95nA5li4pfVPymHXaI1G6VAp3m2ss4UOujFXUiJaWSayZBnPbX9nG8EbwlqBSw
         UXZLOq7uS0Y+KxCF377tnXQZ1AjcshSeb/1Sa5lTZCJLUktMrIMjjdtAQbhuX+3notE+
         Fv54XnWEx+C/bCNP1RQJcICg88kcNyCOuwP/ZkJy3Lu47g7/IFRyorSlcdW+IBR/QUmw
         dp8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730027; x=1798334827;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=nmP23pWSXtN5mgefYcNlvBy/INiI2tTxreOfa/hUz8meF5/RBY2K4Lh3A3h1Pin9Qb
         OE1QCErVc11z8PPepVa3euHCPamJINYImlBhLsE9UKsW393MK7ih33+qnZfhifRTqwD8
         Kwb/R0njNusAq2mbxdfFy5rMwxWK+OicTS3ByI8j9WOnNRptNwmm+uZv/4aFUEtZn5JN
         PumlHwbLXc2/M/e7bQ2bAvl4R927ycFEtIneMr8NWBGpCC2DZxUkN+KW3HXfVkIdjPK7
         SKS0d+m3BXaCbgrHXiqLAW1xdOh7xs7BUzBI8NpYCgg1bSp2HaZhhszXaCdvr0aKrn6+
         vS3Q==
X-Forwarded-Encrypted: i=1; AL+hErFRGuJGwWKDu2MsauUIxN3/qoWeVd/ADBZbf/yX1LJVD+sxrlbmrqoRvhDEYpvul+JZXjc4dNgqAhgZBVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFY7IDOOi9yj3mC3UjrLhOu7DkEYiMgfZCcmazCTsD3x8v3qEL
	zoaGkb8Sy0J1U2KqETaOfTHq04ZD4tLl0Dg5maDGdAUUhpH+F/uzg5Sy
X-Gm-Gg: AZFdTZfvemc8UgCH967DvBu8/57PVsVaMT9L+EPDmxnwx5Z1a3TOcouMC1nmmnZdAwB
	EC81VAuvFPMYnqzy/1VNfiyqSob7WkSATWs05CcZ9pb/4ZvLZXoUycMb5jAruGfd/x91wjbPNIu
	IfbJRgo5x0SmJYRx2vkDwW+fjifd30Au2jT+wCu0k7GKFevLBhS6gPpCG0NVg5QS0/BN4pniWFQ
	WaiJeOIUabLJtMD2Ixxj7K2qjeIH/oljPfsHebFtj4qbSRcIJb+WMXmvXrQBoGTZ2VK4qtZ0XI0
	CHtejD2sRIlT2uSk4TvaVR+evFkA6vpGih3kUOcPqvVjPGSZn8Rlkdg5zFbQ93vMoF5uRLELfP6
	er6r3EiTngRUL6RNQY5GlSBKo1aCFgcfHvQm/uiLshPfdoy9JgstQZRXXBPyUZ9A34cG0xfi6UW
	Ydy5FqA0q+uRaNz+R9ePZ9vtMSaAMpQ/F4cVOWZCvO6BIu2RkFJfJxGQngkLCWLuG0K3P7LZM71
	tGKgiLt21oK2SPiyvnjDgrzNb0ugHKi1ogXx481XAChAf2PGZraX1E4LAcApNTcHblYqRAnF3U/
	s1eL+7N5TXN4sS8YqbFqT74EaUll98sKlsm1uQj6kT7++1hD2HNaMRZOcelPiKa3kvMkzIhFq52
	PCdVke2q6qmh0OCCL02OQmg+EU2jC6T1pI4Q6CgjKThjFVwdlsAfhaDZay9triCc81nQGfdATP3
	4iiNiSpfoY3DboDxbRYZ6D1YSK1UzXQ3l0rA+aI8Pdy6ngR5oFvHha/qo4pmh5s4787AiOAfB8U
	Lu5
X-Received: by 2002:a05:6820:a64b:20b0:729:a3d3:96cf with SMTP id 006d021491bc7-72eccb2890emr1445576eaf.62.1797730026975;
        Sat, 19 Dec 2026 17:27:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:20 -0700
Subject: [PATCH v6 11/16] dmaengine: virt-dma: share the DMAengine
 synchronization callback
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-11-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.li@oss.nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev

Several virt-dma drivers implement device_synchronize with a wrapper that
only converts the DMA channel and calls vchan_synchronize(). Provide
vchan_dma_synchronize() with the DMAengine callback signature so these
drivers can assign it directly.

Use it in the next patch to wait for sun6i callbacks after stopping the
channel and preventing further completions.

Suggested-by: Frank Li <Frank.li@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com> # hsu, idma64, virt-dma
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com> # stm32, virt-dma
Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com> # loongson1, virt-dma
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6329c58f285a 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -250,4 +250,19 @@ static inline void vchan_synchronize(struct virt_dma_chan *vc)
 	vchan_dma_desc_free_list(vc, &head);
 }
 
+/**
+ * vchan_dma_synchronize - DMAengine callback to synchronize a virtual channel
+ * @chan: DMA channel to synchronize
+ *
+ * Use as device_synchronize when device_terminate_all has stopped the channel
+ * and prevented new callbacks from being scheduled. This waits for callbacks
+ * and frees terminated descriptors through vchan_synchronize().
+ *
+ * Context: non-atomic context, with no locks held that callbacks need.
+ */
+static inline void vchan_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(to_virt_chan(chan));
+}
+
 #endif

-- 
2.53.0

