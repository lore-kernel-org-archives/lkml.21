Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942830;
	b=RAOh3wfl+XEDA9f9DdAAaUfnm0wi7xagBzj+rBV3PG9YXHLz8e7JrF+CnKKF3RKT2Hme
	 UHsE5qvwD5NdKnHgeSKOKCML1iGjE0zvkAc28df2RriZ5zFJLCMv5QZh+vjGC2cpRRVeb
	 Xzz4JWSF19CFQARKqE6KQOPJ5lm4FpKeDN3T9bjbj2CL7x04KLI17zTpPya8fAtGQWsAO
	 9NJq7nWHJfdK0j11qc3gY4DqmaGAAonEhBQs3qvV4ZhIEEQrhMQbya+57LnxkfacYvDuQ
	 rfQm1EZE0aMolJs70hP/UzVdF2WY6mcBJV3GlRo3O6j0frCSFJL0G7hh9/TTg3aR6Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=;
	b=RswN0Jz9bnQdNU3iwdTCeJiuvS39kOyYtLYI8aKEdjuaifi9umy8Wrtt5WZOlB1+Og0B
	 prG/t5LjtpL8820iYlJy6XNEuW6skv4b0zr2gWa6KN253WKJfhLg4XX/eubqbgTr4sTao
	 YRdrtjma0lHBSu9LR8dv6dAYr2hdNEebUIwbgawJPwYp6D2oD1ZZdFTzRHujHzu2+vK/l
	 kKBdJGRKZ9yZ5cvnPrC7WiixhwLUalW6u1kzgPUtNi4pvc85qKwGmogrAkRzlE0YtoOHc
	 PGR8Zl7PdcnegK25PJz7uBuq20Hn0k+FbleNcUL7CuoxZSCLDDM8rtBK6PD/i+BnJFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VckFWDnT;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85523606A6BE
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85523606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VckFWDnT
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so370377f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942829; x=1798547629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=;
        b=VckFWDnTUD6o+sZeKrVIuCqXUbJ5fr11Aw+RO0XiIMvt//6LYF+iMJrjQDFhuA4RyP
         HIi5xlHYUQEIIMU4LiV34HkEPY+DOqu2ru5jcDPq1FdtuVqp2wCEPhkxlDtPV4qBagB9
         f1fa8m7lvhOgscAJcO4CkiVPMkfbks/t9RgOM0okcNBePgQeJHNzJ+X2sVIz+Xmq8kFg
         156MHhlxxB6sW/27pse5wt9+T6bSdnllS+omR9OAa6gbGvMIwbG8Zy9DcGe2hC6G8Hs1
         +eosWmOrje7yhSWGHSG0yiMlkmr4uC8Kk6DkNtLMS6HAxC1dR0syAAcC9N4drBh4gT6Y
         nkuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942829; x=1798547629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=;
        b=1333XNa0xdpyzQtn3EKZmzffa3SZi8JOt2sY5CBdOjKtOPtlGFdhXQSIeU2XpyIXrn
         9RMIvkzZxTx8hkD99Bc+8Prb14kVAvkKA6eE1XF9ifaAyXRDeN3qX/LI5yMzfatJhfq2
         JpHWJQE97i9tow493bQB22tpJCpzxF5b8Hv9ysXBDr3Gs2AVK72Oe6809Xgo41Ei17Wa
         QqFSMxIMqFM6u/d8FdWpWrOhNzIO6eeKGDE2zNiKNN0lUZ+243lQJ8P3GSxDrXdMCPmv
         VNN3xZtpgGr6gpeBmm2N0MHTH/dvhYyRsx985gjrI9cenYeB7Gw4+se3Y+h07or9ERvy
         GIqQ==
X-Gm-Message-State: AB4q+uHwWZJQO0u1zWI59hMnNdilp3H2JkzrJ63YASpMJWNtpFa1d8Ij
	gxr6Ntr0Zqta+MG0FJPIL9I8LCOX3UltWh7BMOblFJUA6j4+B52YsP1mCPa5qhuJ
X-Gm-Gg: AZFdTZeqHcExWdnja4p99cgdT4i3jiEGNF8tJGXXVsnjvr2vBhdOjqPCBaKh7k05LG1
	5paN+Q7lUzx2Ck/VRjz8e79b3iBjiJpTqkQPmkvOuXNXiePo4ZjyLtUduFYOV0B8YdKL8LqlB+r
	VEoAgkmOJHYup/ucGsHwEVjHDfQ18A1M+YZBvh1HDK63MZLN49XBaCHQlKavC56bmE3Jdka3Fji
	fh7rNfh6NjvgC3l8mMwVNxqtJ9fWtUIMPMDbDwcX0HZ9j2TSdtnDGJjSDA5BUfaYfYK9IM1Uet4
	oWWoEyh9UstLn/rtH7ZXPxdlXQco2/KUD54nC5oe2Y5/DHGbBjbXS0HJCTlMlEgJTsuTjMYjw1g
	OCukcEkvZ75o+diL0oeluiLtiBrzU/LxXqdGyIItJCWSEZYQHXopVHfkLs9lGmkwwGsd8nQKryH
	bek3vj/6Y+FNiDaNas5ddDW1OuIM2ZnGvHA8bqqz+Sv+FhMMkNtM+ULBp/ZSkPG6UIPc8/RPokJ
	h0jxpUHtTs8Iq22uzL/7ox+08mtKYTYndLTKB2GpJmFjxCVx/5qA39SVvPlZU77qUOwq7XrnMRV
	qLPxRX9LDUKlcWCeIpkYAl3WcHHlO+JmqFFZYLGi3tTBDKsICjE4XhCTfvk65C6N7GPLKdPBWgT
	pKk5uQeqlz/1FP5oHcFLV
X-Received: by 2002:a05:6000:2489:b0:4ef:f291:26b4 with SMTP id ffacd0b85a97d-4effe8b8e48mr3605151f8f.38.1797942828867;
        Tue, 22 Dec 2026 04:33:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:48 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 06/09] accel: rocket: Count the RK3568 command stream in single entries
Date: Tue, 22 Dec 2026 13:33:38 +0100
Message-Id: <20261222123341.89205-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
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

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged, and use it for the regcmd_count
sanity check as well: the PC_DATA_AMOUNT field holds
(regcmd_count + scale - 1) / scale - 1, so on RK3568 (scale 1) the
count is limited to 16 bits rather than 17.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 1c569ed86..02aafe3c4 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -293,6 +293,7 @@ static const struct rocket_soc_data rk3568_soc_data = {
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
-- 
2.39.5

