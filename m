Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428325;
	b=gXo1LMaqDXdLgtplagdPYExVbeC73Vp40NUchCX6Mim0RzdxQ75BiCO+MCRbny1Ft70X
	 eqfqjDQCFipVxLHFRCglGWMUPeWnO81fmmOslMTQEO7rQtlXebjs0MVhZgD1NzLwel4Ko
	 T62zAsegC17VgyEmpHBrAHlNpBPKwYg79GaJ1wo/oXmN3K6SUitD608WbSItF0SPvjNiW
	 Wq2NYNk9WIq90u5oSUCewVlOkErBeSKCUVEmUXgMRAjqpy+6nO4OxywPjLN6iPiLJUVB8
	 lnnClUwBUj/J6gpHyfRGHm5MUVBDZG4UpaF0JAz70H4eaIp2VPSdRD8QpQvx7GkC/lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
	b=zq4PCgdX4mkwh2+OUGPLN6lROZokkkXvrC98/Ul/18POBFMua8xBonD7xq3sqdjsq+34
	 gKllUnlqfFfF8kydRxkaEnYSto3ncVYt4OO2t3pUwGFG5buEfTDAXGFvq6NnAg0y94Bsl
	 8fqqMVghDtQB/y6c5iS0u9wehrOQMxnJkS8s2N6zAxTfcCjo1DPQOoC0oMx6WA0UHiWsV
	 8dDgfGCzdJ3Z2PjdXfDcwLyWUawVBH993pv4cGKNJ/kdTa2rWZ3bCyjKFLrbUQp7Ao+bD
	 oMn4YYS8vwEbhPq5q19h8OcOtVMJhRfV+/bhXmM5XKQ7AFRNJMTw0xTDYPmggOpKCMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7gnESaH;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0DD606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7gnESaH
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso1863355eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428324; x=1797033124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
        b=h7gnESaHuAFrMLckHovgRhG/bKXlmVmDK2HVWTp3fiBh5fZzLE8hM3TQ4eK73gxpWj
         Gp+Mt5wbQpXjyUfWL6stJAywqu6XZjRMZ/kZZbJSjqmirrLg7GhL9tw8+19G6yyWh/Qx
         lDPeZFJErHLggWKPK/g7xBjYOlHpcPqlpLcx2tjARwPiBmAUtP5vV9vvNH1CqJrsATDk
         fEEEeiAi5hzBwT/4nT+ShO5nWciNrUXTlUBhgHGtgvxhUxk4jG+erjDKzZlqdrMijE5f
         A9NovyqF93KiED4NmJIiay6GYJ+S2Nghk4y7PzyvXtkl/nusk+auuyH+GchWjHBvoPXX
         OjaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428324; x=1797033124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
        b=2QHbKNz7BvedvIn4HOdmAH/xr0sHbsgK3S7sXEIYi8gip4r77tPk/ig6VYRMOClG2m
         NVxVYA6+ysfWeIRYPN1IJA7Ru+A8dg6NZdWDVG7JW3BPMCOoZkrrGfr5DTpIU4SKBYgc
         BWhHlBtLDdjUkEwIM/vBjlNzUYsIZpJTIdyNXIcNDKBmNSzukhUyq9eaZ9wRNhg3YQb8
         KpFXIv8GBsmf03o4KXNa0nQ5rtUT4nU9wvH5HfE4vPWdQnXQSROcSm5NnIKafqsfi8hZ
         VMxhUCfvdk405L100n+Gxs5SbJUEov9Mjyzu1SMdO8EJecSBV2JenkwttacCpcMWR6Tk
         forA==
X-Forwarded-Encrypted: i=1; AL+hErGrUTM50nwGHM2ioXleT92EoSMcCEsHYSu8a35d5YC4sp94VXZu5MrW8/LlyD2IoqvDABztyE8rnq5wG1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3QHm7hLr8mYo28cSHtshn/igmR630U/S6tw3nd3yAfB9CVI4q
	MCtjWSNIA8W/wcjwZ3qtcVPMvH8XOLYOUqRCelnB7b2HVpjIVT8oE6Wf
