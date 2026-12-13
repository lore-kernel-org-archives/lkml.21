Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156269;
	b=o8/z1m2tluxCpUVvce+sRW6ikOl2DQ5aQteCprfZvYPJ2QddqcEv1HfmGlXhRnO11xiq
	 SDBssm0EzKdRAv3CK7Cwk5qf2OmWTTWFHjXKHGTcT3HFlQG+Erfn4JrvdaDjhGghSX1T6
	 sIueaH7sdfIabXYcFBDCbeUbvLFVNizzCt5w9EvJ8Srg+AjK4i4BXMMrNbhhkuY7jGbH6
	 cZ1U5VSgK6Ap9AKrUJbPmIo0GvpRWz8AVDxOS1HepPWOuHHCUDCUiBQmUZkh9HFr5TM+1
	 1P7LNMnX8h/KvCvnNHHuY5EwgflDgPHQAHcAC31YsHME6hwcjzxufMnCLf0xjvEqfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156269;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
	b=Bpu1vo6LbrLU03Lp3ORN5s72QZgwCaxEyVu8vom2/AajDH1quOdCVa/tlwLgLuuZTAWT
	 aOi806yGKkQounQa2pOVAwv0a++vyKA8y40KW80NDyAYumGzntYn1wr8sk5VbZ/iAZoj4
	 wFxt50iShRKpppK77QAHQPkZ44vMkXT0ivyxL5lqB6mibamGqvetq6w5nYOxLwk3Fc2eU
	 3uMNow7wW9Clow7rC7D3pjnK80jN0fEi5e3hFcB9WNNoAAiNRwgI0LiOOqKkOdpsHsQ8a
	 BBFLsxYV34iqLGVJYDRK1EVsieaRUe3ITePSsR3uhhm05XaHUSZF7zfMtezqSQDsv6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C1F606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16275195e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156267; x=1797761067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
        b=hG60uxcEyhs53ZE88AuNXCZ+zP6wt788friOWpCDNKe8rs1dfzhl0O2sXH2l/98kTt
         oRmmBLmmBbDxSDFcXQGR/LGSVCIAGNQGOyIVjuoJB/KcCeiYdNcRIC2ujOVN8EpYI2Nt
         o0DxXatXVfmAS5sIi8zXlvAS6xHxJORpKwQno1QTqvofh7bfx6jUVviJ6yGsZWG3ngjZ
         uM4EOANICq2GRigRY2KruruMpiIvGZ9mCnCLPwyBwMjzWHFfDVC87QJQYhmbHnxnFAo7
         6uPiNjdbxaoZow4cklrutU6beqpmSyJ9bTgfBfkimkD2tYb4HrDW5f9grvN1KVwQ9lpl
         f6mg==
X-Forwarded-Encrypted: i=1; AL+hErH5hi9Bp+DR6qSMZT61BAhM4DRv+XsJXW8llBnGfIj9KeDTbEmnoLsDML2AfA8lFl2nLmAEOy+GJ5HtTGY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+V1Mm6qVFR11qnXt/X4zHUmeIwwENyHTh//sbG+D+rTRYzBm8c
	7HUy/8Keob76b9tw2ye1is4ZfwrZ/Rjr9ytBh38Zl/25iBnPwU7VDvvw
X-Gm-Gg: AZFdTZdsoZx2RhzDkMOQWtJuiLoWzT3gRXySVCfaYr5X5M0cQWjVI2eNK/xKNKUNAC8
	O9fXLzCnvWWhG3VPuzpWdM/wrOU1d+0P0cWF9cONmmp+O73ksMlZmPZfM3mUi21vGHBexpxQwPB
	F0miMTqIZr9cnElNf4DNE5KmhdLqWveOiSTOvdnzQrIve4uI4XNPqn2p9tbwffw/3uev+omkYoH
	gnY8LIehz8oIUuyu5GSCFYgB1EtoPr30pz6PSqyBRizpBHxZmydE9TghzPBTDH52Ki3Ml1Ncjhj
	nVbj1YW/otrzS4qrvcE/oF2iJSQwJlvyWTiIuiOYhkK70in1lcz94Jg9TX3IiM+RfWCfXF5n5kY
	KRhwyNcP91C2/zTXkNE0VRSYlng4/dysKmkmKVno+Cv6bouo3PGzpoNkFa47Tk+de3XJ8s8TFxh
	WqIvJJAjGwHvd3kpV9Z99iZMD5nFdAfCeuEomoYCr3EcMv1YQjHcDyON66deaO7S6j+DNA5jA5B
	VDFSNSPuZKwHtXIVQu1crpZpQGGIdpk8y1WcoUJNeNSZkCl7gVsCUZPUe7uWrR/tvTJYc1z9FmQ
	6xiJrGnUALBlWM3BsZJEnE0dw7hlk0qEFkOULVtRwM2PLL/0mf4yBXinOnYUEc99UT9vRimgMc8
	n3Fzruh69oGNYPoscKck94RTY
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc368a49a1mr52692125e9.15.1797156266632;
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 01/22] firmware: meson_sm: add the HDMI TX encoder routing command
Date: Sun, 13 Dec 2026 10:04:00 +0000
Message-ID: <20261213100421.907799-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

On the T7, the selection of the video encoder that feeds the HDMI
transmitter is made by a secure monitor call; the Amlogic vendor
kernel does it this way. The firmware names the call for HDCP. Add it
to the GXBB command table, which the T7 also uses, so display drivers
reach it through meson_sm_call() rather than with a raw SMC call.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/firmware/meson/meson_sm.c       | 1 +
 include/linux/firmware/meson/meson_sm.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/firmware/meson/meson_sm.c b/drivers/firmware/meson/meson_sm.c
index 36ef089f7146..c47918ae1495 100644
--- a/drivers/firmware/meson/meson_sm.c
+++ b/drivers/firmware/meson/meson_sm.c
@@ -49,6 +49,7 @@ static const struct meson_sm_chip gxbb_chip = {
 		CMD(SM_A1_PWRC_SET,		0x82000093),
 		CMD(SM_A1_PWRC_GET,		0x82000095),
 		CMD(SM_LOAD_VIDEO_FW,		0xb200000f),
+		CMD(SM_HDCPTX_IOOPR,		0x820000ab),
 		{ /* sentinel */ },
 	},
 };
diff --git a/include/linux/firmware/meson/meson_sm.h b/include/linux/firmware/meson/meson_sm.h
index 3b90b49d0552..cf48453a1bb0 100644
--- a/include/linux/firmware/meson/meson_sm.h
+++ b/include/linux/firmware/meson/meson_sm.h
@@ -16,6 +16,7 @@ enum {
 	SM_A1_PWRC_SET,
 	SM_A1_PWRC_GET,
 	SM_LOAD_VIDEO_FW,
+	SM_HDCPTX_IOOPR,
 };
 
 struct meson_sm_firmware;
-- 
2.56.1

