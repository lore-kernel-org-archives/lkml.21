Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160951;
	b=ys6zmB7VRRsq2m2uCp2erX/NXV3I4R5Ik6P1bwUD1a14ppFKiPjfsMRR+RiqogDAEW20
	 T6cixgC1S2hYl2TzHUufr29jxPVcIOTV+zclKw4NvnudHqv0zwbDQGf2aLHlEdiBi+N1+
	 ZC+99uLmYYnOHJsjFgg4n+k1PKNacIHrX80F/n/BsXPZM7n//ETbAdmzN1r8FMr3FP8UP
	 G01vwVHlKMufBfT6ARRw6OREzbtVvwMfS9ueHouceLAHxmC3KbEYYxKm73KyeJgMPrvCw
	 HcwkrS3Rb+4YQmDJSvfu10dnCMuty8IB6/dIjKFI3cg284atkKTUx761OqYxT0ydJOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
	b=o9UuIcy9svYoeIhqcQIn1zlnisQItxENeyP3587IghwolDkT1szGIW1M+5IUu6mECNFz
	 KuY78R4CKV+jzWJ7IUjj1ylIOA3HtPsIwk/RlpKIbnF42xUNmmoXWwX7Xq/sL41pD7l7c
	 Wo5xqCniL9xf9wQpw2YJqJ7L4/le5YDRaLc2CiQmNKbG+t8xj3U8Cg7gu2NNYJfAvQmyb
	 SlRflNiOpJghjh4G0LLwXfY7eE0Qliv9O7d6zzeWHWegYYGhofdOF8KY15TvRV8ghLu7i
	 M37DBZaJ1AyFK65nEi32UqjQ2hPZcqCFUozO4kChZdVsGZe84x90K7F2ufoTZEqPZRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHnxWx8h;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D07E606A686
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D07E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHnxWx8h
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7464107f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160950; x=1796765750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
        b=uHnxWx8h9xfFVgtpxSA99M2Cpj4Te1M806gLk//hxB1nmxzhWOgxTSN6/emtP/U3Bm
         Y9AQWjs6Bzw/6uhNwJcTrJCwnuNUD2e9/NLdU9B3z4c9eIQus8QPksBrjwc2ds1X2LnQ
         Rq81dNWvgQdULkBe9hV6+R+cd+BbjM4mfXgyqASqYo7QaUh1ByD2S5gOM8TIi5fhoY2Q
         V5N3YXstu4sBqiZAAP1Kjupklf1bt84AbiLgz6JzPyWUvse0AkWVZlSeGuHaICPnqRjA
         A1QccEWYjrFLXa7FIwzFvhsG/KMX5eJUE6Kum0G+Mq6MbJe37hD2FOmTK7ghoNrTAuWj
         qHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160950; x=1796765750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
        b=XNaks0DXApRu6tjxw8Sa3e+zVz2bZpff4y9q2EexArdd7AM9u0DJ2LwMg7tElYEUde
         tKb3dSgiwty9rqpcYDGReyPE33BcpKPb/x3OP0pKbl1xpUOjTNaCFaoGKXlee4xIgFi5
         uzePNvZqLjL70H7Yjg6UdJiHQhrmbco2fW9PCDsp4QGlIoQwrWDEVBr4m7Jw/DaNK8h/
         hJuzMZW8xA7/ird1WLJWJtEKKtqIkEAU1auhoaUXy5wx2LuL+Z7CTHps25RAEv6Kh1FC
         wg3+waaXk9ahGncHFk1j9gh49k5madUlw98P5GCmaPY8Gl58epB4rbgUBogYOboj17S6
         TLiw==
X-Forwarded-Encrypted: i=1; AL+hErFS0+4c1AnS2NvCM0tVfZDhHb/EoBsSHPcbayBv08T9TvyT7gvAcQsS82Go48ZbQdKlhW6my7Gjakou8J0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9jDCcOIAC9X0ExPVwMNnxxLwxAklTPcXvdBJaoFgz7m7E/g5m
	Cm4crumH3YI+3Pslww7AdjetXmaYtq7Pvw2V31ZdXWdM4oa8qd5e4pVS
X-Gm-Gg: AZFdTZfkIY7E4MQ8INlZDdLUc2IXjwmYlyIODb8efsCyZBLR/2zTV1KKD84ViNKCCBD
	U/Txs1Lavqz4opeta059x9uvE9sRt4Nj3ms43mTqiEyqUh9KbCNjtyXAEr3RW7F1blJ3NpiJzs+
	gp8GLgUBcliNVJGrJeMrVSgHpJrn+8/RmsTCZZvatiKDBTbiB1PLbBqBBk7MeCnFwF86+XecbBe
	6olLSfNvPoieXTmj/GFuqbgs0fxN4envFlBc71mQlc6FZXZCzj95Wwfnt9BL+XHU/EpKRxrhGfv
	mr15S06jnfwVODD/CFI+x7TWiYh2F0C3YmmdQfNc4XktJddpWCK+QRdJ6PHM5BTfho8ZJQfbCOc
	HEBtx4GfKrx6RFpkmMWDNQsawQA43HWP8Mltbheow8GFOful4Z93pRpjpCbDoiEl5yQBhESDJdo
	A9eEtdVZ9uIw8uuR9pk9weqrEoFaZcJkonEKEB/DLzKcGqWlstRFYBuJl03nWWE06YCK+QRMIiE
	WozFbmqZG1PB3CW9fZqGy8e1vofcgCPgcMDQunvuEUZt2e3MpX8yzYSluZViZ0X26PdWrk3tEPv
	eOzsvamSgBYDFO4jUHOhNqJVRxMZ9RiOBVKDIK+VikZQDbBqz4oDfTiXpdbZeGysHmslfTJlWNw
	4q271ZgZWy6aO5qPePCL1GecVzz65gOcFlTISUQHGXtyNAJgRY6HIdRC8F3+c9mdF4RYOut0g0V
	Jo04CWnUa/rfVimZ4oaLkKvv+rzMrn0vON76nADjQGPqWNuGUr96tVQQ==
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr291114145e9.8.1796160949702;
        Tue, 01 Dec 2026 13:35:49 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:49 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 4/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Tue,  1 Dec 2026 22:34:17 +0100
Message-ID: <20261201213534.343361-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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

Attach the CPR power domain while setting up the IPQ8074 CPU OPP
configuration. The existing SoC ID filter keeps AC and HK frequencies
separate while both speed grades receive CPR voltage control.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 2b458ed1f6cf..776cbaad9a25 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -470,6 +470,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.pd_names = (const char *[]) { "cpr" },
+	.num_pd_names = 1,
 };
 
 static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)
-- 
2.56.1

