Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405994;
	b=l6A9+/MLK4vXls2nzbMhbndVLgX9AiAaW/0Y/+IkdGAHTHuxfA8AoHueUxRJgXAtyuZm
	 EpONL2wJHkSnPuA87UrpaoxCRzukNbw8mC+7/e1h8fUavT2/6/SJdkFiFClFS3b6+qyrG
	 1WMT6TFzp4bi/QDi7BebEakAE1anhMC+n2xY+ec5ZsgDY0i1lTiZCudR2Yafwl/B9ij7L
	 7Pqqu5alZ5QgCyyFTQQVoKSfHmJyeDKlMSTyuVoWxZNihpqHFgzBcVjk0brEbQuY3Nfro
	 Eh6jiOClpg1H1Gsqkth+ELJ4kb0WWjYaCSVBozHfLVmJKog6LAg33IfNR1+ObBg4Tlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S18Gz7HD8RmKwgw5iunQo7uc/Gkfrq0mUEXQJgBlrXM=;
	b=evWaC3sn/AL7ENH8zPzD4+x7LtEKwB1mUzwXYbCfXoHBFK7e0lynsIsI8yENvqFnG4YH
	 vySFBrRZcqPfCmhAZVDxJwQ7gGHxuZMvYfe6q+bBCSPmTiZzi2Z0K8JlnRPR+UoNxwwLK
	 3WUmkDuEgZjjzjsOuH0pLH/hkJAxjP8UWzSGa4qLbrD6LExHgUcywQ3kWlCMUGTzTAesg
	 uMPjqrx3Uiz3dlbVJK/FCIybGZyGHobsYXMpPbWi69wFm2IU/1yQoWT+nTSsgx8olVHHn
	 iPVhkUsXMCjxopOzDF2TBGgGCu+uN1gW0aiOQcvwKhsK1r99nH6JGIB/8rzSvWDRkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J394kleT;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96972606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96972606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J394kleT
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55e18e70eb3so17926591cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405992; x=1797010792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S18Gz7HD8RmKwgw5iunQo7uc/Gkfrq0mUEXQJgBlrXM=;
        b=J394kleTkORK2EBxR5iAe5mDpllDIKTYybC0ccTaknWIkWrAVOYb2dNISIQYjJG4i7
         pv9cvJ9sVotKplRARcuI9PRHwphPpQojTsLZ5kj8Q3kBL8Rm5HKihyDD9jXRO7URwBcN
         KAhwaNNoarGJenrB6E05EfOwXtpqWfU2bf4WLCIiDw0oak+cxjBXbli+IruGbgA7mFLY
         WIK68iThkt5sHI1LdoXU1Izyx+ipA78G9HXQozKuZqnaTfuedGJ1ocBJxyU5r5uKq0AE
         cWimgMZ/RtvYZDWHRaV05BVkRM5yjJtHtPZGps8/dHqVhZolyZxM1LgsEoPxUUGKJP2R
         d9DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405992; x=1797010792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S18Gz7HD8RmKwgw5iunQo7uc/Gkfrq0mUEXQJgBlrXM=;
        b=Za6jgWAwaWoxzzpXq3N0yJyToMDQUnzyc5A/GqYu4ydPR8B9Bs67Zz355IBYB9MT5p
         vPr4qkcC2TYwE4/gKVrgS4i3gev1GjQ50wFQY+tbpqge5xvXYCeQKcaueoY81t5ug9vX
         EQivuMpjCOIFvsNKVRAjhJlAr8SLRoF9VkSxJcjk3vJNS5h2lFyKlmLSHsqnl8TMRC62
         dFUup/PB2lRUCQkY2qPh6HF+CdMbIyqYG2YP6rZT4a0549RrzuAKEpKGIXqzFnWfpIFL
         6nR406nrPZsFaumtSUsBxStLwyfI7GMc7WxdNcWRvV8oWOPj6kok9dEZmxOMS8OWkSnz
         cNIQ==
X-Forwarded-Encrypted: i=1; AL+hErGpGMbTqB8yd0Jn/IBdHsKv+xBQ6PHSR4ZMTK454/k1Ml3APo3/b/tYSCR7MlhTLsjfRBzYctw4pwaD0K8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g948vsE+MIZHyKioFDtpXwBxXsjw5qCBuIN+BWDILhs0LBRV2
	8QRKnvTypFQKdJWNFe4pNvdX62Em8Q4FvyyaT5lvmsxje0Xe8QRDtes/
