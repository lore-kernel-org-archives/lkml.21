Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458849;
	b=kohCmE6WfdZb9Y0MMGQnFBc0UvxKuLVkB/NRVajdhwa/ed1dS+IGOEwahBL2DCWYyO2z
	 NhEYg4obLbjwK1NBzsBn6zRdb8j7AEry1L6ubgp2AsPcj1+4D9PBkwd42cskBgfx3Btf1
	 ofIPRWxZWWTb1wYPIM+Lj46AbDLY32oN8UcY1UGMiRzCsyXv8swP+9afZDolk5sHyJoi7
	 sZ8Y8pfG8eE7vXaJss5XGjoCI49bncxQ5TE/qfN+MeoQNaOhbe43qFJ0rUmlj2GkQCoTJ
	 ZQaIn1OQ5bq45wshGsH6lSnlBNSORYq22gM1h9HC5xealNmKe/nJ0WZnvbu73XJuqOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
	b=P56U4dIzn/ru2q2bzDS9B4VYM5KFG2KIgj+uLKmGCj4NxhbFOocf7warDPBVAZiLhmJO
	 XtLz+0Bc9A/DhBjsnG/PpbWEl4BvfyZpX+odFVWR3PkYGabMfZ1RXdR5kE2ZUjJdzdu4x
	 xOoTSxzKbzwHmaLF1ALXm0fdqiStJQsQCrAWfpU2JP4WZRTctEV/WJ9JLOTllYdAmuChJ
	 AINgIAxPVnGy/0iQ8EazOOwNv4VpMuivFUvwRNoK1EJyD8Brbyy9KG/1E4/hB6aA5jMtw
	 mKC11CfFHg6VsTxiehDKwdFx+no0CyI+32OFslhwvl8ftGqJX0hx1q5CfCFxOGoMFwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvV174QV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kc4yL26K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0E260A382E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0E260A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvV174QV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kc4yL26K
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6qUA1411352
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+GXWSawzVyh
	hK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=; b=ZvV174QVNjLG1SRSBaLGxTL0Y0z
	8qX5rIRecduhx9xfZ8rIxRCp54h7ioF9BfmbOKX10a9SfihdTGwZ6Vh8aPzgyDQa
	ZjmujSqVjR4Dun4S0t1XdUJ/AwvHHV9aPvCQ9/98KyNKWlVx16qX33CVi/xZiyow
	SwEkUnRYkzDdK2YYNXuJCKbuzoSECAwX65JLoXJQeeSuT9Qh5/CyRwYO+Y0qtj0T
	UdwHwlSLtnWmQZVQpfQIPAyJWN3opKha28SeVqAbnLcHoVquNCuDFtxwEAbLgoSj
	7eqVDxB3XMDnCqqT3aU2HjMt6V/TGdupfJb9nfLtSN3IH4C+XtCPx0Kx4mw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0k3qj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so11711a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458846; x=1798063646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
        b=kc4yL26KfLGbVwac9ufS7IvLOTI7hpy0q0aUCM6s+ovsuKj2yG4Nnf8Gb486WwobmR
         /1q6/3UO947evvS1DtMnmFa0sWPr1bSik7jcPho/slt/OmrFACBFY0w2/3O1jH6Vloy3
         1heYPl1T9GZV74cyeoNdRrV6dGcsyiY7tKzhcgSfMLPiiw0yM2QH9959bE6NQKRBbeXD
         /T+15O1HR/cKL7ioifUvO7mHc3Rr6hbS2Ge0hW+b8hKndIRBX724oZ7iIcpSYXfm0Rqv
         Lr4XzbJgNWZlrTk0uhyjInl7s1drrz5Xe/IhAtjyGkdG4i1ABtetfvF7TFNXR7llmhMm
         0i3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458846; x=1798063646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
        b=rD29vf/rL+ONuzg6UpRVO/wA03+r97FUTsIKatqgssfvjSwXnXiGrZyM3h2Ird6Y/B
         mvdwwZfUnJ8hir167GHqGTWimdiLwH9MWEzxIadwvspKp93GAchCW6Yl0fLqP0t4SrHY
         UootSGvwKAPSt98E7ufxZrnpmMvQI0mKGtQabL8vMMpgc2xFPin3YppKYtUR4EZ4aXLT
         FSx6xc4IDjwsN/dT85kgbE0427Slcdrb1WEAttQOIRzTXOaStAEbZwEdSCBABW0zDKYt
         Wz931Piwm5HENHTDSwKp4WKqehayByBcBbTJt/9tjzwxngQJV3Vtvz3bErGMC3E0tj3N
         rTwA==
