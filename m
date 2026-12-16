Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418152;
	b=JeWTYL9Ot76nkrZU5123zDiTB8SeSv/5R5qH9HkwnIfBuiXmNuV47upHL/VffJNErQ82
	 47Ile/oUO7rJxLgV0vn07SbNvXUnO2Y7KYnntVf0J9/Ifu9L/gI43gy0IYDnojpDDiUPo
	 gFMw+sFRMUnEuA/js82dgucKEkvNXtF/z1/N15lc3QkWWsZvaZmVU0HBFyjDu2FIIxwzZ
	 rfvYzLhyVXwrx7g87OtX2m1ABugzJM4crK9u8IO+xOOChvZDhFsGdFPWbFi/r73fISZQP
	 5jZhniqWA74xPgBc7KirzR1nar+pmxU+tnAO8xljxNsrID1NTYmZZ81uC2jFDeoCbGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCEac6pAow8r3W8Sp6ijRQTqMIs3ceD2tsY+nWBTrF0=;
	b=IIVXhaKlm6YpGI7eLFbfTlG2RjpegGyDsBSJiVRqqunBAPR/6ShdZ915cQqaq/R7SSqC
	 N9Gvph9NJJhcB/SHXbm4vRQN5Aq69SVeLphy+kpvwpz3b5ShQKya4GmFZdMTdZm1B97f8
	 lZrqZY+YFacl22i2buULFy+u7GrU3NOcvY1wb/F1xMYiz+OnavF+poJTGMog6eSHEqrKN
	 Oeuf/Vx/6e8NqejRgef/XyQgkQi7Bcl/u+GK3J1Lxp4EpED+ALSu4lYzxMCuK/PsJCFj7
	 rOgvwjA55M/WPzrphaySKynI6y6FAUHSyQHHTrfOt0Lj5CFzQ4A20G55xcCxcxoJwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IVIT1pzg;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57368606A333
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57368606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IVIT1pzg
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4e8d74d9b51so159719f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797418151; x=1798022951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCEac6pAow8r3W8Sp6ijRQTqMIs3ceD2tsY+nWBTrF0=;
        b=IVIT1pzgoRoDmyLoZxZWdgkWjBFYOXKmyIKWWXdBVGDBRvktqzust32VKc/MfwSjxl
         wHhEDSWpPMYvdx94/Fjtk0351EWeMXAbHLwdwIYsa+ZxJPgXl2FluqcGZvan+xB4UIuU
         tSh8QMuyHBO11zadH+Hgnnf06oW20/Vh1P6f9/IUoBHOWSxwx55hjZarLhQMk0Y7Wjsz
         BeGI3/UaKEEYotgbq27fGPLAq88rL45PtKwkB7rbIkjlaXrc2Ugm33xLMHdbdslSP0v1
         kU9ZQbFZ05QgWxxDkF4R/X/Lz8y4ybBBcWgmak2EkRmeEKbhcAQW0UyaiH/gNrMBOPtT
         Lu4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418151; x=1798022951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCEac6pAow8r3W8Sp6ijRQTqMIs3ceD2tsY+nWBTrF0=;
        b=GhUGpDCxpAb0HeqGiwGYbxjUORMBYVOKTsUmzOCb3sOeGyE0uZPsotAtx20SDdbzUx
         nMiLGpMIe4lXle1zhAAqAiWmKb/3KwtUUh0MvBJKk9vg2fX6JBIK8HDJOhmjzbbgnPmw
         aPYSq9T84kBkLDSASdLLexyaCuACfe5Kl1iSoMbN1+RL1MeMqzH8prcgJbayP0U1by3R
         gkuoZXbWKPf4qAgOxtC+TDkuZsoyHn2FEInvSKgcgDcbubzEfcN3T76Dgh2r7geS6jnb
         +dQ84zH7Vo0znUe4uF9lrbkORdCf3H4+pxd6zU1fqfTUx23QCvNO8z/UgQiRhgnWLtP/
         HTRA==
X-Forwarded-Encrypted: i=1; AL+hErHyZwRHdNm5808t7J6b1X8Gif8dBd9csJr0IZhjXuT3zu4xcE6961jA9FT7bFhlwFUiJeyzf5FHLiYIh64=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIczmANYSUK6Wk94m8pVK1gHcu2IYPqfQAqLI+yPiN+oq4qnee
	A78L3fxvnmU7yVTol75YruFhxtQt7rdX0UlHepc5kRz/Ypc3VdHcu6W0vvZAQ9l85cc=