X-Gm-Gg: AZFdTZfIgvkrqxc0ECcpe+vV5M/yrGl+ESaIiDay4iAKkbcDV2Z+q9woROVsykOLrKo
	VLwcWUOijmeCV7NC26YzWANRXi6e25im/Kt5ErA3WKfL6Mj36sB5T9SV9Dc6xf8eElcvIL6KWnA
	RHcCJza0hAg/f6AV0njRcp41blSC75HarMPNv2m/hXw5fAaj3i9lvUisTaWyGZ6V+ITMZCZFwEr
	bDSGEgsSJVNW/xZSg4l+60T10V33TZI2iuNZNKp0v6O6HVEBS/2VgFaQnMCwPOWBtNSQz7uL95x
	USmoWqI97/duM7o6COrsUoX/JevBZuP6ddyBpzOIFZSoc+y0lwqW5saRryELDu9Cf2ajs1y/M8/
	7EDVJE39U1/gan9zPOwZJn7SEaUYkIj49gGqPeN/MQxqKnHlZrKYD2A+lYzdqTDy2NnrSYU6qID
	7iyxZrR67wPczYo4GfjZk8xZn2COvrNjCr90rKZkD0iPrL21xOHwgdcMeUVcTj3ocWWTqHcS43p
	AZn6EReDQQPZJrFS+bszah3vpMfzS6KGfMU3smUBwZ3uaQcOFjtlU9TLDw9w4DJhVeNS5bTfwBI
	Zsr0AK9cO28/NblRNM0SUnRuw+nMDqa2cY62HNJlKFXs96KCdf0L9UpPR9yuTgRpPibAmtWKepg
	Y2XplNJCXXojUkSsqp4CWYmbYMPO8uiD1kRdxC6IF+PSM42qYh70xKRHhsAn4Ye3uqwMSlyeZSe
	IsEo3Pc2OwcnBTLIwIK++Yrkv4YG03wMN6sW5Hyhk/FSJUSdL8sRjZCmRezaqqN9lZ+4a2mwnEm
	hv7+v+7/jROAJlkZpv6JGIblnau755mwJC5D24whyhMtwKpX7OkOt4aOnWpRZRvUw==
X-Received: by 2002:a05:622a:4806:b0:545:31d0:a4ef with SMTP id d75a77b69052e-55e38d6396emr42348211cf.55.1796405992469;
        Fri, 04 Dec 2026 09:39:52 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:a8d2:f87e:174:7c95])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e8d35af6sm12317496d6.16.2026.12.04.09.39.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 09:39:52 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Jesse Casco <jesse.casco@gmail.com>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: defconfig: Build the Qualcomm CPUCP mailbox driver in
Date: Fri,  4 Dec 2026 12:39:50 -0500
Message-ID: <20261204173950.21188-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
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

On the ASUS Zenbook A16 (UX3607OA), scmi-cpufreq and scmi-perf-domain
time out when QCOM_CPUCP_MBOX=m. The first SCMI Performance request is
then sent after PSCI cpuidle has started, and no Performance reply
raises a completion interrupt after that. BASE replies still interrupt,
and cpuidle.off=1 avoids the failure.

Built in, the first request goes out before cpuidle starts and cpufreq
works with cpuidle enabled. Build the driver in to work around this
timing dependency.

Link: https://lore.kernel.org/all/20261110200511.71673-1-jesse.casco@gmail.com/
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
Boot-tested only on the Zenbook A16 (7.4-rc1 based). Build-tested arm64
defconfig on qcom/for-next, where .config differs only in this symbol.

 arch/arm64/configs/defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 5e14fad..374f7a7 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1516,7 +1516,7 @@ CONFIG_BCM2835_MBOX=y
 CONFIG_QCOM_APCS_IPC=y
 CONFIG_TEGRA_HSP_MBOX=y
 CONFIG_MTK_ADSP_MBOX=m
-CONFIG_QCOM_CPUCP_MBOX=m
+CONFIG_QCOM_CPUCP_MBOX=y
 CONFIG_QCOM_IPCC=y
 CONFIG_CIX_MBOX=y
 CONFIG_ARM_SMMU=y

base-commit: 57b1238da520b03793b7705b79a8eb233b7f1ad2
-- 
2.56.0