X-Forwarded-Encrypted: i=1; AL+hErGw0j5DWXatfXL7ATqZ7RcBqHFQbuf54NdDzvRcx+fJKsdER9S9G0Ng9iyUfT6tXLb+repVK8GtR8eL20E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM7T/bSIGGI+l19MaFtJYMSD070LjXtpd/DF3ixhA3USjGXcRM
	126FNyywmbHEoiLCDbHIOM7FkhLEhRx9nx92qz/4sQgnuavLW49CGr1QIOhiAhsy3V0kTCzvZKj
	krB0hGEWCe/v2uQjMrOSm9krzrL/fwLbxb1fu7qHf2Mg3nhKvdSmhTQjYOIG34i+tZdg=
X-Gm-Gg: AZFdTZckQrCQUi0H3fRE7u3CYbtgEvBtWyoJ6uN8JNJsBei+A3l84onU4KRglgprLxK
	5S0vM3mJGeCwePLi9SHs9mYHaVAKXX6FFfxb/a3DqqvRjwGn4eJktE8szVCYywcLUu487VBgTiM
	syuwcSoQGroWJU7R0ESk2EtoUDSvZeTXpqrZnLR6Rel4jOSnxJ6aw7JYXArskyv6C9kTvd54Gfm
	aMEoBp16vvwi7Jzq8IPisjAzz+Aw5mStIZwzOd6i2Q4GGGBI0lsYMtFf6UQUo6ZJr13VS3I0cIY
	SL+jQH3BJhQkvKRErT7zZG3JVevgMYGuMSaLzLPJA5I6RWYxsRFp42Df6aQPkV5wi0P6akEn0Lu
	Kbqla2RXFlak6AbUDw5Eww50EEICientTVQ5l4Z1dxMKDLDsW3ZzhOxKwKx3ZS7OkZltkXWt5UH
	QY6B5kLGGy46k8ijiIhF2UcJhRccgC6OI4RzbLVhaHTqG3kO3gGMBw17dNJjIAoH6vQjfcdL8=
X-Received: by 2002:a17:90b:4acc:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b969f4c598mr160932a91.8.1797458846458;
        Wed, 16 Dec 2026 14:07:26 -0800 (PST)
X-Received: by 2002:a17:90b:4acc:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b969f4c598mr160896a91.8.1797458845928;
        Wed, 16 Dec 2026 14:07:25 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm14814010a91.9.2026.12.16.14.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:25 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v5 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Wed, 16 Dec 2026 14:06:57 -0800