X-Gm-Gg: AZFdTZce5wcLrl12K8bD6M1RGEmdi0lxRC82JucDj08vAGlFO/hxLr8s9HVzqXr6swM
	ty0/aNXvD0lZ50mh7Osh3HC0i/6O5ZCi8OjbI86/P6W6wmd6sAg3fhEKdovwhUEWpl+CvDPE1vF
	GBWHT0yI4JuCzFoKEZMwFfpsXxUDF2KvbP/mNdRNkqo1cjO1S1CK9LHY+/+jcXv15gGP6PZ9Ql4
	6dbQis/Cq2zMTmCptxeQL1hfVilbb4QH82w25BzawnzB70pg5RVoRlzjZhDyfJT7vMwSk48q12M
	FDK5tFPaJc2mBHyOuHAuYyl5FRF3aPPviD9jBmWnMfehJ57yNzaA2DONRgvqTMQZcRwdK8iGjlU
	STlEqMvVilNbemYmFww5qJ4ZNA/wCMTbKDdzlrbj3IDCAf3mLQnyFDuKR922+zD3W63rA44MnjF
	uFV/2jrAB7Rz4kjZfmwmWzP2lPRoF1k5qycT49ISTDI0g7iLCPipidriPEnPQVvCprMYFRvqSLr
	khgXIFE59emOIwwFp4ks/D8BphJvyGIKe3ZvN1OjSNk2llpnpYNGLnekWjb2v2Cqu73sVqTZHSg
	Loiqb2VIcInC9yrnwg84gmAN/oNigC8r8eXT9szvdBma9uoAoUcEV+3OxH/yA0k8WdYRkZJL2d9
	Q5H+tymHsnkzAkvd8HRM=
X-Received: by 2002:a05:6000:2c0a:b0:4e8:fa8c:7b75 with SMTP id ffacd0b85a97d-4ea5c6fd08cmr4142129f8f.5.1797418150756;
        Wed, 16 Dec 2026 02:49:10 -0800 (PST)
Received: from jwang-ThinkPad-T14-Gen-6.fkb.profitbricks.net ([212.227.34.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm4743854f8f.27.2026.12.16.02.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:10 -0800 (PST)
From: Jack Wang <jinpu.wang@ionos.com>
To: Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>
Cc: Li Nan <linan122@huawei.com>,
	Xiao Ni <xni@redhat.com>,
	linux-raid@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jack Wang <jinpu.wang@cloud.ionos.com>
Subject: [PATCH v5 2/2] md: suspend the array instead of freezing the queue for limits updates
Date: Wed, 16 Dec 2026 11:49:08 +0100
Message-ID: <20261216104908.609655-3-jinpu.wang@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216104908.609655-1-jinpu.wang@ionos.com>
References: <20261216104908.609655-1-jinpu.wang@ionos.com>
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

From: Jack Wang <jinpu.wang@cloud.ionos.com>

Provide ->suspend() and ->resume() for md_fops using mddev_suspend() and
mddev_resume(), so sysfs limits updates no longer freeze the queue.

mddev_suspend() only waits for active_io, but md_submit_bio() reads the
limits in bio_split_to_limits() before taking it. A bio already there may
see a mix of old and new limits, as with mddev_update_io_opt().

Fixes: c99f66e4084a ("block: fix queue freeze vs limits lock order in sysfs store methods")
Suggested-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Jack Wang <jinpu.wang@cloud.ionos.com>
---
 drivers/md/md.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a802..c9fa4e99569a 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -8669,6 +8669,16 @@ static unsigned int md_check_events(struct gendisk *disk, unsigned int clearing)
 	return ret;
 }
 
+static int md_suspend_disk(struct gendisk *disk)
+{
+	return mddev_suspend(disk->private_data, true);
+}
+
+static void md_resume_disk(struct gendisk *disk)
+{
+	mddev_resume(disk->private_data);
+}
+
 static void md_free_disk(struct gendisk *disk)
 {
 	struct mddev *mddev = disk->private_data;
@@ -8689,6 +8699,8 @@ const struct block_device_operations md_fops =
 	.getgeo		= md_getgeo,
 	.check_events	= md_check_events,
 	.set_read_only	= md_set_read_only,
+	.suspend	= md_suspend_disk,
+	.resume		= md_resume_disk,
 	.free_disk	= md_free_disk,
 };
 
-- 
2.53.0