X-Gm-Gg: AZFdTZeHqxr6KkNHdZWAddpvfFZIYs5zgwxc75RYJZUbdLqVK/DLkQ1YciER/EfV4Yt
	GwoUAAZIdzpQuSbPAgjblzY/Xurf0LUm14TvkD9YuSbvlnyzi6J7c7Xk3UX8up+5Jl87FgrvpzA
	wxh0xfNCkPr/ub4Udp2DfGrYyc768j4giXVZf84f5y4xk0jJoAc4MmNNJSTDTLC335gxVXylYJy
	Y0pnfTrUwhtfuFhhGA4H3hwcNjzCAQd7XEJGG6NtRM8LvUlztvsHHdW/uFBmekFU7p8EUORj+Ut
	8OkAa/R6ISbUMwLtI1xnQLVmzngm07/e0u6utk0+QXvEwYEco8N1T1efyxOAWRiJi5u7Uh72k/S
	sAPsnYYOaeCdoWv+EpnJZJ5grPzKWemWJEgtJVadm2RGb9BBkKEFTAy9rDlMjyHiQknRJ+o3xPS
	QEBJPZtmNOhTVw6PjVWjSHOCSemX7r2R9a2v6XT47ApqD85YEbAp61w1ft9/9/6+pJsSKcBh8PA
	nTmx2IT7xQ8FG863lAQD8L+aFNGuo9J/W4bbS5KjSS77U7YuZfhx0xlIQQBDd7riWzXDcEd+VCi
	OFp67RkSgja9W1QOxL4DofBQ7O2vbfPFHr6dxgeakZnjBULjHlgdvCau1iwDfj4gDeT8AnSGqB3
	/QGy0MA==
X-Received: by 2002:a05:7301:f2e:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38742a0b7ebmr5627226eec.0.1796428323906;
        Fri, 04 Dec 2026 15:52:03 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm11499796eec.15.2026.12.04.15.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:52:03 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Kel Modderman <kelvmod@gmail.com>,
	Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: venus: Skip the IOVA reservation when the range is already reserved
Date: Sat,  5 Dec 2026 09:51:39 +1000
Message-ID: <20261204235141.1264368-3-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204235141.1264368-1-kelvmod@gmail.com>
References: <20261204235141.1264368-1-kelvmod@gmail.com>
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

venus_reserve_iova_region() has the same problem as Iris: when the
device tree already reserves IOVA 0 to 0x25800000 for the video codec
with an "iommu-addresses" reserved-memory node, dma_iova_try_alloc()
can't get the range and the probe fails with -ENOMEM.

Skip the reservation when an IOMMU_RESV_RESERVED region already covers
it, as for Iris.

Claude Code (Claude Opus 5.5) wrote this change and its changelog
together with the Iris one. It is compile-tested only.

Fixes: 953439251b59 ("media: venus: Fix iova allocation from restrict region")
Cc: stable@vger.kernel.org
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 drivers/media/platform/qcom/venus/core.c | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index 7087af32060..07d216e8c05 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -7,6 +7,7 @@
 #include <linux/interconnect.h>
 #include <linux/io.h>
 #include <linux/ioctl.h>
+#include <linux/iommu.h>
 #include <linux/delay.h>
 #include <linux/devcoredump.h>
 #include <linux/list.h>
@@ -385,6 +386,26 @@ static void venus_unreserve_iova_region(struct device *dev, struct dma_iova_stat
 		dma_iova_free(dev, &state[i]);
 }
 
+static bool venus_iova_region_reserved(struct device *dev, unsigned long start,
+				       unsigned long size)
+{
+	struct iommu_resv_region *region;
+	LIST_HEAD(resv_regions);
+	bool reserved = false;
+
+	iommu_get_resv_regions(dev, &resv_regions);
+	list_for_each_entry(region, &resv_regions, list) {
+		if (region->type == IOMMU_RESV_RESERVED && region->start <= start &&
+		    region->start + region->length >= start + size) {
+			reserved = true;
+			break;
+		}
+	}
+	iommu_put_resv_regions(dev, &resv_regions);
+
+	return reserved;
+}
+
 static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state **iova_state,
 				     unsigned long start, unsigned long size)
 {
@@ -398,6 +419,11 @@ static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state *
 	if (!state)
 		return ret;
 
+	if (venus_iova_region_reserved(dev, start, size)) {
+		*iova_state = state;
+		return 0;
+	}
+
 	end = start + size;
 	rem = end - max(start, PAGE_SIZE);
 	dev->bus_dma_limit = end - 1;
-- 
2.55.0