Message-ID: <20261216220702.836602-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: _ijfE9Sn6OlmPfWv5sQoRYQmLX-Vorqr
X-Proofpoint-GUID: _ijfE9Sn6OlmPfWv5sQoRYQmLX-Vorqr
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b230b9f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=roOb9jhiJ3nmYeW1JFAA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXzpOYwxMJ2oV/
 zmEBUM8duDc6wIJQ9p6VGySZbFmtn6qwqsn7Uxr68GE//OMWIZrGXK2zgvA7lr90hM0wmKr9v/s
 nLyUNVqWio+6+sqZxTz4hrlSnWEoBtY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXxt8wqtp+YX79
 qdIsAhleCO4H14HmPH70rjLZRjxPKNqGytjT7unjwX/vyZ87zVy8ix4jJaLTDXASrh/nXK5N5Zh
 m6GGJOvGAVhdLO3PLFrxWYHmuu6aNRAZ0/RpM8HeTv0tbLXc1yuKNgKUHEUWLmIMs++nhvlamSs
 pPyz7Xq5u1mJJMZWuipsTAdMGYBlJnJXtkdGxuZfqa+VTlx8bsdn83BBUxvIIZSWLi6EN4Ze0Ab
 ebXd8lXYC/BKYSK8YayzYP+CBiQY5LvbSfPMjuZuQg2OgQbj40nYnMLXYoKTnjHHgNYqEcjzgfN
 CdQj7QWNU9VRvyIYpmjAjM0OYLoXD9hXXsHBHMsNM4D9/DtgvgdjbIolA9udluu8w/P4WgyTNS4
 jWjYEl83E4F1vdycgL/HEhL+uyNPiEy7qbjZQ1Wm7zDg6BCEqiz9lxbsaOhHmFK5eOpwMsEjoFQ
 BFWlXY4jLmrGVbt6Gfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
of the function is split out into a helper called under scoped_guard of
the prime.lock to keep things tidy.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 85 +++++++++++++++----------------------
 1 file changed, 35 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 260ab3accc54..fdb846247eff 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,68 +293,53 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
 	int ret;
 
-	dma_buf = dma_buf_get(prime_fd);
+	struct dma_buf *dma_buf __free(dma_buf) = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
-
-	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
-			dma_buf, handle);
-	if (ret == 0)
-		goto out_put;
-
-	/* never seen this one, need to import */
-	mutex_lock(&dev->object_name_lock);
-	if (dev->driver->gem_prime_import)
-		obj = dev->driver->gem_prime_import(dev, dma_buf);
-	else
-		obj = drm_gem_prime_import(dev, dma_buf);
-	if (IS_ERR(obj)) {
-		ret = PTR_ERR(obj);
-		goto out_unlock;
-	}
+	scoped_guard(mutex, &file_priv->prime.lock) {
+		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
+						  dma_buf, handle);
+		if (ret == 0)
+			return ret;
 
-	if (obj->dma_buf) {
-		WARN_ON(obj->dma_buf != dma_buf);
-	} else {
-		obj->dma_buf = dma_buf;
-		get_dma_buf(dma_buf);
-	}
+		/* never seen this one, need to import */
+		mutex_lock(&dev->object_name_lock);
 
-	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
-	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
-	if (ret)
-		goto out_put;
+		struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+		if (dev->driver->gem_prime_import)
+			obj = dev->driver->gem_prime_import(dev, dma_buf);
+		else
+			obj = drm_gem_prime_import(dev, dma_buf);
+		if (IS_ERR(obj)) {
+			mutex_unlock(&dev->object_name_lock);
+			return PTR_ERR(obj);
+		}
 
-	ret = drm_prime_add_buf_handle(&file_priv->prime,
-			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
-	if (ret)
-		goto fail;
+		if (obj->dma_buf) {
+			WARN_ON(obj->dma_buf != dma_buf);
+		} else {
+			obj->dma_buf = dma_buf;
+			get_dma_buf(dma_buf);
+		}
 
-	dma_buf_put(dma_buf);
+		/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
+		ret = drm_gem_handle_create_tail(file_priv, obj, handle);
+		if (ret)
+			return ret;
 
-	return 0;
+		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
+	}
 
-fail:
-	/* hmm, if driver attached, we are relying on the free-object path
-	 * to detach.. which seems ok..
-	 */
-	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
-	return ret;
+	if (ret) {
+		/* hmm, if driver attached, we are relying on the free-object path
+		 * to detach.. which seems ok..
+		 */
+		drm_gem_handle_delete(file_priv, *handle);
+	}
 
-out_unlock:
-	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

